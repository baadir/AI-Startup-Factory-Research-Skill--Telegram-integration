import express from "express";
import fs from "node:fs/promises";
import path from "node:path";

import { config } from "./config.js";
import { runResearch } from "./research-runner.js";
import { updateSubredditState } from "./subreddit-state.js";
import { sendTelegramText } from "./telegram.js";

const app = express();
const activeChats = new Set();

app.use(express.json({ limit: "2mb" }));

function parseStateCommand(text) {
  const normalized = text.trim();
  const patterns = [
    /^\/(liked|disliked|candidate)\s+([^\s]+)(?:\s+([\s\S]+))?$/i,
    /^(liked|disliked|candidate)\s+([^\s]+)(?:\s+([\s\S]+))?$/i,
    /^(begendim|begenmedim)\s+([^\s]+)(?:\s+([\s\S]+))?$/i
  ];

  for (const pattern of patterns) {
    const match = normalized.match(pattern);
    if (!match) {
      continue;
    }

    let state = match[1].toLowerCase();
    if (state === "begendim") {
      state = "liked";
    } else if (state === "begenmedim") {
      state = "disliked";
    }

    return {
      state,
      subreddit: match[2],
      notes: (match[3] || "").trim()
    };
  }

  return null;
}

function helpText() {
  return [
    "Commands:",
    "/research <topic> - run pain-to-mvp research",
    "/liked <subreddit> [notes] - keep a subreddit in source memory",
    "/disliked <subreddit> [notes] - avoid a subreddit",
    "/candidate <subreddit> [notes] - mark a subreddit for later testing",
    "/sources - show current subreddit memory",
    "liked <subreddit> and begendim <subreddit> also work without slash commands",
    "",
    "Any non-command message is treated as a research request."
  ].join("\n");
}

async function readSourceIndex() {
  const indexPath = path.join(config.skillRoot, "assets", "subreddits", "index.json");
  const raw = await fs.readFile(indexPath, "utf8");
  const parsed = JSON.parse(raw);
  const entries = Object.values(parsed.entries || {});

  if (!entries.length) {
    return "No subreddit memory entries yet.";
  }

  return entries
    .sort((a, b) => a.subreddit.localeCompare(b.subreddit))
    .map((entry) => `r/${entry.subreddit} -> ${entry.state}${entry.notes ? ` (${entry.notes})` : ""}`)
    .join("\n");
}

async function handleIncomingMessage(message) {
  const chatId = message.chat?.id;
  const text = message.text?.trim();

  if (!chatId || !text) {
    return;
  }

  if (text === "/start" || text === "/help") {
    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: helpText()
    });
    return;
  }

  if (text === "/sources") {
    const sourceSummary = await readSourceIndex();
    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: sourceSummary
    });
    return;
  }

  const stateCommand = parseStateCommand(text);
  if (stateCommand) {
    const result = await updateSubredditState({
      skillRoot: config.skillRoot,
      subreddit: stateCommand.subreddit,
      state: stateCommand.state,
      notes: stateCommand.notes
    });

    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: result
    });
    return;
  }

  if (activeChats.has(chatId)) {
    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: "A research run is already in progress for this chat. Wait for it to finish before sending another request."
    });
    return;
  }

  activeChats.add(chatId);

  try {
    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: "Research run started. I will send the report when it finishes."
    });

    const researchInput = text.startsWith("/research") ? text.replace(/^\/research\s*/i, "").trim() : text;
    const result = await runResearch({
      apiKey: config.openAiApiKey,
      model: config.openAiModel,
      skillRoot: config.skillRoot,
      reportsDir: config.reportsDir,
      messageText: researchInput || text,
      chatId
    });

    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: `${result.outputText}\n\nSaved report: ${result.reportFile}`
    });
  } catch (error) {
    await sendTelegramText({
      botToken: config.telegramBotToken,
      chatId,
      text: `Research run failed: ${error.message}`
    });
  } finally {
    activeChats.delete(chatId);
  }
}

app.get("/health", (_request, response) => {
  response.json({
    ok: true,
    skillRoot: config.skillRoot
  });
});

app.post("/telegram/webhook", async (request, response) => {
  const secret = request.header("x-telegram-bot-api-secret-token");
  if (secret !== config.telegramWebhookSecret) {
    response.status(401).json({ ok: false });
    return;
  }

  response.json({ ok: true });

  const update = request.body;
  const message = update.message || update.edited_message;

  if (!message) {
    return;
  }

  try {
    await handleIncomingMessage(message);
  } catch (error) {
    const chatId = message.chat?.id;
    if (chatId) {
      await sendTelegramText({
        botToken: config.telegramBotToken,
        chatId,
        text: `Unhandled bot error: ${error.message}`
      });
    }
  }
});

app.listen(config.port, () => {
  console.log(`Telegram bot server listening on port ${config.port}`);
});
