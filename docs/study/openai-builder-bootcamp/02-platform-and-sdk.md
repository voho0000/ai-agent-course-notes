# 第 2 節｜Agent Platform 與 Agents SDK

原課：[投影片第 11–20 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=11) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 3 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### Agent Platform 的核心元件（core components）

投影片第 12 頁 · 錄影 13:51–14:57（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 12 頁原圖](./figures/slide-12.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=12)

講完 agent loop，講者把鏡頭拉遠（zoom out）看整個 Agent Platform。他先聲明自己不是業務、這不是產品導覽（product tour），這一頁是給大家當**地圖（map）**用的。第 11 頁（平台的三個訴求 Simplify、Integrate、Iterate）他沒有停下來講。

| 元件 | 投影片寫的 | 講者怎麼說 |
|---|---|---|
| 使用者介面（User Interface） | 可嵌入、可客製的 UI（embeddable and customizable UIs），加快做出常見的使用體驗 | 體驗層（experience layer） |
| API | Responses API 是為 agent 類應用設計的，內含內建工具（built-in tools） | 以回應為中心的介面（response-centric surface），帶一些內建工具 |
| 編排（Orchestration） | Agents SDK 負責跑迴圈，支援交接（handoffs）、護欄（guardrails）、sessions、核准（approvals）與追蹤（tracing）；Sandbox Agents（beta）再加上工作區執行（workspace execution） | Agents SDK 跑的是應用程式導向的迴圈（application-oriented loop），帶 handoffs、sessions、approvals、guardrails、tracing |
| 可觀測（Observability） | 走一般的伺服器端 SDK 路徑時，內建追蹤預設開啟（on by default） | 跟最佳化一起，用來檢視（inspect）你的系統 |
| 最佳化（Optimization） | 用追蹤與評估（evals）形成持續改進的飛輪（optimization flywheel） | 用來改進（improve）你的系統 |

講者補充：這堂課不會講評估（evals），OpenAI 另外有一堂專門講 evals 的課，要知道怎麼最佳化就去上那一堂。

### 客服範例（Customer example）

投影片第 13 頁 · 錄影 15:00–15:46（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 13 頁原圖](./figures/slide-13.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=13)

講者說：把前一頁的元件拼在一起，一個簡單的例子大概長這樣，這是客服流程（customer service flow）很好的代表。

| 步驟 | 投影片右側標的 |
|---|---|
| 客戶進線（Customer inbound request） | 聊天（Chat） |
| 檢查政策（Policy check） | GPT-5.6 Luna |
| 規劃（Plan） | GPT-5.6 Sol |
| 呼叫工具（Call tools） | CRM、ERP |
| 決定（Decide） | GPT-5.6 Terra |
| 呼叫工具（Call tools） | 發起退款（Initiate refund） |
| 確認退款（Confirm refund） | GPT-5.6 Luna |

講者講了兩件事：

- **不同步驟用不同模型，因為工作量不一樣。** 政策檢查的範圍可以很窄；規劃需要多一點智力與能力；有後果的動作（consequential actions）需要驗證與確認。
- **不要把這頁截圖下來照抄這個分派方式。** 這頁的用意是讓你知道：設計 agent 時，要把**推理（reasoning）、工具執行（tool execution）、授權（authorization）**用對的方式分開。

之後的 demo 都沿用這個客服情境：查訂單（[第 4 節 Demo 2](04-tool-contracts.md)）、退款要先核准（[第 5 節 Demo 3](05-controls-state-and-humans.md)）、追問到貨日（[第 6 節 Demo 4](06-conversation-strategy.md)）。「推理和授權分開」在第 5 節第 26 頁會再講一次：推理和權限不是同一件事。（這一段是 AI 的整理，不是講者說的。）

### Agents SDK 的基本元件（primitives）

投影片第 14 頁 · 錄影 15:46–17:24

[![OpenAI Academy 投影片第 14 頁原圖](./figures/slide-14.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=14)

講者說 primitives 很重要，而且要盡量維持在**一小組**：用 Agents SDK 做 agent 時就靠這幾樣。投影片的副標也是同一個意思：SDK 把概念維持得很少，重複的編排工作（orchestration machinery）交給它處理。

| 元件 | 投影片寫的 | 講者怎麼說 |
|---|---|---|
| Agent | 模型、指示、工具，加上可選的交接（optional handoffs） | 把 model、instructions、tools 與可選的 handoffs 組在一起 |
| 交接（Handoff） | 委派給另一個專門的 agent（specialist agent） | 把這個迴圈的主導權（authority for the loop）換給你定義的專門 agent |
| 護欄（Guardrail） | 驗證輸入、輸出或工具行為（validate inputs, outputs, or tool behavior） | 執行你設定好的檢查（configured checks） |
| Session | 跨多次執行保存工作脈絡（persist working context across runs） | 保存工作脈絡 |
| 追蹤（Tracing） | 把每次執行視覺化並除錯（visualize and debug each run） | 很多人沒意識到，這是做 agent 最重要的東西之一：它讓執行過程可以檢視（inspectable），沒有它就很難改進 |

投影片沒列、但講者一起講的第六樣：**Runner**，負責執行前面講的那個 agent loop。

他特別提醒：這些 primitives **不會**替你的應用程式扛掉權限（permissions）、驗證（validation）、核准（approvals）和長期保存的業務狀態（durable business state），這些仍然是應用程式自己的責任。

### 高階參考架構（High-level Reference Architecture）

投影片第 15 頁 · 錄影 17:24–18:11

[![OpenAI Academy 投影片第 15 頁原圖](./figures/slide-15.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=15)

從左到右：產品介面（Product UI）→ 你的應用程式與 API → **Agents SDK harness**。Harness 為了完成交給它的任務，會用到右邊五樣：

- Responses API
- 工具或 MCP（Tools / MCP）
- Sessions 與執行狀態（RunState）
- 追蹤紀錄（Traces）
- Sandbox Agents（beta，可選）

講者要大家帶走的關鍵界線（key boundary）：**SDK 是由應用程式來架設（hosts）的，應用程式仍然擁有請求（requests）、工具（tools）、要保存什麼的選擇（persistence choices）與核准（approvals）。**

### Agents SDK 內部怎麼跑

投影片第 16 頁 · 錄影 18:16–20:08

[![OpenAI Academy 投影片第 16 頁原圖](./figures/slide-16.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=16)

這一頁把上一頁展開。投影片副標就是上一頁的結論：你的 app 擁有請求、保存選擇、工具與核准，SDK 負責跑 agent loop。

**左邊：產品後端（Product UI / Backend）**。收到請求（receive request）→ 呼叫 runner（call runner）→ 最後收到執行結果（receive run result）。

**中間：一次 SDK 執行（Agents SDK run）**。講者說，每一次執行（a run, a turn）一定從一個「目前的 agent（current agent）」開始：

1. 目前的 agent 加上輸入（current agent + input）。
2. 呼叫模型（call model），預設走 Responses API。
3. 檢視輸出（inspect output），決定下一步是下面四種的哪一種。

| 模型輸出的類型 | 接著發生什麼 |
|---|---|
| 最終輸出（final output） | 把 RunResult 交回應用程式，結束 |
| 工具呼叫（tool call） | 執行工具 → 加入工具結果 → 再呼叫模型 |
| 交接（handoff） | 換掉目前的 agent（switch current agent）→ 再呼叫模型 |
| 把 agent 當工具（agent as tool） | 執行專門的 agent → 結果回到管理者（manager）→ 再呼叫模型 |

講者的說法：只要不是最終輸出，後面三種的結果都會交回「當下主導迴圈的那個 agent」，再判斷一次是不是最終輸出。

圖上另外三個值得記的地方（投影片有、講者沒有細講）：

- **核准（approval decision）**：工具呼叫可以暫停（pause），等人核准或拒絕（approve / reject）後，恢復同一次執行（resume the same run）。
- **Sessions 與 RunState 是可選的**：有 result.history、SDK session、conversationId、previousResponseId 幾種方式。圖上註明這是對話歷史（conversation history），不是自動的長期記憶（not automatic long-term memory）。
- **預設就有追蹤（traced by default，伺服器端）**：記錄 model calls、tool calls、handoffs、guardrails。

**右邊：能力與控制（capabilities & controls）**。講者只用一句帶過：這些搭配起來，才能做出安全、能上線（production）的 agent。

| 類別 | 內容 |
|---|---|
| 託管工具（hosted tools） | web search、file search、code interpreter |
| 函式工具（function tools） | 跑在你自己的執行環境（your runtime） |
| MCP | 託管的遠端（hosted remote），或由 SDK 管理的本機／私有（local / private） |
| 編排（orchestration） | handoffs、agents as tools |
| 安全（safety） | guardrails、人工核准（human approval） |
| Sandbox agent（beta，可選） | 隔離的檔案、指令、套件與快照（isolated files, commands, packages, snapshots） |

### Demo 1｜定義一個 agent，然後執行它

錄影 20:27–23:09 · 不在投影片裡，畫面擷取自錄影

**重點**

- 最小的 agent 只要四樣：名字（name）、指示（instructions）、模型（model）、推理強度（reasoning effort）。
- 沒有工具時只會跑**一圈**：模型回一段文字 → runner 判定是最終輸出（final output）→ 結束。
- 這次執行走的就是第 16 頁中間最短的那條路。

**1. 定義 agent**

![Demo 畫面：用 Agent 定義 CentralSupport，再用 run 執行](./figures/demo-01-1.webp)

```ts
const supportAgent = new Agent({
  name: "CentralSupport",
  instructions: [
    "You support a synthetic order-help workshop.",
    "Explain your scope clearly and keep the reply concise.",
  ].join("\n"),
  model: process.env.OPENAI_MODEL ?? "gpt-5.6-terra",
  modelSettings: {
    reasoning: { effort: "medium" },
  },
});

const result = await run(supportAgent, query);
```

講者當場把模型改成 sol 才執行，所以下面的結果顯示 `gpt-5.6-sol`。

**2. 執行結果**

![Demo 畫面：輸入問題後的執行結果，loop count 為 1、耗時 4.3 秒](./figures/demo-01-2.webp)

輸入「What kinds of support can you provide?」，跑了 **1 圈（loop count 1）**、4.3 秒。輸出是一段自我介紹：能協助哪些模擬的訂單支援情境，以及它不能碰真實帳號、訂單與付款。

**3. 這一圈走了哪條路**

![Demo 畫面：runner 在這一圈做的事，三個分支中只走了 final output](./figures/demo-01-3.webp)

模型每回覆一次，runner 檢視輸出後有三條路可走。右邊的標籤是「這次實際發生哪一條」：

| 分支（branch） | 做什麼 | 這次 |
|---|---|---|
| Final output | 把 RunResult 交回應用程式，結束 | **observed**：實際走了 |
| Tool call | 執行工具 → 加入結果 → 再呼叫模型 | available branch：有這條路，這次沒走 |
| Handoff | 換掉目前的 agent → 再呼叫模型 | available branch：有這條路，這次沒走 |

沒走的原因：這個 agent 沒有任何工具，也沒有可交接的 agent，模型只能直接回文字。下一個 demo 給了工具後，Tool call 才會變成 observed，圈數也會超過 1。

**4. 執行紀錄怎麼讀**

![Demo 畫面：四筆執行證據與每筆下方的原始事件](./figures/demo-01-4.webp)

同一次執行的紀錄，由上往下照時間排。每筆下方的灰字是程式當下記下的原始事件（raw event）：第一行是「事件名稱 · 哪個 agent」，第二行 `{…}` 是附帶的資料。

| 筆 | 對應第 16 頁 | 灰字的重點 | 意思 |
|---|---|---|---|
| 01 Define the agent | current agent + input | `"tools":0` | agent 建好了，工具 0 個 |
| 02 Start the run | call model | `"input":"What kinds of…"` | 開始執行，輸入是這句問題 |
| 03 Inspect the assistant message | inspect output | `message_output_item` | 輸出被歸類為「一則訊息」，不是工具呼叫或交接 |
| 04 Return the run result | final output | `"stop":"final_output"` | 結束，停下的原因是已有最終輸出 |

兩條色帶是 runner 的動作：藍色 LOOP 1 STARTS 是把輸入送給模型，綠色 LOOP 1 ENDS 是檢查後決定停下。整段只有第 03 筆在做判斷：輸出是訊息而不是工具呼叫，才會走到 04。

灰字裡其他欄位（`"run":"agent-definition"`、`"scope":"primary"`、`"source":"validated_editor"`）講者沒有解釋，看起來是這個 demo 頁自己記錄用的標記，不影響理解。

### 概念檢核 3｜交接與「把 agent 當工具」差在哪

投影片第 17 頁 · 錄影 23:32–24:16

| 做法 | 控制權（control） |
|---|---|
| 交接（handoff） | **轉移**給專門的 agent（transfers control to the specialist），由它接手 |
| 把 agent 當工具（agent as a tool） | 留在原本的管理者 agent（manager）；專門的 agent 做完把**結果交回**來 |

答案是選項 A。講者補一句：所以你可以組一個 agent 團隊替你做事。

### 什麼時候用 Responses API，什麼時候用 Agents SDK

投影片第 20 頁 · 錄影 24:27–25:28

[![OpenAI Academy 投影片第 20 頁原圖](./figures/slide-20.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=20)

講者先說：做 agent 不是只有 Agents SDK 一條路，不用 SDK 的話就是直接用 Responses API，兩種他都看過。

| | 用 Responses API | 用 Agents SDK |
|---|---|---|
| 投影片寫的 | 以回應為中心的 API（response-centric API），搭配應用程式自己的迴圈（app-owned loops）、託管的 PTC（hosted PTC）或託管的多 agent 協調（hosted multi-agent coordination） | 由應用程式營運的執行環境（application-operated runtime），帶 SDK 的迴圈機制、handoffs、guardrails、sessions、approvals 與 traces |
| 投影片的小字 | Direct、PTC、Multi-agent（beta）或自訂迴圈；用戶端的函式（client-owned functions）由你的 app 執行 | 最適合 app 必須自己掌握編排（own orchestration），或已經在用 SDK 的情況 |
| 講者說什麼時候用 | 你想**自己擁有迴圈（own the loop）**：剛才 SDK 自動幫你做的那些事，改由你的應用程式自己負責 | 你想要一個執行環境替你管理回合（turns）、工具執行、交接、護欄、sessions 與 traces，也可以在它上面再擴充 |

講者強調：這是設計 agent 時**一開始（upfront）就要想清楚的關鍵決定**。

**投影片補充：不用 SDK 與用 SDK 的差別**（第 18、19 頁，講者沒有停下來講）

[![OpenAI Academy 投影片第 18 頁原圖](./figures/slide-18.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=18)

[![OpenAI Academy 投影片第 19 頁原圖](./figures/slide-19.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=19)

| | 不用 Agents SDK（第 18 頁） | 用 Agents SDK（第 19 頁） |
|---|---|---|
| Agent loop | 你自己做（you build）：收請求、送模型、呼叫工具、更新脈絡、產生回應 | SDK 提供迴圈與生命週期（loop and lifecycle） |
| 工具 | 設定託管工具、自己做用戶端工具（client tools）；每多一個用戶端工具，就多一份權限與維護 | SDK 提供工具轉接（tool adapters）；你營運 SDK 的主機，並保留應用程式的控制（retain app controls） |
| 元件 | 你自己做：訊息處理、模型介面、工具管理、脈絡管理 | SDK 標準化好的：訊息處理、模型介面、工具轉接、脈絡串接（context plumbing） |
| 一句話 | 迴圈、用戶端工具的調度、狀態策略、可觀測都歸你的 app | 另外還提供 handoffs、guardrails、sessions、approvals 與 tracing |

## 還沒懂、想追問的

- **Q：用 Agents SDK，細節是不是都在廠商那邊、我們看不到？**

  **A**：不是。SDK 是跑在我們自己應用程式裡的程式庫（投影片的說法是 application-operated、you operate the SDK host），迴圈怎麼跑、呼叫了哪些工具、每一步的輸入輸出我們都看得到。真正在 OpenAI 那邊、看不到內部的是：模型怎麼推理（只拿得到結果，拿不到完整的思考過程）、託管工具（web search、file search、code interpreter）內部怎麼執行。另外要注意資料流向：送給模型的內容一定會到 OpenAI；追蹤（tracing）預設開啟；用 conversationId 或 previousResponseId 時，對話狀態存在 OpenAI 那邊。（這題是 AI 依投影片第 15、16、19 頁加上對 SDK 的一般了解回答的，不是講者說的。）
- **Q：那用 SDK 是不是只有好處？「own the loop」又是什麼意思？**

  **A**：「迴圈在哪裡跑」和「迴圈的邏輯誰決定」是兩件事。用不用 SDK，迴圈都在我們的應用程式裡跑；own the loop 指的是迴圈每一步怎麼走由我們自己寫。用 SDK 是「我們營運、它設計」，自己寫是「我們營運、我們設計」。
  - SDK 的代價：流程要照它的形狀走（呼叫模型 → 檢視輸出 → 最終輸出／工具／交接三選一），想要不一樣的控制流程得繞路；多一層要理解和除錯；多一個要跟著升級的相依；綁在它的概念上；只有特定語言的版本。
  - 適合自己寫迴圈：流程大多固定、只有一兩步要模型判斷（其實就是第 1 節的 workflow）；每一步都要明寫在自己程式裡以便稽核與核准；已有自己的流程系統；需求很簡單。
  - 適合 SDK：要的就是標準的 agent，模型自己選工具、可能交接、要能暫停等核准、要有執行紀錄。
  - 講者沒有說哪個比較好，只說這是一開始就要想清楚的決定。（以上代價與適用情況是 AI 的整理，不是講者說的；只有「每多一個自己接的工具就多一份權限與維護」出自投影片第 18 頁。）

## 練習

## 可以用在哪裡
