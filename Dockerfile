# Multi-stage Dockerfile for DashDrop
FROM golang:alpine AS builder

WORKDIR /src

RUN apk add --no-cache git gcc musl-dev sqlite-dev ca-certificates

COPY go.mod go.sum ./
RUN go mod download

COPY . .
ARG VERSION=dev
RUN CGO_ENABLED=1 GOOS=linux go build -trimpath -ldflags="-s -w" -o /bin/dashdrop ./cmd/api

# Final runtime image
FROM alpine:3.21

RUN apk add --no-cache ca-certificates tzdata sqlite su-exec \
    && addgroup -S dashdrop && adduser -S dashdrop -G dashdrop

WORKDIR /app

COPY --from=builder /bin/dashdrop /app/dashdrop
COPY public /app/public
COPY sql/migrations /app/migrations
COPY docker-entrypoint.sh /app/docker-entrypoint.sh

RUN chmod +x /app/docker-entrypoint.sh \
    && mkdir -p /app/data/uploads \
    && chown -R dashdrop:dashdrop /app

ENV GIN_MODE=release

EXPOSE 8080
VOLUME ["/app/data"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q --spider http://127.0.0.1:8080/api/files || exit 1

ENTRYPOINT ["/app/docker-entrypoint.sh"]
CMD ["/app/dashdrop"]
