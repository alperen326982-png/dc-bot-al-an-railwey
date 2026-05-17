require('dotenv').config();
const { Client, GatewayIntentBits, Events } = require('discord.js');
const { naberMesajlari } = require('./messages');

const client = new Client({
  intents: [
    GatewayIntentBits.Guilds,
    GatewayIntentBits.GuildMessages,
    GatewayIntentBits.MessageContent,
  ],
});

// ─── Bot hazır olduğunda ───────────────────────────────────────────────────────
client.once(Events.ClientReady, (c) => {
  console.log(`✅ Bot aktif: ${c.user.tag}`);
});

// ─── Mesaj Dinleyici ──────────────────────────────────────────────────────────
client.on(Events.MessageCreate, async (message) => {
  // Botun kendi mesajlarını yoksay
  if (message.author.bot) return;

  const icerik = message.content.trim().toLowerCase();

  // "zy" komutu: mesaj tam olarak "zy" ise
  if (icerik === 'zy') {
    await message.reply(
      '`zy` komutunu kullanmak için mesajına **naber** yaz!'
    );
    return;
  }

  // "zy naber" veya sadece "naber" yazıldığında rastgele cevap
  if (icerik === 'naber' || icerik === 'zy naber') {
    const rastgele =
      naberMesajlari[Math.floor(Math.random() * naberMesajlari.length)];
    await message.reply(rastgele);
    return;
  }
});

// ─── Botu başlat ─────────────────────────────────────────────────────────────
client.login(process.env.TOKEN);
