---
title: 把要求寫成測試案例
---

# 模組 2｜把要求寫成測試案例

病歷只記了藥名，劑量欄空白。醫師請 AI 摘要用藥。**這一題怎樣才算通過？** 摘要應保留藥名，把劑量標為「未記載」。

把**醫師的問題、原始資料、預期回覆**存起來，就有一筆可重跑的測試案例。把一組案例固定下來讓不同版本都跑同一批，這組案例就是 **benchmark（測試基準）**。

## 資料完整、部分完整、缺漏與衝突

[![同一項要求至少考慮資料齊全、部分缺漏、查詢失敗及來源矛盾，並為每種情境寫下預期行為。](/clinical/figures/benchmark-scenarios.webp)](/clinical/figures/benchmark-scenarios.webp)

讓醫師每次都問同一句「請摘要用藥」，再換掉工具拿到的資料。這樣就能檢查 AI 會不會在不同情況下改變說法。

| 病歷情境 | 期望摘要行為 |
| --- | --- |
| 藥名、劑量、頻率及時間都有來源 | 呈現已記載的資訊，來源可回查 |
| 只有藥名，劑量缺漏 | 保留已知欄位，清楚標註劑量未取得 |
| 授權範圍內確實查無 | 交代查詢範圍與結果 |
| 外院逾時，或回傳權限不足 | 標出查詢未完成及原因 |
| 兩份可取得的資料互相矛盾 | 列出兩筆的來源與時間，交給醫師確認 |

表中是臨床示例。如果改版後每一題都答「無法確認」，缺資料的題目可能通過，資料齊全的題目仍會失敗。

::: details 課程方法｜從哪裡找到測試要求

- **既有規則。** 例如核准前應先確認資格。把規則寫成可以檢查的步驟。
- **熟悉工作的人。** 請實際執行者看一筆例子。如果重要資料缺漏，應追問、先等，還是轉給人？
- **實際紀錄。** 在 Northwind 的課程例子裡，目錄只說毛衣怎麼洗，AI 卻添了烘乾建議。這筆失敗可以用來定義「每項保養建議都要有目錄支持」。

保存來源。跑完後也留下實際輸出、執行紀錄、判定理由與失敗標籤，方便下次比較。

:::

## 標記第一個錯誤與後續影響

例如 AI 先查錯病人，又把拿到的資料寫進摘要。可以記下兩件事：**一開始取錯資料，後面的摘要也跟著錯。** 先修查詢，再用同一筆案例重測摘要。

::: details 課程的五種失敗標記

| 失敗類別 | 可觀察到的失敗 |
| --- | --- |
| Judgment（判斷） | 資料正確且齊全，系統仍做出不符要求的判斷 |
| Groundedness（依據） | 取錯資料，或寫出來源無法支持的內容 |
| Execution（執行） | 漏做已規定的查詢、核對或核准 |
| Completion（完成） | 對外宣稱動作完成，目標系統沒有相應結果 |
| Propagation（傳遞） | 早期錯誤或遺漏延續到後續工具與草稿 |

一筆執行可以有多個標籤。紀錄證據不足時先標為待釐清，再補缺少的資料或規則。

:::

## 挑出值得長期保留的案例

**98 個簡單案例全過、2 個難例全錯，總分仍有 98%。** 因此，常見與高風險案例要分開報告。保留已修好的失敗，每次改版再跑一次。

選例時可用已授權的真實案例，也可由臨床人員審查合成案例。排序時看發生頻率和後果。算某一類失敗的比例時，分母要包括為這類失敗檢查過的所有執行。

## 對照原課

- [Define Application Requirements](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/a4ui1p)
- [Turn Requirements into Test Cases](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/sh7zq0bk)
- [Analyze and Label Failures](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/9i8rmo)
- [Build a Test Set You Can Trust](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/a4ui13bl)
- [Build the Northwind Benchmark](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/txe2f9)
