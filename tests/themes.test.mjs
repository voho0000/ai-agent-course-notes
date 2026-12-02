// 守衛：課程總覽頁頁首的主題標籤必須與首頁「依課程」列出的主題一致，單堂頁只標直接連到它的主題。
import assert from 'node:assert/strict'
import { existsSync } from 'node:fs'
import { editions, themes, themesFor, themesOfCourse } from '../docs/.vitepress/theme/courses.js'

const ids = (ts) => ts.map((t) => t.id).sort()
for (const ed of editions) for (const c of ed.courses) {
  assert.deepEqual(ids(themesFor(c.link.slice(1) + '.md')), ids(themesOfCourse(c.no)),
    `${c.no} 總覽頁的主題標籤與首頁不一致：修 courses.js 的 themesFor`)
}
for (const t of themes) for (const i of t.items) {
  assert.ok(existsSync('docs' + i.link + '.md'), `主題 ${t.id} 連到不存在的頁面 ${i.link}`)
  const page = i.link.slice(1) + '.md'
  assert.ok(themesFor(page).includes(t), `${i.link} 頁首漏標主題 ${t.id}`)
}
console.log('themes ok')
