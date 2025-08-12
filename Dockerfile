FROM node:20-slim
WORKDIR /app
COPY package.json .
RUN npm install --omit=dev --no-cache
COPY app.js .
EXPOSE 80
CMD ["npm", "start"]
