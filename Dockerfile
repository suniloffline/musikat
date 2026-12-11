FROM python:3.11-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    ffmpeg \
    curl \
    ca-certificates \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# deno: yt-dlp's JS runtime for YouTube signature solving
# (install.sh needs unzip to extract the release binary)
RUN curl -fsSL https://deno.land/install.sh | DENO_INSTALL=/usr/local sh

WORKDIR /app
COPY backend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/ ./backend/
RUN mkdir -p /app/downloads/temp
EXPOSE 8000
ENV PYTHONUNBUFFERED=1
ENV PYTHONPATH=/app

WORKDIR /app/backend
CMD ["/app/docker-entrypoint.sh", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
