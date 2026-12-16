# SiRAPI - Railway. Railway selalu memakai Dockerfile ini bila ada di root repo.
FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    MALLOC_ARENA_MAX=2 \
    STREAMLIT_SERVER_HEADLESS=true \
    STREAMLIT_SERVER_ENABLE_CORS=false \
    STREAMLIT_SERVER_ENABLE_XSRF_PROTECTION=false \
    STREAMLIT_SERVER_FILE_WATCHER_TYPE=none \
    STREAMLIT_BROWSER_GATHER_USAGE_STATS=false \
    STREAMLIT_THEME_BASE=light \
    STREAMLIT_THEME_PRIMARY_COLOR="#FF5A1F"
# Catatan: pengaturan Streamlit di atas sengaja diulang di .streamlit/config.toml (cadangan bila folder itu tidak ikut ter-upload).

WORKDIR /app

# OCR nota eceran (setara packages.txt lama: tesseract-ocr). Hapus 3 baris ini bila OCR tidak diinginkan.
RUN apt-get update && apt-get install -y --no-install-recommends tesseract-ocr tesseract-ocr-eng \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

EXPOSE 8501
# Railway mengisi $PORT otomatis. exec = proses Streamlit menerima sinyal stop/restart dengan benar.
CMD ["sh", "-c", "exec streamlit run App.py --server.port=${PORT:-8501} --server.address=0.0.0.0 --server.headless=true"]
