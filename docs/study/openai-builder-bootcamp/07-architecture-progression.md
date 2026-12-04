# 第 7 節｜架構演進與進階編排模式

原課：[投影片第 29 頁起](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=29) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 4 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### 架構演進（Architecture progression）

投影片第 29 頁 · 錄影 50:20–51:21（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 29 頁原圖](./figures/slide-29.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=29)

講者開頭就說：**不要當那個一開始就做出一大堆 agent、想搞一整個 agent 網路的人。** Agent 網路對某些情境有用，但那不是做事的常態。

投影片把架構排成三階，由左到右：

| 階段 | 投影片寫的 |
|---|---|
| 1. 確定的工作流程（Deterministic workflow） | 路徑由程式掌握（code owns the path），模型只在已知的步驟裡幫忙 |
| 2. 單一 agent 加工具（Single agent + tools） | 一個 agent 自己選工具，處理一件範圍受限的任務（a constrained task） |
| 3. Agent 網路（Network of agents） | 一個分流的 agent（triage agent）把工作轉給各有專用工具的專家（specialists） |

什麼時候往右走：

- 投影片的副標：多數團隊應該在**評估（evals）證明目前的形狀不夠用**時，才由左往右移。
- 講者的說法：通常從確定的 workflow 開始，讓你在測試中遇到的**輸入種類之多**，把你推到單一 agent 加工具。

這和[第 1 節第 7 頁](01-agent-and-loop.md)、[第 4 節現場問答](04-tool-contracts.md)是同一個判斷標準：輸入的變化多到 workflow 寫不完，才升級。

什麼時候才用 agent 網路：需要定義一群專家的時候。講者舉自己的例子：他有一個迴圈裡同時有解決方案架構師（solution architect）、資料架構師（data architect）、前端設計（front-end design）三個 agent。但他強調那只用在那一個特定的迴圈，不是每次都這樣做。

投影片最下面一行，把兩個容易混在一起的東西分開：

- 程式化工具呼叫（PTC）改善的是**可預期、工具用得多**的階段。
- 多 agent（multi-agent）是給**可以分開的專家推理**（separable specialist reasoning）用的。

意思是：工具呼叫太多、太慢，該看的是 PTC（[第 3 節](03-long-tasks-and-tool-calling.md)），不是多加幾個 agent。（這一句是 AI 的整理，不是講者說的。）

### 進階編排模式（Advanced orchestration patterns）

投影片第 30 頁 · 錄影 51:21–52:44（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 30 頁原圖](./figures/slide-30.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=30)

講者先定調：**這些是模式（patterns），不是成熟度階梯（maturity ladder）**。不是用得越多越進階，只有在能修正一個**觀察到的失敗（observed failure）**時才加。失敗從哪裡看到？評估（evals）和測試。

| 模式 | 投影片寫的 | 講者補充 |
|---|---|---|
| 工作流程規劃（Workflow planning） | 把一件範圍大的任務拆成有先後、有相依關係的階段 | |
| 分流轉交（Triage handoff） | 把要求轉給範圍更清楚的專家 | 這頁之後會很快給例子 |
| 平行執行（Parallel execution） | 互不相依的子任務同時跑，縮短等待時間（latency） | 他通常在做調查時用 |
| 重試或備援（Retry or fallback） | 模型、工具或某一步失敗時換一種做法 | 你的方案裡應該要有 |
| 評估者與優化者（Evaluator-optimizer） | 評論輸出，重做到通過品質標準為止 | 「真的很棒」，能確保給使用者的是最好的輸出 |

平行執行的例子（講者的）：要 agent 幫他做一份報告，可以讓一個 agent 查經濟、一個查科技、一個查政府與政治，三個同時跑，最後把結果收回來。

投影片最下面一行：**每個角色的契約夠窄（narrow contract）時，模式組合起來的效果最好。** 講者沒有唸這一句。它接的是[第 4 節](04-tool-contracts.md)的工具契約：不只工具，每個 agent 的職責也要定得窄而清楚。（後半句是 AI 的整理。）

講者說這場只有 55 分鐘，沒辦法講深，接下來只快速看每個模式長什麼樣子（第 31 頁起）。

### 五個模式各長什麼樣子

投影片第 31–35 頁 · 錄影 52:44–54:11（依播放器的英文自動字幕整理）

講者每個模式只講一兩句。每頁投影片的結構一樣：一句用途、兩句怎麼運作、最後一行斜體字寫**什麼時候用或要小心什麼**。斜體那幾行講者都沒有唸，但那是判斷要不要用的關鍵，下面都列出來。

#### 1. 工作流程規劃（Workflow planning）

[![OpenAI Academy 投影片第 31 頁原圖](./figures/slide-31.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=31)

- 用途：管理複雜、多步驟的任務。
- 流程：使用者的要求 → 規劃者（planner）→ 執行者（executor）→ 輸出。
- 怎麼運作：agent 把一份範圍大的要求拆成較小、好處理的任務；追蹤相依關係（dependencies），一個階段標記完成才進下一個。
- 什麼時候用（斜體）：相依關係需要明確控制時才用規劃。如果步驟的圖是固定的，確定的 workflow 可能更簡單。
- 講者說：這「大致上」就是 Codex 的運作方式，先規劃，再照計畫執行。他覺得做 agent 時這是很好的模式。

#### 2. 分流轉交（Triage handoff）

[![OpenAI Academy 投影片第 32 頁原圖](./figures/slide-32.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=32)

- 用途：轉交（hand off）給專家 agent。
- 流程：使用者的要求 → 分流 agent（triage agent）→ 三個專家其中一個 → 輸出。
- 怎麼運作：分流 agent 選出該接手這個要求的專家；專家有自己專屬的脈絡與工具，**接過主導權**後用自己的能力回應。
- 依什麼分流（斜體）：範圍（scope）、指示（instructions）、工具、權限（permissions），以及**量測過的專家表現**（measured specialist performance）。
- 講者說：這個 agent 唯一的工作就是把進來的東西弄清楚（disambiguate），決定下一步、需要哪個專家。

這裡的轉交就是[第 2 節](02-platform-and-sdk.md)第 14 頁的 handoff：主導權換人，和呼叫工具不同。

#### 3. 平行執行（Parallel execution）

[![OpenAI Academy 投影片第 33 頁原圖](./figures/slide-33.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=33)

- 用途：工作可以分開時，縮短實際等待的時間（wall-clock latency）。
- 流程：使用者的要求 → 任務分配者（task allocator）→ 三個任務同時跑 → 彙整者（accumulator）→ 輸出。
- 怎麼運作：各自獨立的 agent 平行處理不同的證據或專業線；由**一個負責的根節點**（one accountable root）調和衝突並產出最終答案。
- 什麼時候不要用（斜體）：有先後相依，或要共用會被修改的狀態（shared mutable state）時，用單一 agent 比較好。
- 講者說：知道一件任務可以拆成能同時跑的子任務時就用。例子是第 30 頁那個分頭查經濟、科技、政治的報告。

#### 4. 重試或備援（Retry or fallback）

[![OpenAI Academy 投影片第 34 頁原圖](./figures/slide-34.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=34)

- 用途：從範圍有限、預期得到的失敗（bounded, expected failures）中恢復。
- 流程：使用者的要求 → 主要 agent（primary）。成功就輸出；失敗可以重試，或改走備援 agent（fallback）再輸出。
- 怎麼運作：暫時性的失敗（transient failures）在預算內重試；只有評估（evals）支持時才換成備援的做法。
- 要小心（斜體）：契約、核准或有後果的失敗**不要盲目重試**，要升級（escalate）或以關閉的方式失敗（fail closed），也就是停下來、不放行。
- 講者說：主要 agent 不太知道怎麼回答、答案沒達到你設的可接受門檻時，可以叫另一個 agent 來重試。

#### 5. 評估者與優化者（Evaluator-optimizer）

[![OpenAI Academy 投影片第 35 頁原圖](./figures/slide-35.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=35)

- 用途：即時評論輸出。
- 流程：使用者的要求 → 產生者（generator）→ 評估者（evaluator）。不通過就退回產生者重做，通過才輸出。
- 怎麼運作：用明確、針對這個任務的標準檢查輸出；不通過時要求一次有上限的修改（bounded revision），或升級。
- 要小心（斜體）：評估者本身必須**獨立地可靠**。只是換一個不同的模型來當評估者，不算證明。
- 講者說：一個產生答案，一個評估，說「這不行，重做」，或「這可以，交給使用者」。

#### 五個放在一起看

| 模式 | 解決的問題 | 不適合的時候 |
|---|---|---|
| 工作流程規劃 | 任務大、步驟有相依 | 步驟固定，寫成 workflow 就好 |
| 分流轉交 | 要求種類多，各需要不同專家 | 投影片沒寫 |
| 平行執行 | 等太久，而工作可以分開 | 有先後相依或共用會變動的狀態 |
| 重試或備援 | 暫時性、預期得到的失敗 | 契約、核准、有後果的失敗 |
| 評估者與優化者 | 輸出品質要過關 | 評估者本身不可靠 |

「不適合的時候」這一欄整理自各頁的斜體字。重試和評估者兩頁都出現「有上限」（within a budget、bounded revision）：重做要設次數上限，不能無限重來。（表格是 AI 的整理，不是講者說的。）

## 還沒懂、想追問的

## 練習

## 可以用在哪裡
