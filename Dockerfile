FROM python:3.12-slim

RUN apt-get update && apt-get install -y \
    libxcb1 \
    libx11-6 \
    libgl1 \
    libglib2.0-0 \
    libgles2 \
    libegl1 \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV PYTHONPATH=/app \
    MALLOC_ARENA_MAX=2

# Descarga los modelos de MediaPipe al construir la imagen,
# así no se descargan en cada arranque en frío.
RUN python -c "from app.services.face_landmarker_service import _ensure_model as a; \
from app.services.hair_segmenter_service import _ensure_model as b; a(); b()"

# Cloud Run indica el puerto en la variable PORT (8080 por defecto).
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8080}"]
