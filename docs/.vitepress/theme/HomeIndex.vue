<script setup>
import { nextTick, onMounted, ref, watch } from 'vue'
import { withBase } from 'vitepress'
import { editions, themes, courseTitle, themesOfCourse } from './courses.js'

const byEdition = editions.map((ed) => ({ ...ed, themes: themes.filter((t) => t.edition === ed.key) }))
const tint = (t) => ({ '--c-l': t.color, '--c-d': t.dark })
const total = editions.reduce((n, e) => n + e.courses.length, 0)

const tabs = [
  { key: 'theme', label: '依主題' },
  { key: 'course', label: '依課程' },
]
const view = ref('theme')
const KEY = 'home-view'

// 方向鍵切換分頁，焦點跟著移到新選取的分頁（等 DOM 更新後再移）
async function switchTab(e) {
  view.value = view.value === 'theme' ? 'course' : 'theme'
  await nextTick()
  e.target.parentElement.querySelector(`#tab-${view.value}`)?.focus()
}

onMounted(() => {
  const id = location.hash.slice(1)
  if (id && themes.some((t) => t.id === id)) return // 從章節頁的主題標籤跳回來
  try {
    if (localStorage.getItem(KEY) === 'course') view.value = 'course'
  } catch {}
})
watch(view, (v) => {
  try { localStorage.setItem(KEY, v) } catch {}
  // 切到依課程時清掉主題錨點，重新整理才會停在依課程
  if (v === 'course' && location.hash) history.replaceState(null, '', location.pathname + location.search)
})
// 從課程列的主題標籤跳到主題區塊：先切回依主題，面板顯示後再捲動
async function goTheme(id) {
  view.value = 'theme'
  await nextTick()
  history.replaceState(null, '', `#${id}`)
  document.getElementById(id)?.scrollIntoView({ block: 'start' })
}
</script>

<template>
  <div class="home">
    <header class="a-head">
      <h1>AI Agent 課程筆記</h1>
      <p>依公開課程整理的繁體中文圖文筆記，共 {{ total }} 門課。可以依主題找要解決的問題，也可以依課程逐門看。</p>
    </header>

    <div class="a-tabs" role="tablist" aria-label="瀏覽方式">
      <button
        v-for="t in tabs"
        :key="t.key"
        role="tab"
        :id="`tab-${t.key}`"
        :aria-selected="view === t.key"
        :aria-controls="`panel-${t.key}`"
        :tabindex="view === t.key ? 0 : -1"
        @click="view = t.key"
        @keydown.right.left.prevent="switchTab"
      >{{ t.label }}</button>
    </div>

    <div v-show="view === 'theme'" id="panel-theme" role="tabpanel" aria-labelledby="tab-theme">
      <section v-for="ed in byEdition" :key="ed.key" class="a-ed">
        <div class="a-ed-head">
          <h2>{{ ed.name }}</h2>
          <nav class="a-jump" :aria-label="`${ed.name}主題`">
            <a v-for="t in ed.themes" :key="t.id" :href="`#${t.id}`" :style="tint(t)">{{ t.short }}</a>
          </nav>
        </div>
        <div class="a-grid">
          <article v-for="t in ed.themes" :id="t.id" :key="t.id" class="a-block" :style="tint(t)">
            <h3><span class="tab">{{ t.short }}</span>{{ t.name }}</h3>
            <p class="desc">{{ t.desc }}</p>
            <ul>
              <li v-for="i in t.items" :key="i.link">
                <a :href="withBase(i.link)">
                  <span class="no" :title="courseTitle(i.no)">{{ i.no }}</span>
                  <span class="lbl">{{ i.label }}</span>
                </a>
              </li>
            </ul>
          </article>
        </div>
      </section>
    </div>

    <div v-show="view === 'course'" id="panel-course" role="tabpanel" aria-labelledby="tab-course">
      <section v-for="ed in byEdition" :key="ed.key" class="a-ed">
        <div class="a-ed-head">
          <h2>{{ ed.name }}</h2>
          <p class="a-summary">{{ ed.summary }}</p>
        </div>
        <ol class="a-courses">
          <li v-for="c in ed.courses" :key="c.no">
            <a class="a-course" :href="withBase(c.link)">
              <span class="no">{{ c.no }}</span>
              <span class="body">
                <span class="lbl">{{ c.title }}<span v-if="c.extra" class="extra">補充</span></span>
                <span class="use">{{ c.use }}</span>
              </span>
            </a>
            <span class="chips">
              <a v-for="t in themesOfCourse(c.no)" :key="t.id" :href="`#${t.id}`" :style="tint(t)" @click.prevent="goTheme(t.id)">{{ t.short }}</a>
            </span>
          </li>
        </ol>
      </section>
    </div>
  </div>
</template>
