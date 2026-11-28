# OpenAI Academy｜Codex Bootcamp 301: Advanced automation

**教材範圍**：2026/10/7 的進階場。依官方活動說明把 topics 展開，並用 Codex 官方技術文件補足行為與取捨。官方活動頁有 Slides 和回放入口，本筆記沒有把僅能透過回放確認的逐句內容當成已取得逐字稿，也未將投影片全文納入。 [活動與 Slides](https://academy.openai.com/public/clubs/builders-etkn1/events/codex-bootcamp-301-advanced-automation-zejtj1ae6t) · [官方回放](https://academy.openai.com/public/videos/codex-bootcamp-301-advanced-automation-2026-10-07)

## 一、先定義可驗證的工作

Plan mode 用於核對範圍、依賴和要查的證據。跨 repo 時，將共同契約、實際分支、預期修改與完成證據放到顯式輸入。計畫需要能指出衝突、哪個 repo 可以先驗證、哪一步會造成外部動作。執行階段以實際工具結果修正計畫，避免把生成的計畫當成已完成。

持久文件和 agent 的歷史各有用途。像 `AGENTS.md` 可放 repo 的操作慣例、驗證命令、範圍及檔案責任。ADRs 和狀態文件可保存已確認的專案決定。對話或記憶有助延續，但應核對文件和有效版本。工作同時進行時，以 commit、分支或其他可核實證據回答「現在是哪個狀態」。 [AGENTS.md 文件](https://developers.openai.com/codex/guides/agents-md)

## 二、Permissions、sandbox、writable roots 及 execution rules

| 機制 | 要回答什麼 |
|---|---|
| Sandbox | 執行端可看或可寫哪些資源、是否有網路 |
| Writable roots | 哪些具體路徑允許寫入 |
| Approval | 觸發後有何授權流程，需要誰回應 |
| Execution rules | 哪些命令在當前設定下允許、需核准或會被拒絕 |
| 業務權限 | GitHub、部署端或文件服務允許做哪些外部動作 |

團隊可用只讀範圍處理 PR 評閱。實作 worker 需要限定工作樹。當命令執行有後果，平台仍要能核對 repo 寫入、部署或發送的授權。若 CI 無法互動核准，流程宜將被擋的操作報成待處理狀態，避免把失敗判成已成功。 [Codex 授權與安全文件](https://developers.openai.com/codex/agent-approvals-security)

## 三、Subagents｜切開獨立工作與驗收

較好的切分是獨立查證、不同介面的分析，或各自有修改範圍的任務。每個子工作應交回結論、證據位置、影響範圍和待核對問題。主工作保留整體需求與整合責任。如果多個子工作要改同一檔，容易重複或覆蓋，應考慮用只讀並行或各自工作樹，再依同一基準比較。子工作的文字結論可視為審查輸入，重要發現應從 diff 或測試對照。

## 四、Codex exec 與 SDK

**Codex exec** 適合非互動腳本、CI 或一次性命令呼叫。可以固定 cwd、工作資料、權限與輸出規格，依事件或最後結果接回管線。**Codex SDK** 適合由應用程式管理多階段工作、事件及續接，並接自己的工作佇列和介面。選擇時需釐清是否只要一個結果，還是要支援進度、人工覆核與後續工作。

無論用哪個入口，應用端需要定義超時、停止、錯誤、重試及成品位置。若輸出被自動消費，用結構化格式和固定 schema。若工作只做提案或審查，輸出結果應在主管線決定是否有後續動作。 [Non-interactive 文件](https://developers.openai.com/codex/noninteractive) · [Codex SDK 文件](https://developers.openai.com/codex/sdk)

## 五、工作流如何接回 CI／PR

同一個程式碼變更可以由作者 agent 實作，交由另一角色獨立審查，再跑現有 CI。每一步以相同 commit 或明確的 base/head 做輸入。審查可回傳問題分類、證據和反例，是否合併由人及 branch protection 決定。PR 更新時，舊的驗證應清楚標為過期或重新跑。這段為官方主題的落地例示。

![從 PR 固定版本到審查與放行的流程](figures/12-ci-review-flow.png)
