# Security Audit Squad (`/security`)

A strictly defensive, multi-agent **white-box security audit skill** for AI coding agents (**Antigravity**, **Claude Code**, **Codex**, and any `SKILL.md`-compatible agent).

Invoke `/security` on any local web app, serverless backend, database schema, frontend SPA, or iOS/Android WebView codebase to launch a coordinated 5-specialist audit squad that surfaces cross-layer vulnerabilities, explains risks in plain language, ships defensive patches, and locks fixes with automated regression tests.

> **繁體中文簡介**：專為 AI 編程代理設計的五人白箱防禦資安稽核團隊 Skill。只要在專案中輸入 `/security`，即可並行派出 5 位專業資安角色針對認證權限、後端抗壓、前端 DOM/CSP 與行動端 WebView 進行靜態程式碼審查，輸出「技術＋白話雙軌報告」、落地修補並補齊自動化回歸測試。

---

## Squad Roster (5 Specialists)

| Codename | Role | Focus Areas |
| :--- | :--- | :--- |
| **Coordinator** (隊長) | Lead Threat Architect | Scopes attack surface, correlates cross-layer chains (e.g. OAuth CSRF + auto-merge), deduplicates findings by severity (`Critical / High / Medium / Low / Info`), and delivers plain-language + technical reports. |
| **Locksmith** (鎖匠) | Auth & Access Control Auditor | OAuth/OIDC (`state`, PKCE, `nonce`, `redirect_uri`), JWT/JWKS validation & key rotation, `HttpOnly`/`Secure`/`SameSite` cookies, CSRF, open redirects, privilege escalation, tenant isolation, account deletion completeness. |
| **Breacher** (破壁手) | Backend API, DB & DoS Resilience Auditor | SQL/NoSQL injection, chunked storage TOCTOU races, streaming body caps (anti-OOM), SSRF & outbound relays, ReDoS / serverless CPU ceilings, cache poisoning, IPv6/salted rate limiting, error leakage. |
| **Mirror** (鏡面師) | Frontend XSS, CSP & Client Crypto Auditor | DOM XSS (`innerHTML`, unsafe URL schemes), strict CSP & HTTP security headers (`HSTS`, `X-Frame-Options`, `form-action`), Service Worker cache isolation, client secret hygiene on logout, CSV formula injection, GET state mutations. |
| **Gatekeeper** (守門員) | Mobile WebView & Regression Verifier | iOS/Android `WKWebView` allowlists (anti-fail-open), `target="_blank"` / popup URL scheme guards, native JS bridge origin checks, genuine `HttpOnly` cookie enforcement, temp-file cleanup, and automated security regression tests. |

---

## Defensive-Only Guardrails

This skill is **strictly white-box and defensive**:
- **Local source & config audit only**: Operates exclusively on local repositories, configuration files, and test suites via static analysis and threat modeling.
- **No live attacks or external scanning**: Never sends fuzzing, brute-force, stress-test, or exploitation traffic to any live server.
- **No weaponized exploits**: Documents root causes, real-world impact, and concrete defensive fixes — never exploit scripts or credential stealers.

---

## Workflow (3 Phases)

```text
Phase 1: Recon & Parallel Dispatch
  └─ Scan repo stack (Web / Serverless / DB / Mobile) -> dispatch read-only specialist subagents in parallel

Phase 2: Cross-Layer Triage & Dual-Track Report
  └─ Deduplicate findings, highlight multi-layer chains, write full audit report + plain-language P0/P1 summary

Phase 3: Defensive Remediation & Regression Lock-In
  └─ Patch P0 -> P1 in order, add automated regression tests per fix, run full test suite & boundary checks
```

---

## Installation

### Option 1: One-Line Installer

```bash
git clone https://github.com/Lucashuang23/security-audit-squad.git
cd security-audit-squad
./install.sh            # Installs for Antigravity (~/.gemini/config/skills/security/)
# or:
./install.sh --claude   # Installs for Claude Code (~/.claude/skills/security/)
./install.sh --all      # Installs for both Antigravity and Claude Code
```

### Option 2: Agent Skills CLI

```bash
npx skills add Lucashuang23/security-audit-squad
```

### Option 3: Manual Copy

Copy [`skills/security/SKILL.md`](skills/security/SKILL.md) to your agent's skills directory:
- **Antigravity**: `~/.gemini/config/skills/security/SKILL.md`
- **Claude Code**: `~/.claude/skills/security/SKILL.md`
- **Project-scoped**: `<your-repo>/.agents/skills/security/SKILL.md`

---

## Usage

Inside your project workspace, simply prompt your agent:

```text
/security
```

Or be specific:

```text
/security audit this entire repository, report P0/P1 findings in plain language, and patch them with regression tests.
```

---

## License

MIT License — see [LICENSE](LICENSE).
