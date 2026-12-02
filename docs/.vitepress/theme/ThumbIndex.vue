<script setup>
import { computed } from 'vue'
import { useData, withBase } from 'vitepress'
import { findCourse, themes, themesFor } from './courses.js'

const { page } = useData()
const hit = computed(() => findCourse(page.value.relativePath))
const list = computed(() => (hit.value ? themes.filter((t) => t.edition === hit.value.edition.key) : []))
const on = computed(() => new Set(themesFor(page.value.relativePath).map((t) => t.id)))
</script>

<template>
  <nav v-if="list.length" class="thumb-index" aria-label="主題索引">
    <a
      v-for="t in list"
      :key="t.id"
      :href="withBase(`/#${t.id}`)"
      :class="{ on: on.has(t.id) }"
      :style="{ '--c-l': t.color, '--c-d': t.dark }"
      :title="t.name"
    >{{ t.short }}</a>
  </nav>
</template>
