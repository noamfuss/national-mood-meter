FROM python:3.13-alpine

ENV TZ=Asia/Jerusalem

RUN apk update && apk add --no-cache tzdata && \
    ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone && \
    pip install uv && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt /app/requirements.txt

RUN uv pip install --system --upgrade pip && \
    uv pip install --system --no-cache-dir -r requirements.txt

COPY . /app

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["python3", "worker-healthcheck.py"]

CMD [ "sh", "-c", "python3 database.py & python3 worker.py"]