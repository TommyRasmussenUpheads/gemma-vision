FROM node:24-alpine
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY server.js .
RUN mkdir -p /app/public
COPY index.html /app/public/index.html
EXPOSE 3000
CMD ["node", "server.js"]
