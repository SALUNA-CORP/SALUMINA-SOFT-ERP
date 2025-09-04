from pydantic import BaseModel

class Producto(BaseModel):
  id: str
  nombre: str
  precio: float
  stock: int = 0
