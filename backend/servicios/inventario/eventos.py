import asyncio, json, os
import nats

async def publicar_producto_creado(producto: dict):
    nc = await nats.connect(os.environ.get("NATS_URL","nats://localhost:4222"))
    await nc.publish("inventario.producto_creado", json.dumps(producto).encode())
    await nc.drain()
