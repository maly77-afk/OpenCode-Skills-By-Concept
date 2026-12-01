# NOTICE

This repository redistributes a curated subset of the **ECC** project.

## Upstream

- Project: ECC — "The agent harness performance optimization system"
- Repository: https://github.com/affaan-m/ECC
- Version: 2.2.3
- Commit used: `4adeee6732a12d1540f49a4d50a38ce8c97f9a53`
- License: MIT — Copyright (c) 2026 Affaan Mustafa
- Upstream license text: reproduced verbatim in `LICENSE`

## What was taken

1. **37 skill directories** from upstream `skills/`, copied without modification
   (each directory complete, including `references/`, `scripts/`, and assets):

   `api-design`, `typescript-patterns`, `react-patterns`, `frontend-patterns`,
   `backend-patterns`, `python-patterns`, `fastapi-patterns`, `error-handling`,
   `codebase-onboarding`, `mcp-server-patterns`, `postgres-patterns`,
   `database-migrations`, `docker-patterns`, `security-review`, `e2e-testing`,
   `accessibility`, `frontend-design-direction`, `make-interfaces-feel-better`,
   `article-writing`, `content-engine`, `brand-voice`, `seo`, `frontend-slides`,
   `ui-demo`, `manim-video`, `market-research`, `competitive-platform-analysis`,
   `marketing-campaign`, `brand-discovery`, `growth-log`,
   `network-config-validation`, `network-interface-health`,
   `homelab-network-setup`, `homelab-vlan-segmentation`,
   `homelab-wireguard-vpn`, `homelab-pihole-dns`, `netmiko-ssh-automation`

2. **6 subagent prompts** from upstream `.opencode/prompts/agents/`, with two
   modifications: an OpenCode Markdown frontmatter block was added
   (`description`, `mode: subagent`, `tools`), and the prompt body is otherwise
   verbatim.

   `code-reviewer`, `security-reviewer`, `architect`, `build-error-resolver`,
   `database-reviewer`, `e2e-runner`

## What was deliberately excluded

- **Plugin runtime** (`.opencode/plugins/ecc-hooks.ts`, `.opencode/index.ts`,
  tools): it intercepts `tool.execute.before/after`, auto-formats edits,
  injects shell environment variables, injects compaction context, and
  auto-approves read-only permissions.
- **Instruction injection** (`.opencode/instructions/INSTRUCTIONS.md` and the
  15 entry `instructions` array in upstream `.opencode/opencode.json`).
- **Upstream agent config** (`default_agent: "build"` and the remaining 66
  agents, including `planner` and `tdd-guide`).
- **291 skills**, including: every skill that duplicates an enforced workflow
  of the Superpowers methodology (`tdd-workflow`, `verification-loop`,
  `git-workflow`, `plan-canvas`, `plan-orchestrate`, `orch-*`, `dev-team`,
  `continuous-learning*`, `strategic-compact`, `search-first`, ...); every
  skill that requires a paid key or third-party account (`exa-search`,
  `x-api`, `fal-ai-media`, `videodb`, `nutrient-document-processing`,
  `mailtrap-email-integration`, `social-publisher`, `security-scan`,
  `lead-intelligence`, ...); ECC-internal/nasiko/ito/x402 skills; and
  domain skills outside this repo's scope (healthcare, supply chain,
  prediction markets, DeFi, HIPAA, and language stacks not in use).
- **ECC Pro** (the separate hosted GitHub App) — not part of the repository.
- Sponsor and affiliate links present in upstream documentation.

## Why

The goal is a conflict-free knowledge layer for an OpenCode installation that
already runs the Superpowers plugin: skills are copied, nothing is registered
as a plugin, and no runtime hook or global instruction from ECC is installed.

## Trademarks

ECC and any upstream marks belong to their owners. This repository is an
unofficial curated copy and is not affiliated with or endorsed by the ECC
maintainers.

## No warranty

The upstream MIT license text in `LICENSE` governs. These files are provided
"as is", without warranty of any kind.
