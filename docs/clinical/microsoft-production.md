---
title: Microsoft｜從原型到上線
---

# Microsoft｜從原型到上線

院內助理在測試時能找到檢查申請流程，一上線卻讀不到指引。可能是部署身分拿不到權限，也可能是助理選錯工具。**這門課從設計任務開始，一路做到部署、驗證和維護。** 原課以新進開發者的入職助理示範。以下也用院內流程查詢助理作對照。

[![從部署前的任務與工具驗證，走到部署後的冒煙測試，以及營運期間的資料與工具治理。](/clinical/figures/production-checks.webp)](/clinical/figures/production-checks.webp)

## 第 1 堂｜把使用情境拆成任務、工具、成果

新人問「加入團隊後要先做什麼？」課程把這個大問題拆成三種任務。每一種都寫下**輸入、可用工具和合格的結果**，後面才能照著實作和驗收。

| 新人想做什麼 | 工具或資料 | 怎樣算完成 |
| --- | --- | --- |
| 找到同事與團隊資訊 | 員工名錄與組織資料 | 能回答某人的部門、職務等可查核資訊 |
| 挑第一個合適的任務 | GitHub MCP 查近期提交與未結案議題 | 根據開發經驗推薦 1–3 個議題，並說明理由 |
| 找教材和程式範例 | Microsoft Learn MCP 和 Code Interpreter | 給相關教材連結，必要時交給程式助理做小範例 |

**臨床延伸。** 同一句「幫我查申請」可能是想知道流程，也可能是在查特定個案的進度。查流程要讀核可指引，回覆附文件版本。查進度要有申請單識別與適當授權，回覆附查詢時間。驗收時各寫一題，另外保留一題模糊請求，檢查助理會不會先問清楚。

課程稱這一層工作為 **context engineering**。實際上就是定義某項工作開始時要提供哪些資料、給哪些工具，以及把哪些結果交給下一步。 [原課第 1 堂](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-1-agent-design)

## 第 2 堂｜把各個角色先跑通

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

## 第 3 堂｜用三層機制看品質

助理回覆「這項檢查由 A 部門承辦」。**先查三件事。** 服務是否能回答？它查到什麼？回答是否符合來源？課程用三種檢查各自回答一題。

| 檢查 | 看什麼 | 遇到問題時能回答什麼 |
| --- | --- | --- |
| 上線後快速測試（smoke test） | 服務可達、基本功能能回應 | 部署後能不能使用？ |
| 執行紀錄（trace） | 用了什麼工具、送出哪些引數、回傳了什麼 | 問題在哪一步開始？ |
| 品質評估（evaluation） | 回覆和工具行為是否符合判準 | 這版做對多少，與上一版差在哪裡？ |

### 原課怎麼送出一批評估

1. 跑一次入職工作流程，保留每個助理產生的 `response_id` 和對話識別。
2. 確認預期的助理確實被呼叫，再取回記錄好的回覆。評的是剛才那次執行。
3. 把這些回覆 ID 送進 Foundry 的評估執行。完成後從 `report_url` 查看各筆結果。

| 原課的評分項目 | 院內查詢示例 |
| --- | --- |
| Relevance（切題） | 使用者問承辦部門，回答有提供部門。 |
| Groundedness（有依據） | 回答的部門能對到最新核可文件。 |
| Tool-call accuracy（工具呼叫正確） | 助理查了指引庫，查詢傳的是正確的項目或院區。 |
| Tool-output utilization（使用工具結果） | 工具回傳 B 部門，回覆確實採用了這筆結果。 |

如果查詢結果是 B，助理卻答 A，先看工具結果是否有交給模型。若工具一開始就拿到舊指引，先修資料或查詢，再重跑評估。Foundry 可連接 Application Insights 收集執行紀錄。用示例資料測一次，確認能按回覆找到工具呼叫、耗時與錯誤，也查清楚哪些輸入輸出會被收集。 [原課第 3 堂](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-3-agent-evals) · [Foundry 追蹤設定](https://learn.microsoft.com/en-us/azure/foundry/observability/how-to/trace-agent-setup)

## 第 4 堂｜部署後實際送請求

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

## 第 5 堂｜問清楚資料落在哪裡

同一則對話可以在 Foundry 執行，歷史存在 Cosmos DB，上傳的檔案存在 Azure Storage，搜尋索引又在 Azure AI Search。這堂課先把兩個設定分清楚。

[![Hosted Agent 提供執行、擴展、身分與觀測。Capability Host 設定對話歷史、檔案與向量索引的儲存位置。](/clinical/figures/runtime-and-storage.webp)](/clinical/figures/runtime-and-storage.webp)

| 要做的決定 | 課程的設定 | 怎麼驗證 |
| --- | --- | --- |
| 程式在哪裡執行、用哪個身分？ | Hosted Agent 提供執行環境和執行身分 | 用實際部署的助理送請求，查看執行身分能讀到哪些工具 |
| 對話、檔案與索引存到哪裡？ | Basic 由服務管理儲存。Standard 透過 Capability Host 指定資源 | 用合成資料跑一輪，確認各種資料出現在預期的資源 |
| 哪些工具需要再問人？ | 逐一檢查 Hosted MCP server 與 `approval_mode` | 比對工具呼叫被核可、拒絕及尚未核准時的結果 |

課程的 Standard 範例先設**帳號層**，再設**專案層**的 Capability Host。專案要明確接上自己的資源連線。切換設定前，也要確認原本的對話與上傳檔案能否繼續讀。

::: details 工程補充｜課程的三種儲存連線

- `threadStorageConnections` 指到 Azure Cosmos DB，保存課程所示的對話資料。
- `storageConnections` 指到 Azure Storage，存放上傳檔案。
- `vectorStoreConnections` 指到 Azure AI Search，儲存檢索用的向量。

另列出模型請求、工具流量與執行紀錄各自的資料流向。呼叫工具的核准條件要另外設定及測試。 [原課第 5 堂](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-5-hosted-agents-production)

:::

## 第 6 堂｜共用工具也要能分開授權

三個助理都要讀院內指引。若每個助理各接一條連線，換憑證要改三次，加一個工具也要逐一確認。**Foundry Toolbox 是一個集中定義工具、連線和版本的資源。** 助理接同一個 MCP 入口，就能查看該 Toolbox 版本提供哪些工具。原課把第 4 堂寫死的 Microsoft Learn MCP 連線改接到 Toolbox。

### 先做一個版本，再接到助理

1. **建版本。** 在 Foundry 建 `agent-tools`，放入已核可的查詢工具。設定用途說明，讓模型知道什麼時候用。下游服務的憑證放在 Foundry connection，工具設定引用這個連線。
2. **先看工具清單。** 用 MCP 用戶端連到指定版本，查 `tools/list`。核對工具名稱、說明和參數，再實際跑一筆測試。
3. **接助理。** 原課的 `toolbox_agent.py` 從 `TOOLBOX_ENDPOINT` 讀入連線。設成 consumer 入口後，助理跟隨 Toolbox 的預設版本。

### 兩種網址決定誰先看到新版

[![正式助理使用 consumer 端點跟隨預設版本。測試助理使用 developer 端點固定測 v2。通過後才把預設從 v1 切到 v2。](/clinical/figures/toolbox-versions.webp)](/clinical/figures/toolbox-versions.webp)

| 使用者 | 路徑，接在 Foundry 專案 URL 後 | 會接到哪個版本 |
| --- | --- | --- |
| 正式助理 | `/toolboxes/{name}/mcp?api-version=v1` | 跟隨 `default_version` |
| 測試或開發者 | `/toolboxes/{name}/versions/{version}/mcp?api-version=v1` | 固定接指定版本 |

**試想指引工具在 v2 新增必填的「院區」。** 先用 v2 端點測新版。檢查舊助理會不會提供院區、跨院區時是否查對、輸出格式是否相容。通過才切換 `default_version`。使用 consumer 入口的助理下次就會拿到 v2，原本的入口及程式可沿用。若發現相容性問題，課程的版本機制讓你把預設切回仍可使用的 v1。下游系統若也改過介面，需另外確認舊版工具仍能運作。 [Toolbox 版本管理](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/toolbox) · [Hosted Agent 使用 Toolbox](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/use-toolbox-hosted-agent)

### 有權連到 Toolbox，下一關是用工具的權限

| 問題 | 要檢查的地方 |
| --- | --- |
| 誰能管理版本、誰能呼叫入口？ | Foundry 專案角色。分清楚版本維護者、實際執行的 agent 身分與用戶。 |
| 工具用誰的身分去存取下游服務？ | Toolbox 連線可使用服務身分、共用憑證或代入使用者身分。若資料按人分權，要確認下游看到的身分符合設計。 |
| 這一次呼叫需不需要人核准？ | 依工具設定核准條件。例如查共用指引和寫回草稿可以走不同流程。由下游服務檢查真正的寫入權限。 |

工具層也可以有輸入輸出政策。驗收時測一筆**允許讀指引但無權寫回**的情境，再查下游有沒有真的收到寫入請求。這能驗證「看得到工具」「有權呼叫」與「已完成寫入」是不同事件。 [原課第 6 堂](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/lesson-6-toolbox) · [Toolbox 身分驗證](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/tool-authentication)

::: details 跟做｜切換 v1 與 v2

依原課先在 Foundry 建好工具版本並設定 `TOOLBOX_ENDPOINT`，再執行 `python lesson-6-toolbox/toolbox_agent.py`。程式以 `get_mcp_tool(..., url=toolbox_endpoint)` 接入 Toolbox。

建 v2 後，先用指定版本的入口驗收，並確認 consumer 仍跟隨 v1。核准切換 v2 後，在同一個助理上重跑兩題，檢查版本確實改變、舊題仍有結果。目前 Microsoft Learn 另提供 `FoundryToolbox` 的託管助理範例，會把每筆請求的執行識別傳給 Toolbox。 [原課助理範例](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/blob/8c4367c3df7138fa869c386fda70f9de89f23c75/lesson-6-toolbox/toolbox_agent.py) · [Microsoft Learn 託管範例](https://learn.microsoft.com/en-us/azure/foundry/agents/how-to/tools/use-toolbox-hosted-agent)

:::

## 第 7 堂｜何時要跨服務委派

假設院內助理收到「整理本週檢驗資料的欄位缺漏，交付一份資料品質報告」。它可以自己查這週的統計，也可以把整份報告交給資料團隊獨立運行的助理。**選擇做法前，先寫下要交接的是資料、角色，還是一項需要跟進的任務。**

| 做法 | 適合的工作 | 呼叫端要掌握什麼 |
| --- | --- | --- |
| 工具呼叫，例如經 MCP 查資料 | 取一項明確結果，例如各欄位缺漏數 | 工具參數、結果格式、錯誤 |
| 應用程式內 handoff | 由同一組程式部署的助理接手，例如從查教材交給程式助理 | 交接條件、要帶的資料、交回結果的方式 |
| Agent-to-Agent（A2A） | 請獨立部署的服務接整項工作，例如生成資料品質報告 | 遠端能力與身分、任務可否追蹤、產物與失敗怎麼回報 |

### 一次遠端委派，要交換哪些資料？

[![呼叫端先發現遠端助理會做什麼，再送出具範圍的任務，接收任務狀態，最後收取產物或錯誤。](/clinical/figures/a2a-task-lifecycle.webp)](/clinical/figures/a2a-task-lifecycle.webp)

1. **讀 Agent Card。** 卡片說明服務位置、版本、驗證方式和支援的能力（skills）。先確認對方能做「欄位缺漏報告」、可接哪種輸入。
2. **送需求及範圍。** 傳資料集識別、日期範圍與輸出要求。例如請它回傳各欄位的分母、缺漏數與統計期間。這些業務欄位是雙方定的交付約定。
3. **讓遠端執行。** 若以非同步任務處理，呼叫方保留 task ID，之後查進度或接收更新。簡短的工作也可直接回訊息，依遠端實作而定。
4. **收結果。** 已完成時取得產物（artifact），例如欄位缺漏表。失敗或需補資料時，呼叫端會收到對應狀態，再決定怎麼告訴使用者或請人補資料。 [A2A 協定規格](https://a2a-protocol.org/latest/specification/)

**用一筆示意結果驗收。** 呼叫端送出「查示範資料集本週的採檢時間欄位」，收到任務識別 `demo-017`。完成後回傳「本週共 25 筆，採檢時間缺漏 4 筆」。即使狀態已完成，呼叫端仍要確認產物包含**資料集、統計期間、分母和缺漏數**，才能交付給使用者。

### 原課實際跑了兩個程式

- **伺服器 `a2a_server.py`。** 把程式助理交給 `A2AExecutor`，用 Agent Card 宣告「產生程式範例」。範例以記憶體保存任務，重啟時不保留任務狀態。
- **用戶端 `a2a_client.py`。** 用 `A2AAgent` 連到這個服務，送一個請求，再讀回應。先只測一個遠端助理，之後才把它接進多角色的分流流程。 [原課第 7 堂與兩端程式](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/8c4367c3df7138fa869c386fda70f9de89f23c75/lesson-7-multi-agent-a2a)

::: details 跟做｜本機先看 Agent Card，再送一個任務

依原課安裝套件、設定模型及 Foundry 專案後，進到第 7 堂資料夾。第一個終端執行 `python a2a_server.py`，瀏覽 `http://localhost:9000/.well-known/agent-card.json` 查看卡片內容。第二個終端執行 `python a2a_client.py "Write a Python function that reverses a string."`。原課在同一台電腦啟動兩個程序，已能檢查服務間的呼叫。實作新版 SDK 時，可一併核對官方託管與探索文件。 [Microsoft Learn｜A2A 伺服器](https://learn.microsoft.com/en-us/agent-framework/integrations/a2a) · [A2A 用戶端](https://learn.microsoft.com/en-us/agent-framework/agents/providers/agent-to-agent)

:::

### 遠端做不完時，怎麼接回來？

| 發生什麼事 | 呼叫端要怎麼處理 |
| --- | --- |
| 等到逾時，手上已有 task ID | 先查同一項任務是否還在執行，避免重送後同一份報告做兩次。 |
| 任務回失敗或缺資料 | 把狀態與缺什麼傳回協調者。可先交已有的查詢結果，另將報告標成未完成。 |
| 上游改了輸入欄位或產物格式 | 依服務／能力版本測舊客戶端，破壞相容性的變更要有遷移方式。 |
| 想回查誰看過資料、錯在哪一步 | 服務端驗證身分與權限，兩端保留關聯的執行紀錄與 task ID。Agent Card 上列出驗證方式，由服務實際執行授權。 |

最實用的驗收是做一次**成功、逾時與沒有權限**的交接。成功時能拿到可採用的產物，逾時知道如何查原任務，沒有權限時停止傳送資料並回報原因。正式部署再決定任務要保存多久、可讓誰取消或重試，以及遠端模型的成本由誰負責。

## 對照原課

本章依七堂官方 GitHub 教材整理。院內例子和測試題是課程概念的延伸。前四堂另有繁中翻譯。 [完整官方課程版本](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/8c4367c3df7138fa869c386fda70f9de89f23c75) · [繁中教材](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/translations/zh-TW)
