import os
from fastapi import FastAPI, Header, HTTPException
from dotenv import load_dotenv
from supabase import create_client
import psycopg
from psycopg.rows import dict_row

load_dotenv()
app = FastAPI(title="MS IA (RAG)")

sb = create_client(os.environ["SUPABASE_URL"], os.environ["SUPABASE_KEY"])
PG_DSN = os.environ.get("SUPABASE_PG_CONN")

@app.get("/salud")
def salud():
    return {"ok": True, "servicio":"ia"}

@app.post("/chat")
def chat(payload: dict, x_user_uid: str = Header(default=None)):
    consulta = str(payload.get("mensaje","")).strip()
    top_k = int(payload.get("top_k", 5))
    if not consulta:
        raise HTTPException(status_code=400, detail="mensaje vacío")

    # TODO: Generar embedding con tu proveedor (OpenAI u otro)
    dim = 1536
    embed = [0.0] * dim

    try:
        with psycopg.connect(PG_DSN, row_factory=dict_row) as conn:
            cur = conn.cursor()
            cur.execute(
                """
                select id, texto, metadata, distancia
                from (
                  select id, texto, metadata, (embedding <-> %s::vector) as distancia
                  from docs_embeddings
                  order by embedding <-> %s::vector
                  limit %s
                ) t
                order by distancia asc
                """,
                (embed, embed, top_k),
            )
            chunks = cur.fetchall()
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Error consultando vector: {e}")

    contexto = "\n\n".join([c["texto"] for c in chunks]) if chunks else "No se encontraron documentos relevantes."
    prompt = f"""Eres un asistente contable y de ERP. Usa el CONTEXTO para responder de forma breve y precisa.
CONTEXTO:
{contexto}

PREGUNTA DEL USUARIO:
{consulta}

Responde en español, con viñetas si es útil.
"""

    respuesta = "Esta es una respuesta de ejemplo usando RAG (stub). Integra tu LLM para respuestas reales."
    return {"respuesta": respuesta, "k": len(chunks)}
