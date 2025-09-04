import os
from fastapi import FastAPI, Header, HTTPException
from dotenv import load_dotenv
from supabase import create_client
from modelos import Factura
from dian_stub import enviar_a_dian

load_dotenv()
app = FastAPI(title="MS Facturacion")
sb = create_client(os.environ["SUPABASE_URL"], os.environ["SUPABASE_KEY"])

@app.get("/salud")
def salud(): return {"ok": True, "servicio":"facturacion"}

@app.post("/facturas/emitir", status_code=201)
def emitir(f: Factura, x_user_uid: str = Header(default=None)):
    r = sb.table("facturas").insert(f.model_dump()).execute()
    if not r.data:
        raise HTTPException(status_code=400, detail="No se pudo crear la factura")

    acuse = enviar_a_dian(f.model_dump())
    sb.table("facturas").update({"acuse_dian": acuse}).eq("id", f.id).execute()
    return {"ok": True, "acuse": acuse}
