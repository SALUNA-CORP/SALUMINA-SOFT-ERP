import json, hashlib
import redis

class Cacheador:
  def __init__(self, url: str):
    self._r = redis.Redis.from_url(url)

  def _key(self, metodo: str, path: str, body: dict | None) -> str:
    base = json.dumps({"m":metodo,"p":path,"b":body}, sort_keys=True)
    return "gw:" + hashlib.sha256(base.encode()).hexdigest()

  async def get(self, metodo: str, path: str, body: dict | None, ttl:int=10):
    key = self._key(metodo, path, body)
    v = self._r.get(key)
    if v: return json.loads(v)
    return None

  async def set(self, metodo: str, path: str, body: dict | None, data: dict, ttl:int=10):
    key = self._key(metodo, path, body)
    self._r.setex(key, ttl, json.dumps(data))
