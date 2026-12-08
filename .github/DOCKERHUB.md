# DashDrop

Self-hosted LAN file sharing service built in Go with Gin, SQLite (`sqlc`), and a self-contained Vue 3 web interface.

## Features

- **Direct disk streaming:** streams multipart uploads directly to disk via `io.Copy` to keep memory usage low on large files.
- **SQLite persistence:** stores file metadata in `./dashdrop.db` (`sqlc`), initialized automatically on first container start.
- **Collision-free storage:** saves uploaded files under `./uploads` with UUIDv4 prefixes while preserving original filenames.
- **Zero-dependency web UI:** drag-and-drop (full window), sequential multi-file queue, instant search (`/`), direct link copy, download, and inline delete confirmation.

## Quick Start

### Docker Run

```bash
docker run -d \
  --name dashdrop \
  -p 8080:8080 \
  -v $(pwd)/data:/app/data \
  --restart unless-stopped \
  winajr/dashdrop:latest
```

### Docker Compose

```yaml
services:
  dashdrop:
    image: winajr/dashdrop:latest
    container_name: dashdrop
    restart: unless-stopped
    ports:
      - "8080:8080"
    volumes:
      - ./data:/app/data
```

Open `http://localhost:8080` locally or `http://<your-lan-ip>:8080` from any device on your network.

## Persistence

Mount `/app/data` to persist both the SQLite database (`/app/data/dashdrop.db`) and uploaded files (`/app/data/uploads`).

## Source

GitHub: [winstonajr/dashdrop](https://github.com/winstonajr/dashdrop)
