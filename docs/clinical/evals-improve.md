---
title: 比較版本並持續改進
---

# 模組 5｜比較版本並持續改進

[![固定案例和評分器，一次改一處。分開查看目標改善與既有能力，再把實際使用中的新問題加成回歸案例。](/clinical/figures/version-comparison.webp)](/clinical/figures/version-comparison.webp)

一條要求讓商品客服少講了無來源的細節，但連已有可靠資訊的問題也多查一次。最後的答案可能一樣，延遲與成本卻改變了。要知道新版值不值得，得比較原本想改善的能力、既有行為及額外工作。

## 用同一套基準比較兩版

1. 從已觀察的失敗出發，寫清楚在哪一步出錯和想驗證的假設。新增能力也可先寫測試，描述想看到的行為。
2. 選一個可控改動。固定案例、評分器、模型及其他設定，先記下接受門檻。
3. 同時測目標案例和既有良好案例。逐類看漏報、誤報、延遲、工具次數以及高風險案例，並查看前後 trace 第一個不同的位置。
4. 判斷保留、再修或退回。修好的案例從能力測試變成回歸案例，仍保留在測試集。

Northwind 的基準版會在毛衣保養回覆加上沒有根據的建議。第一個改動強化來源要求，修了這個問題，但有些尺寸問題變成重查。第二個改動把規則寫清楚，允許直接使用手邊可溯源的目錄資訊，缺資訊再查。用原版、初次修改及精修版比較兩類案例，才能知道有沒有保住第一輪改善。

**實作補充。** Phoenix 可以把評分器綁到測試資料集，讓在網頁介面執行的實驗沿用同一套評分標準。從程式發動實驗時，則要明確傳入要用的評分器。比較版本前，先確認兩次實驗使用同一批案例與判準。 [Phoenix Dataset Evaluators](https://arize.com/docs/phoenix/datasets-and-experiments/how-to-experiments/how-to-dataset-evaluators)

## 從失敗證據決定改哪一層

| 看見的現象 | 先檢查的層 |
| --- | --- |
| 必要欄位缺漏、矛盾或值過期 | 資料取得、轉換與來源 |
| 有資料但行為要求模糊，缺例外規則 | 指示與範例 |
| 模型知道要做，偶爾跳過必要步驟 | 工具契約、工作流程與強制檢查 |
| 資料和流程足夠，任務仍穩定做錯 | 用固定基準比較模型 |
| 問題集中在同輸入多次執行的變異 | 重複執行後，再檢查取樣與模型設定 |

## 將現場失敗變成永久案例

上線後用營運監測、人工抽查、使用者回饋與受控的版本比較找新失敗。課程的 Northwind 退款測試多是直白的退款要求，現場客戶換一種說法，agent 就當成一般意見。把具代表性的說法寫成可重現案例，明列應辨識的意圖及必做核對。追加測試後重跑既有退款和一般商品案例，防止過度觸發。

Aparna Dhinakaran 的對談延伸到讓 agent 從 trace 尋找問題、提出修改並跑評估。人仍負責定義品質、抽查軌跡與取捨，尤其當評分、修正與驗證彼此依賴時。模型、脈絡、執行環境可分開比較，也能用同套任務判斷較便宜的模型是否足夠。

## 臨床延伸｜漏掉間接說法

例如測試集中只有「請查外院用藥」，現場醫師卻常問「上次別家有沒有帶藥回來？」可保留這類語意，建立合成或依授權處理過的案例。標明它應走到哪個查詢、遇到缺漏如何表示，也保留一般問答案例，驗證調整後未增加無必要的病歷查詢。

## 對照原課

- [Planning an Improvement Test](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/k2csh8)
- [Comparing Versions and Assessing Tradeoffs](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/de1cnr)
- [Choosing Where to Intervene](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/2fnhlq)
- [Refining a Change After a Regression](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/15vop8)
- [Improving Agents After Deployment](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/zqwvtn)
- [Turning Production Failures into Regression Tests](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/hl9qjqa)
- [A Conversation with Aparna Dhinakaran, Co-founder of Arize AI](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications/lesson/mo0gyiw)
