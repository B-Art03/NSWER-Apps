<script setup lang="ts">
  import type { TabsItem } from '@nuxt/ui'

  const value = ref('')

  const items: TabsItem[] = [
    {
      label: 'Text',
      icon: 'i-lucide-a-large-small'
    },
    {
      label: 'Photo',
      icon: 'i-lucide-camera'
    },
    {
      label: 'Video',
      icon: 'i-lucide-video'
    },
    {
      label: 'Link',
      icon: 'i-lucide-link'
    }
  ]
</script>

<template>
  <UBanner color="secondary" icon="i-lucide-info" title="Search has not been implemented yet." close/>

  <div>
    <UTabs
        :items="items"
        :content="false"
        :ui="{
      list: 'justify-around w-full',
      trigger: 'grow flex-col gap-1 py-1',
      label: 'text-[10px]/3'
    }"
        class="w-full"
    />
    <UInput v-model="value" variant="outline" placeholder="Search..." size="xl" class="w-[90%]"/>
  </div>

  <hr>

  <div>
    <h2>Results</h2>

  </div>
</template>

<style scoped>
div {
  padding: 1rem;
}
</style>