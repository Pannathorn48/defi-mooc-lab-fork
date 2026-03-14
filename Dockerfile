FROM node:20-bookworm

WORKDIR /lab2

COPY . .

RUN npm install

CMD ["npm", "test"]
