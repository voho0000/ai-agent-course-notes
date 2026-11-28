# Claude Academy｜Introduction to agent skills

**教材範圍**：6 堂，約 1 小時。按官方公開課頁整理。課程涉及 Claude Code 的載入和權限設定，其他產品的 Skill 支援與 manifest 選項需要按實際 runtime 確認。 [課程入口與逐堂講義](https://academy.claude.com/courses/introduction-to-agent-skills)

## 第 1–2 堂｜觸發與最小結構

Skill 是一組可跨任務重用的操作指示、檔案和選用程式。Claude Code 依名稱與描述發現適用的 Skill，再載入細節。使用者也能明確選用相應能力。描述要有觸發情境、典型輸入與用途，讓「何時用」與「怎麼做」分別清楚。若描述只寫「處理文件」，容易在不相關工作也被載入。

第 2 堂使用必備的 `SKILL.md`，將前置資料與正文分開。正文寫出步驟、輸入限制、產物結構、何時停下，並把檢查點接到實際可檢查的檔案。角色可理解的說明適合 Markdown。欄位驗證與數值規則若要求一致執行，可交給程式或 hook。

## 第 3 堂｜漸進載入、工具範圍及輔助檔

| 載入時機 | 常放哪些內容 | 設計理由 |
|---|---|---|
| 列出能力時 | 清楚的名稱與描述 | 讓 agent 或人能判定是否適用 |
| Skill 被選後 | 操作步驟、分支、輸出規格 | 單一可閱讀入口 |
| 任務需要時 | 參考文件、格式樣本、輔助腳本 | 大資料按需要讀取，降低重複投放 |
| 權限或結果檢核 | Runtime 權限、hooks、測試與工具驗證 | 程序和權限各自能被檢查 |

課程談到 `allowed-tools` 和大型 skill 的配置。應以明確工作用途縮小工具範圍，再配合當前的工具權限與環境限制。工具有副作用時，仍要清楚規定執行與核准的條件。輔助腳本有時比自然語言更適合精確的結構驗證。 [第 3 堂](https://academy.claude.com/courses/introduction-to-agent-skills/configuration-and-multi-file-skills)

課程明確區分 **預核准** 與 **限制可用工具**。`allowed-tools` 預先允許清單上工具，其他工具仍依通常權限運作。若需禁止一種類型，課堂另外介紹 `disallowed-tools`，最後仍要結合 runtime 或組織的授權。Skill 應把能做與應做分開寫清楚。 [官方的權限例子](https://academy.claude.com/courses/introduction-to-agent-skills/configuration-and-multi-file-skills)

## 第 4 堂｜Skill、CLAUDE.md、Subagent、Hook、MCP

![Claude Code 中五種擴充點的用途對照](figures/08-developer-controls.png)

| 機制 | 典型觸發 | 提供什麼 |
|---|---|---|
| `CLAUDE.md` | 進入對應的工作範圍 | Repo 慣例、建置與驗證入口 |
| Skill | 選到適用的任務方法 | 內容專屬程序與參考資源 |
| Subagent | 主 agent 委派一項工作 | 獨立脈絡、角色與工具範圍 |
| Hook | 工具執行或回合事件 | 程式化檢查、限制、紀錄 |
| MCP | Agent 呼叫外部能力時 | 具介面定義的工具或外部資源 |

互相搭配的例子是把包件產製方式放 Skill，把 JSON Schema 驗證交給程式，把 repo 內常用驗證命令放 `CLAUDE.md`，用 hook 在必要的關口檢查結果。要取得外部指引時，才呼叫有來源控制的工具。若需獨立審查，可以把明確的驗證範圍交給隔離的角色。 [第 4 堂](https://academy.claude.com/courses/introduction-to-agent-skills/skills-vs-other-claude-code-features)

## 第 5–6 堂｜發佈、版本與診斷

**第 5 堂共享**看專案 repo、plugin、企業管理及角色專屬使用。放在 repo 能讓程序跟著程式版本走。用 plugin 可讓團隊跨 repo 重用，需有更新與相容性管理。企業共用指引要能找到核可者、版本與適用範圍。若相同名稱可能來自多處，版本資訊與文件入口應能定位到真正載入的來源。

**第 6 堂排錯**先判斷問題在發現、觸發、讀檔、權限或程式執行。能看到名稱但沒有觸發，先檢查描述及可見範圍。已觸發但內容不正確，核對相對路徑及版本。跑到工具才失敗，查看權限和錯誤輸出。用 course 提到的 validator 或 debug 定位，不靠一再改提示詞。

## Clinical CDSS 的邊界例子

把 guideline 轉成可審查的 CDSS pack 時，Skill 可維護輸出格式、引用和人工覆核要求。驗證器可確保每項規則有來源、資料型別和例外欄位。上線判定由版本化的規則引擎執行。三者可以各自測試，也讓團隊能更換產製用的模型或編碼代理。
