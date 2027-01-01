FROM node:24-alpine

WORKDIR /shop-wallet

COPY package*.json ./

RUN npm ci

COPY . .

EXPOSE 3004

CMD ["npm", "run", "start:dev"]