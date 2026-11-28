---
title: Anthropic｜人機團隊
---

# Anthropic｜建立人機團隊

[![院內衛教文件的交接示例。Agent 整理文件與來源，程式檢查欄位，人覆核並發布核可版本。](/clinical/figures/team-handoffs.webp)](/clinical/figures/team-handoffs.webp)

個人助理可以讓一位醫師比較快找到資料。團隊共用的 agent 還需要知道**哪個版本可以用、誰有權更新、出事要交給誰**。Anthropic 的五堂課用準備推出產品的 Lantern 團隊，示範如何從個人用 AI 走向團隊協作。

[Claude Academy 課程](https://academy.claude.com/courses/building-effective-human-agent-teams) · [Anthropic 團隊實務文章](https://claude.com/resources/articles/building-effective-human-agent-teams)

## 第 1 堂｜讓決議能被團隊找到

每個人各請私人助理摘要同一場會議，容易留下多份版本。共享工作區讓團隊在合適的權限範圍中讀到同一份決議、產物與進度。課程讓讀者比較團隊規模增加時，重複請求、摘要版本和新人能找到的資訊會如何變化。

**臨床延伸。** 以共用衛教資料為例，先決定哪份是核可版、由誰更新、舊版保留在哪裡。團隊共用的材料與病人專屬的資料需要各自的存取範圍。 [Why multiplayer AI matters](https://academy.claude.com/courses/building-effective-human-agent-teams/why-multiplayer-ai-matters)

## 第 2 堂｜分清楚身分、記憶與脈絡

| 能力 | 課程案例中的作用 | 臨床延伸 |
| --- | --- | --- |
| 自己的身分與憑證 | 以 agent 的身分操作，權限止於工作範圍 | 依角色核發工具權限，保留可稽核的執行身分 |
| 共享記憶 | 延續先前已確認的目標、時程或限制 | 依版本保存已確認的流程規則 |
| 當前的共享脈絡 | 讀到團隊剛更新的決議，調整後續工作 | 從核可來源讀取最新政策或流程，並附上版本 |

Lantern 的例子裡，agent 能記住上線日期和凍結規則，也能讀到共享頻道新做的決策。即使有共享脈絡，它仍只能使用角色獲授權的資料。 [How multiplayer agents differ](https://academy.claude.com/courses/building-effective-human-agent-teams/how-multiplayer-agents-differ)

## 第 3 堂｜寫下共同目標和任務名冊

課程的產品上線案例用一個可衡量的目標對齊團隊，再替每項工作指定主責、協助者、執行頻率和查核方式。任務可由人負責、由 agent 起草再交人決定，或在核准範圍內委派給 agent。

**臨床延伸。** 門診維護共用衛教文件時，可以先把目標寫成「每份使用中的衛教文件都能查到核可版本與負責人」。再指定誰整理待更新清單、誰審稿，以及誰能發布。 [What a strong team looks like](https://academy.claude.com/courses/building-effective-human-agent-teams/what-a-strong-team-looks-like)

## 第 4 堂｜檢查團隊具不具備交接條件

可用五個問題盤點準備度。

1. 團隊能在適當的共享空間看到決議和進度嗎？
2. 人和 agent 的角色、任務及交接點已經寫下來了嗎？
3. 每個成員都能使用完成任務所需的工具嗎？
4. 交給人之前，有用判準、程式測試或另一個 agent 做前置檢查嗎？
5. 有清楚的共同目標，可以用來判斷下一步該做什麼嗎？

在醫院，流程負責人、資料負責人和臨床覆核者可能分屬不同部門。可以用兩份都標成最新版的衛教文件走一次交接，確認誰接到通知、誰核定要用哪份、更新結果在哪裡查看。 [Organizational checklist](https://academy.claude.com/courses/building-effective-human-agent-teams/organizational-checklist)

## 第 5 堂｜從一項重複工作開始

[![先委派小任務並逐次檢查，工作品質穩定後再調整覆核頻率或交付範圍。](/clinical/figures/gradual-delegation.webp)](/clinical/figures/gradual-delegation.webp)

課程把前兩週的起步措施拆成小步驟。先讓共用 agent 加入一個有共同工作的團隊，選一項固定、結果看得見的工作。讓已確認的決議和目標留在可存取的空間，起初每次都由人審閱。團隊接著寫下通過判準，把反覆解釋的操作整理成指示或 skill，每週回顧並依任務類型調整委派範圍。模型或流程改版後，重跑曾通過的工作。 [Practical ways to get started](https://academy.claude.com/courses/building-effective-human-agent-teams/practical-ways-to-get-started)

## 臨床延伸｜共用衛教文件的分工

| 角色 | 負責什麼 | 要交付什麼 |
| --- | --- | --- |
| Agent | 列出待更新文件、整理來源版本並起草差異 | 待覆核的變更及依據 |
| 前置檢查 | 檢查文件是否有負責人、版本和引用來源 | 缺漏清單及覆核提示 |
| 臨床審稿人 | 核對內容與適用對象 | 覆核結果及必要更正 |
| 發布負責人 | 依既有流程核可、更新共用版本 | 生效日期及可追溯的版本紀錄 |
| 資訊團隊 | 維護文件存取權限及異動紀錄 | 可回查的操作紀錄 |

文章另一項做法是把需要人工判斷的事項集中，附上來源及版本差異，讓同一位覆核者能一次處理相關問題。若有人發現現行文件需要緊急更正，就依既有流程立即交給發布負責人。

**實作補充。** Anthropic 的長任務指南示範把已完成事項與當前狀態寫進可交接的檔案，讓後續工作能接續。共用衛教例子可留下三項資訊：目前核可版本、還有哪些變更待覆核，以及誰接手。 [Anthropic 長任務交接實務](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents)
