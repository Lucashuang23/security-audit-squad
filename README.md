# Security Audit Squad v2 (`/security`)

A strictly defensive, multi-agent **white-box security audit skill** for AI coding agents (**Antigravity**, **Claude Code**, **Codex**, and any `SKILL.md`-compatible agent).

Invoke `/security` on any local web app, serverless backend, database schema, frontend SPA, CI/CD pipeline, or iOS/Android WebView codebase to run a 4-phase audit: **deterministic scanners first** (`gitleaks`, `semgrep`, `npm audit`) → **parallel specialist auditors** → **independent Skeptic false-positive gate** → **defensive patches with runtime regression tests & post-patch validation**.

> **繁體中文簡介**：專為 AI 編程代理設計的六人白箱防禦資安稽核團隊 Skill（v2）。先用固定規則掃描器（`gitleaks`、`semgrep`、`npm audit`）打底，再並行派出專責資安角色深挖認證權限、後端抗壓、前端 DOM/CSP、行動端與 CI/CD 供應鏈，並加入獨立「唱反調官」淘汰誤報與修補後二次複查，最後輸出白話報告、落地修補並鎖上自動化回歸測試。

---

## Squad Roster (6 Specialists)

| Codename | Role | Focus Areas |
| :--- | :--- | :--- |
| **Coordinator** (隊長) | Lead Threat Architect | Scopes attack surface, correlates cross-layer chains, runs triage, and delivers plain-language + technical reports. |
| **Locksmith** (鎖匠) | Auth & Access Control Auditor | OAuth/OIDC (`state`, PKCE, `nonce`), strict JWT encoding & JWKS rotation, `HttpOnly`/`Secure`/`SameSite` cookies, CSRF, open redirects, privilege escalation, tenant isolation, fail-open env/secret defaults. |
| **Breacher** (破壁手) | Backend, DB & DoS Resilience Auditor | SQL/NoSQL injection, chunked storage TOCTOU races, streaming body caps (anti-OOM), path canonicalization (post-decode dot segments), SSRF/relays, ReDoS / serverless CPU ceilings, cache poisoning, IPv6/salted rate limiting. |
| **Mirror** (鏡面師) | Frontend XSS, CSP & Client Crypto Auditor | DOM XSS (`innerHTML`, unsafe URL schemes), strict CSP & HTTP security headers (`HSTS`, `Permissions-Policy`, `form-action`), Service Worker cache isolation, client secret hygiene on logout, CSV formula injection. |
| **Gatekeeper** (守門員) | Mobile, CI/CD & Supply Chain Auditor | iOS/Android `WKWebView` allowlists, native JS bridge origin checks, genuine `HttpOnly` cookies; GitHub Actions `${{ }}` shell injection, commit SHA pinning, step-scoped secrets, `.gitignore` secret hygiene, and unpinned `curl \| bash` scripts. |
| **Skeptic** (唱反調官) | Adversarial Verifier | Separated from discovery: aggressively tries to disprove High/Medium findings (`CONFIRMED` / `OVERSTATED` / `FALSE POSITIVE`) and audits patches afterward for bypasses or newly introduced regressions. |

---

## Defensive-Only Guardrails

This skill is **strictly white-box and defensive**:
- **Local source & config audit only**: Operates exclusively on local repositories, configuration files, CI workflows, and test suites via static analysis and threat modeling.
- **No live attacks or external scanning**: Never sends fuzzing, brute-force, stress-test, or exploitation traffic to any live server.
- **No weaponized exploits**: Documents root causes, real-world impact, and concrete defensive fixes — never exploit scripts or credential stealers.

---

## Workflow (4 Phases)

```text
Phase 0: Deterministic Baseline (optional local tools auto-detected)
  └─ gitleaks (git history + worktree) -> npm/dependency audit -> Semgrep SAST

Phase 1: Parallel Specialist Dispatch
  └─ Scan repo stack (Web / Serverless / DB / Mobile / CI) -> dispatch read-only specialist subagents

Phase 2: Adversarial False-Positive Gate (Skeptic)
  └─ Independent subagent challenges High/Medium findings -> CONFIRMED / OVERSTATED / FALSE POSITIVE

Phase 3: Defensive Remediation, Post-Patch Validation & Regression Lock-In
  └─ Patch P0 -> P1 -> add runtime regression tests -> verify no bypasses/regressions -> re-run scanners & tests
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
/security audit this repository (including CI workflows), filter false positives with the Skeptic, and patch confirmed P0/P1 findings with runtime regression tests.
```

---

## Recommended Companion Tools

Pair `/security` with local deterministic scanners for maximum signal:
- [gitleaks](https://github.com/gitleaks/gitleaks) — Git history & worktree secret scanning
- [Semgrep](https://github.com/semgrep/semgrep) — Multi-language static analysis (SAST)
- [Trail of Bits Skills](https://github.com/trailofbits/skills) — Deep specialized audit workflows (CC-BY-SA-4.0)

---

## License

MIT License — see [LICENSE](LICENSE).
