"""Microservico PDF -> Word (.docx) para o Sintase PDF.

Usa o pdf2docx (open-source) para reconstruir um Word EDITAVEL preservando
layout, imagens e tabelas — qualidade proxima de iLovePDF/SmallPDF, gratis.
"""
import io
import os
import tempfile

from flask import Flask, request, send_file, jsonify

app = Flask(__name__)


@app.get("/health")
def health():
    return "ok"


@app.post("/pdf2docx")
def pdf2docx():
    # aceita o arquivo em qualquer nome de campo
    f = request.files.get("file")
    if f is None and request.files:
        f = next(iter(request.files.values()))
    if f is None:
        return jsonify(error="nenhum arquivo PDF enviado"), 400

    # Import preguicoso: carrega o engine (PyMuPDF/OpenCV) so na hora de converter,
    # para o /health e o startup ficarem leves (free tier tem pouca memoria).
    from pdf2docx import Converter

    with tempfile.TemporaryDirectory() as d:
        pdf_path = os.path.join(d, "in.pdf")
        docx_path = os.path.join(d, "out.docx")
        f.save(pdf_path)

        cv = Converter(pdf_path)
        try:
            cv.convert(docx_path)
        finally:
            cv.close()

        with open(docx_path, "rb") as fh:
            data = fh.read()

    return send_file(
        io.BytesIO(data),
        as_attachment=True,
        download_name="converted.docx",
        mimetype="application/vnd.openxmlformats-officedocument.wordprocessingml.document",
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", "3000")))
