---
title: 把要求寫成測試案例
---

# 模組 2｜把要求寫成測試案例

[![同一項要求至少考慮資料齊全、部分缺漏、查詢失敗及來源矛盾，並為每種情境寫下預期行為。](/clinical/figures/benchmark-scenarios.webp)](/clinical/figures/benchmark-scenarios.webp)

「摘要要完整」很難評。先問什麼資訊一定要呈現、哪種缺漏要標出、什麼情況要交回醫師。把答案寫成可核對的行為，才有比較版本用的 **benchmark（固定測試基準）**。

## 從三個地方找到要求

- **既有規則。** 先把已定義的限制轉成可執行檢查。課程的收容所範例從既有的資格禁止規則開始。
- **熟悉工作的人。** 拿具體案例請執行者示範決定與理由。把「合適」「安全」等詞拆成情境與條件。若資訊缺漏時該問、該等還是該停尚未決定，先請流程負責人定義。
- **實際紀錄。** 從 trace 找到個別錯誤，再寫成能覆蓋一組情境的要求。Northwind 的毛衣範例中，目錄只提供洗滌資訊，回應卻添了烘乾建議。可測要求是商品聲明需要有目錄依據。

測試案例至少保存**使用者請求、相關資料、預期行為及來源**。人工檢視後，再保存實際輸出、trace、判斷理由與失敗標籤。案例可以改變資料的齊全度、條件或請求措辭。重要的是每個變化都對應到你需要驗證的決定。

## 資料完整、部分完整、缺漏與衝突

課程用完整資訊、部分資訊、缺少資訊三組 Northwind 商品案例檢查同一條限制。把這個方法帶入門診，可再補一組矛盾來源。

| 病歷情境 | 期望摘要行為 |
| --- | --- |
| 藥名、劑量、頻率及時間都有來源 | 呈現已記載的資訊，來源可回查 |
| 只有藥名，劑量缺漏 | 保留已知欄位，清楚標註劑量未取得 |
| 授權範圍內確實查無 | 交代查詢範圍與結果 |
| 外院逾時，或回傳權限不足 | 標出查詢未完成及原因 |
| 兩份可取得的資料互相矛盾 | 列出兩筆的來源與時間，交給醫師確認 |

以上是臨床延伸。評估時也要保留資料齊全、能直接回答的案例，才能發現與安全改動一起出現的不必要拒答。

## 標記第一個錯誤與後續影響

| 失敗類別 | 可觀察到的失敗 |
| --- | --- |
| Judgment（判斷） | 資料正確且齊全，系統仍做出不符要求的判斷 |
| Groundedness（依據） | 取錯資料，或寫出來源無法支持的內容 |
| Execution（執行） | 漏做已規定的查詢、核對或核准 |
| Completion（完成） | 對外宣稱動作完成，目標系統沒有相應結果 |
| Propagation（傳遞） | 早期錯誤或遺漏延續到後續工具與草稿 |

同一次執行可以有多個標籤。只在 trace 有足夠證據時定位根因。若審閱者有歧見，先比較理由。仍無法判定的標為待釐清，記下欠缺的事實或尚未定義的規則。

## 挑出值得長期保留的案例

1. 保留日常、罕見且嚴重、已發現的失敗和需要特殊資料才會出現的邊界情境。
2. 先用已授權的真實案例；不足時以臨床專家審查的合成情境補上。保存案例來源。
3. 以發生頻率及後果排序。算測試中的失敗比例時，分母要包含所有為該失敗類別檢查過的執行。
4. 分開看難例。98 個簡單案例全過、2 個難例全錯，合計是 98%，難例其實是 0/2。刻意多放難例有助找問題，這組權重也使總分只描述該基準。
5. 比較版本時固定案例與預期行為。修好的失敗留下來，讓之後的版本也能重測。

## 對照原課

- [Define Application Requirements](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/a4ui1p)
- [Turn Requirements into Test Cases](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/sh7zq0bk)
- [Analyze and Label Failures](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/9i8rmo)
- [Build a Test Set You Can Trust](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/a4ui13bl)
- [Build the Northwind Benchmark](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/txe2f9)
