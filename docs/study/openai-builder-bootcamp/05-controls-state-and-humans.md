# 第 5 節｜護欄、狀態與人工控制（Controls, state, and humans）

原課：[投影片第 26 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=26) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 4 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### 護欄、狀態與人工控制（Controls, state, and humans）

投影片第 26 頁 · 錄影 39:35–41:41（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 26 頁原圖](./figures/slide-26.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=26)

講者說這一頁要傳達的是：**可靠的 agent，是你替它設好控制（controls）的 agent**，可靠性的工作從這裡開始。三樣控制：

| 控制 | 做什麼 | 講者的說法 |
|---|---|---|
| 護欄（Guardrails） | 在輸入、輸出或工具行為的周圍做檢查，攔下不安全（unsafe）、無效（invalid）、離題（off-topic）或違反政策（against policy）的內容 | 「這會幫你保住工作」：護欄做好，agent 才不會說出或做出不該做的事 |
| 外部狀態（External state） | 不要把所有東西塞進提示（prompt）。需要長期保存的脈絡（durable context）放在模型外面，只把目前這一步用得到的放進去 | 「這其實就是好的程式設計，躲不掉好的軟體工程」：該存的存起來、邏輯寫對，要用時才放進脈絡，流程會更乾淨、更可預期 |
| 人工控制（Human control） | 有風險（risky）、不可逆（irreversible）或不明確（ambiguous）的動作，設一道核准（approval）或升級（escalation）的界線 | 講者說這是三樣裡**最重要**的 |

人工控制的流程，講者講了三層：

1. 模型可以**建議**一個動作。
2. 應用程式**決定**這個動作能不能真的發生。
3. 必要時再升級給人，由人做最後決定。

這一頁的核心句：**推理（reasoning）和權限（authority）不是同一件事**。模型可以推理下一步該做什麼，被允許做什麼由你的應用程式掌握。講者補了一句：應用程式就是人介入的地方。

投影片上護欄那格寫的是「設定好的檢查被觸發時（when configured checks trigger）」才會攔下，也就是護欄只檢查你有設定的項目。

講者說接下來不多放投影片，直接回到 demo，示範怎麼做出能暫停、核准、再繼續（pause, approve, resume）的契約。

### Demo 3｜暫停、核准、再繼續（Pause, approve, resume）

錄影 41:42–44:24，不在投影片上，畫面擷取自錄影（依播放器的英文自動字幕整理）。

**重點**

- 工具加上 `needsApproval: true`，agent 要用它時會先**停下來**，交回應用程式。
- 核准之前，退款沒有發生（副作用是 0）。核准之後，從**同一個執行狀態**接著跑，不是重來。
- 這就是第 26 頁那句話的實作：模型提出要退款（推理），能不能退由應用程式決定（權限）。

#### 1. 工具的契約

![Demo 3 的程式碼與右側的觀看重點](./figures/demo-03-1.webp)

使用者的要求是：「Refund $89 for ORD-1001 because the delivery was damaged.」畫面上的程式（照打）：

```ts
const issueRefund = tool({
  name: "issue_refund",
  parameters: RefundSchema,
  needsApproval: true,
  execute: issueSyntheticRefund,
});

const agent = new Agent({
  modelSettings: {
    toolChoice: issueRefund.name,
    parallelToolCalls: false,
  },
  resetToolChoice: true,
  tools: [issueRefund],
});

let result = await run(agent, request, { context });
const interruption = result.interruptions[0];
if (result.interruptions.length !== 1 || interruption.name !== issueRefund.name) {
  throw new Error("Expected one issue_refund interruption");
}

result.state.approve(interruption);
result = await run(agent, result.state, { context });
```

| 程式 | 意思 |
|---|---|
| `needsApproval: true` | 這個工具要先核准才能執行 |
| 第一次 `run(...)` | 模型要求退款，SDK 沒有執行，帶著一筆中斷（interruption）回到應用程式 |
| `result.interruptions` | 等待核准的項目。程式先確認剛好只有一筆，而且是 `issue_refund` |
| `result.state.approve(interruption)` | 應用程式核准這一筆 |
| 第二次 `run(agent, result.state, ...)` | 把同一個狀態（RunState）交回去，從停下來的地方繼續 |

`toolChoice`、`parallelToolCalls`、`resetToolChoice` 三個設定講者沒有說明。從字面看是指定模型用這個工具、一次只呼叫一個、呼叫後恢復成自由選擇，這是 AI 的理解，要以官方文件為準。

畫面右側寫的三點：

- 情境（context）：讓 agent 提出退款，但把副作用（side effect）留在應用程式自己的決定後面。
- 要看的（watch for）：中斷（interruption）→ 零副作用（zero side effects）→ 同一個 RunState 繼續。
- 重點（takeaway）：人工審核保留了 agent 的判斷，同時讓有後果的執行留在明確的控制之下。

#### 2. 執行結果

![Demo 3 的執行結果：2 圈、5.3 秒，退款完成](./figures/demo-03-2.webp)

- 跑了 **2 圈**、5.3 秒，agent 是 `OrdersAgent`。
- 最後回答：已退款 $89、訂單 ORD-1001、原因是配送損壞，退款編號 RF-9001。
- 分支和 Demo 2 一樣：Final output 與 Tool call 是實際走的（observed），Handoff 沒走（available branch）。

圈數和 Demo 2 相同，差別在第 1 圈中間多了「停下來等核准」。

#### 3. 這 2 圈裡發生了什麼

![Demo 3 的執行紀錄第 05 到 09 筆](./figures/demo-03-3.webp)

共 10 筆紀錄。最值得看的是 05、06、07 的灰字：

| 筆 | 事件 | 灰字 | 意思 |
|---|---|---|---|
| 01–02 | 定義 agent、開始執行 | | |
| 03 | 模型要求用工具（`tool_called`） | | 第 1 圈：模型提出要退款 |
| 04 | 要求核准（`tool_approval_requested`） | | SDK 發現這個工具要核准 |
| 05 | 核准界線（`approval.requested`） | `{"sideEffectsBeforeApproval":0}` | 核准前的副作用是 0，錢還沒退 |
| 06 | 核准界線（`approval.resolved`） | `{"decision":"approve","resumedState":true}` | 決定是核准，並且接著原本的狀態繼續 |
| 07 | 執行應用程式的工作（`tool.completed`） | `{"orderId":"ORD-1001","amountUsd":89,"reference":"RF-9001"}` | 這時才真的退款，回傳退款編號 |
| 08 | 工具結果放回脈絡 | | |
| 09 | 檢查模型的訊息 | | 第 2 圈：模型看了結果，寫出回答 |
| 10 | 回傳執行結果 | | 沒有工具呼叫也沒有 handoff，結束 |

05、06 的標題都是「Apply the approval boundary」，說明寫的是：SDK 繼續之前，在這個分支上先做了應用程式這一側的工作。順序是**先核准、後執行**，07 排在 06 之後。

#### 這次是誰核准的

是程式，不是人。畫面上的程式一拿到中斷就直接 `approve`，中間沒有人看過。講者說這是簡化的版本，實際上可以在這裡放更多邏輯：回到應用程式的畫面讓人確認、再多問使用者幾個問題，依你的使用情境設計。

所以這個 demo 示範的是「可以停在哪裡、怎麼接回去」這個機制。停下來之後由誰決定、依據什麼決定，要自己做。（這一段是 AI 對照程式與講者的話整理的。）

## 還沒懂、想追問的

## 練習

## 可以用在哪裡
