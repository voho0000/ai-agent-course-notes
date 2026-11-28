# Google Skills｜Develop Agents with ADK

**教材範圍**：Google Skills 路徑頁顯示 6 個活動。第一個實作課的公開頁列出 Python、YAML 與多種執行方式。其他能力用公開路徑描述與 ADK 官方文件展開。登入後的逐項題目、評分及 badge 驗證未取得。 [官方學習路徑](https://www.skills.google/paths/3545) · [第一門實作課](https://www.skills.google/paths/3545/course_templates/1563) · [ADK 文件](https://adk.dev/)

## 從第一個 agent 到可追蹤的執行

ADK 將 agent 的模型、指示、工具與執行規則放到同一個定義。Python 適合使用自有工具、動態條件與現有程式整合。YAML 用宣告式方式呈現配置，適合清楚閱讀模型與 agent 連接。選擇格式也要看部署、SDK 能力及產品版本。兩者都需要能在改動後重現同一個輸入的行為。

開發時可用 CLI 或 Web 介面查看模型事件與工具執行，接到自己的入口時可用 API 或 runner。早期排查應先看工具是否被註冊、實際傳入什麼、模型選了哪個工具。模型呼叫成功與工具完成要有各自狀態。 [ADK 官網](https://adk.dev/)

## 模型型 agent 與 workflow primitives

| 模式 | 行為 | 資料與順序 |
|---|---|---|
| LLM agent | 依脈絡與指示選工具或分流 | 具彈性，透過事件和評估確認行為 |
| Sequential | 串起已知相依的步驟 | 上一步先完成，再進入下一步 |
| Parallel | 同時啟動多個獨立步驟 | 最後由明確步驟整合，避免爭用同一欄位 |
| Loop | 重複子流程，直到條件成立或額度用盡 | 必須能區分成功、需回饋、超出限制及其他停止原因 |

Agent 的模型型決策和 deterministic 的工作流程可以混用。例如資料已知有三路查詢，平行取數後再由 LLM 整理。若查詢期間需視第一路回覆重設，才適合在該節點由模型選下一步。課程公頁證實有 agent 邏輯配置，表內的 workflow 型別來自公開 ADK 文件。

## Session、State 與 Memory

**Session** 是特定對話或工作歷程。**State** 是該會話中供工具和 agent 共用的資料，包括當前步驟或中繼結果。**Memory** 用於跨會話取回資訊。模型的 context window 是當輪真正讀到的內容。資料能存下來不代表它會出現在當輪 prompt，所以讀入位置和範圍要能追查。

如需跨裝置或服務重啟可接續，配置持久會話服務。短期狀態應包含待處理事項和資料版本。長期記憶要有檢索規則和過期方式。正式寫入、核准和文件的權威狀態由業務服務處理。 [官方 Session、State 與 Memory 文件](https://adk.dev/sessions/)

## 加工具、MCP 與驗證

直接函式適合呼叫自有 API。MCP 可用於載入外部工具，但註冊與使用仍需區分。按工作分配可用工具，服務端驗證每次請求的資料範圍。事件追蹤可以用來辨認工具執行錯誤、查無資料與輸出解析錯誤。最後用代表性案例比較回覆及工具路徑是否達成需求。 [正式路徑與技能徽章資訊](https://www.skills.google/paths/3545)

![三種工具或服務互通的選擇](figures/09-tool-interoperability.png)

託管部署的 Agent Runtime 屬 Gemini Enterprise Agent Platform。若課件寫 Vertex AI Agent Engine，可對照名稱沿革。 [Google 官方名稱對照](https://docs.cloud.google.com/gemini-enterprise-agent-platform/release-notes)
