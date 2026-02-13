# KodNestCareers (Monorepo)

Modular monolith + worker monorepo. Local-first; run with Docker (Postgres, Redis, Mailpit).

## Quick local setup

1. Copy env: `cp .env.example .env`
2. Start infra: `pnpm docker:up` (or use `infra/scripts/up-local.sh`)
3. Install: `pnpm install`
4. DB: `pnpm db:generate` then `pnpm db:migrate`
5. Dev: `pnpm dev` (web + worker as needed)

## Structure

- `apps/web` - Next.js app (auth, dashboard, API v1)
- `apps/worker` - Background jobs (ingestion, relevance, readiness, resume, notifications, analytics)
- `packages/db` - Prisma client and schema
- `packages/modules` - Domain modules (auth-profile, job-tracker, readiness, resume, notifications, analytics)
- `packages/ai-gateway` - AI provider routing and fallbacks
- `packages/events` - Outbox and event types
- `packages/shared` - Types, errors, logger, utils
- `packages/config` - Env, feature flags, security

See `docs/` for PRD, architecture, runbooks, and testing.
