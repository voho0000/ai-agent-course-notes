---
title: 比較版本並持續改進
---

# 模組 5｜比較版本並持續改進

課程的客服助理回答毛衣怎麼洗時，添了一句目錄沒寫的烘乾建議。團隊要求它只能依目錄回答。烘乾問題修好了，但問尺寸時，即使手上已有答案，AI 還是多查了一次。

改版時分開檢查兩件事。**想修的錯誤有改善嗎？原本做得好的事還做得好嗎？**

## 用同一套基準比較兩版

[![固定案例和評分器，一次改一處。分開查看目標改善與既有能力，再把實際使用中的新問題加成回歸案例。](/clinical/figures/version-comparison.webp)](/clinical/figures/version-comparison.webp)

| 每個版本都跑的題目 | 要看什麼 |
| --- | --- |
| 問毛衣怎麼洗，目錄沒寫烘乾方式 | 回覆有沒有自行加上烘乾建議？ |
| 問尺寸，AI 手上已有可回查的答案 | 答案對嗎？有沒有多呼叫一次工具？ |

課程再把規則寫精確一點：「手上已有可回查的目錄資料就直接使用，資料不足再查。」跑原版與改版時，沿用兩個問題及同一套評分方式。保留修好的題目，下次改版再跑，這就是**回歸測試**。

::: details 實作補充｜怎麼讓前後測可比

一次改一項設定，先寫好接受門檻。固定案例、模型與評分方式，並比較工具次數、耗時及各類失敗。若有差異，回到執行紀錄找第一個不同的步驟。Phoenix 的網頁介面可將評分器綁到資料集。用程式發動實驗時，要明確指定評分器。 [Phoenix Dataset Evaluators](https://arize.com/docs/phoenix/datasets-and-experiments/how-to-experiments/how-to-dataset-evaluators)

:::

## 從失敗證據決定改哪一層

| 看見的現象 | 先檢查的層 |
| --- | --- |
| 必要欄位缺漏、矛盾或值過期 | 資料取得、轉換與來源 |
| 有資料但行為要求模糊，缺例外規則 | 指示與範例 |
| 模型知道要做，偶爾跳過必要步驟 | 工具契約、工作流程與強制檢查 |
| 資料和流程足夠，任務仍穩定做錯 | 用固定基準比較模型 |
| 問題集中在同輸入多次執行的變異 | 重複執行後，再檢查取樣與模型設定 |

## 將現場失敗變成永久案例

上線遇到新錯誤時，把**使用者怎麼問、系統怎麼做、理想結果**存成一筆案例。下次改版同時跑這筆新案例和原本會通過的案例。

## 臨床延伸｜漏掉間接說法

測試題都寫「請查外院用藥」，現場醫師卻問「上次別家有沒有帶藥回來？」把這句加為案例，要求系統看出是在查用藥。再保留一題「這個藥一般用在哪裡？」檢查修完之後，普通問答仍可直接回答。

## 評估報表如何支援上線決定

假設兩個版本在同樣 100 個合成案例上比較，這是用來理解報表的示例：

| 指標 | 版本 A | 版本 B | 判讀 |
|---|---:|---:|---|
| 重大遺漏 | 2 | 5 | B 的總體表現要另外看遺漏類型，不能只因更快就視為改善。 |
| 可直接採用 | 69 | 81 | B 在更多案例交付可採用草稿，但需與重大錯誤一起看。 |
| 醫師總覆核時間中位數 | 95 秒 | 77 秒 | B 的一般覆核可能更省時，仍須檢查極端者是否偏集中在某個來源或案例類型。 |

能交付給醫師看的報表，應清楚說明分母、哪個版本及案例群。表中的採用率與錯誤計數可以有不同判準。若試行需要限制重大遺漏，就先依該門檻讀結果，再比較覆核時間。對少見錯誤，應追蹤獨立案例與模式變化。範例數字為筆記自擬，未引用課程或研究數據。

## 對照原課

- [Planning an Improvement Test](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/k2csh8)
- [Comparing Versions and Assessing Tradeoffs](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/de1cnr)
- [Choosing Where to Intervene](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/2fnhlq)
- [Refining a Change After a Regression](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/15vop8)
- [Improving Agents After Deployment](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/zqwvtn)
- [Turning Production Failures into Regression Tests](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/hl9qjqa)
- [A Conversation with Aparna Dhinakaran, Co-founder of Arize AI](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/mo0gyiw)
