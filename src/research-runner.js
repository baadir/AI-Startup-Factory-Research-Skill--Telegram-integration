import fs from "node:fs/promises";
import path from "node:path";
import OpenAI from "openai";

import { loadSkillContext } from "./skill-loader.js";

function buildInstructions({ skill, outputTemplate, playbook, subredditIndex }) {
  return [
    "You are orchestrating a local Codex skill named pain-to-mvp-researcher.",
    "Follow the skill instructions exactly when producing the answer.",
    "Use the provided subreddit memory when Reddit sources are relevant.",
    "Return a Telegram-friendly markdown report.",
    "If the user requests subreddit feedback like liked, disliked, begendim, or begenmedim, mention that the bot also supports direct state commands.",
    "",
    "Skill instructions:",
    skill.trim(),
    "",
    "Output template:",
    outputTemplate.trim(),
    "",
    "Research playbook:",
    playbook.trim(),
    "",
    "Current subreddit memory index:",
    subredditIndex.trim() || "{}"
  ].join("\n");
}

function buildUserPrompt(messageText) {
  return [
    "Run the pain-to-mvp-researcher workflow for the following Telegram request.",
    "If live browsing is needed and available to you, use it. Otherwise be explicit about assumptions.",
    "Always produce exactly two MVP programs unless the user explicitly asks otherwise.",
    "",
    "Telegram user request:",
    messageText.trim()
  ].join("\n");
}

export async function runResearch({ apiKey, model, skillRoot, reportsDir, messageText, chatId }) {
  const client = new OpenAI({ apiKey });
  const skillContext = await loadSkillContext(skillRoot);
  const instructions = buildInstructions(skillContext);
  const input = buildUserPrompt(messageText);

  const response = await client.responses.create({
    model,
    reasoning: { effort: "medium" },
    store: false,
    max_output_tokens: 6000,
    instructions,
    input
  });

  const outputText = response.output_text?.trim();
  if (!outputText) {
    throw new Error("OpenAI response did not contain output_text.");
  }

  await fs.mkdir(reportsDir, { recursive: true });
  const safeChatId = String(chatId).replace(/[^0-9-]/g, "_");
  const timestamp = new Date().toISOString().replace(/[:.]/g, "-");
  const reportFile = path.join(reportsDir, `${timestamp}-${safeChatId}.md`);
  await fs.writeFile(reportFile, outputText, "utf8");

  return {
    outputText,
    reportFile,
    responseId: response.id
  };
}
