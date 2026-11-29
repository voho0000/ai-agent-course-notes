---
title: 實作角色與交接
---

# 第 2 堂｜把各個角色先跑通

課程用 **Microsoft Agent Framework** 把三項工作做成可獨立執行的助理。先在各自的本機測試畫面（DevUI）問一題，確認工具真的會被呼叫。之後再由協調者分流，排查時就知道問題出在單一工具，還是出在交接。

| 原課示範 | 要看哪件事 |
| --- | --- |
| `employee-search-agent.py` | File Search 從員工向量庫找到對的人。名字相似或查無時，能交代結果。 |
| `task-recommendation-agent.py` | GitHub MCP 有拿到開發者近期活動及議題。推薦理由應對得回這兩份資料。 |
| `azure-learning-agent.py`、`coding-agent.py` | 一個找教材，另一個做程式範例。分別測來源連結和產出的程式。 |
| `agent-orchestration.py` | 同一則請求同時需要教材和程式時，觀察誰接手，以及前一步結果有沒有帶過去。 |

**讀一次交接。** 新人說「找一篇教材，並寫一小段範例」。先讓研究助理查資料、交出教材連結，再把問題及連結交給程式助理。若結果沒引用原資料，檢查交接時實際傳了哪些內容。

::: details 跟做｜在原課環境跑員工搜尋

用 `az login` 登入有權限的 Azure 帳號，依原課設定 Foundry 專案端點 `FOUNDRY_PROJECT_ENDPOINT` 和模型部署名稱 `FOUNDRY_MODEL`。從課程 repo 根目錄執行下列步驟，先將建好的員工資料庫 ID 填進 `VECTOR_STORE_ID`，再啟動搜尋範例。

```sh
python lesson-2-agent-development/setup_vector_store.py
python lesson-2-agent-development/employee-search-agent.py
```

開啟程式印出的 DevUI。先查一位示範名錄有的人，再查一位名錄沒有的人。GitHub 任務推薦範例另外需要 GitHub 憑證。 [原課第 2 堂與完整設定](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-2-agent-development)

:::
