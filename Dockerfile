FROM node:24-alpine
VOLUME /public
WORKDIR /srv/http-server
COPY package.json package-lock.json ./
RUN npm install --omit=dev
COPY . .
USER node
EXPOSE 8080
ENTRYPOINT ["node", "./bin/http-server"]
