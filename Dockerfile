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

ENV PORT=3000
EXPOSE 3000
# timeout alto: PDFs grandes podem demorar; 2 workers para conexoes simultaneas.
CMD ["sh", "-c", "gunicorn -b 0.0.0.0:${PORT:-3000} -t 300 -w 2 app:app"]
