<script setup lang="ts">
const DisplayCards = ref([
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
  },
  {
    title: 'Series',
    description: 'Content that is part of a Series or Collection',
    icon: 'i-lucide-book-open',
    to: '/views/series'
  },
  {
    title: 'Series',
    description: 'Content that is part of a Series or Collection',
    icon: 'i-lucide-book-open',
    to: '/views/series'
  },
  {
    title: 'Series',
    description: 'Content that is part of a Series or Collection',
    icon: 'i-lucide-book-open',
    to: '/views/series'
  },
])
</script>

<template>
  <div class="p-5">
    <UPageGrid>
      <UPageCard
          v-for="(card, index) in DisplayCards"
          :key="index"
          v-bind="card"
      />
    </UPageGrid>
  </div>
</template>

<style scoped>

</style>