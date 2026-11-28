import { defineConfig } from 'vitepress'

const repository = process.env.GITHUB_REPOSITORY || 'voho0000/ai-agent-course-notes'
const github = `https://github.com/${repository}`

export default defineConfig({
  lang: 'zh-Hant',
  title: 'AI Agent 課程筆記',
  description: 'AI agent 課程的繁體中文閱讀筆記，涵蓋工具、編排、評估和部署。',
  base: process.env.BOOK_BASE || '/ai-agent-course-notes/',
  lastUpdated: true,
  markdown: { toc: { level: [2, 3] } },
  themeConfig: {
    nav: [
      { text: '開發者版', link: '/developer/', activeMatch: '^/developer/' },
      { text: '臨床醫師版', link: '/clinical/', activeMatch: '^/clinical/' }
    ],
    sidebar: {
      '/developer/': [
        {
          text: '開發者版',
          items: [
            { text: '目錄與閱讀方向', link: '/developer/' },
            { text: '原始課單', link: '/developer/course-list' }
          ]
        },
        {
          text: '八門主課',
          items: [
            { text: 'Claude Platform 101', link: '/developer/claude-platform' },
            { text: 'OpenAI Builder Bootcamp', link: '/developer/openai-builder-bootcamp' },
            { text: 'Google × Kaggle 五日課', link: '/developer/google-kaggle' },
            { text: 'Microsoft Zero to Production', link: '/developer/microsoft-foundry' },
            { text: 'DeepLearning.AI × Arize', link: '/developer/agent-evals' },
            { text: 'DeepLearning.AI × LangChain', link: '/developer/loop-engineering' },
            { text: 'AWS AgentCore Jam', link: '/developer/aws-agentcore' },
            { text: 'Stanford Online Agentic AI', link: '/developer/stanford-agentic-ai' }
          ]
        },
        {
          text: '補充教材',
          items: [
            { text: 'Claude Agent Skills', link: '/developer/claude-skills' },
            { text: 'Google Skills ADK', link: '/developer/google-adk' },
            { text: 'Claude Code in action', link: '/developer/claude-code' },
            { text: 'Codex Bootcamp 301', link: '/developer/codex-bootcamp' }
          ]
        }
      ],
      '/clinical/': [
        {
          text: '臨床醫師版',
          items: [
            { text: '目錄與閱讀路線', link: '/clinical/' },
            { text: 'OpenAI｜Agent 與工具編排', link: '/clinical/agent-orchestration' },
            {
              text: 'DeepLearning.AI × Arize｜Agent 評估',
              link: '/clinical/agent-evals',
              collapsed: false,
              items: [
                { text: '1. 從 trace 找證據', link: '/clinical/evals-observe' },
                { text: '2. 把要求寫成測試案例', link: '/clinical/evals-benchmark' },
                { text: '3. 建立與驗證評分器', link: '/clinical/evals-judges' },
                { text: '4. 核對動作、順序與結果', link: '/clinical/evals-actions' },
                { text: '5. 比較版本並持續改進', link: '/clinical/evals-improve' }
              ]
            },
            { text: 'Microsoft｜從原型到上線', link: '/clinical/microsoft-production' },
            { text: 'Anthropic｜人機團隊', link: '/clinical/human-agent-teams' }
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
    editLink: {
      pattern: `${github}/edit/main/docs/:path`,
      text: '在 GitHub 編輯本章'
    },
    socialLinks: [{ icon: 'github', link: github }],
    langMenuLabel: '語言',
    sidebarMenuLabel: '章節目錄',
    returnToTopLabel: '回到頂端',
    darkModeSwitchLabel: '外觀',
    lightModeSwitchTitle: '切換亮色模式',
    darkModeSwitchTitle: '切換深色模式',
    skipToContentLabel: '跳到內容'
  }
})
