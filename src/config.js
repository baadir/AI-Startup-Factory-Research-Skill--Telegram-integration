import path from "node:path";
import dotenv from "dotenv";

dotenv.config();

const defaultSkillRoot = "C:\\Users\\ciftc\\.codex\\skills\\pain-to-mvp-researcher";

function requireEnv(name) {
  const value = process.env[name];
  if (!value || !value.trim()) {
    throw new Error(`Missing required environment variable: ${name}`);
  }

  return value.trim();
}

export const config = {
  port: Number(process.env.PORT || 3000),
  openAiApiKey: requireEnv("OPENAI_API_KEY"),
  openAiModel: (process.env.OPENAI_MODEL || "gpt-5").trim(),
  telegramBotToken: requireEnv("TELEGRAM_BOT_TOKEN"),
  telegramWebhookSecret: requireEnv("TELEGRAM_WEBHOOK_SECRET"),
  publicBaseUrl: (process.env.PUBLIC_BASE_URL || "").trim(),
  skillRoot: (process.env.SKILL_ROOT || defaultSkillRoot).trim(),
  reportsDir: path.resolve(process.cwd(), process.env.REPORTS_DIR || "./reports")
};
