# 第 6 節｜對話策略（Conversation strategy）

原課：[投影片第 27–28 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=27) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 4 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### 選一種對話策略（Choose one conversation strategy）

投影片第 27 頁 · 錄影 44:35–47:09（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 27 頁原圖](./figures/slide-27.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=27)

對話策略（conversation strategy）指的是：agent 工作時，**對話狀態（conversation state）怎麼帶到下一輪**。講者強調兩次：**一段對話只選一種策略**。這四種是用不同方法解決同一個問題，通常不要混用。

| 策略 | 狀態存在哪 | 下一輪要傳什麼 | 好處 | 代價 |
|---|---|---|---|---|
| `result.history` | 你的應用程式 | 可以重播的完整歷史（replay-ready history） | 應用程式的掌控最大 | 自己存、自己在下一輪重播 |
| `session` | 你的應用程式管的 session 儲存 | 同一個 session | 長期記憶（durable memory），執行可以接續（resumable runs） | session 的儲存由你的應用程式負責 |
| `conversationId` | OpenAI 伺服器（Conversations API） | conversation ID 加上新的一輪 | 共用、長期保存的伺服器端狀態 | 狀態放在 Conversations API |
| `previousResponseId` | OpenAI 伺服器（接在上一個回應後面） | 上一個回應的 ID 加上新的一輪 | 最輕量的接續方式 | 只能接著上一個回應走 |

講者對各種的說法：

- `result.history`：四種裡給應用程式最多控制。
- `session`：**好的預設**。大家做 agent 時最常出現的就是這個。
- `conversationId`：多個互動要共用同一份對話狀態時有用。
- `previousResponseId`：像留下一個可以指回去的東西，下一個要求指向它，把它帶進脈絡。

怎麼選，講者的主要結論：看你希望**狀態放在哪裡**、**由誰管理**，選符合的那一種。

投影片下方的經驗法則（rule of thumb）：

- 一段對話選一種策略。把本機重播（local replay）和伺服器管理的狀態（server-managed state）混在一起，可能會讓同一段脈絡重複。
- 需要長期記憶、可接續的核准流程，或想自己控制儲存時，`session` 是最好的預設。

為什麼不要混用，講者講了兩個後果：同一段脈絡可能不小心**送兩次**，這在某種程度上是脈絡污染（context poisoning），而且浪費 token。

跟 [第 5 節的 Demo 3](05-controls-state-and-humans.md) 的關係：Demo 3 第二次 `run` 傳進去的是 `result.state`，要能這樣「停下來再接回去」，狀態就得存在某個地方。投影片說 `session` 適合可接續的核准流程，指的就是這種情況。（這一句是 AI 的整理，不是講者說的。）

### 概念檢核 5｜哪種對話策略是最好的預設

投影片第 28 頁 · 錄影裡講者跳過這一頁，直接進 Demo 4

[![OpenAI Academy 投影片第 28 頁原圖](./figures/slide-28.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=28)

題目：要長期記憶（durable memory）、可接續的核准流程（resumable approval flows），並且由應用程式控制儲存（app-controlled storage），哪一種對話策略是最好的預設？

| 選項 | 是不是答案 | 為什麼 |
|---|---|---|
| A `result.history`（Python 是 `result.to_input_list()`） | 不是 | 應用程式的掌控最大，但存取都要自己做，不是預設的選擇 |
| **B `session`** | **是** | 第 27 頁的經驗法則原文就是這三個條件：長期記憶、可接續的核准流程、自己控制儲存 |
| C `conversationId` | 不是 | 狀態放在 OpenAI 的 Conversations API，不符合「由應用程式控制儲存」 |
| D `previousResponseId` | 不是 | 最輕量，只是接著上一個回應走，狀態同樣不在自己這邊 |

答案是 B。投影片沒有附答案，講者也沒有講這一題；答案與各選項的理由是 AI 對照第 27 頁整理的。

題目順帶透露了兩個名稱在 TypeScript 與 Python 的寫法不同：`result.history` 對應 `result.to_input_list()`，`previousResponseId` 對應 `previous_response_id`。

### Demo 4｜同一個 session 接續對話（One session carries the conversation）

錄影 47:09–50:17，不在投影片上，畫面擷取自錄影（依播放器的英文自動字幕整理）。

#### 這個 demo 要示範什麼

講者開場說：這段要示範 **agent 怎麼在分開的幾輪對話之間保持脈絡**（maintains context across separate conversation turns）。也就是把第 27 頁的對話策略變成看得到的東西。

- 做法：第一輪問訂單，第二輪只問「什麼時候到？」，不重複訂單編號。
- 為什麼需要：每一次 `run` 本來各自獨立。沒有任何對話策略時，第二輪只有「When should it arrive?」這一句，模型不知道 it 指的是什麼。（AI 的說明，不是講者說的。）

整個流程分三步，各回答一個問題：

| 步驟 | 回答的問題 | 看到什麼 |
|---|---|---|
| 1. 程式怎麼寫 | 怎麼設定 | 建立一個 session，兩次 `run` 都傳同一個 |
| 2. 執行結果 | 有沒有用 | 第二輪答得出到貨日 |
| 3、4. 執行紀錄 | 它在哪一步起作用 | 第二輪開始前，session 把上一輪交進去（第 10 筆） |

**重點**

- 兩輪用**同一個 session**，第二輪不必重複訂單編號，agent 仍然知道在問哪一張。
- 畫面顯示 3 圈，其實是**兩次執行**：第一輪 2 圈（查工具、回答），第二輪 1 圈（直接回答）。
- 第二輪沒有再呼叫工具，答案來自 session 帶進來的上一輪內容。

#### 1. 程式怎麼寫

![Demo 4 的程式碼與右側的觀看重點](./figures/demo-04-1.webp)

```ts
const session = new MemorySession();

await run(agent, "Check order ORD-1001", {
  session,
  context,
});

const followUp = await run(
  agent,
  "When should it arrive?",
  { session, context },
);
```

- 先建立一個 session（`MemorySession`）。
- 兩次 `run` 都交給它**同一個** `session`，其他什麼都不用做。這就是第 27 頁說的「下一輪傳同一個 session」。
- 講者說追問是為了示範先寫在程式裡的，實際上可以設計成使用者介面的一部分。

畫面右側寫的三點：

- 情境（context）：追問時不重複訂單編號，讓一個 SDK session 帶著對話。
- 要看的（watch for）：第一輪 → 同一個 session → 靠上下文回答的追問。
- 重點（takeaway）：狀態是一個刻意的產品選擇（a deliberate product choice），決定它放在哪裡，然後一致地用同一種策略。

#### 2. 執行結果

![Demo 4 的執行結果：3 圈、7.5 秒，兩輪各有一個回答](./figures/demo-04-2.webp)

- 3 圈、7.5 秒，agent 是 `CentralSupport`。
- 第 1 輪（Turn 1）：訂單 ORD-1001 延遲，新的預計送達日是 8 月 8 日，由 ParcelPost 配送。
- 第 2 輪（Turn 2 · same session）：應該會在 8 月 8 日前送達。

#### 3. 第一輪：session 被建立

![Demo 4 的執行紀錄第 01 到 05 筆](./figures/demo-04-3.webp)

跟前幾個 demo 比，紀錄多了第 02 筆「準備對話脈絡（Prepare conversation context）」，灰字是 `{"strategy":"sdk_session"}`。講者指著這一行說：因為設定了 session 策略，trace 裡多了這一筆。

第一輪接下來和 Demo 2 一樣：第 1 圈模型要求用工具，`get_order_status` 執行，結果放回脈絡；第 2 圈模型寫出回答，這次執行結束（第 09 筆）。

#### 4. 第二輪：session 把上一輪帶進來

![Demo 4 的執行紀錄第 09 到 12 筆](./figures/demo-04-4.webp)

| 筆 | 事件 | 灰字 | 意思 |
|---|---|---|---|
| 09 | 回傳執行結果（`run.completed`） | `{"run":"session-turn-1","stop":"final_output"}` | 第一輪結束 |
| 10 | 準備對話脈絡（`session.turn`） | `{"input":"Check order ORD-1001.","lastAgent":"CentralSupport"}` | session 提供上一輪的對話狀態 |
| 11 | 開始執行（`run.started`） | `{"input":"When should it arrive?","turn":2}` | 第二輪的輸入只有這一句 |
| 12 | 檢查模型的訊息 | | 第 3 圈：模型直接寫出回答 |
| 13 | 回傳執行結果 | `{"run":"session-turn-2","stop":"final_output"}` | 第二輪結束 |

第 3 圈開頭的說明寫著：新的一輪重用已存的 session 脈絡，再呼叫 `CentralSupport`。

兩件值得注意的事（AI 對照畫面整理的，不是講者說的）：

- 第 3 圈裡只有「模型寫出訊息」，沒有工具呼叫。到貨日在第一輪已經查到並存在 session 裡，所以第二輪不必再查。
- 講者口頭說「agent 判斷需要再跑一圈」，照程式看，第 3 圈是因為程式第二次呼叫了 `run`，不是 agent 自己決定多跑的。

講者的收尾：agent 就是這樣變得更複雜、做出更好的結果。

#### 四個 demo 放在一起看

每個 demo 都在同一個客服 agent 上多加一樣東西。（AI 的整理，不是講者說的。）

| Demo | 多加的東西 | 在哪一節 |
|---|---|---|
| 1 | 迴圈本身，沒有工具 | [第 2 節](02-platform-and-sdk.md) |
| 2 | 工具（`get_order_status`） | [第 4 節](04-tool-contracts.md) |
| 3 | 核准（`needsApproval`） | [第 5 節](05-controls-state-and-humans.md) |
| 4 | 跨輪的記憶（`session`） | 這一節 |

## 還沒懂、想追問的

- **Q：本機重播（local replay）是什麼意思？為什麼和伺服器管理的狀態（server-managed state）混在一起會重複？**

  **A**：模型本身不記得上一輪，每一輪都要有人把之前的對話再交給它。交的方法有兩種，混用就會交兩次。（AI 的說明，不是講者說的。）
  - 本機重播（local replay）：之前的對話存在自己的應用程式這邊，每一輪由應用程式把整段歷史再送一次。`result.history` 是自己動手做，`session` 是 SDK 從你管的儲存裡拿出來替你做。
  - 伺服器管理的狀態（server-managed state）：之前的對話存在 OpenAI 那邊，每一輪只送一個 ID 加上新的一句，伺服器自己把之前的對話接上去。`conversationId`、`previousResponseId` 是這一類。
  - 混用時：送了 ID，伺服器把它存的歷史接上去；同時應用程式又把自己存的整段歷史送一次。模型這一輪看到的是「歷史 + 歷史 + 新的一句」。
  - 例子（AI 舉的）：第 1 輪問訂單狀態，agent 查了工具並回答。第 2 輪問能不能退款時兩種方法都用，模型會看到兩次「問訂單狀態、查工具、回答」。
  - 後果：token 多付一倍，而且每一輪都會再疊上去；模型可能以為同一件事發生了兩次，例如工具已經呼叫過兩次。這就是講者說的脈絡污染（context poisoning）。
- **Q：`session` 和 `result.history` 差在哪？`session` 是萃取過的長期記憶（durable memory），不是完整的歷史嗎？**

  **A**：不是萃取過的。兩者存的都是完整的對話歷史，差別是**誰負責存和取**。（AI 的說明，不是講者說的。）
  - `result.history`：每次執行完，自己把歷史拿出來存好；下一輪自己拿出來、加上新的一句、再傳進去。每一步都是自己寫的程式，所以掌控最大，也最費工。
  - `session`：給 SDK 一個 session，它在每次執行前自動把之前的歷史讀出來，執行後自動把新的內容存回去。自己只要每次交給它同一個 session。
  - 投影片上的 durable 指的是「留得住」：存在資料庫或檔案裡，程式重開、隔天再來都還在。它說的是保存多久，不是內容有沒有被濃縮。
  - 歷史太長時要不要裁掉舊的、或濃縮成摘要，是另外的設定。這一頁沒有講，實際有哪些做法要查官方文件。
- **Q（追問）：那功能上只差在誰來做這件事？為什麼 `session` 會是好的預設？**

  **A**：功能上主要就差在誰來做。它成為預設，是因為在四種裡同時佔到兩邊的好處。
  - 講者的理由：想要留得住的記憶、可以接續的執行，同時儲存仍在自己應用程式的控制下，`session` 是好的預設，也是大家最常用的。
  - 對比 `result.history`（以下是 AI 的整理）：存取的動作交給 SDK，少寫程式也少出錯。自己做容易漏存一輪、順序放錯，或工具呼叫和它的結果沒有成對存好。
  - 對比 `conversationId`、`previousResponseId`：資料存在自己選的地方，不是放在 OpenAI 那邊。
  - 什麼時候不選它：兩輪之間要自己動歷史的內容（刪掉某幾筆、改寫、遮掉敏感資料）用 `result.history`；多個互動要共用同一份狀態，或想讓伺服器管，用 `conversationId`；只是簡單接著上一句，用 `previousResponseId`。

## 練習

## 可以用在哪裡
