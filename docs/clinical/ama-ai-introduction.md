---
title: 第 1 單元｜醫療 AI 入門
---

# 第 1 單元｜醫療 AI 入門

**AMA ChangeMedEd × 密西根大學｜Introduction to Artificial Intelligence (AI) in Health Care**  
[系列課程總覽](./ama-ai-health-care.md) · [原課、Summary 與 Resources](https://edhub.ama-assn.org/change-med-ed/interactive/18827029#resource)

## 先問清楚，工具打算幫哪一步？

課程從電子病歷、基因資料與醫療裝置談起。這些資料型態不同，只有在知道要回答什麼問題、資料如何產生時，資料量才有意義。**AI 是一組方法，機器學習是其中一類**，用資料學出可應用於新輸入的規律。臨床用途可以是影像判讀、病情偵測或重複工作的輔助。 [官方 Summary，第 1 頁](https://edhub.ama-assn.org/change-med-ed/interactive/18827029#resource)

| 評估工具時要問 | 以門診轉介排序為例 |
| --- | --- |
| 它要完成哪項工作？ | 在每日清單提示哪些未處理轉介值得先覆核。 |
| 它從什麼資料學？ | 舊轉介單與後續處理紀錄。要知道哪類轉介從未進系統。 |
| 結果交給誰？ | 由負責轉介的團隊看分數、核對原因，再決定處理順序。 |
| 什麼情況會帶來傷害？ | 歷史資料少的院區或語言族群，可能更常被漏掉。 |

## 用一張圖看懂模型如何被檢查

[![資料分成訓練、驗證與測試。模型在測試後去新場域做外部驗證，確認是否適用。](/clinical/figures/ama-model-evaluation.webp)](/clinical/figures/ama-model-evaluation.webp)

- **訓練集**用來學模型的參數。
- **驗證集**用來選模型設定。例如比較不同模型或調整閾值。
- **測試集**在做完選擇後，估計固定方法對未見樣本的表現。
- **外部驗證**另外問模型換時間、院區或族群時表現如何。上線後還得持續檢查資料和使用方式有沒有變。

同一位病人的多筆就醫若跨到開發與測試兩邊，測試可能因重複資訊變得太容易。與開發團隊對報表時，可以直接問資料以什麼單位分組、模型何時固定，以及外部看到的病例是否和自己接近。 [官方 Summary，第 2 頁](https://edhub.ama-assn.org/change-med-ed/interactive/18827029#resource)

## 練習｜看報表之前先問資料怎麼來

假設模型在總院的轉介資料表現很好，分院卻有一批傳真轉介未出現在資料庫。先查**資料庫能覆蓋多少件實際轉介**，以及哪類轉介缺漏最多。只評估進得了資料庫的案件，會看不到這條缺口。

採購會議可以請對方展示一筆輸入、一筆結果，以及一筆資料缺漏時的行為。再要求對應的外部驗證與覆核流程，才知道要不要往下一步試行。

## 原課 Resources 選讀

- [An Introduction to Machine Learning for Clinicians](https://pubmed.ncbi.nlm.nih.gov/31094727/)｜建立臨床團隊能共同討論的基本術語。
- [Potential Biases in Machine Learning Algorithms Using Electronic Health Record Data](https://pubmed.ncbi.nlm.nih.gov/30128552/)｜沿資料如何進入病歷，追查哪些人與事件容易被漏掉。
