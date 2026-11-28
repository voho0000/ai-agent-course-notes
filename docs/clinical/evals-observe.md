---
title: 從 trace 找證據
---

# 模組 1｜從 trace 找證據

[![一次任務的 trace，把模型提出查詢、工具實際執行和模型讀取結果三個 span 串在一起。](/clinical/figures/trace-spans.webp)](/clinical/figures/trace-spans.webp)

一份摘要漏了外院用藥。先找這次執行的 **trace（執行軌跡）**，沿著工具呼叫和輸出往前看。外院系統沒有回資料、工具取錯範圍、模型沒有使用結果，都可能產生同樣的摘要，修正方式卻不同。

## 從少量案例開始

Laurie Voss 與 Andrew Ng 的對談把評估描寫成逐步成熟的工作。先讀幾筆實際輸出，找出反覆出錯的地方，寫下何時算通過。接著把可重複的判準交給程式，或交給已做過人評比對的模型評分器。評估開始自動化後，人仍要定義目標、裁決含糊情境，並抽查評分本身。

比起先做一份大型評分表，先問三件事。

1. **使用者要完成什麼？** 寫下必做與必須避免的行為。放幾個日常請求及已知失敗。
2. **這次在哪一步出錯？** 看證據，區分指示含糊、資料差異、執行不穩與政策根本未決。
3. **怎麼重複檢查？** 把情境、預期、判讀依據和失敗理由一起保存。同一案例可重跑多次，觀察偶發錯誤。

## 讀懂一條 trace

一條 trace 可以涵蓋一次任務。裡面的 **span** 代表一次模型、工具或其他工作步驟，可用父子關係串起來。外層 span 記錄整個請求，下層 span 記錄查詢與模型呼叫。每段可有開始與結束時間、輸入輸出、錯誤及模型版本等資訊。

課程的商品範例先呼叫模型，模型要求搜尋目錄，搜尋回傳後再呼叫一次模型產生答案。沿著父子關係找這三個 span，就能確認查了哪個商品、拿回什麼、什麼時候產生答案。課程也示範在 Phoenix 把人工標籤、分數及說明掛到執行紀錄上，供之後重查與統計。

一個 span 能提供的證據取決於記錄範圍。例如記到「查詢目錄」的外層呼叫，可能還看不到工具內部執行的資料庫查詢。發現應有的步驟沒有 span 時，先確認這條路徑有埋點及紀錄，才能判定工作被跳過。

::: details 展開 trace、span 與 session 的關聯

閱讀教材用共用的 trace ID 串起一次執行的 spans，再用 parent span ID 標明上層。跨好幾輪時，可用共同的 session ID 關聯各次 trace。這些結構化紀錄可用來算耗時、模型和工具呼叫次數或錯誤率。加記錄時應維持原本的錯誤處理，例如記錄例外後仍讓例外交回原有處理路徑。

:::

## 臨床延伸｜摘要漏了一筆資料

| 在 trace 裡看到的事 | 下一步 |
| --- | --- |
| 外院查詢回傳逾時 | 檢查摘要有沒有保留「查詢失敗」狀態，確認正常的人工查核路徑 |
| 查詢成功，但病人或日期範圍錯誤 | 檢查請求的脈絡、參數驗證及身分核對 |
| 查詢回傳正確資料，摘要沒有使用 | 重跑同一筆輸入，檢查資料傳遞與摘要要求 |
| 這次沒有相應 span | 確認這一步有被追蹤，補足證據後再定原因 |

設計 trace 時，可記錄必要的狀態、版本、時間、授權判定與足以回查的內部識別。原始病歷內容是否進入追蹤系統，要依使用情境和授權明確決定。

## 對照原課

- [A Conversation Between Laurie Voss and Andrew Ng](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/53tpudpi)
- [Why Evals Matter](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/ldijc37i)
- [The Evals Process Part 1](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/bvl0kh83)
- [The Evals Process Part 2](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/eg5nacsy)
- [Traces](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/gy3a4e)
- [Reading Lab 1: How Tracing Works](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/bvl0k28r)
