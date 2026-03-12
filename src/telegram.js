const TELEGRAM_API_BASE = "https://api.telegram.org";

function chunkMessage(text, maxChunkLength = 3500) {
  const chunks = [];
  let remaining = text.trim();

  while (remaining.length > maxChunkLength) {
    let splitIndex = remaining.lastIndexOf("\n", maxChunkLength);
    if (splitIndex < maxChunkLength * 0.5) {
      splitIndex = remaining.lastIndexOf(" ", maxChunkLength);
    }
    if (splitIndex < maxChunkLength * 0.5) {
      splitIndex = maxChunkLength;
    }

    chunks.push(remaining.slice(0, splitIndex).trim());
    remaining = remaining.slice(splitIndex).trim();
  }

  if (remaining) {
    chunks.push(remaining);
  }

  return chunks;
}

export async function sendTelegramText({ botToken, chatId, text }) {
  const chunks = chunkMessage(text);

  for (const chunk of chunks) {
    const response = await fetch(`${TELEGRAM_API_BASE}/bot${botToken}/sendMessage`, {
      method: "POST",
      headers: {
        "content-type": "application/json"
      },
      body: JSON.stringify({
        chat_id: chatId,
        text: chunk,
        disable_web_page_preview: true
      })
    });

    if (!response.ok) {
      const details = await response.text();
      throw new Error(`Telegram sendMessage failed: ${response.status} ${details}`);
    }
  }
}

export async function setTelegramWebhook({ botToken, publicBaseUrl, secretToken }) {
  const webhookUrl = `${publicBaseUrl.replace(/\/$/, "")}/telegram/webhook`;
  const response = await fetch(`${TELEGRAM_API_BASE}/bot${botToken}/setWebhook`, {
    method: "POST",
    headers: {
      "content-type": "application/json"
    },
    body: JSON.stringify({
      url: webhookUrl,
      secret_token: secretToken,
      drop_pending_updates: false
    })
  });

  if (!response.ok) {
    const details = await response.text();
    throw new Error(`Telegram setWebhook failed: ${response.status} ${details}`);
  }

  return response.json();
}
