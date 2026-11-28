---
title: 臨床醫師版
prev: false
---

# 臨床 AI Agent 課程筆記

給想理解、評估或導入 AI agent 的臨床醫師與醫療團隊。每門課各自回答一個問題，可以從你正在處理的工作開始讀。

## OpenAI｜哪些步驟該交給 agent？

[![三種任務型態：文字回答用聊天、已知步驟用固定流程、依工具結果決定下一步可用 agent。](/clinical/figures/orchestration-paths.webp)](./agent-orchestration.md)

先判斷任務適合聊天、固定工作流程，還是由 agent 根據工具結果決定下一步。需要使用工具時，課程說明如何定義輸入輸出、何時停止，以及哪些動作應先等人核准。 [閱讀工具編排筆記與圖解](./agent-orchestration.md)

## DeepLearning.AI × Arize｜怎麼知道 agent 真的做對了？

[![評估循環依序是觀察、建立基準、評估、改進。新失敗再納入下一輪。](/clinical/figures/evaluation-cycle.webp)](./agent-evals.md)

即使最後的回答合理，agent 也可能用錯工具、漏做核對，或在未確認前就行動。課程教你從執行紀錄找證據、把錯誤做成測試案例、驗證評分器，再用同一套案例比較改版前後。 [閱讀 Agent 評估筆記與圖解](./agent-evals.md)

## Microsoft｜原型怎麼變成能營運的服務？

[![部署前驗證任務與權限，部署後驗證真實請求，營運中追蹤錯誤並治理資料與工具。](/clinical/figures/production-checks.webp)](./microsoft-production.md)

部署後實際送出請求，確認服務、工具和權限仍能運作。課程也介紹如何選擇資料存放位置、管理工具版本，以及在錯誤發生後回查執行紀錄。 [閱讀部署與治理筆記及圖解](./microsoft-production.md)

## Anthropic｜團隊怎麼和共用 agent 一起工作？

[![共用衛教文件交接：agent 整理版本與來源，程式檢查缺漏，人覆核並發布。](/clinical/figures/team-handoffs.webp)](./human-agent-teams.md)

團隊共用 agent 時，要定義它看得到的資訊、負責的任務、覆核的人，以及遇到例外要交給誰。課程用共享工作區、任務名冊和逐步委派，把這些條件落實到日常工作。 [閱讀人機團隊筆記與圖解](./human-agent-teams.md)

各章附原始教材連結，**臨床延伸**為應用示例。技術實作與平台選型可查閱[開發者版](../developer/index.md)。
