<script setup>
import { computed } from 'vue'
import { useData, withBase } from 'vitepress'
import { findCourse, themesFor } from './courses.js'

const { page } = useData()
const hit = computed(() => findCourse(page.value.relativePath))
const ts = computed(() => themesFor(page.value.relativePath))
const tint = (t) => ({ '--c-l': t.color, '--c-d': t.dark })
</script>

<template>
  <div v-if="hit" class="docmark">
    <a class="course" :href="withBase(hit.course.link)" :title="hit.course.title">{{ hit.course.no }}</a>
    <a v-for="t in ts" :key="t.id" class="theme" :style="tint(t)" :href="withBase(`/#${t.id}`)">{{ t.name }}</a>
  </div>
</template>
