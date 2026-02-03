FROM node:20-alpine3.20
WORKDIR /app
COPY package.json ./
RUN npm install
COPY . .
RUN apk add --no-cache bash curl openssl
EXPOSE 7860
CMD ["node", "index.js"]