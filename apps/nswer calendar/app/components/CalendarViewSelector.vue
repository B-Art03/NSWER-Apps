<script setup lang="ts">
const cards = ref([
  {
    title: 'Calendar',
    description: 'Standard Calendar View for all Events and Content',
    icon: 'i-lucide-calendar',
    to: '/views/calendar',
  },
  {
    title: 'Timeline',
    description: 'Timeline Scroll View for all Events and Content',
    icon: 'i-lucide-clock',
    to: '/views/timeline'
  }
])

const filterCards = ref([
  {
    title: 'Era',
    description: 'All Content sorted by Era',
    icon: 'i-lucide-filter',
    to: '/views/eras'
  },
  {
    title: 'Series',
    description: 'Content that is part of a Series or Collection',
    icon: 'i-lucide-book-open',
    to: '/views/series'
  },
  {
    title: 'Songs',
    description: 'View Content that is related to Songs and Lyrics',
    icon: 'i-lucide-music',
    to: '/views/songs'
  }
])
</script>

<template>
  <div>
    <h2>Views</h2>
    <UPageGrid>
      <UPageCard
          v-for="(card, index) in cards"
          :key="index"
          v-bind="card"
      />
    </UPageGrid>
  </div>
  <hr>
  <div>
    <h2>Special Views</h2>
    <UPageGrid>
      <UPageCard
          v-for="(card, index) in filterCards"
          :key="index"
          v-bind="card"
      />
    </UPageGrid>
  </div>
  <hr>
</template>

<style scoped>
div, h2, hr {
  margin: 1rem 1rem 1.5rem 1rem;
}
</style>