# 開發者版

9 門主課與 6 項補充教材，涵蓋 agent 執行、工具、狀態、評估、部署與 CI/CD。每章附原課入口與教材範圍。更新於 2026 年 12 月 4 日。

![各課程的主要使用情境](figures/01-course-map.png)

## 九門主課

| 課程筆記 | 適合解決的問題 | 可核對的教材 |
|---|---|---|
| [01 · Claude Platform 101](claude-platform.md) | 想看 Messages API、手寫迴圈、工具、脈絡管理和託管 agent 怎麼接 | 13 堂公開逐課入口與核心示範 |
| [02 · OpenAI Builder Bootcamp: Agents](openai-builder-bootcamp.md) | 想看一個系統如何把 agent loop、核准、工具編排與評估串起來 | 官方 49 頁逐頁對照、英文原圖頁碼與回放入口 |
| [03 · Google × Kaggle](google-kaggle.md) | 想從五天的規格、工具、記憶、評估與部署看完整開發週期 | 2026 六月班官方每日課綱，搭配公開 ADK 文件 |
| [04 · Microsoft Zero to Production](microsoft-foundry.md) | 想看 Azure Foundry 如何把 agent 部署、稽核和管理工具 | 七堂分頁，對照公開文字講義與程式 |
| [05 · DeepLearning.AI × Arize](agent-evals.md) | 想建立 trace、評估集、grader 與回歸系統 | 五個獨立模組、官方課程入口與延伸工作坊 |
| [06 · DeepLearning.AI × LangChain](loop-engineering.md) | 想看長任務的驗證、事件驅動與持續改進 | 官方課程公告、公開章節紀錄、LangChain 文件 |
| [07 · AWS AgentCore Jam](aws-agentcore.md) | 想理解 Runtime、Gateway、Memory、IAM 與觀測 | 12 關公開技術範圍，搭配 AWS 官方服務文件 |
| [08 · Stanford Online Agentic AI](stanford-agentic-ai.md) | 想理解 test-time scaling、驗證、記憶和長任務評估 | 2026 Professional 公開主題，加讀公開的 2025 CS329A 課表 |
| [09 · Anthropic｜建立人機團隊](human-agent-teams.md) | 想讓共用 agent 找到決議、按角色分工並逐步擴大委派 | 五堂、課程演練與官方團隊實務文章 |

## 六項補充教材

| 筆記 | 主要差異 |
|---|---|
| [10 · Claude Agent Skills](claude-skills.md) | 6 堂。把操作知識、參考、驗證程式和版本當成可重用能力 |
| [11 · Google Skills ADK 路徑](google-adk.md) | 從 Python／YAML、執行、工具到 Session、State 與 Memory |
| [12 · Claude Code in action](claude-code.md) | 9 堂。長時間控制、CLAUDE.md、hooks、headless、GitHub 和驗證 |
| [13 · Codex Bootcamp 301](codex-bootcamp.md) | 進階場。計畫、工作範圍、subagents、exec、SDK 與 CI/PR |
| [14 · OpenAI Builder Bootcamp: Production & Optimization](openai-production-optimization.md) | 上線前後怎麼在準確度、延遲、成本之間取捨。延遲拆解、prompt caching、Batch 與算力方案 |
| [15 · Anthropic｜Demystifying evals for AI agents](anthropic-agent-evals.md) | 文章。評估的名詞、三種評分器、四類 agent 的評法、從零開始的九個步驟 |

## 怎麼比較

| 決策 | 可以對照的課程 | 主要比較維度 |
|---|---|---|
| 自己做 loop，或選 SDK／managed runtime | Claude 101、OpenAI Bootcamp、Microsoft、AWS | 控制權、狀態管理、人工核准、可觀測性 |
| 工具、Skill、agent 分工與跨服務 | Google 五日班、Google ADK、Claude Skills、Microsoft A2A | 工具契約、技術介面、權限、狀態及責任 |
| 測完一個答案，還是評完整工作 | Arize、LangChain、Microsoft、Stanford | 來源、路徑、完成度、評分可靠度、回歸 |
| 長任務怎麼驗收及進入 CI | Claude Code、Codex Bootcamp | 固定輸入版本、權限、結構化產物、人工放行 |
| 雲端部署怎麼比較 | Microsoft、AWS、Google ADK | 執行面、工具接入、儲存、身分與追蹤 |

![業務規則與平台執行層的對照](figures/02-runtime-control.png)

![Azure、AWS 與 Google 功能位置比較](figures/03-cloud-mapping.png)

圖中的 Google Agent Runtime 即較早教材使用的 Vertex AI Agent Engine。 [Google 官方產品名稱對照](https://docs.cloud.google.com/gemini-enterprise-agent-platform/release-notes)

**圖表來源。** 本包比較圖是依教材整理的跨課程解說。OpenAI 投影片的英文原圖保留官方頁碼直連。各篇的「教材範圍」說明讀到的資料層級，登入後的影片、逐字稿及封閉實作未納入查讀範圍。

[原開發者課單](course-list.md)
