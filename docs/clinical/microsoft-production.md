---
title: Microsoft｜從原型到上線
---

# Microsoft｜從原型到上線

[![從部署前的任務與工具驗證，走到部署後的冒煙測試，以及營運期間的資料與工具治理。](/clinical/figures/production-checks.webp)](/clinical/figures/production-checks.webp)

原型能回答問題之後，下一步是驗證部署後還能正常呼叫工具、失敗時能追查、資料按設計保存。Microsoft 課程用**新進開發者助理**串起這條路，從任務設計走到 Microsoft Foundry 託管、部署驗證、工具治理及跨服務協調。

以下按七堂官方 GitHub 教材整理。前四堂有官方繁中翻譯可對照。產品介面與參數屬課程示範，實作時可從原始教材進入對應版本。 [官方課程與範例](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production) · [繁中教材](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/translations/zh-TW)

## 第 1 堂｜把使用情境拆成任務、工具、成果

課程先區分三類新人需求：找同事、推薦第一個任務、找學習資源和程式範例。每個情境都寫下負責的任務、可用的工具與預期結果。模型理解需求及工具描述，工具提供資料或動作，記憶讓工作脈絡跨輪延續。這裡的 context engineering 是確保正確的資訊在需要時送到正確位置。 [Agent Design](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-1-agent-design)

**臨床延伸。** 以院內工作流程查詢助理為例，按資料來源和權限拆開工具，再定義每項交付怎樣才算完成。

| 工作 | 可用資料或工具 | 可驗收的交付 |
| --- | --- | --- |
| 查檢查申請流程 | 已核可的院內作業指引 | 有文件版本及適用範圍的步驟 |
| 找承辦窗口 | 已授權的院內聯絡目錄 | 可回查的部門與聯絡資訊 |
| 查詢申請進度 | 限定權限的唯讀查詢 | 附查詢時間和來源的狀態 |

## 第 2 堂｜把各個角色先跑通

教材用 Microsoft Agent Framework 將課程案例做成可獨立執行的角色。員工搜尋使用 file search，任務推薦透過 GitHub MCP 讀取資料，學習和程式協助使用 Microsoft Learn MCP 或 Code Interpreter。最後由協調者依需求交接。每個角色先確認指示、授權、資料及錯誤行為，再接進同一個流程。 [Agent Development](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-2-agent-development)

## 第 3 堂｜用三層機制看品質

| 機制 | 回答什麼 | 何時用 |
| --- | --- | --- |
| Tracing | 這一次實際用了哪些模型、工具和參數？ | 持續記錄，遇錯回查 |
| Smoke test（部署冒煙測試） | 基本連線、回應及限制是否能運作？ | 部署後快速跑一組 |
| Evaluation（品質評估） | 回答、依據和工具行為是否達到要求？ | 固定基準比較、發版前或定期抽測 |

**實作補充。** Foundry 可連接 Application Insights 收集執行紀錄。接好後先用一筆合成請求確認能找回這次執行、工具呼叫、耗時和錯誤，再確認輸入與輸出欄位有哪些會被收集，以及誰能讀這些紀錄。 [Microsoft Learn 追蹤設定指南](https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/trace-agent-setup)

::: details 展開四種 Foundry 評分器

課程的評估腳本執行工作流程，取得已保存的 response ID，再把同一筆 response 交給四種 Foundry 評分器。**Relevance** 看是否回答請求，**groundedness** 看有無資料支持，**tool-call accuracy** 檢查工具與參數，**tool-output utilization** 檢查是否用了工具結果。如果 groundedness 掉分，先看 trace 裡是否有找到資料，再判斷是檢索本身失敗，還是模型沒有用到正確資料。 [Agent Evaluations](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-3-agent-evals)

:::

## 第 4 堂｜部署後實際送請求

案例由 ChatKit 前端、FastAPI 後端和 Foundry Hosted Agent 組成。第 2、3 堂保留多 agent 的交接範例，部署示範使用一個有工具的 agent，降低這個助理案例的部署與除錯負擔。

在 CI 先做語法與連結檢查，部署後再向 Responses endpoint 發送 smoke test。課程測試服務可達、員工搜尋、學習建議、程式協助、離題導回與跨輪延續。臨床試驗環境也可加入「憑證失效時顯示原因」與「無授權跨病人查詢被拒」的合成情境。 [Agent Deployment](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-4-agentdeployment)

## 第 5 堂｜問清楚資料落在哪裡

[![Hosted Agent 提供執行、擴展、身分與觀測。Capability Host 設定對話歷史、檔案與向量索引的儲存位置。](/clinical/figures/runtime-and-storage.webp)](/clinical/figures/runtime-and-storage.webp)

**Hosted Agent** 負責執行、擴展、身分與觀測。**Capability Host** 涉及 agent 資料的儲存設定。課程以兩種設定說明差異。

| 項目 | 課程的 basic 設定 | 課程的 standard 設定 |
| --- | --- | --- |
| 對話與 thread | 服務管理的儲存 | 指定 Azure Cosmos DB |
| 上傳檔案 | 服務管理的儲存 | 指定 Azure Storage |
| 向量索引 | 服務管理的儲存 | 指定 Azure AI Search |

課程示範在帳號層之後建立專案層設定，讓專案明確引用連線。切換設定前要確認既有對話、檔案及索引是否仍能存取。接入 hosted MCP 前也要檢查允許的服務及核准模式，特別是寫入和敏感資料操作。 [Production Hosted Agents](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-5-hosted-agents-production)

**臨床延伸。** 列出執行主機、資料工具、對話、草稿、向量索引及 trace 各自的資料落點。逐項記錄什麼角色可以存取、記了哪些欄位、保存多久。課程的 standard 設定可以用來理解自帶儲存的配置，但仍需另外確認網路、日誌及模型請求中的資料流向。

## 第 6 堂｜共用工具也要能分開授權

Toolbox 讓 agent 從共同的 MCP 相容端點取得已治理的工具。團隊可以集中管理憑證、角色權限、護欄及工具觀測，減少每個 agent 各自接相同服務。

更新時先建立新版本，在指定版本端點測試。通過後再把該版本設成預設，使用預設端點的 agent 才會接到更新。管理工具版本與使用工具本身是不同的身分和操作。院內可以共用入口，並分別限制病歷讀取、公開證據檢索與草稿寫回。 [Microsoft Toolbox](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-6-toolbox)

## 第 7 堂｜何時要跨服務委派

| 做法 | 邊界 | 適合 |
| --- | --- | --- |
| 應用程式內 handoff | 各角色由同一應用程式部署 | 同團隊維護，交接與狀態一併管理 |
| Agent-to-Agent（A2A） | 以協定呼叫可獨立部署的服務 | 由不同團隊營運，版本、擴展或生命週期各自管理 |

A2A 的 Agent Card 公告服務位置、版本、驗證方式及能力（skills）。呼叫端透過探索取得卡片，再送出任務，追蹤進度與產物。實作時要定義服務身分與授權、跨服務 trace、逾時、部分失敗及版本遷移。若工作只是一次查表，可以直接設計成工具；需要委派整項工作時，再評估獨立 agent 服務是否合理。 [Multi-Agent 與 A2A](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-7-multi-agent-a2a)
