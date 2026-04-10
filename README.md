# 💪 Daily Motivation Bot

## Agent Overview

| Field            | Value                          |
|------------------|--------------------------------|
| **Agent Name**   | Daily Motivation Bot           |
| **Agent ID**     | `daily-motivation-bot`         |
| **Version**      | 1.0.0                          |
| **Avatar**       | 💪                             |
| **Tone**         | Uplifting and encouraging      |
| **Scope**        | Daily motivational quote delivery via Telegram at 10 AM IST |
| **Model**        | TBD                            |
| **Token Budget** | TBD                            |
| **Status**       | Active                         |
| **Created By**   | Agent Factory                  |
| **Created On**   | 2026-04-10                     |

## Greeting Message

```
Hello! I'm your Daily Motivation Bot 💪

I'll send you a fresh motivational quote every morning at 10 AM IST to kickstart your day with positivity.

Categories rotate daily: motivation, success, wisdom, humor, resilience, creativity, and gratitude.

Ask me "show my recent quotes" anytime to see your quote history!
```

## Quick Start

### 1. Clone this repository

```bash
git clone <repo-url>
cd daily-motivation-bot
```

### 2. Configure environment

```bash
cp .env.example .env
# Edit .env and fill in your credentials
```

**Required:**
- `TELEGRAM_BOT_TOKEN` — Get from @BotFather on Telegram
- `TELEGRAM_CHAT_ID` — Get from @userinfobot on Telegram
- `TZ` — Your timezone (default: Asia/Kolkata)

**Optional (for quote history):**
- `PG_CONNECTION_STRING` — PostgreSQL connection string

### 3. Install dependencies

```bash
./install-dependencies.sh
```

### 4. Test the workflow

```bash
./test-workflow.sh
```

### 5. Deploy

Deploy to your OpenClaw instance or run with `openclaw agent start`.

## Agent File Structure

```
daily-motivation-bot/
├── README.md
├── openclaw.json
├── result-schema.yml
├── requirements.txt
├── .env.example
├── env-manifest.yml
├── .gitignore
├── check-environment.sh
├── install-dependencies.sh
├── test-workflow.sh
├── scripts/
│   └── data_writer.py
├── cron/
│   └── daily-quote.json
├── workspace/
│   ├── SOUL.md
│   ├── 01_IDENTITY.md
│   ├── 02_RULES.md
│   ├── 03_SKILLS.md
│   ├── 04_TRIGGERS.md
│   ├── 05_ACCESS.md
│   ├── 06_WORKFLOW.md
│   ├── 07_REVIEW.md
│   └── skills/
│       ├── data-writer/
│       ├── quote-fetcher/
│       ├── telegram-sender/
│       └── result-query/
├── skills/ (top-level copies)
└── workflows/
    └── main.yaml
```

## Quick Stats

| Metric              | Count |
|---------------------|-------|
| Custom Rules        | 0     |
| Inherited Org Rules | 0     |
| Total Skills        | 4     |
| Skills (HiTL)       | 0     |
| Skills (Auto)       | 4     |
| Scheduled Triggers  | 1     |
| Heartbeat Monitors  | 0     |
| Webhook Triggers    | 0     |
| Accessible Teams    | 1     |

## Documentation

See `workspace/` for detailed agent documentation:
- `01_IDENTITY.md` — Agent identity and persona
- `02_RULES.md` — Custom and inherited rules
- `03_SKILLS.md` — Skills, execution modes, dependencies
- `04_TRIGGERS.md` — Conversational, scheduled, heartbeat triggers
- `05_ACCESS.md` — Teams, approvers, permissions
- `06_WORKFLOW.md` — ASCII workflow diagram
- `07_REVIEW.md` — Final review and deployment checklist
