from pydantic import BaseModel
from typing import List

class Item(BaseModel):
  producto_id: str
  cantidad: int
  precio_unitario: float

class Factura(BaseModel):
  id: str
  cliente_id: str
  items: List[Item]
  impuestos: float = 0.0
  total: float
