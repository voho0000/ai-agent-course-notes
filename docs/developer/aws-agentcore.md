# AWS Jam｜Building Agentic AI with Amazon Bedrock AgentCore

**教材範圍**：AWS 2026/9/30 發布一日團隊式 sandbox，官方說明有 12 項挑戰。活動公告公開列出技術領域與服務，個別題目、課內資料及評分條件未取得。本筆記依公開課綱及 AWS 文件掌握相關部署概念。官方文件目前還列有 Harness 等額外元件，以下會區分當期 Jam 主題與後續文件延伸。 [課程公告](https://aws.amazon.com/blogs/training-and-certification/build-deploy-and-harden-ai-agents-three-new-aws-jam-experiences-now-available/) · [AgentCore 官方架構與服務表](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/what-is-bedrock-agentcore.html)

## 1. Runtime｜部署 agent 程式與執行狀態

Runtime 提供託管基礎設施，用來運行自己的框架或程式，包括執行隔離、工作階段、擴充和觀測基礎。編排、工具決策、應用程式重試與最終結果仍由應用定義。把狀態分成執行中的 session、跨次可讀的記憶，以及正式業務資料。Runtime 即使有 session 支援，也需要明確定義資料跨執行個體何時持久化。

官網另有 AgentCore Harness，把更多 agent loop 和工具執行交給 AWS。選擇時比較自訂執行層、工具連接、核准及觀測是否需要由應用程式控制。Jam 公告將 Runtime、Gateway 和 Memory 列為主題，這段 Harness 對照是閱讀目前官方文件的補充。 [Harness 與 Runtime 對照](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/harness-vs-runtime.html)

## 2. Gateway、工具與身分

Gateway 將 API、Lambda 或其他服務整理成 agent 可用的 MCP 工具，降低每個 agent 都自行維護工具連接的負擔。集中管理能統一入口、追蹤與工具版本，應用程式仍要決定工作可以請求哪些能力。工具服務再核對單次請求的資料範圍。

身分設計可沿著三個位置讀。第一是使用者能不能啟動這項工作。第二是 runtime 或 agent 帶著哪個執行身分呼叫工具。第三是 tool service 最後以什麼憑證讀或寫資料。三個位置可以各有授權與追蹤。使用者在某系統具有廣泛權限，並不直接決定每個 agent 任務都可用同樣範圍。

## 3. Memory、Knowledge Base 與資料正本

| 部件 | 用於 | 比較關注點 |
|---|---|---|
| AgentCore Memory | 多輪或跨次保留資訊 | 儲存、檢索對象、過期、來源與更正 |
| Bedrock Knowledge Base | 對指定資料做檢索增強 | 文件內容與來源、索引更新、知識範圍 |
| 業務資料服務 | 權威的查詢和寫入 | 直接資料權限、操作歷程、結果可驗證性 |

歷史對話常含過期狀態。長期記憶只在有明確用途時取回，並讓版本與時間可見。外部檢索也要有故障或無資料的狀態。像合約核准、病歷寫入等權威結果，應查業務服務取得正本狀態。

## 4. Guardrails、IAM 與事件通知

內容護欄可依特定策略攔截或轉換輸入與回應。AWS IAM 控制哪些角色能使用服務或資源。工具自己的驗證控制個別請求。如果摘要輸出不合規，歸在輸出策略。如果工具讀出越界資料，就要追請求執行身分及服務授權。兩層可同時存在並分別測試。

公開公告列出 EventBridge、SNS 等服務。事件可用於通知、繼續工作或交接。對長任務要能辨識發送者、事件 ID、對應的工作與版本，避免重複執行。應用程式可記錄開始到完成或例外的狀態，通報要附足以定位的工作 ID。這是依服務角色說明，不代表 Jam 公開了每一題流程。

## 5. 觀測與故障定位

工具逾時、IAM 拒絕、資料查無、模型失敗及輸出格式錯誤需要不同處理。可以從一次工作追到工具 span 和結果，再看使用者畫面如何呈現。Runtime 指標反映資源或執行健康。內容和路徑品質則要以測試案例、追蹤與評估判讀。把每次錯誤對應到負責的部件，才能決定改工具、部署、資料或指示。

![AWS、Azure、Google 雲端元件用共同層次對照](figures/03-cloud-mapping.png)

## 和 Microsoft Foundry 與 Google 的比較

AWS Runtime、Microsoft Hosted Agents 和 Google 的託管 agent 執行面，都可放在「在哪裡跑」一欄。Gateway、Toolbox 與 ADK/部署端的工具整合，則可放在工具入口一欄。它們的功能與輸出介面不完全對等。比較時以誰執行、身份在哪驗證、資料落點、能否觀測與如何結束工作為準，實際產品能力以官方文件與已用到的部署配置為依據。
