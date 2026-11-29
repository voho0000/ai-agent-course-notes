---
title: 部署與上線測試
---

# 第 4 堂｜部署後實際送請求

第 2 堂用多個助理教交接，第 4 堂上線範例則用一個有工具的入職助理。它可以在同一個服務裡查員工資料或教材。畫面用 ChatKit，FastAPI 後端接到 Foundry 託管的 agent。選擇這個架構後，課程把測試分成兩段。

- **提交程式後。** 先檢查 Python 語法與 Markdown 連結。這段不需要連 Azure。
- **部署完成後。** 測試程式實際呼叫託管助理的 Responses endpoint，檢查回覆，再決定這個版本是否可用。

| 上線後試什麼 | 院內流程助理的通過條件 |
| --- | --- |
| 正常查詢 | 問「這項檢查怎麼申請？」能找到核可指引並回傳連結。 |
| 有授權與無授權 | 同一筆示意申請，有權者可查進度，無權者收到清楚的拒絕結果。 |
| 跨輪接續 | 第一輪問檢查 A，第二輪問「那要找誰？」仍查 A 的承辦窗口。 |
| 查無、逾時或工具異常 | 回報查詢狀態，讓人知道要重試、改查哪裡或改走人工流程。 |

**讀結果的順序。** 請求沒到服務，先查端點與部署設定。請求到了但讀不到工具，查執行身分與下游權限。拿到資料才答錯，再回第 3 堂找工具回傳與模型答案的差異。

::: details 跟做｜課程的部署與測試檔

原課提供 `azd agent deploy`，也示範容器搭配 Azure Container Registry 的部署方式。測試清單在 `hosted-agent/tests/smoke-tests.json`，包括可達性、員工查詢、離題處理和多輪對話。多輪測試用 `previous_response_id` 接起前一輪的回覆。

在 GitHub Actions 裡，靜態檢查和需要 Azure 的測試是不同工作。後者用 OIDC 登入，課程範例為執行身分在 Foundry 專案層授權。 [原課第 4 堂與部署步驟](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-4-agentdeployment)

:::
