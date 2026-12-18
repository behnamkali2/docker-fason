FROM node:24-alpine

RUN apk add --no-cache curl git python3 make g++

RUN curl -L https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 -o /usr/local/bin/cloudflared && chmod +x /usr/local/bin/cloudflared

RUN git clone https://github.com/fahimahamed1/FasonRat.git /app
WORKDIR /app

RUN npm install
RUN cd backend && npm install
RUN cd frontend && npm install && npm run build

CMD sh -c "cloudflared tunnel --no-autoupdate run --token $TUNNEL_TOKEN & cd /app/backend && npx tsx src/main.ts"
