---
title: DeepLearning.AI × Arize｜Agent 評估
---

# DeepLearning.AI × Arize｜評估與改進 Agent

AI 說「外院沒有用藥紀錄」，查詢工具卻回「逾時」。如果只讀答案，很難看出這個錯誤。這門課教你**回頭找出錯的步驟，再把那筆失敗留成下次能重跑的測試**。

[![從執行紀錄觀察錯誤，把要求寫成測試基準，用經驗證的評分方法比較版本，再把新失敗加回案例集。](/clinical/figures/evaluation-cycle.webp)](/clinical/figures/evaluation-cycle.webp)

## 五個模組

| 你要回答的問題 | 模組 | 讀完可以產出 |
| --- | --- | --- |
| 這次執行到底做了什麼？ | [1. 從 trace 找證據](./evals-observe.md) | 含關鍵動作與錯誤位置的執行紀錄 |
| 什麼是合格輸出？哪些病例一定要測？ | [2. 把要求寫成測試案例](./evals-benchmark.md) | 有預期行為及失敗標籤的固定測試集 |
| 自動評分器會漏掉哪些錯誤？ | [3. 建立與驗證評分器](./evals-judges.md) | 評分規則、人評對照與漏判紀錄 |
| 答對了，但有沒有查對人、照順序做、等到確認？ | [4. 核對動作、順序與結果](./evals-actions.md) | 分層的結果與可追溯的失敗原因 |
| 修好一種錯誤後，其他能力還在嗎？ | [5. 比較版本並持續改進](./evals-improve.md) | 同一基準上的前後比較與新增回歸案例 |

::: details 展開練習｜把查詢逾時變成測試案例

1. **觀察。** 打開那份誤寫「外院無紀錄」的摘要，從 trace 確認工具回傳逾時，以及後續工作是否仍繼續。
2. **建基準。** 分別設計「查到紀錄」「確實查無」「查詢超時」「沒有權限」四類。逐案寫下應呈現的狀態及能否繼續。
3. **評估。** 以程式核對查詢狀態、病人與必要的來源欄位。若要判斷文字是否忠實表達缺漏，可用經人工標註驗證的模型評分器。
4. **改進。** 假設問題是工具回傳值含糊，就先修工具的狀態欄位。使用相同案例比較兩版，檢查舊版正常查到資料的情境是否仍能產出摘要。
5. **回到現場。** 把新出現的失敗案例納入測試。因測試集可能特意收錄難例，基準分數與真實使用中的錯誤率要各自追蹤。

:::

## 對照原課

原課使用 Northwind 服飾客服與收容所志工配對。Northwind 從商品目錄擴充到訂單與退款，各模組的允許動作會變。筆記依五個模組的影片與執行紀錄教材整理。 [課程介紹](https://www.deeplearning.ai/courses/evaluating-and-improving-agentic-applications) · [課程學習站](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications)

[官方發課公告](https://community.deeplearning.ai/t/new-course-enroll-in-evaluating-and-improving-agentic-applications/896149) · [同講師公開延伸工作坊](https://www.ai.engineer/talks/Xfl50508LZM-ship-real-agents-hands-on-evals-agentic)
