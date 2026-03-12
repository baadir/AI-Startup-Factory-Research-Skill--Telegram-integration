# Skill Telegram Bot

Webhook-based Telegram bot that turns incoming Telegram messages into `pain-to-mvp-researcher` runs and sends the finished report back to the same chat.

## What it does

- accepts Telegram webhook updates on `/telegram/webhook`
- maps free-text Telegram messages to a research run
- loads the local skill instructions from `C:\Users\ciftc\.codex\skills\pain-to-mvp-researcher`
- uses the OpenAI Responses API to execute the workflow
- saves each finished report under `reports/`
- supports direct subreddit memory commands through the existing PowerShell script

## Supported Telegram commands

- `/research <topic>`
- `/liked <subreddit> [notes]`
- `/disliked <subreddit> [notes]`
- `/candidate <subreddit> [notes]`
- `/sources`
- `/help`

Any non-command text is treated as a research request.

## Setup

1. Copy `.env.example` to `.env`.
2. Fill in:
   - `OPENAI_API_KEY`
   - `TELEGRAM_BOT_TOKEN`
   - `TELEGRAM_WEBHOOK_SECRET`
   - `PUBLIC_BASE_URL`
3. Install dependencies with `npm install`.
4. Start the server with `npm start`.
5. Register the webhook with `node src/register-webhook.js`.

## Notes

- `PUBLIC_BASE_URL` must be an HTTPS URL reachable by Telegram.
- The bot uses the local skill files directly, so the machine running this service must also have the skill installed at `SKILL_ROOT`.
- Research runs are serialized per chat to avoid overlapping long-running jobs.
