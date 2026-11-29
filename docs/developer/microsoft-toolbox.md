---
title: Toolbox 權限與版本
---

# 第 6 堂｜共用工具也要能分開授權

三個助理都要讀院內指引。若每個助理各接一條連線，換憑證要改三次，加一個工具也要逐一確認。**Foundry Toolbox 是一個集中定義工具、連線和版本的資源。** 助理接同一個 MCP 入口，就能查看該 Toolbox 版本提供哪些工具。原課把第 4 堂寫死的 Microsoft Learn MCP 連線改接到 Toolbox。

## 先做一個版本，再接到助理

1. **建版本。** 在 Foundry 建 `agent-tools`，放入已核可的查詢工具。設定用途說明，讓模型知道什麼時候用。下游服務的憑證放在 Foundry connection，工具設定引用這個連線。
2. **先看工具清單。** 用 MCP 用戶端連到指定版本，查 `tools/list`。核對工具名稱、說明和參數，再實際跑一筆測試。
3. **接助理。** 原課的 `toolbox_agent.py` 從 `TOOLBOX_ENDPOINT` 讀入連線。設成 consumer 入口後，助理跟隨 Toolbox 的預設版本。

## 兩種網址決定誰先看到新版

[![正式助理使用 consumer 端點跟隨預設版本。測試助理使用 developer 端點固定測 v2。通過後才把預設從 v1 切到 v2。](/clinical/figures/toolbox-versions.webp)](/clinical/figures/toolbox-versions.webp)

| 使用者 | 路徑，接在 Foundry 專案 URL 後 | 會接到哪個版本 |
| --- | --- | --- |
| 正式助理 | `/toolboxes/{name}/mcp?api-version=v1` | 跟隨 `default_version` |
| 測試或開發者 | `/toolboxes/{name}/versions/{version}/mcp?api-version=v1` | 固定接指定版本 |

**試想指引工具在 v2 新增必填的「院區」。** 先用 v2 端點測新版。檢查舊助理會不會提供院區、跨院區時是否查對、輸出格式是否相容。通過才切換 `default_version`。使用 consumer 入口的助理下次就會拿到 v2，原本的入口及程式可沿用。若發現相容性問題，課程的版本機制讓你把預設切回仍可使用的 v1。下游系統若也改過介面，需另外確認舊版工具仍能運作。 [Toolbox 版本管理](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/toolbox) · [Hosted Agent 使用 Toolbox](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/use-toolbox-hosted-agent)

## 有權連到 Toolbox，下一關是用工具的權限

| 問題 | 要檢查的地方 |
| --- | --- |
| 誰能管理版本、誰能呼叫入口？ | Foundry 專案角色。分清楚版本維護者、實際執行的 agent 身分與用戶。 |
| 工具用誰的身分去存取下游服務？ | Toolbox 連線可使用服務身分、共用憑證或代入使用者身分。若資料按人分權，要確認下游看到的身分符合設計。 |
| 這一次呼叫需不需要人核准？ | 依工具設定核准條件。例如查共用指引和寫回草稿可以走不同流程。由下游服務檢查真正的寫入權限。 |

工具層也可以有輸入輸出政策。驗收時測一筆**允許讀指引但無權寫回**的情境，再查下游有沒有真的收到寫入請求。這能驗證「看得到工具」「有權呼叫」與「已完成寫入」是不同事件。 [原課第 6 堂](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-6-toolbox) · [Toolbox 身分驗證](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/tool-authentication)

::: details 跟做｜切換 v1 與 v2

依原課先在 Foundry 建好工具版本並設定 `TOOLBOX_ENDPOINT`，再執行 `python lesson-6-toolbox/toolbox_agent.py`。程式以 `get_mcp_tool(..., url=toolbox_endpoint)` 接入 Toolbox。

建 v2 後，先用指定版本的入口驗收，並確認 consumer 仍跟隨 v1。核准切換 v2 後，在同一個助理上重跑兩題，檢查版本確實改變、舊題仍有結果。目前 Microsoft Learn 另提供 `FoundryToolbox` 的託管助理範例，會把每筆請求的執行識別傳給 Toolbox。 [原課助理範例](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/blob/8c4367c3df7138fa869c386fda70f9de89f23c75/lesson-6-toolbox/toolbox_agent.py) · [Microsoft Learn 託管範例](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/use-toolbox-hosted-agent)

:::

## 工具換版時，和前幾堂一起驗收

例如檢驗查詢工具換了資料格式，agent 仍能執行，產出的摘要卻漏了單位。先用第 3 堂的方式加入帶單位的固定評估案例，再透過測試入口驗收新的工具版本。正式入口切換後，從執行紀錄查實際呼叫的版本與欄位，才知道要回復哪個變更。
