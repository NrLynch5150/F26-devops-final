FROM node:24.22-slim

WORKDIR /F26-devops-final

COPY server.js .

COPY package.json .

COPY package-lock.json .

RUN npm install express

CMD ["node", "server.js"]