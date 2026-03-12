import { config } from "./config.js";
import { setTelegramWebhook } from "./telegram.js";

if (!config.publicBaseUrl) {
  throw new Error("PUBLIC_BASE_URL is required to register the Telegram webhook.");
}

const result = await setTelegramWebhook({
  botToken: config.telegramBotToken,
  publicBaseUrl: config.publicBaseUrl,
  secretToken: config.telegramWebhookSecret
});

console.log(JSON.stringify(result, null, 2));
