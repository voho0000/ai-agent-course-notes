// 課程索引：首頁與各章頁首共用。文字取自 developer/index.md 與 clinical/index.md。
export const editions = [
  {
    key: 'developer',
    name: '開發者版',
    line: '開發者線',
    link: '/developer/',
    summary: '九門主課與六項補充教材，涵蓋 Agent 編排、評估、部署和人機團隊。',
    courses: [
      { no: '01', title: 'Claude Platform 101', link: '/developer/claude-platform', use: 'Messages API、手寫迴圈、工具、脈絡管理和託管 agent' },
      { no: '02', title: 'OpenAI Builder Bootcamp', link: '/developer/openai-builder-bootcamp', use: 'agent loop、核准、工具編排與評估怎麼串起來' },
      { no: '03', title: 'Google × Kaggle 五日課', link: '/developer/google-kaggle', use: '規格、工具、記憶、評估與部署的完整週期' },
      { no: '04', title: 'Microsoft｜從原型到上線', link: '/developer/microsoft-foundry', match: ['/developer/microsoft-'], use: 'Azure Foundry 的部署、稽核和工具管理' },
      { no: '05', title: 'DeepLearning.AI × Arize', link: '/developer/agent-evals', match: ['/developer/evals-'], use: 'trace、評估集、grader 與回歸' },
      { no: '06', title: 'DeepLearning.AI × LangChain', link: '/developer/loop-engineering', use: '長任務的驗證、事件驅動與持續改進' },
      { no: '07', title: 'AWS AgentCore Jam', link: '/developer/aws-agentcore', use: 'Runtime、Gateway、Memory、IAM 與觀測' },
      { no: '08', title: 'Stanford Online Agentic AI', link: '/developer/stanford-agentic-ai', use: 'test-time scaling、驗證、記憶和長任務評估' },
      { no: '09', title: 'Anthropic｜建立人機團隊', link: '/developer/human-agent-teams', use: '共用 agent 的決議、角色分工與逐步委派' },
      { no: '10', title: 'Claude Agent Skills', link: '/developer/claude-skills', extra: true, use: '把操作知識、參考與驗證程式做成可重用能力' },
      { no: '11', title: 'Google Skills ADK', link: '/developer/google-adk', extra: true, use: 'Python／YAML、工具、Session、State 與 Memory' },
      { no: '12', title: 'Claude Code in action', link: '/developer/claude-code', extra: true, use: 'CLAUDE.md、hooks、headless、GitHub 與驗證' },
      { no: '13', title: 'Codex Bootcamp 301', link: '/developer/codex-bootcamp', extra: true, use: '計畫、subagents、exec、SDK 與 CI/PR' },
      { no: '14', title: 'OpenAI｜上線與最佳化', link: '/developer/openai-production-optimization', extra: true, use: '準確度、延遲、成本的取捨，caching 與 Batch' },
      { no: '15', title: 'Anthropic｜Agent 評估入門', link: '/developer/anthropic-agent-evals', extra: true, use: '評分器、能力與回歸評估、從零開始的九個步驟' }
    ]
  },
  {
    key: 'clinical',
    name: '臨床醫師版',
    line: '臨床線',
    link: '/clinical/',
    summary: '依臺灣智慧醫療學校、AMA × 密西根大學與 AMA STEPS Forward 的原課閱讀圖文筆記。',
    courses: [
      { no: 'C1', title: '臺灣智慧醫療學校｜醫療 AI 學程', link: '/clinical/taiwan-medical-ai', match: ['/clinical/clinical-ai-pilot'], use: '驗證、公平性、人機協作與院內導入' },
      { no: 'C2', title: 'AMA × 密西根大學｜醫療 AI 課程系列', link: '/clinical/ama-ai-health-care', match: ['/clinical/ama-ai-', '/clinical/diagnostic-ai'], use: '七個單元：入門、方法、診斷、預後、系統、倫理、精準健康' },
      { no: 'C3', title: 'AMA STEPS Forward｜AI 病歷助理', link: '/clinical/ai-scribe', use: '病歷助理的試用、上線、錯誤與品質衡量' }
    ]
  }
]

const strip = (p) => p.replace(/\.html$/, '').replace(/\/index$/, '/')

export function findCourse(relativePath) {
  const path = strip('/' + relativePath.replace(/\.md$/, ''))
  for (const ed of editions) {
    for (const c of ed.courses) {
      if (path === c.link) return { edition: ed, course: c }
      if (c.match && c.match.some((m) => path.startsWith(m))) return { edition: ed, course: c }
    }
  }
  return null
}

// 主題區塊：一門課可出現在多個主題；能對到單堂時直接連到該堂。
export const themes = [
  {
    id: 'loop', edition: 'developer', short: '迴圈工具', name: 'Agent 迴圈與工具', color: '#1f6782', dark: '#6fb6d3',
    desc: '一次模型呼叫怎麼變成會用工具、會停、會等人核准的 agent。',
    items: [
      { no: '01', label: 'Claude Platform 101', link: '/developer/claude-platform' },
      { no: '02', label: 'OpenAI Builder Bootcamp', link: '/developer/openai-builder-bootcamp' },
      { no: '04', label: '把使用情境拆成任務、工具、成果', link: '/developer/microsoft-design' },
      { no: '04', label: '把各個角色先跑通', link: '/developer/microsoft-development' }
    ]
  },
  {
    id: 'interop', edition: 'developer', short: '互通技能', name: '工具互通與 Skills', color: '#2b7148', dark: '#79c39a',
    desc: '工具契約、可重用能力、跨服務委派與共用工具的授權。',
    items: [
      { no: '03', label: 'Google × Kaggle 五日課', link: '/developer/google-kaggle' },
      { no: '10', label: 'Claude Agent Skills', link: '/developer/claude-skills' },
      { no: '11', label: 'Google Skills ADK', link: '/developer/google-adk' },
      { no: '04', label: '共用工具也要能分開授權', link: '/developer/microsoft-toolbox' },
      { no: '04', label: '何時要跨服務委派', link: '/developer/microsoft-a2a' }
    ]
  },
  {
    id: 'evals', edition: 'developer', short: '評估觀測', name: '評估與觀測', color: '#833a72', dark: '#d394c4',
    desc: '從 trace 找證據、寫測試案例、驗證評分器，再拿版本做比較。',
    items: [
      { no: '05', label: '從 trace 找證據', link: '/developer/evals-observe' },
      { no: '05', label: '把要求寫成測試案例', link: '/developer/evals-benchmark' },
      { no: '05', label: '建立與驗證評分器', link: '/developer/evals-judges' },
      { no: '05', label: '核對動作、順序與結果', link: '/developer/evals-actions' },
      { no: '05', label: '比較版本並持續改進', link: '/developer/evals-improve' },
      { no: '04', label: '用三層機制看品質', link: '/developer/microsoft-evaluations' },
      { no: '06', label: 'DeepLearning.AI × LangChain', link: '/developer/loop-engineering' }
    ]
  },
  {
    id: 'deploy', edition: 'developer', short: '部署治理', name: '部署、權限與資料治理', color: '#3a5797', dark: '#8fa8dd',
    desc: '上線後誰執行、資料落在哪裡、權限怎麼切、怎麼追蹤。',
    items: [
      { no: '04', label: 'Microsoft｜從原型到上線', link: '/developer/microsoft-foundry' },
      { no: '04', label: '部署後實際送請求', link: '/developer/microsoft-deployment' },
      { no: '04', label: '問清楚資料落在哪裡', link: '/developer/microsoft-hosted-governance' },
      { no: '07', label: 'AWS AgentCore Jam', link: '/developer/aws-agentcore' }
    ]
  },
  {
    id: 'reasoning', edition: 'developer', short: '長任務', name: '推理、記憶與長任務', color: '#8f5d12', dark: '#dcae62',
    desc: 'test-time scaling、驗證、記憶，以及跑很久的任務怎麼收斂。',
    items: [
      { no: '08', label: 'Stanford Online Agentic AI', link: '/developer/stanford-agentic-ai' },
      { no: '06', label: 'DeepLearning.AI × LangChain', link: '/developer/loop-engineering' },
      { no: '11', label: 'Google Skills ADK', link: '/developer/google-adk' }
    ]
  },
  {
    id: 'devflow', edition: 'developer', short: '開發流程', name: '用 coding agent 開發與 CI', color: '#55615e', dark: '#a9b5b2',
    desc: '把 coding agent 放進日常開發：CLAUDE.md、hooks、subagents、CI 與 PR。',
    items: [
      { no: '12', label: 'Claude Code in action', link: '/developer/claude-code' },
      { no: '13', label: 'Codex Bootcamp 301', link: '/developer/codex-bootcamp' }
    ]
  },
  {
    id: 'teams', edition: 'developer', short: '人機協作', name: '人機團隊與分工', color: '#a03838', dark: '#e08f8f',
    desc: '共用 agent 怎麼找決議、按角色分工，逐步擴大委派。',
    items: [
      { no: '09', label: 'Anthropic｜建立人機團隊', link: '/developer/human-agent-teams' },
      { no: '02', label: 'OpenAI Builder Bootcamp', link: '/developer/openai-builder-bootcamp' }
    ]
  },
  {
    id: 'basics', edition: 'clinical', short: '醫療基礎', name: '醫療 AI 的基礎與方法', color: '#1f6782', dark: '#6fb6d3',
    desc: '醫療 AI 能做什麼、模型怎麼學，以及判讀結果要先懂的方法。',
    items: [
      { no: 'C2', label: '醫療 AI 入門', link: '/clinical/ama-ai-introduction' },
      { no: 'C2', label: '醫療 AI 的方法', link: '/clinical/ama-ai-methodologies' },
      { no: 'C1', label: '臺灣智慧醫療學校｜醫療 AI 學程', link: '/clinical/taiwan-medical-ai' }
    ]
  },
  {
    id: 'practice', edition: 'clinical', short: '臨床應用', name: '診斷、預後與精準健康', color: '#833a72', dark: '#d394c4',
    desc: '用臨床例題讀懂 AI 在診斷、預後、治療與精準健康的表現。',
    items: [
      { no: 'C2', label: 'AI 用於診斷', link: '/clinical/diagnostic-ai' },
      { no: 'C2', label: 'AI 用於預後與治療', link: '/clinical/ama-ai-prognosis' },
      { no: 'C2', label: 'AI 與精準健康', link: '/clinical/ama-ai-precision-health' }
    ]
  },
  {
    id: 'adoption', edition: 'clinical', short: '院內導入', name: '院內導入、倫理與治理', color: '#2b7148', dark: '#79c39a',
    desc: '從定義用途、本院測試、小規模試行到持續監測，以及倫理與法律。',
    items: [
      { no: 'C1', label: '打造人機協作系統', link: '/clinical/clinical-ai-pilot' },
      { no: 'C2', label: 'AI 在醫療系統的實際應用', link: '/clinical/ama-ai-health-system' },
      { no: 'C2', label: '醫療 AI 的倫理與法律考量', link: '/clinical/ama-ai-ethics' }
    ]
  },
  {
    id: 'scribe', edition: 'clinical', short: '病歷助理', name: 'AI 病歷助理', color: '#8f5d12', dark: '#dcae62',
    desc: '病歷助理的試用、上線、草稿錯誤，以及病歷時間與品質怎麼衡量。',
    items: [
      { no: 'C3', label: 'AMA STEPS Forward｜AI 病歷助理', link: '/clinical/ai-scribe' }
    ]
  }
]

// 課程總覽頁：該課出現過的所有主題（與首頁「依課程」相同）；單堂頁：直接連到該堂的主題。
export const themesOfCourse = (no) => themes.filter((t) => t.items.some((i) => i.no === no))

export function themesFor(relativePath) {
  const path = strip('/' + relativePath.replace(/\.md$/, ''))
  const hit = findCourse(relativePath)
  if (hit && path === hit.course.link) return themesOfCourse(hit.course.no)
  return themes.filter((t) => t.items.some((i) => i.link === path))
}

export function courseTitle(no) {
  for (const ed of editions) for (const c of ed.courses) if (c.no === no) return c.title
  return ''
}
