# 第 1 節｜Agent 是什麼、三類系統、agent loop

原課：[投影片第 1–10 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=3) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 1、2 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### 什麼是 agent

投影片第 6 頁 · 錄影 6:10–7:15（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 6 頁原圖](./figures/slide-06.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=6)

講者 Marcus Stallworth 開頭就講一句：在 OpenAI，agent 是一個**系統（system）**，不只是一個模型（model）。投影片上的定義是：能照指示（instructions）做事、會用工具（tools）、待在護欄（guardrails）內，並替使用者採取行動（take action）的 AI 系統。

| 組成 | 投影片寫的 | 講者怎麼說 |
|---|---|---|
| 模型（Model） | 解讀目標（goal），決定下一步（next steps） | 模型負責解讀目標 |
| 指示（Instructions） | 定義角色（role）、規則（policy）、邊界（boundaries）與怎樣算成功（success criteria） | 用指示定義它的角色和邊界 |
| 工具（Tools） | 讓 agent 取得資料（retrieve context），或在系統裡做動作（act in systems） | 用工具取得資料，或在外面的世界做動作 |
| 護欄（Guardrails） | 擋下不安全（unsafe）、不合法（invalid）或超出範圍（out-of-scope）的行為 | 四項裡他說「最重要」的一項：約束它的行為 |

講者另外補了兩點，投影片上沒有寫：

- **判斷是不是 agent 的關鍵**：這個系統能不能在邊界內，自己選擇並執行朝向目標的步驟（choose and execute steps towards a goal）。
- **為什麼邊界重要**：邊界確保 agent 做的正是我們要它做的事，我們才能放手去做別的事。

### Chatbot、workflow、agent 怎麼選

投影片第 7 頁 · 錄影 7:16–9:30

[![OpenAI Academy 投影片第 7 頁原圖](./figures/slide-07.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=7)

講者先說：講完 agent 是什麼，也要講 agent 不是什麼。三種都好用，差別在什麼情況用哪一種。

| 型態 | 投影片寫的 | 講者說什麼時候用 |
|---|---|---|
| 聊天機器人（Chatbot） | 回答、解釋、起草文字，模型主要產生文字 | 要的結果主要就是一個答案（the outcome is an answer）。Chatbot 很好，但它不是 agent |
| 工作流程（Workflow） | 跑一條可預期的順序（predictable sequence）；分流（routing）、工具、狀態（state）、停止條件（stop conditions）都由程式掌管 | 路徑已知（the path is known）：有明確的 SOP，而且流程裡所有的變化和條件你都顧得到 |
| Agent | 自己選步驟、呼叫工具、看結果，再決定繼續（continue）、停下（stop）或往上交（escalate） | 決定必須依當下的結果調整（decisions must adapt）：輸入的變化多到列不完時才考慮 |

他對 agent 的說法是：輸入有無限多種變化（infinite variability）時，agent 能先弄清楚這個輸入是什麼意思（disambiguate），再套用你給它的邏輯、工具與護欄，產出 workflow 應付不來的結果。

接著他特別強調三件事：

- **Agent 不是預設選項（default），也不是成熟度的等級（maturity level）。** 這三種不是從左到右升級，不是先做 chatbot 再「進化」成 agent。
- **只有真的需要依結果調整選擇（adaptive choice）時才用 agent。**
- **從最簡單的做法開始（start simple）。** 他直接說，有人想一次跑一百個 agent，不要當那種人；做法和範圍都要有邊界。

### 為什麼 agent 比聊天複雜

投影片第 8 頁 · 錄影 9:33–10:40

[![OpenAI Academy 投影片第 8 頁原圖](./figures/slide-08.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=8)

他強調「從簡單開始」的理由就是這一頁：agent 很複雜，不像在 ChatGPT 打字那麼單純。聊天的品質主要看回答好不好（answer quality）；agent 的品質要看一整段流程最後的結果（outcome quality）。

| 多出來的事 | 投影片寫的 |
|---|---|
| 自主與控制（Autonomy and control） | 系統會自己選動作，所以規則（policies）與權限（permissions）很重要 |
| 安全（Security and safety） | 工具呼叫會造成真實後果，不只是講錯話 |
| 可觀測（Observability） | 要能檢視這次執行（run）、模型呼叫、工具呼叫與輸出、交接（handoffs）、護欄、核准（approvals）與重試（retries） |
| 狀態管理（State management） | 工作脈絡（working context）要跨步驟、跨時間帶著走 |
| 工具可靠度（Tool reliability） | 外部 API 會失敗、回傳怪資料，或需要驗證 |
| 目標導向（Goal orientation） | agent 要會規劃（plan）、自己修正（self-correct）、停下或求助（ask for help） |

講者口頭把它們串成一句：agent 的品質取決於它怎麼處理自主、工具的副作用（tool side effects）、狀態、外部失敗（external failures）、何時停下（stopping behaviors），以及能不能觀測，每一項都算數。

他最後補了投影片沒寫的一點，算是 agent 的好處：agent 可以設定工具權限（tool permissions）與核准界線（approval boundaries），這是其他做法沒有的，在做真正關鍵的工作時很重要。

### Agent loop

投影片第 9 頁 · 錄影 10:53–13:49

[![OpenAI Academy 投影片第 9 頁原圖](./figures/slide-09.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=9)

講者要大家記住四個字：**決定（decide）→ 行動（act）→ 觀察（observe）→ 再決定（decide again）**。這個重複的循環就是 agent loop。

照圖走一遍：

1. 任務（task）進來，連同指示（instructions）與初始脈絡（initial context）一起呼叫模型（call model）。
2. 模型這次的回覆有兩種可能：給出最終輸出（final output），或要求使用工具（request a tool）。
3. 給出最終輸出，迴圈就結束。
4. 要求工具時，工具執行後把結果加回脈絡（add the result to context），runner 再呼叫一次模型，一直循環到有最終輸出為止。

**迴圈怎麼停**

| 情況 | 怎麼停 |
|---|---|
| 正常路徑（normal path） | 模型給出最終輸出，或暫停等待核准（pauses for approval） |
| 其他會停下的原因 | 上限（limits）、護欄（guardrails）、取消（cancellations）、失敗（failures） |

投影片下方的小字只寫了 limits、guardrails、errors；「取消」是講者口頭多講的。

講者請大家想像一個沒有上限、沒有護欄、不能取消、也沒考慮失敗與邊界情況（edge cases）的迴圈：它可能永遠停不下來，或根本跑不好。他要大家後面的內容都記著這一點。

**概念檢核 2**（第 10 頁）：正常路徑下，Agents SDK 的 runner 什麼時候停止迴圈？

::: details 答案
選項 C：模型回傳最終輸出、沒有工具工作要做時，或這次執行暫停等待核准時。講者補充：碰到前面說的上限與邊界也會停。
:::

## 還沒懂、想追問的

## 練習

## 可以用在哪裡
