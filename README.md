# Servidor PDF → Word (pdf2docx) para o Sintase PDF

Converte **PDF → Word (.docx) editável preservando layout, imagens e tabelas**
— qualidade próxima de iLovePDF/SmallPDF, com engine open-source (gratuito).

Suba este container e me envie a **URL HTTPS**; eu ligo o proxy `/pdf2word` no app.

## Deploy no Render (free, 1 clique)

1. Crie um **repositório novo** com o conteúdo desta pasta (Dockerfile na raiz),
   ou use o repo que eu já publiquei.
2. No [Render](https://render.com): **New → Blueprint** (lê o `render.yaml`) ou
   **New → Web Service** (Docker, Free, Health Check `/health`).
3. Aguarde o build (a 1ª vez instala PyMuPDF/OpenCV, pode levar alguns minutos).
4. Copie a URL: algo como `https://sintase-pdf2docx.onrender.com`.

## Endpoint

`POST /pdf2docx` com o PDF em `multipart/form-data` (campo `file`) → retorna o `.docx`.
Teste rápido de saúde: abra `https://SUA-URL/health` (deve responder `ok`).

> Free tier dorme após ~15 min; a 1ª conversão depois disso "acorda" o serviço.
