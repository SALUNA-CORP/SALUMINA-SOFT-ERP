# app.py — Gateway SALUMINA (FastAPI)
# - CORS abierto para desarrollo
# - /salud
# - /api/soporte/tickets  (usa Service Role de Supabase)  ← para escrituras robustas
# - /api/ia/chat          (proxy opcional al microservicio IA, por si lo usas desde el frontend)
#
# Requisitos de entorno (infra/.env):
#   SUPABASE_URL=https://<tu-proyecto>.supabase.co
#   SUPABASE_KEY=<SERVICE_ROLE_KEY>     # ¡NO la anon! (solo en el backend)
#   IA_URL=http://ia:8003               # por defecto el servicio docker
#   INVENTARIO_URL=http://inventario:8001 (opcional)
#   FACTURACION_URL=http://facturacion:8002 (opcional)

import os
from typing import Optional

import httpx
from fastapi import FastAPI, Request, HTTPException
from fastapi.middleware.cors import CORSMiddleware

APP_NOMBRE = "Gateway SALUMINA"
APP_VERSION = "1.0.0"

SUPABASE_URL: str = os.environ.get("SUPABASE_URL", "").rstrip("/")
SUPABASE_SERVICE: str = os.environ.get("SUPABASE_KEY", "")  # Service Role key
IA_URL: str = os.environ.get("IA_URL", "http://ia:8003")
INVENTARIO_URL: str = os.environ.get("INVENTARIO_URL", "http://inventario:8001")
FACTURACION_URL: str = os.environ.get("FACTURACION_URL", "http://facturacion:8002")

if not SUPABASE_URL or not SUPABASE_SERVICE:
    # No levantamos excepción para permitir /salud; pero la ruta de soporte sí lo exigirá
    print("[ADVERTENCIA] SUPABASE_URL o SUPABASE_KEY no configurados. /api/soporte/tickets fallará.")

app = FastAPI(title=APP_NOMBRE, version=APP_VERSION)

# --------- CORS (desarrollo) ----------
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],   # en prod, restringe a tu dominio
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# --------- Cliente HTTP compartido ----------
# Usamos httpx para llamadas salientes; el "lifespan" sería ideal, pero simple aquí
_client = httpx.AsyncClient(timeout=httpx.Timeout(20.0, connect=10.0, read=20.0))


# ----------------- Utilidades -----------------
def _headers_supabase_service() -> dict:
    """
    Encabezados obligatorios para REST de Supabase usando Service Role.
    """
    return {
        "apikey": SUPABASE_SERVICE,
        "Authorization": f"Bearer {SUPABASE_SERVICE}",
        "Content-Type": "application/json",
        "Prefer": "return=representation",
    }


# ----------------- Salud -----------------
@app.get("/salud")
async def salud():
    return {"ok": True, "servicio": "gateway", "version": APP_VERSION}


# ----------------- Soporte: crear ticket -----------------
@app.post("/api/soporte/tickets")
async def crear_ticket(req: Request):
    """
    Crea ticket de soporte en Supabase usando Service Role.

    Espera JSON con:
      empresa_id (uuid), titulo (str), descripcion (str), prioridad (baja|media|alta)
      estado se por defecto 'abierto'. creado_por puede venir del cliente (uid Firebase).
      id_local_cliente (opcional) para reconciliar con offline.

    Respuesta: registro creado (representación).
    """
    if not SUPABASE_URL or not SUPABASE_SERVICE:
        raise HTTPException(status_code=500, detail="SUPABASE_URL/SUPABASE_KEY no configurados en el gateway.")

    body = await req.json()
    # Validaciones mínimas
    if not body.get("empresa_id") or not body.get("titulo"):
        raise HTTPException(status_code=400, detail="empresa_id y titulo son obligatorios.")

    url = f"{SUPABASE_URL}/rest/v1/tickets_soporte?select=*"
    r = await _client.post(url, headers=_headers_supabase_service(), json=body)
    if r.status_code >= 300:
        # Propagar mensaje de error de Supabase para debug cómodo
        raise HTTPException(status_code=r.status_code, detail=r.text)
    return r.json()


# ----------------- IA: proxy opcional -----------------
@app.post("/api/ia/chat")
async def ia_chat(req: Request):
    """
    Proxy simple al microservicio IA (útil para unificar CORS/Auth).
    El servicio IA debería exponer POST /chat con body { mensaje, top_k }
    """
    body = await req.json()
    try:
        r = await _client.post(f"{IA_URL}/chat", json=body)
    except httpx.HTTPError as e:
        raise HTTPException(status_code=502, detail=f"IA no disponible: {e}")

    if r.status_code >= 300:
        raise HTTPException(status_code=r.status_code, detail=r.text)
    return r.json()


# ----------------- (Opcional) Inventario/Facturación proxies -----------------
@app.get("/api/inventario/productos")
async def lista_productos():
    try:
        r = await _client.get(f"{INVENTARIO_URL}/productos")
    except httpx.HTTPError as e:
        raise HTTPException(status_code=502, detail=f"Inventario no disponible: {e}")
    if r.status_code >= 300:
        raise HTTPException(status_code=r.status_code, detail=r.text)
    return r.json()


@app.post("/api/facturacion/facturas")
async def crear_factura(req: Request):
    body = await req.json()
    try:
        r = await _client.post(f"{FACTURACION_URL}/facturas", json=body)
    except httpx.HTTPError as e:
        raise HTTPException(status_code=502, detail=f"Facturación no disponible: {e}")
    if r.status_code >= 300:
        raise HTTPException(status_code=r.status_code, detail=r.text)
    return r.json()


# ----------------- Shutdown limpio -----------------
@app.on_event("shutdown")
async def shutdown_event():
    await _client.aclose()
