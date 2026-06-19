# foundry + bun สำหรับ deploy/test paymaster
FROM ghcr.io/foundry-rs/foundry:latest
RUN apk add --no-cache bash curl git || true
WORKDIR /app
COPY . .
ENTRYPOINT ["bash", "scripts/entrypoint.sh"]
