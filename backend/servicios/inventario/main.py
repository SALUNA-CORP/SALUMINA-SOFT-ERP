import os
from fastapi import FastAPI, Header, HTTPException
from dotenv import load_dotenv
from supabase import create_client, Client
from modelos import Producto
from eventos import publicar_producto_creado

load_dotenv()
app = FastAPI(title="MS Inventario")
sb: Client = create_client(os.environ["SUPABASE_URL"], os.environ["SUPABASE_KEY"])

@app.get("/salud")
def salud(): return {"ok": True, "servicio":"inventario"}

@app.get("/productos")
def listar_productos(x_user_uid: str = Header(default=None)):
    res = sb.table("productos").select("*").execute()
    return res.data

@app.post("/productos", status_code=201)
async def crear_producto(p: Producto, x_user_uid: str = Header(default=None)):
    r = sb.table("productos").insert(p.model_dump()).execute()
    if not r.data:
        raise HTTPException(status_code=400, detail="No se pudo crear el producto")
    await publicar_producto_creado(p.model_dump())
    return r.data[0]
