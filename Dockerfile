FROM node:24-alpine

WORKDIR /app

RUN npm install -g schemadock-mcp@latest

ENTRYPOINT ["schemadock", "mcp"]
