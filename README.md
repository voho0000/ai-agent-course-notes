# AI Agent 課程筆記

[線上閱讀](https://voho0000.github.io/ai-agent-course-notes/) · [開發者版](https://voho0000.github.io/ai-agent-course-notes/developer/) · [臨床醫師版](https://voho0000.github.io/ai-agent-course-notes/clinical/)

這是一套依 AI agent 課程與官方資料整理的繁體中文筆記。開發者版有 12 篇筆記。臨床醫師版以四門課分別介紹工具編排、品質評估、部署治理和人機分工，每門課附原創圖解。各章附原始教材連結。

## 編輯內容

| 要修改的內容 | 位置 |
|---|---|
| 開發者版章節 | [docs/developer](docs/developer) |
| 開發者版圖檔 | [docs/developer/figures](docs/developer/figures) |
| 臨床醫師版目錄與章節 | [docs/clinical](docs/clinical) |
| 臨床版原始教材、授權與圖解製作 | [sources/clinical](sources/clinical) |
| 網站目錄、章節側欄和搜尋設定 | [docs/.vitepress/config.mjs](docs/.vitepress/config.mjs) |

在 GitHub 編輯 Markdown，或提交 PR。合併至 `main` 後，GitHub Actions 會重建並發布書站。新增章節時，將 Markdown 和圖片放在對應路徑，並在 `config.mjs` 的側欄與該版的 `index.md` 加入連結。

本機預覽：

```sh
npm ci
npm run docs:dev
```

執行 `npm run docs:build` 可驗證 Markdown、連結與站點建置。
