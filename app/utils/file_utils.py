from pathlib import Path
from uuid import uuid4

from PIL import Image, ImageOps

from app.core.config import UPLOADS_DIR

# Lado máximo de las fotos que se procesan. Una foto de celular de 12 MP
# dispara la memoria a ~1.4 GB; reducida a 1280 px cabe en 512 MB.
MAX_IMAGE_SIDE = 1280


def save_file(upload_file) -> Path:
    UPLOADS_DIR.mkdir(parents=True, exist_ok=True)

    filepath = UPLOADS_DIR / f"{uuid4().hex}.jpg"

    with Image.open(upload_file.file) as img:
        img = ImageOps.exif_transpose(img).convert("RGB")
        img.thumbnail((MAX_IMAGE_SIDE, MAX_IMAGE_SIDE))
        img.save(filepath, format="JPEG", quality=90)

    return filepath
