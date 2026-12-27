FROM node:24-alpine
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY server.js .
RUN mkdir -p /app/public
COPY index.html /app/public/index.html
# Sikkerhetsoppdateringer fra Alpine. npm brukes ikke i drift og fjernes for å slippe sårbarhetene som følger med.
RUN apk upgrade --no-cache \
  && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
EXPOSE 3000
CMD ["node", "server.js"]
