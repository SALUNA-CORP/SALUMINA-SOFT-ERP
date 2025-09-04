import uuid, datetime as dt

def enviar_a_dian(factura: dict) -> dict:
    return {
        "cufe": uuid.uuid4().hex,
        "fecha_recepcion": dt.datetime.utcnow().isoformat()+"Z",
        "estado": "RECIBIDA"
    }
