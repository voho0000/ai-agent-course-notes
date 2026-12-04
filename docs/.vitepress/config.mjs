import { existsSync, readdirSync, readFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { defineConfig } from 'vitepress'

// 上課筆記的側欄由資料夾產生：docs/study/<課程代稱>/index.md 是課程頁，其餘 .md 依檔名排序為各節。
const studyDir = fileURLToPath(new URL('../study/', import.meta.url))
const heading = (file) => readFileSync(file, 'utf8').match(/^# (.+)$/m)?.[1] ?? file
const studyCourses = readdirSync(studyDir, { withFileTypes: true })
  .filter((d) => d.isDirectory() && existsSync(`${studyDir}${d.name}/index.md`))
  .map((d) => ({
    text: heading(`${studyDir}${d.name}/index.md`),
    link: `/study/${d.name}/`,
    collapsed: false,
    items: readdirSync(`${studyDir}${d.name}`)
      .filter((f) => f.endsWith('.md') && f !== 'index.md')
      .sort()
      .map((f) => ({ text: heading(`${studyDir}${d.name}/${f}`), link: `/study/${d.name}/${f.slice(0, -3)}` }))
  }))

export default defineConfig({
  lang: 'zh-Hant',
  title: 'AI Agent 課程筆記',
  description: 'AI agent 課程的繁體中文閱讀筆記，涵蓋 Agent 開發與醫療 AI 的臨床評估、使用和導入。',
  base: process.env.BOOK_BASE || '/ai-agent-course-notes/',
  lastUpdated: true,
  markdown: { toc: { level: [2, 3] } },
  themeConfig: {
    nav: [
      { text: '開發者版', link: '/developer/', activeMatch: '^/developer/' },
      { text: '臨床醫師版', link: '/clinical/', activeMatch: '^/clinical/' },
      { text: '上課筆記', link: '/study/', activeMatch: '^/study/' }
    ],
    sidebar: {
      '/study/': [
        { text: '上課筆記', items: [{ text: '進度與用法', link: '/study/' }, ...studyCourses] }
      ],
      '/developer/': [
        {
          text: '開發者版',
          items: [
            { text: '目錄與閱讀方向', link: '/developer/' },
            { text: '原始課單', link: '/developer/course-list' }
          ]
        },
        {
          text: '九門主課',
          items: [
            { text: 'Claude Platform 101', link: '/developer/claude-platform' },
            { text: 'OpenAI Builder Bootcamp', link: '/developer/openai-builder-bootcamp' },
            { text: 'Google × Kaggle 五日課', link: '/developer/google-kaggle' },
            {
              text: 'Microsoft｜從原型到上線',
              link: '/developer/microsoft-foundry',
              collapsed: false,
              items: [
                { text: '1. 設計任務與驗收', link: '/developer/microsoft-design' },
                { text: '2. 實作角色與交接', link: '/developer/microsoft-development' },
                { text: '3. 評估與追蹤', link: '/developer/microsoft-evaluations' },
                { text: '4. 部署與上線測試', link: '/developer/microsoft-deployment' },
                { text: '5. 執行環境與資料治理', link: '/developer/microsoft-hosted-governance' },
                { text: '6. Toolbox 權限與版本', link: '/developer/microsoft-toolbox' },
                { text: '7. A2A 與跨服務委派', link: '/developer/microsoft-a2a' }
              ]
            },
            {
              text: 'DeepLearning.AI × Arize｜Agent 評估',
              link: '/developer/agent-evals',
              collapsed: false,
              items: [
                { text: '1. 從 trace 找證據', link: '/developer/evals-observe' },
                { text: '2. 把要求寫成測試案例', link: '/developer/evals-benchmark' },
                { text: '3. 建立與驗證評分器', link: '/developer/evals-judges' },
                { text: '4. 核對動作、順序與結果', link: '/developer/evals-actions' },
                { text: '5. 比較版本並持續改進', link: '/developer/evals-improve' }
              ]
            },
            { text: 'DeepLearning.AI × LangChain', link: '/developer/loop-engineering' },
            { text: 'AWS AgentCore Jam', link: '/developer/aws-agentcore' },
            { text: 'Stanford Online Agentic AI', link: '/developer/stanford-agentic-ai' },
            { text: 'Anthropic｜建立人機團隊', link: '/developer/human-agent-teams' }
          ]
        },
        {
          text: '補充教材',
          items: [
            { text: 'Claude Agent Skills', link: '/developer/claude-skills' },
            { text: 'Google Skills ADK', link: '/developer/google-adk' },
            { text: 'Claude Code in action', link: '/developer/claude-code' },
            { text: 'Codex Bootcamp 301', link: '/developer/codex-bootcamp' },
            { text: 'OpenAI｜上線與最佳化', link: '/developer/openai-production-optimization' },
            { text: 'Anthropic｜Agent 評估入門', link: '/developer/anthropic-agent-evals' }
          ]
        }
      ],
      '/clinical/': [
        {
          text: '臨床醫師版',
          items: [
            { text: '課程書目', link: '/clinical/' },
            {
              text: '臺灣智慧醫療學校｜醫療 AI 學程',
              link: '/clinical/taiwan-medical-ai',
              collapsed: false,
              items: [
                { text: '4-9. 打造人機協作系統', link: '/clinical/clinical-ai-pilot' }
              ]
            },
            {
              text: 'AMA × 密西根大學｜醫療 AI 課程系列',
              link: '/clinical/ama-ai-health-care',
              collapsed: false,
              items: [
                { text: '1. 醫療 AI 入門', link: '/clinical/ama-ai-introduction' },
                { text: '2. 醫療 AI 的方法', link: '/clinical/ama-ai-methodologies' },
                { text: '3. AI 用於診斷', link: '/clinical/diagnostic-ai' },
                { text: '4. AI 用於預後與治療', link: '/clinical/ama-ai-prognosis' },
                { text: '5. AI 在醫療系統的實際應用', link: '/clinical/ama-ai-health-system' },
                { text: '6. 醫療 AI 的倫理與法律考量', link: '/clinical/ama-ai-ethics' },
                { text: '7. AI 與精準健康', link: '/clinical/ama-ai-precision-health' }
              ]
            },
            { text: 'AMA STEPS Forward｜AI 病歷助理', link: '/clinical/ai-scribe' }
          ]
        }
      ]
    },
    search: {
      provider: 'local',
      options: {
        miniSearch: {
          options: {
            tokenize: (text) => {
              if (typeof Intl.Segmenter !== 'function') {
                return text.split(/[^\p{L}\p{N}]+/u).filter(Boolean)
              }
              const segmenter = new Intl.Segmenter('zh-Hant', { granularity: 'word' })
              return [...segmenter.segment(text)]
                .filter(({ isWordLike }) => isWordLike)
                .map(({ segment }) => segment)
            }
          }
        },
        translations: {
          button: { buttonText: '搜尋筆記', buttonAriaLabel: '搜尋筆記' },
          modal: {
            displayDetails: '顯示詳細結果',
            resetButtonTitle: '清除搜尋',
            backButtonTitle: '返回',
            noResultsText: '查無結果',
            footer: { selectText: '選取', navigateText: '切換', closeText: '關閉' }
          }
        }
      }
    },
    outline: { level: [2, 3], label: '本章目錄' },
    docFooter: { prev: '上一章', next: '下一章' },
    lastUpdated: { text: '最近更新', formatOptions: { dateStyle: 'medium' } },
    langMenuLabel: '語言',
    sidebarMenuLabel: '章節目錄',
    returnToTopLabel: '回到頂端',
    darkModeSwitchLabel: '外觀',
    lightModeSwitchTitle: '切換亮色模式',
    darkModeSwitchTitle: '切換深色模式',
    skipToContentLabel: '跳到內容'
  }
})
