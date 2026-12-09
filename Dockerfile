FROM node:22-alpine
WORKDIR /app
COPY --chown=node:node package.json server.js ./
ENV HOST=0.0.0.0
USER node
EXPOSE 3000
CMD ["node", "server.js"]
