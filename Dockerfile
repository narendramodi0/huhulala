# syntax=docker/dockerfile:1

FROM debian:sid-slim

WORKDIR /app

# CA certificates are required for outbound HTTPS webhooks, Neon TLS, and Telegram Bot API calls
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates && \
    rm -rf /var/lib/apt/lists/* && \
    groupadd --system --gid 1001 infinity && \
    useradd --system --uid 1001 --gid infinity --home /app infinity && \
    mkdir -p /app/infinity-databse && \
    chown -R infinity:infinity /app

COPY --chown=infinity:infinity infinity-backend /app/infinity-backend
RUN chmod +x /app/infinity-backend

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=3005

USER infinity

EXPOSE 3005

CMD ["/app/infinity-backend"]
