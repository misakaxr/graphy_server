
FROM node:26.13.1-alpine3.25

WORKDIR /app

COPY package.json .
RUN npm install

COPY graphserver.js .
COPY UScities.json .

RUN apk update && apk upgrade --no-cache

EXPOSE 4000

CMD ["node", "graphserver.js"]
