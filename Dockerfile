FROM apify/actor-node:18
COPY package.json ./
RUN npm --quiet set progress=false && npm install --only=prod --no-audit --no-fund
COPY . ./
CMD ["node", "src/main.js"]
