---
title: 第 2 單元｜醫療 AI 的方法
---

# 第 2 單元｜醫療 AI 的方法

**AMA ChangeMedEd × 密西根大學｜AI in Health Care: Methodologies**  
[系列課程總覽](./ama-ai-health-care.md) · [原課、Summary 與 Resources](https://edhub.ama-assn.org/change-med-ed/interactive/18837983#resource)

## 想要模型學什麼，先看資料裡有什麼

課程用**眼底照片判讀**示範監督式學習。研究者先用專業判讀建立標籤，模型再從照片與標籤的配對學習分類。原課另比較沒有現成標籤、以及需要評估一連串行動的學習方式。 [官方 Summary，第 1 頁](https://edhub.ama-assn.org/change-med-ed/interactive/18837983#resource)

[![三種方法用到不同資訊。監督式用現成標籤學預測，非監督式在無標籤資料找結構，強化學習根據一連串行動的回饋學策略。](/clinical/figures/ama-learning-methods.webp)](/clinical/figures/ama-learning-methods.webp)

| 方法 | 會問的問題 | 臨床端要檢查 |
| --- | --- | --- |
| 監督式學習 | 哪張影像較可能符合病變的判讀標準？ | 誰標註、如何處理不一致、測試資料是否獨立。 |
| 非監督式學習 | 檢驗與病史自然形成哪些群組？ | 群組是否跟臨床現象有關，還是反映資料採集方式或院區差異。 |
| 強化學習 | 一連串選擇之後，哪種策略累積的回饋較高？ | 回饋能否代表病人在意的結果，以及能否安全評估策略。歷史資料上的結果還要驗證。 |

## 讀懂監督式模型的三個選擇

| 選擇 | 用一個影像模型理解 |
| --- | --- |
| **輸入與標籤** | 輸入是可取得的影像，標籤來自預先定義的參考判讀。標籤寫的是哪個分級或病變，模型就學哪個結果。 |
| **模型類型** | 課程比較線性模型、決策樹、神經網路等。影像、結構化欄位和文本各有不同的資料型態。 |
| **損失函數** | 訓練時量化預測偏離標籤的程度。上線驗收另要看漏判、誤判與無法判讀的臨床後果。 |

原課以卷積神經網路（CNN）說明如何從影像學特徵，也以序列模型輔助理解語音與文字。**自然語言處理（NLP）**描述的是處理語言的任務領域。例如從病歷找出被提到的用藥，或生成一份文件草稿。兩種工作需要不同的驗收。 [官方 Summary，第 2 頁](https://edhub.ama-assn.org/change-med-ed/interactive/18837983#resource)

## 練習｜兩個模型分數相近，該看哪個錯誤？

假設兩個影像模型有相近的整體正確率。A 常把不合格影像判成正常。B 將不合格影像標為無法判讀，因此需要多一些重拍或人工判讀。比較時，把不合格影像列為獨立的一類，看看**誰承擔額外工作、有沒有病例失去後續處理**，再一起看效能數字。

## 原課 Resources 選讀

- [How to develop machine learning models for healthcare](https://pubmed.ncbi.nlm.nih.gov/31000806/)｜對照資料、模型與評估的開發步驟。
- [Detection of calibration drift in clinical prediction models](https://pubmed.ncbi.nlm.nih.gov/33157313/)｜了解模型上線後，預測機率如何隨時間偏離觀察結果。
