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
  }
])
</script>

<template>
  <div class="p-5">
    <h2 class="text-4xl">Edit Existing Content</h2>
    <!--v-model="value"-->
    <UInput variant="outline" placeholder="Search..." size="xl" class="w-[90%] py-5"/>
    <div class="py-5">
      <h3 class="text-xl py-2">Results</h3>
      <hr>
    </div>
  </div>
  <USeparator color="primary" type="solid" size="lg" class="p-5 rounded-sm"/>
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