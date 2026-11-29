# OpenAI Academy｜Builder Bootcamp: Agents

2026 年 8 月 26 日（美國場次）｜依官方 49 頁投影片與活動說明整理。

**原始材料**：[直接開啟投影片 PDF](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf) · [活動頁與投影片入口](https://academy.openai.com/public/clubs/builders-etkn1/events/builder-bootcamp-agents-dnn3r6iuhf) · [錄影](https://academy.openai.com/public/videos/builder-bootcamp-agents-2026-08-31)。公開活動頁可以開啟 PDF。回放頁未核實可讀逐字稿。本包附投影片原圖頁碼直連，原圖未嵌在 ZIP。

## 1. 先決定誰控制下一步

教材把聊天、固定工作流程與 agent 放在同一張圖上。聊天式系統主要產生回覆。工作流程由程式定義步驟、狀態和出口。Agent 讓模型在授權範圍內依觀察結果選下一步。因此，設計時最重要的不是先選 SDK，而是決定哪些步驟有充分理由交給模型判斷。固定的查詢和資料轉換可以先由程式完成，將模型放在真正需要解讀與選擇的位置。

以課堂客服情境來看，查訂單和取消訂單都可以是工具，但前者是查詢，後者會改變外部系統的狀態。即使都用同一個聊天窗，這兩種操作也有不同的核准、失敗和重試規則。臨床上可比照區分讀取病歷、產生草稿、寫回系統和簽署。這組類比是臨床延伸，投影片示範採用的是客服案例。

[![依工作決定型態。文字回答用聊天，已知步驟用固定流程，下一步取決於工具結果時可用 agent。](/clinical/figures/orchestration-paths.webp)](/clinical/figures/orchestration-paths.webp)

| 型態 | 誰決定下一步 | 臨床延伸 |
| --- | --- | --- |
| Chatbot | 模型生成文字 | 依一段已提供的衛教內容回答問題 |
| 固定工作流程 | 程式安排順序、分支和停止條件 | 讀取既定時間範圍、整理單位後繪製檢驗趨勢 |
| Agent | 模型在允許的範圍選工具，讀取結果後決定是否繼續 | 醫師追問某項結果的來源，系統依比對結果選擇再查、說明缺漏或交回醫師 |

### 模型和架構需分開選

課堂用 Sol、Terra、Luna 比較高複雜度判斷、平衡品質與成本、高流量處理的需求。第 13 頁把模型分別放在客服案例的規劃、政策檢查及決策等環節。其重點是同一條流程可以依步驟分配模型，並以該步驟的結果做評估。課堂展示的模型配置是對應當時範例，不等同於目前的選型建議。

[第 4 頁 · 模型定位](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=4) · [第 13 頁 · 客服流程原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=13)

## 2. Agent loop 與執行狀態

模型先收到任務、指示和當前脈絡。若需要外部資訊，模型要求呼叫工具。執行端驗證請求、執行工具並把結果接回脈絡，模型再決定完成、繼續、交接，或等待核准。除了正常完成，步數上限、驗證失敗、服務錯誤與需要核准等情況也可能停止或暫停執行。

把「對話歷史」和「這一次工作跑到哪裡」分開。歷史有助下一輪理解前情，執行狀態用來保留尚未完成的步驟與待核准的行動。跨請求續跑還要由應用程式決定儲存位置、誰能恢復及何時失效。例如查到某份跨院檢驗、等待醫師判斷來源衝突的流程，恢復時應能指出哪兩份資料衝突，以及為什麼需要確認。

**官方原圖**：[直接開啟 PDF 第 9 頁 · Agent loop](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=9)。第 10 頁補充 Runner 的停止條件。本文依原圖的節點與箭頭順序解說。

1. **任務、指示與初始脈絡進入模型。** 圖左的任務從外部進入 Agent 邊界，指示與初始脈絡從上方提供給同一次模型呼叫。
2. **檢查是否已有最終答案。** 這是圖中央的決策節點。若已有最終答案，就沿 Yes 路徑把答案送出 Agent 邊界。這條路可以在第一次模型呼叫後完成。
3. **仍需工具時，執行工具，將結果加入脈絡。** No 路徑先呼叫工具，再把結果接回脈絡，接著重新呼叫模型。工具的結果是下一次判斷的依據。
4. **核准暫停與異常停止另有條件。** 正常執行可持續到產生最終輸出，或到需要等待核准。圖下注明步數等限制、護欄及錯誤也可停止執行。停在待核准時，執行尚未完成。

**臨床對照。** 若用藥資料在不同來源上有衝突，該差異先成為下一次模型呼叫的脈絡。模型可以依授權補查，也可以把未解的差異交給醫師。若流程要求核准才能寫回病歷，系統應保留待確認的操作和資料版本，並在核准後按流程恢復。

### 對話、執行和業務狀態各自保存什麼

| 狀態 | 保存的資訊 | 放錯位置的後果 |
|---|---|---|
| 對話脈絡 | 醫師原先指定的時間範圍、剛才追問的項目。 | 單靠文字中一句「已確認」，事後難以證明誰核准哪筆操作。 |
| Agent 執行 | 已完成的 tool call、尚待回傳的查詢、暫停原因。 | 每次恢復都從頭來，可能重跑已完成的步驟。 |
| 業務系統 | 病歷有沒有產生草稿、是否核准、實際簽署者。 | 把對話紀錄當病歷系統的狀態，可能把「已生成」誤判成「已寫入」。 |

將暫停與完成區分清楚，才有辦法做到可恢復的覆核。若工具結果在暫停期間更新，應用程式還要定義是使用同一個快照，或重新讀取並標明變更。這樣覆核者看到的草稿有一個明確的資料版本。

### 保存對話與恢復執行的方式

| 教材第 27 頁的方式 | 執行端怎麼接續 | 設計取捨 |
|---|---|---|
| 回放 `result.history` | 應用程式保存歷史，下次把所需歷史傳回。 | 應用程式可以決定哪些內容進脈絡，也負責維護與回放。 |
| SDK session | 下一次使用同一個 session，支援延續工作脈絡。 | 應用程式負責 session 儲存。跑到核准節點後，還要保存和恢復對應的執行狀態。 |
| `conversationId` | 以同一個交談識別碼追加新一輪。 | 對話由伺服器保存，需要確認資料存放及共享方式。 |
| `previousResponseId` | 用前一個回應的識別碼接上下一次回應。 | 接續較簡潔，仍要處理回應保存與狀態失效。 |

[第 27 頁 · 官方策略比較](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=27) · [第 28 頁 · 核准與狀態的概念檢核](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=28)

## 3. 選工具編排路徑

| 路徑 | 如何運作 | 選擇時要看什麼 |
|---|---|---|
| 固定工作流程 | 程式選定流程，模型可在個別步驟處理理解或生成。 | 資料來源和順序大致可預測時，容易做可重現測試。 |
| 直接工具呼叫 | 模型一輪一輪選工具，每輪拿到結果後再決定下一步。 | 步驟少、每次觀察都會改變下一步時，容易追查原因。 |
| Programmatic Tool Calling（PTC） | 由程式化執行環境組合多次工具操作，再把篩出的結果帶回模型。教材也示意由應用程式處理自有工具後恢復執行。 | 大量重複查詢、結果需先過濾或彙整時，值得比較來回次數、延遲與過濾造成的資訊損失。 |
| 混合編排 | 把固定查詢、程式化彙整和模型判斷放在不同階段。 | 可依資料存取與覆核需求切分。例如先固定抓三類 FHIR 資料，再由模型整理差異。 |
| Agents SDK／託管執行 | SDK 處理執行迴圈及常用的交接、護欄、狀態與追蹤。託管選項另外涉及執行環境由誰提供。 | 比較應用程式需要保有多少工具、網路、資料儲存和核准控制。採用 SDK 仍需由應用程式定義這些權限。 |

教材也介紹了宿主環境、shell 與 skills 等進階面向。這些能力各自會增加可用工具或可執行的行為。評估時應把執行環境能碰到哪些檔案、網路和工具，與模型本身的能力分開考慮。

**官方原圖與比較表**：[第 22 頁 · Direct、PTC、Hybrid](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=22) · [第 23 頁 · PTC 執行時序](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=23) · [第 29 頁 · 架構如何逐步增加複雜度](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=29)。

教材在這裡介紹兩條不同的設計軸。第 22 頁比較**怎麼呼叫工具**，第 29 頁比較**誰控制流程**。例如單一 agent 可以在查一筆資料時直接呼叫工具，在需讀取多個可預期來源時使用 PTC。固定工作流程也可以寫程式並行查詢，使用這個策略不表示一定採用了 OpenAI 的 PTC。

PTC 的原圖依序呈現模型產生 JavaScript、程式要求工具、遇到客戶端工具時暫停，應用程式執行後再恢復 JavaScript，最後整理輸出。憑證、授權、輸入驗證與保護由自有工具的執行端負責。這個停頓是工具執行交接，人工核准是另一種控制。

### 編排方式如何影響例外

假設要整理某段期間的跨院資料。事先知道應查兩院，可以平行讀，並把兩個狀態都保留。若第二個查詢要根據第一院回傳的就醫日期調整，先等第一個結果再判斷更適合。若其中一個來源空白，第一步是區分確實無資料、沒有權限、查詢逾時或格式不相容。這些結果對讀者而言完全不同，工具回傳格式需要讓工作流程有所依據。

### Responses API 與 Agents SDK 的責任分界

直接使用 Responses API 時，可使用平台託管的工具，也可以由應用程式自行管理執行迴圈、非託管工具調度、對話狀態和觀測。Agents SDK 則由應用程式運行 SDK host，將重複的調度、session、handoff、護欄、核准及追蹤交由 SDK 處理。應用程式仍掌握自有工具、資料持久化與業務授權。第 16 頁的原圖將工具呼叫、handoff、agent-as-tool、最終輸出畫成不同分支。工具結果會回填並重跑模型，handoff 會切換目前 agent，agent-as-tool 會把結果送回主 agent。需核准時則保存中斷資訊與 RunState，核准或拒絕後接續同一次執行。

第 21 頁列出幾個可改善長任務的能力。**Prompt caching** 重用相同前綴以減少重複輸入成本。**Reasoning context** 在所支援的狀態保留機制下延續跨輪推理脈絡。**Compaction** 將較長的歷史縮減成後續執行需要的資訊。**PTC** 處理界定清楚的多工具協調。**多 agent 協調**適合可拆開、等各方完成後再整合的工作。採用後要用同一組任務檢查品質、延遲和成本。

[第 15 頁 · 參考架構原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=15) · [第 16 頁 · 應用程式與 SDK 分工原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=16) · [第 18 頁 · 無 SDK 路徑](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=18) · [第 19 頁 · 採用 SDK 的路徑](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=19) · [第 20 頁 · API／SDK 比較](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=20) · [第 21 頁 · 長任務能力](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=21)

## 4. 工具是一份介面契約

[![模型先提出工具請求，由應用程式驗證參數、權限和人工核准，再執行並回傳結果。](/clinical/figures/tool-call-boundary.webp)](/clinical/figures/tool-call-boundary.webp)

工具至少需要清楚的輸入、輸出、授權範圍、驗證與錯誤行為。若工具回傳一段自然語言，例如「找不到資料」，模型很難區分系統查詢失敗、沒有權限和確實查無。若工具能明確回傳日期、來源和狀態，就能讓下一步依實際情況處理。

臨床例子：檢驗查詢工具可回傳採檢時間、數值、單位、來源和查詢狀態。結果若查到兩個不同單位或不明日期，模型可以列出差異，但單位轉換是否可自動完成，取決於資料能否由可靠規則判定。工具契約也決定紀錄哪些內容，避免把不必要的敏感欄位帶進追蹤資訊。

## 5. 人機交接與多 agent 的分工

**Handoff** 讓另一 agent 接手當前任務。**Agent-as-tool** 讓主 agent 委託專用 agent 處理子任務，再由主 agent 整合。這兩種方式都能用於分工。差別在誰擁有整體流程、誰負責給出最終輸出，以及觀察到錯誤時該去追哪一段。

課堂也涵蓋路由、平行處理、重試和 fallback。某一步逾時可以依錯誤類型考慮重試。遇到契約錯誤、權限不足或待核准，盲目重送通常只會重複失敗。對可能改變資料的動作，還要考慮前次請求是否已生效，避免重試造成重複狀態變更。

### 同一個情境，三種停止原因

| 觀察到的情況 | 工作流程的反應 | 留下什麼紀錄 |
|---|---|---|
| 一個讀取工具逾時，稍後可能恢復 | 在時限內有限次重試，或交付有註明範圍的部分結果。 | 讀取範圍、錯誤類型、重試次數及未取得來源。 |
| 病人識別或資料日期發現不一致 | 暫停採用該結果，交回能確認來源的人。 | 發現衝突的欄位和來源，保留需要核對的差異。 |
| 涉及可能已執行的寫入 | 透過業務系統查確認狀態，再依流程恢復或交接。 | 寫入請求的識別資訊與最終狀態。 |

核准控制應附著在會產生後果的操作。只在畫面提示「已覆核」而工具沒有驗證，容易讓其他介面或重跑流程繞過它。內建的 guardrail 可判斷是否超出範圍，應用程式仍要負責確認授權、資料範圍和實際狀態。

### 五個進階模式，依官方原圖對照

| 模式 | 適合的情況 | 中文讀圖 |
|---|---|---|
| [規劃與執行](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=31) | 目標能拆成有相依的任務。 | 規劃者先拆解並排序。執行者逐項完成。固定的相依圖可直接由程式維護。 |
| [分流與交接](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=32) | 不同領域需要各自的知識、權限和工具。 | 分流者選擇接手者，由專用 agent 持續處理與回覆。 |
| [平行處理](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=33) | 工作各自獨立，最後才能合併。 | 分派者將不同資料或問題同時交辦，由根 agent 整合並處理衝突。 |
| [重試或替代路徑](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=34) | 暫時故障可有限次恢復，或有經評估的替代路徑。 | 權限、核准或高後果的錯誤，需要停下或升級處理，避免盲目重試。 |
| [評估與修訂](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=35) | 輸出可用明確判準驗證。 | 評估器檢查生成結果，限定修訂次數，超出範圍則交接。評估器可靠度需要獨立驗證。 |

## 6. 怎麼檢查流程真的做對

最終回覆只能告訴你它說了什麼。執行紀錄則能交代資料由哪個工具取得、參數是否正確、路由有沒有走到預期分支、是否曾重試或等待覆核。有效的評估會搭配兩種資訊：拿最終輸出評完整性與來源支持程度，再從 trace 檢查工具和流程行為。

教材用具有代表性的案例比較不同編排方式，再衡量品質、延遲和成本。臨床對照可用具預期行為的資料缺漏、來源衝突和查詢失敗案例，觀察它有沒有誤把查不到寫成沒有、能不能回報原因，以及發現阻礙後有沒有交回醫師。

**原版閱讀定位**：第 6–10 頁是架構與 loop，第 14–24 頁是 SDK 與編排路徑，第 25–35 頁是工具契約和設計模式，第 36 頁起是評估與追蹤。頁碼按 PDF 頁序。

### 比較編排時，評估要對到錯誤發生的位置

- **檢索。** 先評會影響答案的原始材料有無被找出，再評生成。課件列出 Recall@k、Precision@k、MRR 和 NDCG@k，分別關注前 k 筆的涵蓋、精準度、首筆命中的順位，以及可分級相關性的排序表現。
- **Agent。** 除了看文字，也比較是否選對工具、交接有沒有到預期角色、核准有沒有發生。Direct、PTC 和 Hybrid 需要跑同一組任務、守同一個品質門檻，才可比較耗時與成本。
- **多模態。** 圖像的判讀要能回到影像，語音評估也要能回到音訊。逐字稿有助於定位，仍可能漏掉語調、音訊品質及辨識誤差。
- **可靠性迴圈。** 先記錄執行，檢視有問題的步驟，再加測試、調整並重跑。預設 trace 可包含整次執行、模型和工具呼叫、工具輸出、交接及護欄。應用程式還可以補記自己的事件。

[第 36 頁 · 可靠性迴圈原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=36) · [第 37 頁 · 分類評估](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=37) · [第 38 頁 · 編排比較](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=38) · [第 39 頁 · Trace 概念檢核](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=39)

### 一份可回查的輸出長什麼樣

在臨床摘要中，每項重要主張都應有資料來源及日期。讀者能從畫面回到原始紀錄、看到為何某院資料缺少，並分清楚哪些是工具取得的事實、哪些是跨資料整理。過程中的重試和轉交可以留在執行紀錄，臨床畫面只需呈現會影響採用的缺漏與理由。這是筆記中的臨床設計示例。

## 7. Skills、Shell 與可恢復的工作環境

**Skills** 將重複工作使用的說明及檔案打包。教材示範受版本控制的技能與 `SKILL.md` 清單，指出託管和本機用法不同。若結果需要重現，可指定技能版本。將技能當成會改變行為的指示與程式來審閱。

**Hosted Shell** 提供隔離的命令執行環境，適合結構化檔案轉換、建置與測試等工作。新開容器和重用既有環境有不同的狀態延續方式。課堂將**交談脈絡、RunState 和工作區檔案**分成不同層次。可以保存對話但失去中間產物，也可以留著檔案但仍須恢復待核准的動作。設計時應明定哪些需要保存及誰能讀取。

**Handoff 與 Sandbox** 解決的問題各自不同。需要另一個專業角色接手某個問題時，用 handoff 轉交責任。需要隔離環境完成檔案處理、保留中間結果或多步執行時，用 sandbox 提供工作空間。兩者可以出現在同一流程，控制的層級各自獨立。

[第 41 頁 · Runner 與可調整的執行架構](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=41) · [第 42 頁 · Skills](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=42) · [第 43 頁 · Hosted Shell](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=43) · [第 44 頁 · 保存進度](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=44) · [第 45 頁 · Handoff 與 Sandbox](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=45)

## 開發實例｜唯讀摘要與寫入授權

| 次序 | 層級 | 示例中的判斷 |
|---|---|---|
| 1 | 應用程式 | 固定病人範圍與查詢期間，先交給只讀工具。沒有完成身分核對，就停止取資料。 |
| 2 | 工具 | 回傳已取得資料及來源狀態。工具成功執行與有查到資料是兩個欄位。 |
| 3 | 模型 | 選擇哪些資訊併成同一段，哪些結果必須分開呈現。資料日期或單位有矛盾時，交代衝突。 |
| 4 | 覆核介面 | 同時顯示草稿與可回查的來源。保留可用的部分結果，以及需要查證的事項。 |
| 5 | 應用程式 | 將草稿交給現有系統的核准路徑。正式寫入是否成功，以該系統回應為準。 |

這個分層能解釋三種容易混淆的控制。**輸入檢查**可以在取資料前發現範圍錯誤。**輸出檢查**可以抓日期缺失或格式錯誤。**動作核准**才決定是否能進行正式的寫入。每一種控制的位置不同，也不應互相代替。若草稿未經核准，執行端應留在待覆核，即使模型對自己的答案很有信心。

此案例為筆記將官方投影片的執行迴圈、工具契約、人工覆核與 trace 概念合併後的臨床對照。課堂客服案例與模型分工的原圖可回看投影片第 13 頁。

## 49 頁逐頁對照

頁碼依 PDF 檢視器。點每列可看對應原頁。

| PDF 頁碼與主題 | 筆記 |
|---|---|
| [01 · 封面](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=1) | OpenAI Academy 2026 年 8 月的 agent 工具編排課。 |
| [02 · 議程](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=2) | 從 agent 定義、平台架構與編排方式，進到可靠性與資源。 |
| [03 · 課程目標](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=3) | 用任務特性選擇足夠簡單、可驗證的編排方式。 |
| [04 · 模型選擇](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=4) | 依任務複雜度、流量、延遲與成本分配模型。 |
| [05 · 概念檢核 1](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=5) | Agent 結合模型、工具、指示及護欄，能在授權下為任務採取行動。 |
| [06 · Agent 的組成](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=6) | 模型決定下一步，指示界定行為，工具提供資料與動作，護欄限制範圍。 |
| [07 · 三類系統](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=7) | 聊天、固定流程與 Agent 在誰控制步驟和輸出形式上有差異。 |
| [08 · 複雜度從哪裡來](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=8) | 行動會有後果。狀態、工具失敗、追蹤和停止條件都需要設計。 |
| [09 · Agent loop 原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=9) | 回覆可完成即輸出。需工具則執行後回填脈絡並重新呼叫模型。 |
| [10 · 概念檢核 2](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=10) | 最終輸出與核准暫停是正常路徑的退出點，也可能因限制、護欄或錯誤停止。 |
| [11 · 平台概覽](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=11) | 以共同平台串接模型、工具、觀測與改進流程。 |
| [12 · 平台元件](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=12) | 使用者介面、API、執行編排、可觀測性和優化各有責任。 |
| [13 · 客服示例](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=13) | 規劃、政策檢查、決策與外部系統動作分成可獨立評估的步驟。 |
| [14 · SDK 元件](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=14) | Runner 運行迴圈，agent、handoff、guardrail、session 和 trace 提供常見能力。 |
| [15 · 高階架構原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=15) | 看 SDK harness 如何連到 API、工具、狀態、追蹤和沙箱。 |
| [16 · SDK 詳細架構原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=16) | 應用程式掌管請求、狀態、工具與核准。執行迴圈由 Runner 處理。 |
| [17 · 概念檢核 3](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=17) | Handoff 讓專用 agent 接手。Agent-as-tool 將子任務結果交回主 agent。 |
| [18 · 自行編排原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=18) | 應用程式自行做工具調度、對話管理、執行控制和觀測。 |
| [19 · SDK 編排原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=19) | SDK 提供運行元件，應用程式營運 SDK host 並維持業務控制。 |
| [20 · API 與 SDK 的選擇](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=20) | 以應用程式是否需要掌握執行迴圈、核准與狀態來比較。 |
| [21 · 長任務能力](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=21) | 快取、推理脈絡、脈絡壓縮、工具協調與多 agent 各有適用條件。 |
| [22 · Direct、PTC、Hybrid 原版比較](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=22) | 依查詢次數、結果縮減、逐步判斷和核准需要選擇。 |
| [23 · PTC 時序原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=23) | 託管程式協調工具。客戶端工具由應用程式接手後將結果還回去。 |
| [24 · 概念檢核 4](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=24) | PTC 適合可預期的多來源讀取及彙整，具後果的操作仍需適當確認。 |
| [25 · 工具契約](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=25) | 函式、託管工具和 MCP 都要考慮介面、權限、驗證及錯誤回傳。 |
| [26 · 護欄、狀態與人工控制](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=26) | 分別處理不符規則的結果、持久脈絡和需要人工接手的動作。 |
| [27 · 對話延續策略](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=27) | 比較歷史回放、SDK session、交談識別碼與前一回應識別碼。 |
| [28 · 概念檢核 5](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=28) | 對需持久記憶與核准恢復的工作，注意 SDK session 與應用程式的儲存責任。 |
| [29 · 架構演進原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=29) | 先確定固定流程是否足夠，再視實測需要採單一或多 agent。 |
| [30 · 進階模式總覽](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=30) | 規劃、分流、平行、重試及評估修訂各處理不同需求。 |
| [31 · 規劃模式原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=31) | 先拆解工作與相依性，再執行並回報進度。 |
| [32 · 分流交接原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=32) | 把完整的工作移交給合適的專用 agent。 |
| [33 · 平行處理原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=33) | 並行處理可切開的任務，由同一負責者整合。 |
| [34 · 重試與替代原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=34) | 對暫時性錯誤有限次重試，替代路徑要有測試依據。 |
| [35 · 評估修訂原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=35) | 依具體標準檢查輸出，有限次修改或升級處理。 |
| [36 · 可靠性迴圈原圖](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=36) | 用執行紀錄找問題，做評估，修正後重驗。 |
| [37 · 分層評估](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=37) | 檢索看排序及命中，agent 看行為，圖像和語音回到原始媒體。 |
| [38 · 編排方案評估](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=38) | 用相同任務比較品質、證據、延遲和成本。 |
| [39 · 概念檢核 6](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=39) | Trace 可包含呼叫、工具結果、交接、護欄等事件。 |
| [40 · 進階能力分隔頁](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=40) | 後段轉到 SDK 執行架構、技能、Shell 與工作區狀態。 |
| [41 · Runner 與可調整的執行架構](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=41) | 依自己的環境接入工具與執行規則，並持續維護整合與評估。 |
| [42 · Skills](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=42) | 打包可重複的流程和資源，審查內容並在需要時指定版本。 |
| [43 · 託管 Shell](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=43) | 在隔離環境執行檔案處理和程式工作，區分新開與重用。 |
| [44 · 進度保存](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=44) | 分開管理對話、執行中狀態、檔案和中間產物。 |
| [45 · Handoff／Sandbox 對照](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=45) | 交接改變負責的專用 agent，沙箱提供工作環境。 |
| [46 · 概念檢核 7](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=46) | 需要隔離環境、檔案、命令或中間產物時再採 sandbox。 |
| [47 · 課程收束](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=47) | 依實測品質決定是否增加工具與協調層。 |
| [48 · 官方資源](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=48) | 課程提供 SDK、工具呼叫、技能、Shell、沙箱與評估文件的入口。 |
| [49 · 結尾](https://d2xo500swnpgl1.cloudfront.net/slide-upload/oaiacademy/Academy-Agents-Tool-Orchestration-Agents-SDK-API-Participant-Edition-08-25-2026-2545b347-33c0-4402-8b78-3ae5907cee02-1787711734007.pdf#page=49) | 結束頁。 |
