# Barber App Backend
Edu VC 
Backend de **Barber App**, una API desarrollada para gestionar la lógica del servidor de una aplicación de barbería.  
Este proyecto permite administrar usuarios, barberos, servicios, citas, autenticación y futuras integraciones con pagos, notificaciones e inteligencia artificial.

---

## Características

- Registro e inicio de sesión de usuarios
- Autenticación segura
- Gestión de perfiles de clientes y barberos
- Administración de servicios de barbería
- Creación y gestión de citas
- Control de disponibilidad de barberos
- API lista para conectar con app móvil en Flutter
- Estructura escalable para futuras integraciones
- Preparado para despliegue en producción

---

## Tecnologías usadas

Según tu stack, aquí puedes dejar o ajustar lo siguiente:

- **Python**
- **FastAPI** / **Flask** *(elige la que uses)*
- **SQLAlchemy** *(si usas ORM)*
- **PostgreSQL** / **MySQL** / **SQLite**
- **JWT** para autenticación
- **Uvicorn / Gunicorn**
- **Pydantic**
- **Docker** *(opcional)*

---
Modo de uso:
Primero clona el repositorio y accede a la ruta del proyecto

- git clone https://github.com/TU_USUARIO/barber_app_backend.git
- cd barber_app_backend
- activar el entorno virtual : source env/bin/activate
- instalar las dependencias necesarias : pip install -r requirements.txt
- Crear las variables de entorno :
```bash
APP_NAME=Barber App Backend
DEBUG=True
HOST=0.0.0.0
PORT=8000
DATABASE_URL=sqlite:///./barber.db
SECRET_KEY=tu_clave_secreta
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=60
-DATABASE_URL=sqlite:///./barber.db
-SECRET_KEY=tu_clave_secreta
-ALGORITHM=HS256
-ACCESS_TOKEN_EXPIRE_MINUTES=60
```
---
## Estructura del proyecto

```bash
barber_app_backend/
│
├── app/
│   ├── main.py
│   ├── routes/
│   ├── models/
│   ├── schemas/
│   ├── services/
│   ├── database/
│   ├── core/
│   └── utils/
│
├── requirements.txt
├── .env.example #Ejemplo del nombre del envoltorio
├── README.md
└── run.py


## Despliegue gratis en Render (sin tarjeta)

La imagen escucha en el puerto de la variable `PORT` y trae los modelos de MediaPipe
ya descargados. Las fotos se reducen a 1280 px antes de procesarlas, así que el pico
de memoria queda en unos 455 MB y cabe en los 512 MB del plan gratis.

1. En https://render.com crea una cuenta con GitHub.
2. New > Blueprint y elige este repositorio (usa `render.yaml`).
3. Escribe los valores de `SUPABASE_URL` y `SUPABASE_KEY` cuando los pida.
4. Cuando termine, copia la URL `https://barbervision-api.onrender.com` (o la que te asigne)
   y ponla en la app Flutter.

El plan gratis se duerme tras 15 minutos sin visitas y tarda cerca de un minuto en despertar.
Para evitarlo, un servicio como cron-job.org puede llamar a `/health` cada 10 minutos
(750 horas gratis al mes alcanzan para tenerlo encendido todo el mes).

## Despliegue en Google Cloud Run

La imagen escucha en el puerto de la variable `PORT` (Cloud Run usa 8080) y trae
los modelos de MediaPipe ya descargados. Para desplegar desde esta carpeta:

```bash
gcloud run deploy barbervision-api \
  --source . \
  --region us-central1 \
  --memory 1Gi --cpu 1 \
  --min-instances 0 --max-instances 1 \
  --allow-unauthenticated \
  --set-env-vars SUPABASE_URL=...,SUPABASE_KEY=...
```

- Usa 1 GiB de memoria: la vista previa llega a unos 550 MB y con 512 MB se queda sin memoria.
- `--max-instances 1` evita gastos sorpresa y mantiene `/outputs` en la misma instancia
  (el disco de Cloud Run es temporal).
- Crea una alerta de presupuesto en Facturación de Google Cloud.
