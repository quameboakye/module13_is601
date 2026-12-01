FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends gcc python3-dev libssl-dev curl && \
    rm -rf /var/lib/apt/lists/*

RUN python -m pip install --upgrade pip "setuptools>=78.1.1" wheel

RUN groupadd -g 1000 appgroup && \
    useradd -u 1000 -g appgroup -m appuser

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && \
    rm -f /usr/local/lib/python3.11/site-packages/pip/_vendor/bom.cdx.json

COPY . .

RUN chown -R appuser:appgroup /app

USER appuser

HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

CMD ["sh", "-c", "python -m app.database_init && exec uvicorn app.main:app --host 0.0.0.0 --port 8000 --workers 4"]
