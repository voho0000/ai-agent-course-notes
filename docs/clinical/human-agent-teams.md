---
title: Anthropic｜人機團隊
---

# Anthropic｜建立人機團隊

衛教資料夾裡有兩份都寫著「最新版」的文件。如果每個人各自問 AI，可能會拿到不同答案。共用 agent 需要知道**哪份是核可版、由誰審稿，以及遇到衝突交給誰**。

[![院內衛教文件的交接示例。Agent 整理文件與來源，程式檢查欄位，人覆核並發布核可版本。](/clinical/figures/team-handoffs.webp)](/clinical/figures/team-handoffs.webp)

圖中是臨床示例。原課用準備推出產品的 Lantern 團隊，說明共用 agent 如何加入日常工作。

## 第 1 堂｜讓決議能被團隊找到

把核可版本、生效日和更新負責人放在團隊查得到的地方。新人和 agent 查同一處，就能用同一份資料。院內共用材料與個別病人資料可分開授權。 [Why multiplayer AI matters](https://academy.claude.com/courses/building-effective-human-agent-teams/why-multiplayer-ai-matters)

## 第 2 堂｜分清楚身分、記憶與脈絡

新版本今天核可。要讓 agent 用對文件，得同時確認它**能讀哪裡、記得哪套規則、看得到今天的變更**。

| 能力 | 課程案例中的作用 | 臨床延伸 |
| --- | --- | --- |
| 自己的身分與憑證 | 以 agent 的身分操作，權限止於工作範圍 | 依角色核發工具權限，保留可稽核的執行身分 |
| 共享記憶 | 延續先前已確認的目標、時程或限制 | 依版本保存已確認的流程規則 |
| 當前的共享脈絡 | 讀到團隊剛更新的決議，調整後續工作 | 從核可來源讀取最新政策或流程，並附上版本 |

[原課第二堂｜How multiplayer agents differ](https://academy.claude.com/courses/building-effective-human-agent-teams/how-multiplayer-agents-differ)

## 第 3 堂｜寫下共同目標和任務名冊

先把目標寫成大家能檢查的一句話，例如「每份使用中的衛教文件都能查到核可版本與負責人」。再把工作分給人或 agent，寫下誰整理待更新清單、誰審稿、誰核可發布。 [What a strong team looks like](https://academy.claude.com/courses/building-effective-human-agent-teams/what-a-strong-team-looks-like)

## 第 4 堂｜檢查團隊具不具備交接條件

用「兩份都寫最新版」試走一次交接。團隊應該知道誰先接到通知、誰決定採用哪份，以及最後在哪裡查到結果。

::: details 原課的五個準備度問題

1. 團隊能在適當的共享空間看到決議和進度嗎？
2. 人和 agent 的角色、任務及交接點已經寫下來了嗎？
3. 每個成員都能使用完成任務所需的工具嗎？
4. 交給人之前，有用判準、程式測試或另一個 agent 做前置檢查嗎？
5. 有清楚的共同目標，可以用來判斷下一步該做什麼嗎？

[Organizational checklist](https://academy.claude.com/courses/building-effective-human-agent-teams/organizational-checklist)

:::

## 第 5 堂｜從一項重複工作開始

[![先委派小任務並逐次檢查，工作品質穩定後再調整覆核頻率或交付範圍。](/clinical/figures/gradual-delegation.webp)](/clinical/figures/gradual-delegation.webp)

例行工作可以從**每週整理待更新的衛教清單**開始。第一週由人逐筆看版本和負責人是否正確。遇到錯誤，就寫下下次檢查的規則。品質穩定後，可調整這項清單的覆核頻率。當模型或規則改版，再拿先前通過的工作重測。 [Practical ways to get started](https://academy.claude.com/courses/building-effective-human-agent-teams/practical-ways-to-get-started)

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

## 對照原課

[Claude Academy 課程](https://academy.claude.com/courses/building-effective-human-agent-teams) · [Anthropic 團隊實務文章](https://claude.com/resources/articles/building-effective-human-agent-teams)
