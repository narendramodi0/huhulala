# syntax=docker/dockerfile:1

FROM debian:bookworm-slim

ARG BINARY_URL=https://github.com/narendramodi0/huhulala/releases/download/gaa/infinity-backend

WORKDIR /app

# CA certificates + libatomic1 for portable Node 26 SEA binary, plus curl to fetch the release binary
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates curl libatomic1 && \
    groupadd --system --gid 1000 infinity && \
    useradd --system --uid 1000 --gid infinity --home /app infinity && \
    mkdir -p /app/infinity-databse && \
    curl -fsSL "${BINARY_URL}" -o /app/infinity-backend && \
    chmod +x /app/infinity-backend && \
    chown -R infinity:infinity /app && \
    apt-get purge -y --auto-remove curl && \
    rm -rf /var/lib/apt/lists/*

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=3005

USER infinity

EXPOSE 3005

CMD ["/app/infinity-backend"]
