FROM node:24.22-slim

WORKDIR /F26-devops-final

COPY . .

RUN npm ci

EXPOSE 3000

CMD ["node", "server.js"]