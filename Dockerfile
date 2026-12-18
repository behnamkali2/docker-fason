FROM fahimahamed/fasonrat:latest

RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

RUN curl -L https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 -o /usr/local/bin/cloudflared && chmod +x /usr/local/bin/cloudflared

CMD sh -c "cloudflared tunnel --no-autoupdate run --token $TUNNEL_TOKEN & node backend/dist/index.js"
