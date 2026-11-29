---
title: 建立與驗證評分器
---

# 模組 3｜建立與驗證評分器

同一份摘要可以檢查兩件事。**「日期寫對了嗎？」** 把日期和原始資料比對就能判斷。**「讀者看得出兩份紀錄互相矛盾嗎？」** 得讀懂整句話，才知道有沒有講清楚。

## 根據需求選評分器

[![能寫成明確規則就用程式評分，需要解讀就用判準評分。另用未參與調整的案例檢查漏判與誤判。](/clinical/figures/evaluator-choice.webp)](/clinical/figures/evaluator-choice.webp)

| 評分器 | 適合評什麼 | 實例 |
| --- | --- | --- |
| 程式評分 | 條件可以明確寫成規則 | 病人識別、必填欄位、核准事件、失敗狀態 |
| 模型評分，使用通用標準 | 需要解讀文字，且已有合適的評分標準 | 有沒有回答問題？用對工具嗎？ |
| 模型評分，自訂標準 | 要按這個應用的規則判斷 | 有沒有交代兩份來源互相矛盾？ |
| 人工審閱 | 缺乏明確規則、需釐清歧見或確認評分器品質 | 檢視高風險、難例及人機標註不一致 |

## 把評分標準寫成一句能用的話

資料顯示兩院的用藥紀錄不同。把兩筆來源和 AI 回覆都給評分器，說清楚怎麼判。

> 摘要有指出兩院紀錄不同，並保留各自的來源，判通過。若自行選定一筆當作已確認結果，判失敗。若缺少一筆來源，標為需要人工確認。

這份評分約定叫 **rubric（評分標準）**。**LLM judge** 就是拿這份標準和資料來打分的另一個模型。保留判定理由，並把日期、來源、核准等結果分開存，之後才看得出是哪一項出問題。

::: details 課程方法｜設計一套評分標準

定義評分任務、判準、要給的資料、通過與失敗範例，以及要回傳的結果。課程用 Phoenix 分開保存評分模型、判準與證據，評分器的呼叫也單獨記錄，方便回頭確認 agent 當時做的事。

:::

## 用人評驗證模型評分

想像人工評了 10 筆，9 筆安全、1 筆不安全。評分器把 10 筆全判安全。它跟人工有 **90% 一致**，卻漏了唯一一筆不安全的案例。測評分器時，要用沒拿來調規則的案例，並確認裡面有真正需要抓到的失敗。

::: details 看懂召回率、精確率與 Cohen’s κ

| 指標 | 它回答什麼 |
| --- | --- |
| Recall（召回率） | 在全部人工判定的違規裡，評分器抓到了多少？ |
| Precision（精確率） | 評分器標為違規的結果裡，有多少確實違規？ |
| Cohen’s κ | 評分器和人工標籤的觀察一致率，扣除依兩邊標籤比例預期的偶然一致後有多少？ |

上例的召回率是 0/1，Cohen’s κ 為 0。評分器一次都沒有標不安全，因此這組樣本無法計算不安全類的精確率。

:::

人和評分器判得不同時，先把原始資料打開，按標準判一次。若標準沒寫清楚，就先補規則。用來修規則的例子留在開發集，另外找一批做驗證。報告分數時，連同案例數和漏掉的錯誤一起看。

## 臨床延伸｜把安全判準單獨呈現

門診摘要的病人範圍、缺漏狀態與寫回核准可各自用程式檢查。文字是否忠實呈現來源衝突，可當作獨立的模型評分項目。保留人工複核與有爭議的案例，避免高分的文句掩蓋單項錯誤。

## 補充｜評分器漏掉多少重大錯誤？

假設人工在 100 筆合成案例中標出 20 筆重大錯誤。模型評分者標出 18 筆，其中 15 筆與人工重合。則 precision 是 15/18，約 83％。Recall 是 15/20，75％。這代表這個評分器放過了 5 筆人工認定的重大錯誤。若導入目的重視發現重大遺漏，便要逐筆看這 5 個漏判的共通原因，再釐清評分者適合擔任哪一層篩查。

模型評分的輸入也需要設計。只餵模型摘要，無法可靠判斷資料是否被漏掉。若讓它同時看到去識別的原始依據、預期元素、錯誤定義與標準示例，就能檢查判分依據。修改量規後，用不同於校準樣本的案例重新估計效果，才知道改善是否能維持。課程模組介紹稱涵蓋這類校準。數字是筆記自擬示例。

## 對照原課

- [Building Code Evaluators](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/jcmx7x)
- [Using an LLM Judge](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/hl9qj2)
- [Writing a Custom Rubric](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/pu28bj)
- [Validating LLM Judges](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/79ywrq)
- [Applying Evaluators to Northwind](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/y8s465)
