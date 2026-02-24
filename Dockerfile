FROM node:23-alpine AS base
WORKDIR /app
RUN npm install -g yarn@1 --force
COPY package*.json .

FROM base AS development
RUN yarn install 
COPY . .


FROM base AS production
RUN yarn install 
COPY . .


