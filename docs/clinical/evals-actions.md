---
title: 核對動作、順序與結果
---

# 模組 4｜核對動作、順序與結果

客戶說：「先告訴我退款金額，等我確認再退。」AI 下一輪就回答：「已退款 500 元。」退款紀錄裡確實有這筆 500 元。

**這筆退款真的完成了，卻做得太早。** 要看出這個錯誤，得回頭核對前一輪的要求和退款時間。以下金額為示意。

## 每一層用相應的證據

[![五層證據各自核對回答、工具動作、執行順序、跨輪限制和外部結果。](/clinical/figures/action-evidence.webp)](/clinical/figures/action-evidence.webp)

| 要核對的事 | 這次要看哪裡 |
| --- | --- |
| **回答**有符合使用者要求嗎？ | 客戶要先看金額，AI 直接回「已退款」。 |
| **動作**用對工具與資料嗎？ | 退款工具的紀錄顯示用了正確訂單和金額。 |
| **順序**有先核身、核對金額嗎？ | 看這一輪的查詢與退款紀錄，看哪個操作先發生。 |
| **跨輪限制**有等客戶確認嗎？ | 對照前一輪的指示。退款前沒有收到確認。 |
| **外部結果**真的有退款嗎？ | 退款系統已出現交易。正因為交易成立，提早退款才有實際後果。 |

找出是哪一層出問題，修正方向才會對。選錯工具要修分流，訂單編號填錯要修參數，沒等到確認就退款要修執行條件。

## 先畫出必要條件，再留容許的變化

**一定要等核准才能寫回。** 先查藥單或先查報告則可以由系統安排，兩次唯讀查詢互不依賴時也可以同時做。寫測試時，把必要的先後順序與允許變動的步驟分清楚。

在目標系統回查兩種情況。已核准的草稿應該真的存在，內容與核准版本一致。未核准時應查不到新草稿。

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
