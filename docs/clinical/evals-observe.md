---
title: 從 trace 找證據
---

# 模組 1｜從 trace 找證據

醫師問：「這位病人最近有外院用藥紀錄嗎？」AI 回：「外院沒有用藥紀錄。」

**它真的查過了嗎？** 要回答這個問題，先打開這一次的執行紀錄，找查詢工具當時回了什麼。

## 讀懂一條 trace

這筆示意紀錄有三步。請先看第二步，外院系統回傳「查詢逾時」。

[![整次查詢的執行紀錄。第一步，模型要求查外院用藥。第二步，工具回傳查詢逾時。第三步，模型把結果寫成外院沒有用藥紀錄。每一步是一個 span。](/clinical/figures/trace-spans.webp?v=2)](/clinical/figures/trace-spans.webp?v=2)

**這次錯在第 3 步。** 在模型寫回覆前，紀錄顯示它已收到逾時訊息。它應該回「外院用藥查詢逾時，尚無法確認」。

**Trace** 是從收到問題到交付回覆的整筆執行紀錄。**Span** 是其中一個被記下來的步驟，像圖上的一次工具查詢或一次模型呼叫。

## 看到的證據不同，下一步就不同

| 你在紀錄裡看到 | 先去做什麼 |
| --- | --- |
| 查到的是錯的病人或日期 | 核對系統傳給工具的病人與查詢期間。 |
| 查詢逾時，回覆卻說查無紀錄 | 檢查錯誤狀態怎麼交給模型，以及模型如何表達。 |
| 查到正確資料，回覆沒提到 | 檢查資料有沒有送進最後一次模型呼叫。 |
| 找不到查詢這一步 | 先確認系統有沒有設定記下這個操作，再去查它是否被跳過。 |

## 怎麼開始用這個方法

選幾筆答對與答錯的紀錄。每筆先寫下**原本應該怎麼答、實際做了什麼、你從哪一步找到證據**。把重複出現的失敗留下，之後就能重跑同一筆測試，確認改動是否有效。

::: details 工程補充｜一次操作怎麼記，跨多輪怎麼追

- **一個 span 看得到什麼**取決於系統有記哪些欄位，例如開始與結束時間、輸入、輸出、錯誤和模型版本。工具有留呼叫紀錄時，仍可能看不到工具內部的資料庫查詢。
- **Trace ID** 串起同一次執行的步驟。若一項操作內又呼叫另一項，**parent span ID** 用來標明上層。**Session ID** 可把同一段對話中多次執行連在一起。
- **Phoenix** 可以把人工標籤、分數和判讀理由存回這筆紀錄。病歷資料要按用途與授權記錄，只留下稽核需要的欄位。

:::

## 對照原課

- [A Conversation Between Laurie Voss and Andrew Ng](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/53tpudpi)
- [Why Evals Matter](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/ldijc37i)
- [The Evals Process Part 1](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/bvl0kh83)
- [The Evals Process Part 2](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/eg5nacsy)
- [Traces](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/gy3a4e)
- [Reading Lab 1: How Tracing Works](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/bvl0k28r)
