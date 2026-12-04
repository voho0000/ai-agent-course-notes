# 第 4 節｜工具契約（Tool contracts）

原課：[投影片第 25 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=25) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 4 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### 工具是契約（Tools are contracts）

投影片第 25 頁 · 錄影 32:47–33:51（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 25 頁原圖](./figures/slide-25.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=25)

講者說工具契約（tool contracts）在整件事裡非常重要：**每一個工具都要當成需要一份契約**。契約裡要寫清楚六樣，寫進去是為了讓工具被正確地呼叫：

| 契約要寫的 | 意思 |
|---|---|
| 有型別的輸入（typed inputs） | 每個參數是什麼型別、什麼格式，投影片寫的是嚴格的輸入（strict inputs） |
| 明確的輸出（explicit outputs） | 會回傳哪些欄位 |
| 預期的呼叫者（intended callers） | 這個工具是給誰呼叫的 |
| 權限（permissions） | 呼叫它需要什麼權限 |
| 驗證（validation） | 怎麼檢查輸入與結果 |
| 已知的錯誤行為（known error behavior） | 失敗時會怎樣、回傳什麼 |

投影片把工具分成三種，再加上一項不分種類都要做的事：

| 類型 | 投影片寫的 |
|---|---|
| 函式工具（Function tools） | 把你自己的程式或服務呼叫包起來，輸入輸出都有型別 |
| 託管工具（Hosted tools） | 適合時使用平台提供的工具：搜尋、檔案、程式執行、shell 或操作電腦（computer use） |
| MCP 工具（MCP tools） | 透過一致的工具呼叫協定（tool-calling protocol），把外部系統開放出來 |
| 驗證（Validation） | 每個工具結果在推動下一步之前都要檢查 |

講者特別強調驗證：**不管哪一種工具，每個結果都要先驗證，才讓它推動下一步或造成任何副作用（side effects）。** 他說驗證可能是你在 agent 裡做工具時最重要的東西之一，之後要最佳化 agent 時也靠它。

### Demo 2｜工具是一份契約（A tool is a contract）

錄影 33:51–36:47 · 不在投影片裡，畫面擷取自錄影

**重點**

- 工具的定義就是契約：名稱、說明（description）、參數格式（schema）、執行的程式（execute）。
- 有工具之後跑了 **2 圈**：第 1 圈模型要求用工具，第 2 圈模型看了工具結果才回答。
- 工具做完不會直接結束：結果要回到迴圈，由主導的 agent 再判斷一次。

講者先回答聊天室的問題「工具到底是什麼」：工具可以是你定義的任何東西，大致上就是 agent 用來**採取行動**或**取得資訊**的方式。

**1. 工具的契約**

![Demo 畫面：用 zod 定義 OrderSchema，再用 tool 定義 get_order_status](./figures/demo-02-1.webp)

```ts
const OrderSchema = z.object({
  orderId: z.string().regex(/^ORD-[0-9]{4}$/),
});

const getOrderStatus = tool({
  name: "get_order_status",
  description: "Return verified status and delivery information for one synthetic order ID.",
  parameters: OrderSchema,
  async execute({ orderId }) {
    const order = ORDERS.get(orderId);
    if (!order) throw new Error(`No synthetic order exists for ${orderId}.`);
    return order;
  },
});

const supportAgent = new Agent({
  name: "CentralSupport",
  instructions: "For every order status or ETA fact, call get_order_status before answering.",
  tools: [getOrderStatus],
});
```

畫面上程式只顯示到 `tools: [getOrderStatus],`，後面被捲動範圍切掉。

| 契約的部分 | 這個 demo 怎麼寫 |
|---|---|
| 名稱與說明 | `get_order_status`：回傳一個訂單編號的已驗證狀態與配送資訊。模型靠這段說明決定什麼時候用它 |
| 輸入格式（schema） | `orderId` 必須是 `ORD-` 加四位數字。講者說看不懂 regex 沒關係，重點是它確保訂單編號以工具需要的格式進來 |
| 執行（execute） | 用編號去查；查不到就丟出錯誤，這是「已知的錯誤行為」 |
| 給 agent 的指示 | 凡是訂單狀態或到貨時間，回答前一定先呼叫這個工具 |

講者補充：如果把輸入裡的 `ORD` 拿掉，這份驗證會把它退回，或轉成正確格式。這次為了省時間沒有示範。

**2. 執行結果**

![Demo 畫面：查詢 ORD-1001 的執行結果，loop count 為 2、耗時 6.6 秒](./figures/demo-02-2.webp)

輸入「Check order ORD-1001 and tell me when it should arrive.」，跑了 **2 圈**、6.6 秒。輸出：訂單 ORD-1001 延遲，預計 8 月 8 日由 ParcelPost 送達。

跟 Demo 1 比，分支那一塊多了一條 observed：

| 分支 | Demo 1 | Demo 2 |
|---|---|---|
| Final output | observed | observed |
| Tool call | available branch | **observed** |
| Handoff | available branch | available branch |

**3. 這 2 圈裡發生了什麼**

![Demo 畫面：八筆執行證據，第 1 圈處理工具，第 2 圈給出最終輸出](./figures/demo-02-3.webp)

| 筆 | 事件 | 灰字的重點 | 意思 |
|---|---|---|---|
| 01、02 | 定義 agent、開始執行 | | 跟 Demo 1 一樣 |
| | **LOOP 1 STARTS** | | runner 把輸入送給 CentralSupport |
| 03 Process a tool item | `tool_call_item` | `"streamEvent":"tool_called"` | 模型這次不是回文字，而是要求用工具 |
| 04 Execute application work | `tool.called` · `get_order_status` | `{"orderId":"ORD-1001"}` | 應用程式執行工具，這是傳進去的輸入 |
| 05 Execute application work | `tool.completed` · `get_order_status` | `{"orderId":"ORD-1001","status":"delayed","eta":"August 8","carrier":"ParcelPost"}` | 工具做完，這是它的輸出 |
| 06 Process a tool item | `tool_call_output_item` | `"streamEvent":"tool_output"` | SDK 把工具輸出放回脈絡 |
| | **LOOP 2 STARTS** | | 工具結果已在脈絡裡，runner 再呼叫一次模型 |
| 07 Inspect the assistant message | `message_output_item` | | 這次模型回的是文字 |
| | **LOOP 2 ENDS** | | 有最終答案、沒有工具呼叫或交接，停下 |
| 08 Return the run result | `run.completed` | | 把 RunResult 交回應用程式 |

對回第 16 頁：第 1 圈走的是 tool call（執行工具 → 加入工具結果 → 再呼叫模型），第 2 圈走的是 final output。04、05 兩筆的標題是「Execute application work」，對應投影片一再強調的：工具是在**應用程式**這邊執行的。

講者在這段把模型呼叫工具說成「handoff to our tool」，這是口語；依第 14 頁的定義，handoff 專指把主導權交給另一個 agent，這裡發生的是 tool call。

Demo 頁右側寫的重點（takeaway）：工具把模型的自由度收窄（narrow model freedom），而且正好收在應用程式需要的地方。

### 現場問答：workflow 與 agent 的界線（Live Q&A）

錄影 36:47–39:22，不在投影片上（依播放器的英文自動字幕整理）。Jeffrey 唸聊天室的問題，Marcus 回答。

**問題 1：用了工具的一般工作流程（workflow），和真的稱得上 agent 的東西，界線畫在哪？**

- 講者的門檻：輸入的變化多到**接近無限**（a near infinite amount of difference in inputs）的時候。
- 他的例子：做一個幫忙分析經濟或基礎建設的 agent，使用者可能問的問題太多，沒辦法在 workflow 裡一條一條先寫好。
- 這時用 agent 把輸入弄清楚（disambiguate），再進到自己定義好的流程：迴圈（agentic loop）、工具、護欄。
- 講者說這是回到他前面的建議，也就是[第 1 節第 7 頁](01-agent-and-loop.md)講的：輸入有無限多種變化（infinite variability）時才用 agent。

**問題 2：哪些要保持確定（deterministic），哪些讓 agent 自己決定？**

- 先知道風險在哪。做任何 agent 方案都要先做風險評估（risk assessment）：你最不希望它說錯什麼、做錯什麼。
- 再靠評估（evals）。講者說自己成了 evals 的頭號支持者：evals 讓你知道 agent 面對某一類輸入會怎麼回應。
- 看了結果，可能就會決定：這一段要定義成一個工具呼叫，讓它更確定，不要留給 agent 那麼大的自主空間。

兩題合起來的意思：agent 負責處理說不準的輸入，風險高的步驟收回來做成確定的工具或流程，要收哪些由風險評估和 evals 的結果決定。（這一句是 AI 的整理，不是講者說的。）

## 還沒懂、想追問的

- **Q：函式工具（Function tools）、託管工具（Hosted tools）、MCP 工具（MCP tools）具體差在哪？**

  **A**：差在「程式是誰寫的」和「在哪裡執行」。對模型來說三種長得一樣，都是一個有名稱、說明、參數的工具。（以下是 AI 依 Agents SDK 的設計補充的，講者在第 25 頁只列了這三類。）

  | | 誰寫的 | 在哪裡執行 | 例子 |
  | --- | --- | --- | --- |
  | 函式工具（Function tools） | 自己 | 自己的應用程式 | Demo 2 的 `get_order_status` |
  | 託管工具（Hosted tools） | OpenAI | OpenAI 的伺服器 | 網路搜尋（web search）、檔案搜尋（file search）、程式執行（code interpreter） |
  | MCP 工具（MCP tools） | 別人（或自己）包成 MCP server | 那台 MCP server | GitHub、Google Drive、Slack 的 MCP server |

  - 同一個客服情境的對照（AI 舉的例子）：查訂單狀態是自己的資料庫，用函式工具；查公開的退貨政策網頁，用託管的網路搜尋；在 Slack 通知倉庫人員，接 Slack 的 MCP server。
  - 差別在自己這一側：誰負責執行、出錯誰處理、資料會經過誰。
- **Q：我做的函式工具，對別人來說就是 MCP 工具嗎？還是符合 MCP 規範的函式工具就算？**

  **A**：都不是。這三類分的是「怎麼接到 agent 上」，不是函式本身的性質。
  - 函式工具：函式直接寫在自己 agent 的程式裡，只有這個 agent 能用，別人接不到。
  - MCP 工具：同一段邏輯另外放進一支 MCP server，由 server 用 MCP 規定的方式對外公布「我有哪些工具、參數是什麼」並接受呼叫。別人的 agent 接上這支 server 才用得到。
  - 所以要多做一步「包成 MCP server」，別人才看得到。包好之後，連自己的 agent 也可以改成透過 MCP 來接，這時它對自己也是 MCP 工具。
  - 同一段查訂單的程式，可以同時是自己 agent 的函式工具，也是對外 MCP server 上的一個工具。（AI 的說明，不是講者說的。）
- **Q：MCP server 具體是什麼？跟一般的 server 差在哪？為什麼要強調 server，不能只說 MCP 工具？**

  **A**：MCP server 是一支「會講 MCP 這套固定對話」的程式。（AI 的說明，不是講者說的。）
  - 它主要回答兩種要求：「列出你有哪些工具」（名稱、說明、參數格式）和「用這些參數執行某個工具」。
  - 這裡的 server 指的是角色，不是一台機器。agent 這邊是發問的 client，回答的那支程式就叫 server。它可以是遠端的網路服務，也可以只是自己電腦上被 agent 啟動的一支小程式，不一定要連網路。
  - 跟一般 server 的差別：一般的網站 API 各家規格不同，要先讀文件、為每一家各寫一段串接程式。MCP server 的問法與答法是固定的，所以 agent 接上去就能自己問出有哪些工具，不必為每一家另外寫。
  - 為什麼強調 server：工具只是一份契約，總要有一支程式負責公布它、接收呼叫、實際執行、保管帳號權限，這支程式就是 server。而且連接、授權、信任的單位都是 server：接上一支 GitHub 的 MCP server，是一次拿到它提供的一整組工具，不是一個一個工具去接。
- **Q：所以一支 MCP server 上可以有很多 MCP 工具？**

  **A**：對，一支 server 通常提供一整組相關的工具。（AI 的說明，不是講者說的。）
  - 例子：GitHub 的 MCP server 會有搜尋程式碼、讀檔案、開 issue、留言等工具，每一個各有自己的名稱、說明與參數格式。
  - 一個 agent 也可以同時接很多支 server。關係是：agent 接多支 server，每支 server 提供多個工具。
  - 要留意：接上一支 server，它的所有工具定義都會放進模型的脈絡（context）。工具太多會佔空間，模型也比較容易選錯，所以通常只開放這次任務用得到的那幾個。

## 練習

## 可以用在哪裡
