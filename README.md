# SALUMINA ERP — Esqueleto inicial

Monorepo con **Flutter (frontend)** + **FastAPI (Gateway y microservicios)** + **Supabase** + **Firebase**.
Incluye:
- Sistema de plugins en Flutter (Core, Inventario, Facturación, Asistente IA stub).
- API Gateway con verificación de Firebase Auth, caché con Redis, rate limiting y trazas OTel.
- Microservicios de Inventario y Facturación (stub DIAN).
- Esquema base de Supabase y políticas RLS de ejemplo.
- Docker Compose para desarrollo local.
- Configuración de Firebase Hosting (para Flutter Web).

## Requisitos
- Flutter 3.5+ (Dart 3.5+)
- Python 3.11+
- Docker / Docker Compose
- Cuenta Firebase (Auth/Hosting) y Supabase (URL y keys)
- Redis y NATS (vía docker-compose)

## Pasos rápidos

### 1) Frontend (Flutter)
```bash
cd frontend/app_salumina
flutter pub get
flutter run -d chrome
# Producción web:
flutter build web --release
```

### 2) Backend
```bash
cd infra
docker compose up -d
# Puertos: gateway 8080, inventario 8001, facturacion 8002, redis 6379, nats 4222
```

### 3) Variables
- Edita `backend/**/.env` con tus credenciales de Supabase y opciones.
- En Flutter, define `--dart-define=SUPABASE_URL=...` y `--dart-define=SUPABASE_ANON=...` si lo deseas.

### 4) Despliegue Hosting
```bash
flutter build web --release
firebase deploy --only hosting
```

> Nota: El marketplace de plugins controla activación/visibilidad; la carga dinámica de código Dart no es segura/soportada en runtime web/móvil. Nuevos plugins requieren nueva build de app.

