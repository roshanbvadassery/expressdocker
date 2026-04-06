FROM node:22-slim

WORKDIR /app

COPY package*.json ./
RUN npm install
RUN npm install --save-dev @types/express tsx

COPY . .

EXPOSE 8080

CMD ["npx", "tsx", "index.ts"]
