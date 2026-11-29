# 原始教材與圖解

## 臨床醫師版｜醫療 AI

新編筆記位於 [docs/clinical](../../docs/clinical)。以下採用公開課綱、講座、逐字稿和原始研究。登入後的教材依課程平台權限開啟。來源索引保留講義下載入口與可回查位置。

| 課程與筆記 | 原教材與延伸閱讀 |
| --- | --- |
| [臺灣智慧醫療學校｜醫療 AI 學程](../../docs/clinical/taiwan-medical-ai.md) | [官方學程](https://smarthealth.mohw.gov.tw/AIHealthcare) · [4-9 公開課綱](https://smarthealth.mohw.gov.tw/course/37fdf6a6-371e-41a6-a955-6305df962303) · [Duke Health 評估模板](https://healthaigovernance.duke.edu/abcds-oversight/abcds-oversight-process) · [DECIDE-AI 原文](https://www.bmj.com/content/377/bmj-2022-070904) |
| [AMA ChangeMedEd × 密西根大學｜Artificial Intelligence in Health Care](../../docs/clinical/ama-ai-health-care.md) | [官方系列](https://edhub.ama-assn.org/change-med-ed/pages/artificial-intelligence-health-care-series) · [第 3 單元 AI 用於診斷](https://edhub.ama-assn.org/change-med-ed/interactive/18855607) 的公開正文、學習目標與 Resources · [Stanford 臨床 AI 課綱](https://med.stanford.edu/ai-in-meded/resources-and-tools.html) |
| [AMA STEPS Forward｜AI Tools for Documentation](../../docs/clinical/ai-scribe.md) | [公開講座](https://edhub.ama-assn.org/steps-forward/video-player/18992111) 的 Video Transcript 與 Resources → Slides · [JAMIA 原始研究](https://pmc.ncbi.nlm.nih.gov/articles/PMC11756633/) |

圖與練習案例為筆記自編，診斷圖的數字為教學假設。

## 開發者版｜此前的四門課教材

原始 ZIP 包含改版前筆記、圖片、講義與個人學習用逐字稿，保存在本資料夾的 `Clinical_AI_Agent_Course_Notes_v2.zip`。這個資料夾位於網站建置根目錄之外。

| 課程 | 回查來源 |
| --- | --- |
| OpenAI Academy｜Agent 與工具編排 | [官方活動與回放](https://academy.openai.com/public/clubs/builders-etkn1/events/builder-bootcamp-agents-dnn3r6iuhf) · [49 頁參與者投影片](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf) |
| DeepLearning.AI × Arize｜Agent 評估 | [官方五模組學習站](https://learn.deeplearning.ai/courses/evaluating-and-improving-agentic-applications) · [筆記逐課連結](../../docs/developer/agent-evals.md)。影片、字幕與實作依課程帳號權限開啟。 |
| Microsoft｜從原型到上線 | [原文快照](microsoft/README.md) · [MIT 授權](microsoft/LICENSE) · [完整官方教材、圖檔及程式](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/8c4367c3df7138fa869c386fda70f9de89f23c75) |
| Anthropic｜人機團隊 | [官方五堂課](https://academy.claude.com/courses/building-effective-human-agent-teams) · [團隊實務文章](https://claude.com/resources/articles/building-effective-human-agent-teams) |

Microsoft 快照收錄指定提交的課程總覽及七堂英文原文，逐檔保留原始內容。文內若有相對連結指向程式或圖片，可從同一提交的完整教材開啟。

## 補充實作資料

- OpenAI｜[Agents SDK 人工核准及執行狀態](https://openai.github.io/openai-agents-js/guides/human-in-the-loop/)
- Arize｜[Phoenix 資料集評分器](https://arize.com/docs/phoenix/datasets-and-experiments/how-to-experiments/how-to-dataset-evaluators)
- Microsoft｜[Foundry 執行追蹤設定](https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/trace-agent-setup)
- Anthropic｜[長任務的工作與狀態交接](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents)

## 圖解編輯

[圖解繪製程式](render-diagrams.swift)使用 macOS 的 Swift 與 AppKit，輸出設計為 1240 × 720。可改文字與版面，再用 WebP 工具轉存網站圖檔。

```sh
scratch_dir=$(mktemp -d)
swift sources/clinical/render-diagrams.swift "$scratch_dir"
for image in "$scratch_dir"/*.png; do
  cwebp -quiet -lossless "$image" -o "docs/public/clinical/figures/$(basename "$image" .png).webp"
done
```
