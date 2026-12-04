# AI Agent 課程筆記

[線上閱讀](https://voho0000.github.io/ai-agent-course-notes/) · [開發者版](https://voho0000.github.io/ai-agent-course-notes/developer/) · [臨床醫師版](https://voho0000.github.io/ai-agent-course-notes/clinical/)

這是一套依官方課程與公開教材整理的繁體中文圖文筆記。開發者版涵蓋 Agent 編排、評估、部署與人機分工。臨床醫師版從診斷模型驗證、AI 病歷助理與院內導入切入。各章附原始教材連結。

## 編輯內容

| 要修改的內容 | 位置 |
|---|---|
| 開發者版章節 | [docs/developer](docs/developer) |
| 開發者版圖檔 | [docs/developer/figures](docs/developer/figures) |
| 臨床醫師版目錄與章節 | [docs/clinical](docs/clinical) |
| 上課筆記（一門課一個資料夾，側欄自動產生） | [docs/study](docs/study) |
| 每節筆記的範本 | [templates/lesson-note.md](templates/lesson-note.md) |
| 練習程式 | [exercises](exercises) |
| 原始教材封存、來源索引與圖解製作 | [sources/clinical](sources/clinical) |
| 網站目錄、章節側欄和搜尋設定 | [docs/.vitepress/config.mjs](docs/.vitepress/config.mjs) |

在 GitHub 編輯 Markdown，或提交 PR。合併至 `main` 後，GitHub Actions 會重建並發布書站。新增章節時，將 Markdown 和圖片放在對應路徑，並在 `config.mjs` 的側欄與該版的 `index.md` 加入連結。

本機預覽：

```sh
npm ci
npm run docs:dev
```

執行 `npm run docs:build` 可驗證 Markdown、連結與站點建置。
