# Node.js 20 kullan
FROM node:20-alpine

# Çalışma dizini oluştur
WORKDIR /app

# package.json ve package-lock.json kopyala
COPY package*.json ./

# Bağımlılıkları yükle
RUN npm ci --only=production

# Tüm dosyaları kopyala
COPY . .

# Botu başlat
CMD ["npm", "start"]