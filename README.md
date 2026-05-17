# Discord Bot

Bu bir Discord bot projesidir. Bot "zy" ve "naber" komutlarını destekler.

## Özellikler

- `zy` komutu: Kullanıcıya nasıl kullanacağını söyler
- `naber` veya `zy naber` komutu: Rastgele bir cevap verir

## Kurulum

1. Node.js 20.x veya üzeri yüklü olmalı
2. Proje bağımlılıklarını yükleyin:
   ```bash
   npm install
   ```
3. `.env` dosyasını oluşturun ve Discord bot token'ınızı ekleyin:
   ```
   TOKEN=your_discord_bot_token_here
   ```
4. Botu başlatın:
   ```bash
   npm start
   ```

## Replit'te Çalıştırma

Replit'te bu botu 7/24 çalıştırmak için:

1. Bu projeyi Replit'e import edin
2. Secrets kısmına `TOKEN` adında bir secret ekleyin ve Discord bot token'ınızı girin
3. "Run" butonuna tıklayın

## Discord Developer Portal

Bot token'ını almak için:
1. [Discord Developer Portal](https://discord.com/developers/applications) adresine gidin
2. Yeni bir uygulama oluşturun
3. Bot sekmesine gidin ve "Add Bot" butonuna tıklayın
4. Bot token'ını kopyalayın ve `.env` dosyasına ekleyin

## Komutlar

- `zy` - Komut kullanımı hakkında bilgi verir
- `naber` - Rastgele bir cevap verir
- `zy naber` - Rastgele bir cevap verir