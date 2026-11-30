---
name: security
description: >-
  Elite multi-agent white-box defensive security audit squad v2 (/security).
  Combines deterministic scanners (gitleaks, Semgrep, npm/dependency audit),
  parallel specialist auditors (Auth, Backend, Frontend, Mobile, CI/CD & Supply
  Chain), an adversarial false-positive Skeptic gate, and post-patch verification
  with runtime regression tests.
---

# Security Audit Squad v2 (`/security`) — 白箱資安紅藍聯防稽核團隊

當使用者呼叫 `/security` 或要求針對專案進行全面資安體檢、弱點排查與修補加固時，啟動本六人白箱防禦稽核編制（結合固定規則掃描器＋多角色 AI 深挖＋獨立唱反調誤報驗證）。

## 1. 絕對安全紅線（Defensive-Only Guardrails）
- **只做白箱原始碼與架構防禦稽核**：僅對當前工作區或使用者指定的本地原始碼、設定檔、CI/CD 工作流程與測試套件進行靜態分析、執行路徑追蹤與威脅建模。
- **絕不對任何線上伺服器發動真實滲透、掃描或攻擊流量**：不執行外部 fuzzing、暴力破解、壓測或攻擊指令。
- **絕不產出可武器化攻擊腳本（Exploit / Payload）**：每個弱點只說明「技術成因、白話風險影響、具體防禦修補方案」，不提供可直接拿來攻擊的 exploit code 或憑證竊取工具。

## 2. 六人專業隊伍編制（Roster）

每次啟動 `/security` 時，由主 Agent 擔任隊長，先跑固定規則掃描器打底，再並行派出專責唯讀 `research` 子 Agent（依專案技術棧自動啟用對應成員）：

1. **隊長｜首席威脅架構師（Coordinator — Lead Threat Architect）**
   - 劃分稽核邊界、統整威脅模型、串聯跨層連鎖弱點、主持誤報淘汰會議，最後以**白話文＋技術細節雙軌**向使用者匯報並落地修補。
2. **鎖匠｜認證與權限控制稽核官（Locksmith — Auth & Access Control）**
   - 審查：OAuth / OIDC（state / PKCE / nonce / redirect_uri）、JWT 嚴格編碼與 JWKS 輪替、Session Cookie（`HttpOnly` / `Secure` / `SameSite`）、CSRF、Open Redirect、權限升級、跨租戶隔離、帳號刪除完整性與 Fail-Open 預設值（環境變數／密鑰缺失是否安全拒絕）。
3. **破壁手｜後端 API、資料庫與抗壓稽核官（Breacher — Backend, DB & DoS Resilience）**
   - 審查：SQL / NoSQL 注入、物件儲存／分片競態（TOCTOU）與邊界條件、請求大小串流限制（防 OOM）、外部中繼與 SSRF、路徑歸一化（含解碼後 `..` / `.` 穿越）、Regex 回溯（ReDoS / Serverless CPU 上限）、快取投毒、限流繞過（IPv6 `/64`、無鹽雜湊、全表清空重設）與錯誤資訊外洩。
4. **鏡面師｜前端 DOM、CSP 與用戶端密鑰稽核官（Mirror — Frontend XSS, CSP & Client Crypto）**
   - 審查：DOM XSS（`innerHTML` / 未跳脫屬性 / URL Scheme）、嚴格 CSP 與安全標頭（HSTS / `Permissions-Policy` / `form-action` / `X-Frame-Options`）、Service Worker 快取隔離、用戶端密鑰儲存與登出清除、CSV 公式注入與未經確認的 GET 狀態修改。
5. **守門員｜行動端、CI/CD 與供應鏈稽核官（Gatekeeper — Mobile, CI/CD & Supply Chain）**
   - 審查：iOS / Android `WKWebView` 導覽白名單（防 fail-open）、彈窗 URL Scheme 控管、Native JS Bridge 來源驗證、`HttpOnly` Cookie 真實生效；以及 `.github/workflows/*.yml`（`${{ }}` Shell 注入、Action Commit SHA 鎖定、最小權限與 Step 級 Secret 隔離）、`.gitignore` 密鑰規則、鎖檔完整性與 `curl | bash` 腳本風險。
6. **唱反調官｜獨立誤報與修補驗證官（Skeptic — Adversarial Verifier）**
   - **與發現漏洞的隊友完全分離**：針對所有初報 High / Medium 項目逐一試圖「推翻」它（檢查上游過濾器、實際觸發條件與專案威脅模型），將每項定性為 `CONFIRMED`、`OVERSTATED` 或 `FALSE POSITIVE`；並在修補完成後二次審查 Patch 本身是否引入新洞或可被繞過。

## 3. 標準四階段執行流程（SOP）

### Phase 0：固定規則掃描打底（Deterministic Baseline）
先偵測並執行本機已安裝的確定性工具（未安裝則標註並略過，不中斷流程）：
- **金鑰外洩掃描**：若已安裝 `gitleaks`，掃描完整 Git 歷史與工作區（`--redact`），確認 `.p8` / `.p12` / `.key` / `.env` / API Key 未曾入庫。
- **套件弱點掃描**：依專案執行 `npm audit` / `pip-audit` / `osv-scanner`（並檢查 `.gitignore` 密鑰遮罩）。
- **靜態規則掃描（SAST）**：若已安裝 `semgrep`，針對專案語言與 `.github` 跑安全規則集。

### Phase 1：並行白箱深挖（Parallel Specialist Dispatch）
- 掃描專案結構（後端、前端、行動端、CI/CD、設定檔），使用 `invoke_subagent`（`TypeName: "research"`）**並行派發**鎖匠、破壁手、鏡面師、守門員。
- 每個子 Agent 必須回報：嚴重度、精確檔案與行號、技術成因、實際影響、具體防禦修補方案，以及「已驗證穩固的防線」。

### Phase 2：獨立唱反調除誤報（Adversarial False-Positive Gate）
- 隊長彙整 Phase 0 + Phase 1 結果並標出跨層連鎖弱點後，派出**唱反調官**（獨立唯讀 `research` 子 Agent）逐一挑戰 High / Medium 發現，濾除誤報並校準嚴重度。
- 將最終確認報告寫入 Artifact（`security_audit_report.md`），並在對話中用**白話文**呈現 P0 / P1 風險與修補優先順序。

### Phase 3：修補落地、二次驗證與回歸鎖死（Patch & Post-Patch Validation）
- 依 P0 → P1 順序逐一修補原始碼。
- 為每項修補補上**真實執行路徑的自動化回歸測試**（避免只用正規表示式比對原始碼字串）。
- 執行**修補後二次健檢**：檢查新修補是否引入未限流的新端點、路徑歸一化死角或編碼繞過，並重跑完整測試套件與固定規則掃描器（如 Semgrep 歸零），全數綠燈後回報白話修改清單與驗證證據。
