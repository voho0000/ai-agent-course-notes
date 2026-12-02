import { h } from 'vue'
import DefaultTheme from 'vitepress/theme'
import HomeIndex from './HomeIndex.vue'
import DocMark from './DocMark.vue'
import ThumbIndex from './ThumbIndex.vue'
import './style.css'
import './handbook.css'

export default {
  extends: DefaultTheme,
  Layout: () =>
    h(DefaultTheme.Layout, null, {
      'doc-before': () => h(DocMark),
      'layout-bottom': () => h(ThumbIndex),
    }),
  enhanceApp({ app }) {
    app.component('HomeIndex', HomeIndex)
  },
}
