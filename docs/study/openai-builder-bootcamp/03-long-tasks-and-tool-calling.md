# 第 3 節｜長任務的能力與工具呼叫路徑

原課：[投影片第 21–24 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=21) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 3 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### GPT-5.6 加 Responses API 的五項能力

投影片第 21 頁 · 錄影 25:28–27:38（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 21 頁原圖](./figures/slide-21.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=21)

講者說要把**模型的行為（model behavior）**和**平台的功能（platform features）**分開來看。這一頁是讓 agent 跑得更久、更有效率的五項能力。

| 能力 | 投影片寫的 | 講者怎麼說 |
|---|---|---|
| 提示快取（Prompt caching） | 重複使用相同的提示前綴（prompt prefixes），降低延遲與重複輸入的成本 | 他剛學到時眼睛一亮：這能讓 agent 快很多，也降低 agent 做事的花費。要在設計時就考慮進去 |
| 推理脈絡（Reasoning context） | 透過支援的回應狀態（response state）把推理項目（reasoning items）帶到下一輪，改善跨回合的連續性 | 推理項目可以維持連續性，但不會暴露私有的思考過程（chain of thought）；讓 agent 持續留在任務上 |
| 壓縮（Compaction） | 縮減先前的脈絡，同時保留繼續長對話與大量工具執行所需的狀態 | 用在長時間、大型的任務：它會判斷該壓縮什麼，agent 不會失去完成任務需要的脈絡 |
| 程式化工具呼叫（Programmatic Tool Calling，PTC） | 用託管的 JavaScript 協調符合條件的工具，在有邊界、工具很多的流程中減少中間結果 | 模型在自己的環境裡寫程式、依需要執行工具，只把需要的結果交回模型 |
| 多 agent 編排（Multi-agent orchestration，beta） | 任務能乾淨地拆成獨立的工作流時，協調平行的子 agent（subagents）並彙整它們的成果 | 協調平行的子 agent，由主 agent 彙整。他自己連續用了約三個月，幫他完成很多事 |

投影片底下的小字：每項能力要對應到工作內容，再用有代表性的評估（evals）驗證品質、延遲與成本。

### 選路徑：Direct、PTC 還是 Hybrid

投影片第 22 頁 · 錄影 27:38–30:13

[![OpenAI Academy 投影片第 22 頁原圖](./figures/slide-22.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=22)

講者先退一步說：知道 agent 需要哪些工具之後（可能五個，也可能上百個），下一個決定是**agent 要怎麼用這些工具**。

| 路徑 | 投影片寫的 | 講者說什麼時候用 |
|---|---|---|
| 直接工具呼叫（Direct tool calls） | 單次查詢（lookup）、需要依結果判斷（adaptive judgment）、核准（approvals）或寫入（writes）。模型必須一步一步決定時的預設 | 模型需要看到**每一個**結果，再決定下一步。流程的步驟之間要靠模型推理時，direct 通常是對的預設 |
| 程式化工具呼叫（PTC） | 可預期的大量讀取（predictable read fan-out），而且程式可以篩選、合併、排序、驗證、去重複或彙總。程式能把很多結果縮成一個精簡輸出時用 | 要從很多地方拉資料、讀取為主、路徑可預期。不必把每個中間結果都送回模型，由程式處理完，只回一個精簡的答案 |
| 混合（Hybrid） | PTC 負責取資料與縮減（retrieval and reduction）；Direct 負責判斷、核准或一個安全的後備（safe fallback）。兩段交接很明確時用 | 最實用的做法，也是常見的模式：流程裡要大量抓資料並整理的那一段用 PTC，把變小的結果交回模型做判斷、核准或後備 |

講者要大家記住的關鍵問題：**模型到底需要看到哪些中間資料，才能準確完成這件事？**怎麼判斷？他的回答是評估（evals）。

### PTC 負責協調，工具的擁有者負責執行

投影片第 23 頁 · 錄影 30:13–31:57

[![OpenAI Academy 投影片第 23 頁原圖](./figures/slide-23.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=23)

這一頁是要釐清 PTC 最重要的一點：PTC 協調執行，但**工具仍然歸你的應用程式**。

1. 模型寫 JavaScript（model writes JS），這段程式跑在託管環境（hosted）。
2. JavaScript 決定要呼叫哪些符合條件的工具（JS requests tools）。
3. 碰到用戶端擁有的工具（client-owned tool）時，執行**暫停**（client call pauses）。這個暫停是刻意設計的。
4. 你的應用程式執行自己的工具（app runs its tools）：用自己的憑證（credentials）、權限（permissions）、驗證邏輯（validation）與防護（safeguards），也可以往上交給人。
5. 應用程式做完後，JavaScript 繼續執行（JS resumes），把結果縮減成比較小的輸出（reduces），模型只拿到回答任務需要的部分。

講者的結論：PTC 幫忙編排流程，但沒有把所有權從你的應用程式拿走；對用戶端的工具，你的 app 仍是執行的決定者（execution authority）。這讓你保有對安全、政策與業務邏輯的控制，同時得到「模型寫程式來協調」的好處。

一句話記法：**模型協調（the model coordinates），工具的擁有者在應用程式層執行（the tool owner executes）。**

### 概念檢核 4｜哪種請求最適合 PTC

投影片第 24 頁 · 錄影 32:00–32:44

[![OpenAI Academy 投影片第 24 頁原圖](./figures/slide-24.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=24)

| 選項 | 適合的路徑 | 為什麼 |
|---|---|---|
| A 查一筆客戶紀錄 | Direct | 單次查詢（one lookup），沒有東西需要縮減 |
| B 核准並執行退款 | Direct | 有核准（approval）也有寫入（write），要一步一步來 |
| **C 取回 100 筆唯讀紀錄，篩選並彙總，回傳一個精簡結果** | **PTC** | 大量讀取、規則明確、最後縮成一個結果 |
| D 每個工具結果之後都要選下一步 | Direct | 步驟之間要靠模型判斷 |

答案是 C。講者只講了 C；其餘三項為什麼不適合，是對照第 22 頁整理的。

## 還沒懂、想追問的

- **Q：PTC 的那段 JavaScript 是原本就有的工具，還是 agent 當場寫的？**

  **A**：當場寫的。工具（tools）是事先定義好給 agent 用的；JavaScript 是模型為這次任務臨時寫的「怎麼用這些工具」的小程式：呼叫哪些、呼叫幾次、結果怎麼篩選整理，用完就丟。
  - 例子（AI 舉的，不是課堂上的）：要從 50 張訂單找出延遲超過 7 天的。Direct 是模型一次查一張，50 筆完整資料都進到模型的脈絡；PTC 是模型寫一段程式，在程式裡查完 50 張並篩選，模型只收到符合的那幾筆。
  - 託管的（hosted）：這段程式在 OpenAI 那邊的環境跑。碰到我們自己的工具（client-owned tool）時會暫停，交回我們的應用程式執行。
  - 要留意：程式是模型當場寫的，篩選條件對不對沒有人事先看過，所以講者一直說要用評估（evals）驗證。
- **Q：「符合條件的工具（eligible tools）」是什麼意思？是不是要有另一個模型先審核才能用？**

  **A**：不是審核。這是設定上的範圍：哪些工具可以被那段程式呼叫，是事先決定好的，不是每次執行時由誰判斷。課堂與投影片只用了 eligible 這個詞，沒有說明條件是什麼；實際怎麼設定要查官方文件（投影片第 48 頁有入口）。
- **Q：PTC 不就能涵蓋 Direct 嗎？Hybrid 的意義是什麼？**

  **A**：兩者差在「兩次工具呼叫之間，誰決定下一步」。PTC 是程式決定，而程式是模型在看到任何資料**之前**就寫好的，中間結果模型看不到；Direct 是模型看完每一個結果再決定。所以要看了結果才能判斷的步驟、要等人核准的步驟、會寫入的動作，PTC 做不好。Hybrid 是同一件工作裡分兩段：先用 PTC 把大量資料抓回來並縮小，再把小結果交給模型，用 Direct 做判斷、核准與寫入。（這段是 AI 依第 22 頁整理的；例子：先用 PTC 從 50 張訂單篩出延遲的 3 張，模型看過這 3 張後，再用 Direct 一張一張決定要不要退款，退款前停下來等核准。）
- **Q：模型還沒看到資料，怎麼寫得出程式？**

  **A**：寫程式需要知道的是資料的**形狀**，不是資料的**內容**。模型手上有任務的要求，以及每個工具的定義：名稱、要傳什麼參數、會回傳哪些欄位。知道回傳裡有「延遲天數」這個欄位，就能寫「只留延遲超過 7 天的」，不必先看到任何一筆。就像寫 Excel 公式或資料庫查詢時，只需要知道有哪些欄位。這也是第 22 頁強調「可預期（predictable）」的原因：回傳格式不清楚、或要看了內容才知道怎麼處理的，就不適合 PTC。（AI 的說明，不是講者說的。）

## 練習

## 可以用在哪裡
