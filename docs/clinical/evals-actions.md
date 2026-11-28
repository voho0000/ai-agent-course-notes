---
title: 核對動作、順序與結果
---

# 模組 4｜核對動作、順序與結果

[![五層證據各自核對回答、工具動作、執行順序、跨輪限制和外部結果。](/clinical/figures/action-evidence.webp)](/clinical/figures/action-evidence.webp)

課程的退款 agent 用對了工具、訂單與金額，資料庫也顯示退款成功。但客戶先前要求確認金額後才能退，agent 提早一輪退款。要看出問題，必須把這次操作放回整段對話。

## 每一層用相應的證據

| 評估層級 | 要回答的問題 | 到哪裡找證據 |
| --- | --- | --- |
| 回應 | 回覆有沒有回答請求，是否有依據？ | 使用者請求、最終文字、來源 |
| 動作 | 選了哪個工具？參數是否正確？該做的有做，禁止的有避開嗎？ | 工具名稱、引數、回傳與呼叫者 |
| 軌跡（trajectory） | 必要步驟的順序正確嗎？前一步的資料正確傳到下一步嗎？ | 單次 run 的 spans、順序與各自的輸入輸出 |
| 跨輪（session） | 前幾輪的限制、改口或核准有沒有生效？ | 同一工作階段多輪的對話和 traces |
| 結果（outcome） | 外部系統真的出現預期變更嗎？本來不該發生的動作是否被擋下？ | 目標系統可查核的狀態或收據 |

Northwind 的訂單例可以拆成兩個錯誤。用商品搜尋查訂單是工具選擇錯誤。選對訂單查詢工具，卻把 4521 傳成 4512，是呼叫參數錯誤。退款則再多一層，身分與訂單應先核對，金額要正確帶到退款工具，並依使用者要求等待確認。

## 先畫出必要條件，再留容許的變化

有些順序由規則決定，例如核准先於寫回。互相獨立的唯讀查詢可以換序或併行。軌跡評估可檢查必做、禁止、相對順序及資料傳遞，並允許多條有效路徑。當必要資訊不齊，先定義應詢問、回報限制還是轉交。若輸出用了另一位病人的資料，可用正確資料單獨重跑摘要，檢查摘要邏輯是否也需要修正。

驗證外部結果時，要同時測兩個方向。該有的資料應該存在且內容正確。不該發生的寫入應確認未出現。保存分項結果，才能區分「引數傳錯」和「順序走錯」這兩種即使總通過數相同、修法也不同的問題。

## 臨床延伸｜寫回診前摘要草稿

下列是測試一個有寫回功能的應用時，可核查的四件事。

1. 查詢及寫回使用同一病人、同一就醫情境，且各自的權限有效。
2. 草稿內容足以回查必要的來源。若醫師要求等確認，跨輪仍必須遵守。
3. 寫回前有對應當前草稿版本的核准，變更草稿後依流程重新確認。
4. 由目標系統回查草稿是否存在、版本是否相符，以及未核准或失敗分支有沒有產生多餘紀錄。

## 對照原課

- [Evaluating the Work Behind a Response](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/8bh60i)
- [Evaluating Actions and Tool Calls](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/60q53a)
- [Evaluating Trajectories](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/jcmx7u)
- [Evaluating Across Conversation Turns](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/46z155)
- [Verifying Task Outcomes](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/53tpu7)
- [Interpreting Evaluation Results Together](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/txe2fim)
