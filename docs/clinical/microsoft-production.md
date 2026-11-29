---
title: Microsoft｜從原型到上線
---

# Microsoft｜從原型到上線

院內助理在測試時能找到檢查申請流程。一上線，讀取指引的帳號卻沒有權限。要發現這種問題，**部署後要用服務實際使用的身分，送一筆測試請求**。

[![從部署前的任務與工具驗證，走到部署後的冒煙測試，以及營運期間的資料與工具治理。](/clinical/figures/production-checks.webp)](/clinical/figures/production-checks.webp)

課程用新進開發者的助理示範上線流程。以下各節借用院內工作流程助理來解釋。

## 第 1 堂｜把使用情境拆成任務、工具、成果

助理能回答哪些問題？先說清楚**它要做什麼、能從哪裡拿資料、回覆要交付什麼**。例如查申請規則可以讀院內指引，查個案的申請進度則需要另外授權。 [Agent Design](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-1-agent-design)

| 工作 | 可用資料或工具 | 可驗收的交付 |
| --- | --- | --- |
| 查檢查申請流程 | 已核可的院內作業指引 | 有文件版本及適用範圍的步驟 |
| 找承辦窗口 | 已授權的院內聯絡目錄 | 可回查的部門與聯絡資訊 |
| 查詢申請進度 | 限定權限的唯讀查詢 | 附查詢時間和來源的狀態 |

## 第 2 堂｜把各個角色先跑通

先單獨測一項工作，例如問「這項申請由哪個部門承辦？」確認它用的是聯絡目錄、回答有來源，也能清楚回報查詢失敗。各項工作各自測好，再由協調者把問題交給合適的角色。 [Agent Development](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-2-agent-development)

## 第 3 堂｜用三層機制看品質

如果它答不出院內流程，先釐清**服務有沒有通、答案有沒有用對來源、失敗發生在哪一步**。這三個問題需要不同的檢查。

| 機制 | 回答什麼 | 何時用 |
| --- | --- | --- |
| Tracing | 這一次實際用了哪些模型、工具和參數？ | 持續記錄，遇錯回查 |
| Smoke test（部署冒煙測試） | 基本連線、回應及限制是否能運作？ | 部署後快速跑一組 |
| Evaluation（品質評估） | 回答、依據和工具行為是否達到要求？ | 固定基準比較、發版前或定期抽測 |

::: details 實作補充｜Foundry 追蹤與評分

Foundry 可用 Application Insights 收集執行紀錄。用一筆測試請求確認能找到工具呼叫、耗時和錯誤，再查看收集了哪些輸入輸出、誰能存取。 [Microsoft Learn 追蹤設定指南](https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/trace-agent-setup)

課程的評估腳本執行工作流程，取得已保存的 response ID，再把同一筆 response 交給四種 Foundry 評分器。**Relevance** 看是否回答請求，**groundedness** 看有無資料支持，**tool-call accuracy** 檢查工具與參數，**tool-output utilization** 檢查是否用了工具結果。如果 groundedness 掉分，先看 trace 裡是否有找到資料，再判斷是檢索本身失敗，還是模型沒有用到正確資料。 [Agent Evaluations](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-3-agent-evals)

:::

## 第 4 堂｜部署後實際送請求

**部署成功後，實際問一次「這項檢查怎麼申請？」** 確認助理能讀到指引，且有權限時才讀得到申請進度。再測一筆無權限的請求，確認系統會拒絕查詢並提供可理解的原因。

::: details 工程補充｜課程的部署方式

部署範例由 ChatKit 前端、FastAPI 後端和一個可用工具的 Foundry Hosted Agent 組成。自動化流程先做語法與連結檢查，部署後再向 Responses endpoint 送測試請求。測試包括可達性、各種工具、離題時回應方式、多輪對話。 [Agent Deployment](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-4-agentdeployment)

:::

## 第 5 堂｜問清楚資料落在哪裡

助理回答完，對話歷史、上傳附件和搜尋索引可能留在不同地方。先問兩件事：**程式在哪裡執行？工作資料存在哪裡？**

[![Hosted Agent 提供執行、擴展、身分與觀測。Capability Host 設定對話歷史、檔案與向量索引的儲存位置。](/clinical/figures/runtime-and-storage.webp)](/clinical/figures/runtime-and-storage.webp)

**Hosted Agent** 負責執行、擴展、身分與觀測。**Capability Host** 涉及 agent 資料的儲存設定。課程以兩種設定說明差異。

| 項目 | 課程的 basic 設定 | 課程的 standard 設定 |
| --- | --- | --- |
| 對話與 thread | 服務管理的儲存 | 指定 Azure Cosmos DB |
| 上傳檔案 | 服務管理的儲存 | 指定 Azure Storage |
| 向量索引 | 服務管理的儲存 | 指定 Azure AI Search |

**臨床延伸。** 每種資料都寫下存放處、誰能查閱、保存多久。切換儲存設定前，確認舊資料是否仍能存取。也要單獨查看日誌與模型請求會收到哪些資料。 [Production Hosted Agents](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-5-hosted-agents-production)

## 第 6 堂｜共用工具也要能分開授權

多個助理都要查同一份院內指引，可以從同一個入口取用工具。課程的 **Toolbox** 就是用來集中管理這個入口的權限與版本。查指引與寫回資料可各自授權。工具改版先測新版，通過後才切換預設版本。 [Microsoft Toolbox](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-6-toolbox)

## 第 7 堂｜何時要跨服務委派

一次查表可以交給一個工具。若要請另一個團隊維運的助理接手一整項工作，才需要考慮跨服務的交接。

| 做法 | 邊界 | 適合 |
| --- | --- | --- |
| 應用程式內 handoff | 各角色由同一應用程式部署 | 同團隊維護，交接與狀態一併管理 |
| Agent-to-Agent（A2A） | 以協定呼叫可獨立部署的服務 | 由不同團隊營運，版本、擴展或生命週期各自管理 |

::: details 工程補充｜A2A 怎麼找到另一個服務

A2A 的 Agent Card 公告服務位置、版本、驗證方式及能接的任務。呼叫端拿到卡片後，再送出任務並追蹤進度。設計兩邊的授權時，也要約定逾時、部分失敗和版本變更怎麼處理。 [Multi-Agent 與 A2A](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-7-multi-agent-a2a)

:::

## 對照原課

本章依七堂官方 GitHub 教材整理，前四堂另有繁中翻譯。 [官方課程與範例](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production) · [繁中教材](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/translations/zh-TW)
