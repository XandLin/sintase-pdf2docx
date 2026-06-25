# Microservico PDF -> Word (.docx) com pdf2docx, para o Sintase PDF.
FROM python:3.11-slim

# Dependencias de sistema do OpenCV/PyMuPDF usados pelo pdf2docx.
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .

EXPOSE 3000
# 1 worker (free tier tem ~512MB; pdf2docx/OpenCV e pesado) + reciclagem de
# processo a cada N requisicoes para liberar memoria. Timeout alto p/ PDFs grandes.
CMD ["sh", "-c", "gunicorn -b 0.0.0.0:${PORT:-3000} -t 300 -w 1 --max-requests 20 --max-requests-jitter 5 app:app"]
