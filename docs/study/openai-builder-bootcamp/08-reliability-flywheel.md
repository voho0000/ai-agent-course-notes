# 第 8 節｜可靠性飛輪與收尾

原課：[投影片第 36 頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=36) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31) · 整理版：[開發者版 02 第 4 節](../../developer/openai-builder-bootcamp.md)

## 這節講了什麼

### 可靠性飛輪（Reliability flywheel）

投影片第 36 頁 · 錄影 54:11–54:45（依播放器的英文自動字幕整理）

[![OpenAI Academy 投影片第 36 頁原圖](./figures/slide-36.webp)](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=36)

講者這時只剩幾分鐘，這頁講得很快。他的一句話：**可靠性是你必須事先規劃的東西**（reliability is something that you must plan for）。

投影片的副標：agent 是靠**量測**（instrumentation）和**評估**（evaluation）變好的，不是靠感覺（not vibes）。

五個步驟，做完一輪再回到第一步，所以叫飛輪（flywheel）：

| 步驟 | 做什麼 | 講者怎麼說 |
|---|---|---|
| 1. 記錄（Trace） | 把每次執行的過程記下來 | 用 Agents SDK 裡的 trace |
| 2. 檢查（Inspect） | 打開紀錄看實際發生了什麼 | 檢查那些 trace。可以用 Codex 幫忙診斷，不是一定要，但會比較容易 |
| 3. 評估（Evaluate） | 用固定的標準判斷結果好不好 | 這一步他口頭跳過了，投影片上有 |
| 4. 收緊（Tighten） | 依發現的問題修改 agent | 把你的 agent 方案收緊 |
| 5. 重測（Retest） | 再跑一次，確認真的變好 | 然後重測 |

講者的總結：這就是你**有系統地**（programmatically）讓 agent 更可靠的方法。

「做什麼」那一欄是 AI 依步驟名稱補的說明，投影片只有五個詞。

跟前面的關係（AI 的整理，不是講者說的）：

- 四個 demo 畫面下方那一長串執行紀錄，就是第 1、2 步在看的東西。[第 6 節的 Demo 4](06-conversation-strategy.md) 裡講者指著 `{"strategy":"sdk_session"}` 那一行，就是在檢查 trace。
- [第 7 節](07-architecture-progression.md)說「評估證明不夠用才升級架構」「修正觀察到的失敗才加模式」，那些證據就是從這個飛輪來的。
- [第 2 節](02-platform-and-sdk.md)講者提過這場不講 evals，另外有一堂專門講，所以第 3 步在這裡只有一個詞。

講者說接下來只快速放幾頁最佳做法（best practices），但他只說「這些投影片會後會分享」，沒有講內容（54:45–55:08）。講課到這裡結束。

### 最後一題問答：demo 是怎麼做出來的（Live Q&A）

錄影 55:08–56:39，不在投影片上（依播放器的英文自動字幕整理）。Tanner 代聽眾提問，Marcus 回答。

**問題：你的 demo 和前端，是怎麼用 Agents SDK 做出來的？**

- Marcus 說他用了 Codex，也用了這場課講的模式：定義了幾個不同的 agent，讓它們一起工作。
- 他列出的 agent：
  - 角色 agent（persona agent）：研究這場的聽眾是什麼樣的人，再對內容給回饋。
  - 開發者 agent（developer agent）。
  - 講師 agent（instructor agent）。
  - 學習者 agent（learner agent）。
- 這幾個 agent 合作，幫他把簡報做成一個聽眾看得懂的 demo。

Tanner 的補充：很多人在問「要怎麼開始用 Agents SDK 做東西」。一個好方法就是像 Marcus 這樣，讓 Codex 陪你做，因為它可以和你一起用 Agents SDK。

這是[第 7 節](07-architecture-progression.md)「agent 網路」的實例：幾個各有職責的專家 agent，用在一件特定的工作上。（這一句是 AI 的整理，不是講者說的。）

### 收尾

錄影 56:39–57:51。

- Codex 可以幫你弄懂怎麼用 Agents SDK。裝了 OpenAI 的 developers plugin 會更有幫助。
- 投影片裡附了一些資源，可以用來搭配 Responses API 開始做 agent（第 48 頁）。

### 錄影沒有講到的投影片

第 37–49 頁在錄影裡都沒有講，這門課的筆記做到第 36 頁為止。之後要自己讀的話，內容是：

| 頁 | 內容 |
|---|---|
| 37 | 評估複雜系統的最佳做法：檢索（retrieval）、agent 系統、多模態（multimodality） |
| 38 | 評估工具呼叫路徑：同一個任務、同一個品質標準下比較 Direct、PTC、Hybrid |
| 39 | 概念檢核 6：預設的 trace 通常包含什麼 |
| 40 | Agent 各層最近新增的能力 |
| 41 | Agents SDK 裡開放、可自訂的 harness |
| 42 | Skills：可重複使用的工作流程包 |
| 43 | 託管的 Shell 工具（Hosted Shell tool） |
| 44 | Agents SDK 的 sandbox（beta） |
| 45 | 該用 handoff 還是 sandbox |
| 46 | 概念檢核 7：什麼時候用 SandboxAgent |
| 47 | 反思題：範圍有限、以讀取為主的任務，先用 Direct、PTC 還是多 agent |
| 48 | 資源連結 |

## 還沒懂、想追問的

## 練習

## 可以用在哪裡
