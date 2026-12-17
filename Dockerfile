FROM node:26-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . . 

ENV PORT=3000

EXPOSE $PORT

USER node

CMD ["npm", "start"]
