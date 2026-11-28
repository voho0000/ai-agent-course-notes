---
title: Anthropic｜人機團隊
---

# Anthropic｜建立人機團隊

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

**臨床延伸。** 診前摘要的共同目標可以寫成「在看診前提供可回查來源的診前草稿，減少醫師找資料的時間」。把**從開啟資料到覆核完成的時間**和**關鍵遺漏與錯配**一起量測。先訂誰能判定品質達標，再決定是否擴大委派。 [What a strong team looks like](https://academy.claude.com/courses/building-effective-human-agent-teams/what-a-strong-team-looks-like)

## 第 4 堂｜檢查團隊具不具備交接條件

可用五個問題盤點準備度。

1. 團隊能在適當的共享空間看到決議和進度嗎？
2. 人和 agent 的角色、任務及交接點已經寫下來了嗎？
3. 每個成員都能使用完成任務所需的工具嗎？
4. 交給人之前，有用判準、程式測試或另一個 agent 做前置檢查嗎？
5. 有清楚的共同目標，可以用來判斷下一步該做什麼嗎？

在醫院，流程負責人、資料負責人和臨床覆核者可能分屬不同部門。用一筆例外案例走一次交接，確認遇到查詢失敗或資料矛盾時，誰收件、誰決定、結果會回到哪裡。 [Organizational checklist](https://academy.claude.com/courses/building-effective-human-agent-teams/organizational-checklist)

## 第 5 堂｜從一項重複工作開始

課程把前兩週的起步措施拆成小步驟。先讓共用 agent 加入一個有共同工作的團隊，選一項固定、結果看得見的工作。讓已確認的決議和目標留在可存取的空間，起初每次都由人審閱。團隊接著寫下通過判準，把反覆解釋的操作整理成指示或 skill，每週回顧並依任務類型調整委派範圍。模型或流程改版後，重跑曾通過的工作。 [Practical ways to get started](https://academy.claude.com/courses/building-effective-human-agent-teams/practical-ways-to-get-started)

## 臨床延伸｜一份診前摘要的交接名冊

| 角色 | 負責什麼 | 要交付什麼 |
| --- | --- | --- |
| Agent | 依授權查詢、整理草稿、標示缺漏與衝突 | 草稿與可回查來源 |
| Verifier | 依固定規則或經驗證的判準檢查 | 問題欄位、證據與覆核提示 |
| 醫師 | 核對例外、作臨床判斷、決定是否採用與簽署 | 覆核結果及必要更正 |
| 資訊團隊 | 維護工具、權限及執行紀錄，追查失敗 | 可重現的紀錄、修復與驗證結果 |
| 流程負責人 | 維護共同目標、工作名冊與導入決策 | 定期查看品質和覆核負擔，決定委派範圍 |

文章另一項做法是把需要人工判斷的事項集中，附上足夠脈絡，讓同一位覆核者能一次處理相關問題。套用到診前摘要時，可把來源衝突或高影響缺漏列在覆核區，讓醫師直接回查，並留下誰接手與處理結果。對於有時效的例外，則按工作流程即時交接。
