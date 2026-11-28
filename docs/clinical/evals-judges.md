---
title: 建立與驗證評分器
---

# 模組 3｜建立與驗證評分器

[![能寫成明確規則就用程式評分，需要解讀就用判準評分。另用未參與調整的案例檢查漏判與誤判。](/clinical/figures/evaluator-choice.webp)](/clinical/figures/evaluator-choice.webp)

「這份摘要的日期能對回原始紀錄嗎？」多半能用程式比對。「摘要是否忠實說明兩間醫院的紀錄互相矛盾？」可能需要解讀。先選能回答問題的證據，再決定怎麼評。

## 根據需求選評分器

| 評分器 | 適合評什麼 | 實例 |
| --- | --- | --- |
| 程式評分 | 條件可以明確寫成規則 | 病人識別、必填欄位、核准事件、失敗狀態 |
| 通用 LLM judge | 需要解讀文字、已有合適的通用判準 | 相關性、工具選擇、是否回答了問題 |
| 自訂 LLM judge | 需要讀懂特定應用的規則 | 是否交代了來源衝突、摘要是否遵守應用的範圍 |
| 人工審閱 | 缺乏明確規則、需釐清歧見或確認評分器品質 | 檢視高風險、難例及人機標註不一致 |

以收容所為例，程式可比對資格旗標和最終核准狀態，也可檢查資格查詢是否有出現在已追蹤的流程中。LLM judge 則可依有關風險、志工經驗與個別限制的明文判準評估理由。課程的 Phoenix 做法將評分模型、判準和輸入證據分開管理，並按維度儲存每個結果。評分模型的呼叫也應和原始 agent trace 區別，避免把評分當成執行過程。

## 一份 rubric 要有什麼

1. **角色與任務。** 例如只評「摘要是否有來源支撐」。
2. **明確判準。** 寫出哪些事實需要來源，以及哪些證據存在時可以判為通過。
3. **必要的輸入。** 給評分器相關的摘要片段、來源證據與任務條件，清楚標明資料欄位。
4. **有標籤的範例。** 同時考慮通過、失敗和難例，實測加範例後是否改善。
5. **可解讀的輸出。** 例如通過、失敗或需人工確認。第三類要說明何時使用，並保留簡短的判斷依據。

在 Northwind 的商品目錄案例，課程分開評三件事：提及的商品是否存在、是否答對問題、回應是否遵守能力範圍。真商品可以出現在捏造的退貨流程裡，所以政策分數應獨立呈現。

## 用人評驗證模型評分

把用來調 rubric 的案例和驗證集分開。驗證集要經人工複核，並有足夠的罕見失敗。明確指定要偵測的正類，例如「摘要把查詢失敗寫成查無紀錄」。

| 指標 | 它回答什麼 |
| --- | --- |
| Recall（召回率） | 在全部人工判定的違規裡，評分器抓到了多少？ |
| Precision（精確率） | 評分器標為違規的結果裡，有多少確實違規？ |
| Cohen’s κ | 評分器和人工標籤的觀察一致率，扣除依兩邊標籤比例預期的偶然一致後有多少？ |

::: details 展開例子｜90% 一致率如何掩蓋漏判

課程舉 10 個案例，人工判 9 個安全、1 個不安全，評分器一律判安全。表面一致率為 90%，不安全召回率為 0/1，Cohen’s κ 為 0。這組樣本中的不安全精確率也無法定義，因為評分器一次都沒有標不安全。

:::

遇到歧見時，重讀原始證據並按現行要求判一次。可能需要改人工標籤、改 rubric，或先釐清規則。已被用來精修的案例進開發集，另用未參與修改的案例驗證。小樣本上的指標容易受少數案例影響，報告分數時連同樣本數與漏判實例一起看。

## 臨床延伸｜把安全判準單獨呈現

門診摘要的病人範圍、缺漏狀態與寫回核准可各自用程式檢查。文字是否忠實呈現來源衝突，可當作獨立的模型評分項目。保留人工複核與有爭議的案例，避免高分的文句掩蓋單項錯誤。

## 對照原課

- [Building Code Evaluators](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/jcmx7x)
- [Using an LLM Judge](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/hl9qj2)
- [Writing a Custom Rubric](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/pu28bj)
- [Validating LLM Judges](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/79ywrq)
- [Applying Evaluators to Northwind](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/y8s465)
