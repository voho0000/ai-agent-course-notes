---
title: 執行環境與資料治理
---

# 第 5 堂｜問清楚資料落在哪裡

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

## 對照其他雲端的運行部件

![Azure、AWS、Google 的託管執行與工具配置比較](figures/03-cloud-mapping.png)

圖中第一列是 Azure 的部件分工。做跨平台比較時，按同一個工作逐項核對執行環境、工具入口、儲存、身分及觀測紀錄。具體落點與存取權限仍依部署設定而定。
