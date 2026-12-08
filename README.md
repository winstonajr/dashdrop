# DashDrop

[![Go Version](https://img.shields.io/badge/Go-1.22+-00ADD8?style=flat-square&logo=go)](https://golang.org)
[![Gin](https://img.shields.io/badge/Framework-Gin-008ECF?style=flat-square)](https://gin-gonic.com/)
[![SQLite](https://img.shields.io/badge/Database-SQLite%20(sqlc)-003B57?style=flat-square&logo=sqlite)](https://sqlite.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)

Self-hosted LAN file sharing service built in Go with Gin, SQLite (`sqlc`), and a Vue 3 web interface.

![DashDrop Demo](assets/demo.gif)

## Features

- **Direct disk streaming**: streams multipart uploads to disk via `io.Copy` to keep memory usage low on large files.
- **Type-safe SQLite persistence**: database queries and models generated with `sqlc` (`./dashdrop.db`).
- **Collision-free storage**: stores files on disk under `./uploads` using UUIDv4 identifiers while preserving original filenames and metadata.
- **Web interface**: Vue 3 and Tailwind CSS SPA served directly from `/` with drag-and-drop upload, progress tracking, and instant search (`/`).
- **LAN clipboard support**: one-click download link copy with `document.execCommand` fallback for plain HTTP local network access.

## Quick Start

### Prerequisites

- Go 1.22+
- C compiler (`gcc`) for `mattn/go-sqlite3` (CGO)
- [Air](https://github.com/air-verse/air) (optional, for live reload)

### Running with Go

```bash
git clone https://github.com/winstonajr/dashdrop.git
cd dashdrop
go mod tidy
CGO_ENABLED=1 go run ./cmd/api
```

Or with live reload:

```bash
air
```

The server binds to `0.0.0.0:8080`. Open `http://localhost:8080` locally, or `http://<your-lan-ip>:8080` from other devices on the same network.

### Running with Docker

```bash
docker run -d \
  --name dashdrop \
  -p 8080:8080 \
  -v $(pwd)/data:/app/data \
  --restart unless-stopped \
  winajr/dashdrop:latest
```

Or with Docker Compose:

```bash
docker compose up -d
```

## Project Structure

```text
dashdrop/
├── cmd/api/            # Application entrypoint
├── internal/
│   ├── dto/            # Request/response DTOs
│   ├── handler/        # Gin HTTP handlers
│   ├── repository/     # sqlc-generated SQLite repository
│   ├── router/         # Route registration and static SPA serving
│   └── service/        # File storage and metadata logic
├── public/index.html   # Vue 3 + Tailwind CSS SPA
├── sql/
│   ├── migrations/     # SQLite DDL schemas
│   └── queries.sql     # sqlc queries
└── sqlc.yaml           # sqlc configuration
```

## Endpoints

| Route | Description |
|---|---|
| `GET /` | Web interface (SPA) |
| `GET /api/files` | List stored file metadata in JSON |
| `POST /api/upload` | Upload files via `multipart/form-data` |
| `GET /api/download/:id` | Download file with its original filename |
| `DELETE /api/files/:id` | Delete file metadata and remove it from disk |

## Development

```bash
go test -v ./...
go vet ./...
```

## License

Distributed under the **MIT** License. See [LICENSE](LICENSE) for more information.
