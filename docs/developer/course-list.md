# 2026 AI Agent 課單｜開發者版

整理日期：2026-11-28。優先收錄 2026 年 6 月起開課、推出或近期更新的教材。活動日期與課程更新分別標示。

**建議順序：OpenAI Builder Bootcamp → DeepLearning.AI × Arize → Microsoft Zero to Production。** 依序練習工作流程、評估與正式部署。

## 課程清單

| 平台 | 課程與時間 | 建議重點 |
|---|---|---|
| Anthropic／Claude | [Claude Platform 101](https://academy.claude.com/courses/claude-platform-101)，約 1.5 小時。新 Claude Academy 於 8/20 推出。 | 先手寫 agent loop，再用 SDK 的 Tool Runner 簡化，接著串 Skills 和 MCP。做 guideline → CDSS pack 可加看約 1 小時的 [Introduction to agent skills](https://academy.claude.com/courses/introduction-to-agent-skills)。[平台公告](https://claude.com/blog/anthropics-approach-to-teaching-and-learning-ai) |
| OpenAI | [Builder Bootcamp: Agents 錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31)，8/26 開課，約 1 小時。[課程投影片](https://academy.openai.com/public/clubs/builders-etkn1/events/builder-bootcamp-agents-dnn3r6iuhf) | 用 Python 客服 agent 串起工具呼叫、路由、handoff、guardrails、tracing 和 evals。 |
| Google／Kaggle | [5-Day AI Agents Intensive 自學版](https://www.kaggle.com/learn-guide/5-day-agents-vibecoding)，6/15–19 開課。 | 工具、API、多 agent、記憶、評估、安全與部署。想直接用 Google ADK 寫程式，可搭配近期更新的 [Google Skills ADK 路徑](https://www.skills.google/paths/3545)，共 6 個學習活動。 |
| Microsoft | [Building AI Agents from Zero to Production](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production)，7/14 官宣，7 堂，有 Python 範例。 | 建議看第 3 堂 evals、第 5 堂正式部署與治理、第 6 堂工具集中管理。教材公開，實作用到 Azure 資源，可能費用另計。[課程公告](https://techcommunity.microsoft.com/blog/AzureDevCommunityBlog/building-ai-agents-from-zero-to-production/4536529) |
| DeepLearning.AI × Arize | [Evaluating and Improving Agentic Applications](https://community.deeplearning.ai/t/new-course-enroll-in-evaluating-and-improving-agentic-applications/896149)，11/4 推出。 | 從 trace 建立測試集、檢查工具及步驟、驗證 LLM judge，再把失敗案例加入回歸測試。適合拿同一批合成病例比較不同 agent。 |
| DeepLearning.AI × LangChain | [Loop Engineering with LangChain Deep Agents](https://community.deeplearning.ai/t/new-course-enroll-in-loop-engineering-with-langchain-deep-agents/895960)，10/28 推出。 | 學長任務的驗證迴圈。可用於 CDSS pack 產製，讓 agent 依事先定好的條件檢查輸出，再決定是否修正。 |
| AWS | [Building Agentic AI with Amazon Bedrock AgentCore](https://aws.amazon.com/blogs/training-and-certification/build-deploy-and-harden-ai-agents-three-new-aws-jam-experiences-now-available/)，9/30 推出。 | AWS Jam 活動，有 12 個挑戰，涵蓋 Runtime、Gateway、Memory、IAM 資料隔離、MCP 與故障排查。適合比較 AWS 和 Azure 的治理方式。 |
| Stanford Online | [Agentic AI](https://learn.stanford.edu/Google-AgenticAI.html)，9 月開放報名。 | 系統性補 test-time scaling、規劃、長期記憶、工具使用與評估。Professional 版本有程式作業與小型 agent 實作。[Stanford 課程介紹影片](https://www.youtube.com/watch?v=gToAPOlQwBk) |

## Claude Code／Codex 開發自動化

- **Claude Code in action**，約 1 小時。練習長時間工作階段的設定、引導與驗證。[Claude Academy 課程集](https://academy.claude.com/collections/build-with-claude)
- **Codex Bootcamp 301**，10/7 開課。看 subagents、權限與 Codex SDK，適合用在跨 repo 工作及 PR 審查流程。[錄影](https://academy.openai.com/public/videos/codex-bootcamp-301-advanced-automation-2026-10-07)
