FROM node:24-alpine

WORKDIR /app

RUN npm install -g multi-platform-content-repurpose-crosspost-mcp@latest

ENTRYPOINT ["crosspost", "mcp"]
