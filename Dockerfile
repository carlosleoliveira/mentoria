FROM python:3.12-slim

# Aplica as correções de segurança do Debian que saíram depois da última
# publicação da imagem base (ex.: CVE-2026-124851 no libzstd1).
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

ARG APP_ENV=development
ARG APP_VERSION=dev
ENV APP_ENV=${APP_ENV} \
    APP_VERSION=${APP_VERSION}

WORKDIR /app
COPY hello.py /app/

CMD ["python", "hello.py"]
