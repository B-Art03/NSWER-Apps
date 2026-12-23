<script setup lang="ts">
const ContentCards = ref([
  {
    title: 'Add or Edit Content',
    description: 'Add New Content to the Database or Edit Content that is already in the Database',
    icon: 'i-lucide-folder',
    to: '/content',
  },
  {
    title: 'Transcription',
    description: 'Transcribe Content, or Edit and Review Existing Transcriptions',
    icon: 'i-lucide-a-large-small',
    to: '/transcribe'
  }
])

const DisplayCards = ref([
  {
    title: 'Edit Display & Other Categories',
    description: 'Edit Eras, Events, Songs, Albums, Articles, People, and everything else.',
    icon: 'i-lucide-database',
    to: '/editother'
  },
  {
    title: 'Edit NSWER Page',
    description: 'Edit what is displayed on the NSWER Page',
    icon: 'i-lucide-fish',
    to: '/nswerpage'
  }
])
</script>

<template>
  <div class="p-5">
    <h2 class="text-4xl">NSWER Calendar Admin Tools</h2>
    <div class="w-full text-gray-500 italic pt-5">
      <p>Welcome! On this site you can add and edit pretty much every piece of content on the NSWER Calendar Site. Refer to the documentation below or reach out if you have questions.</p>
    </div>
  </div>
  <div class="p-5">
    <h2 class="pb-5">Content</h2>
    <UPageGrid>
      <UPageCard
          v-for="(card, index) in ContentCards"
          :key="index"
          v-bind="card"
      />
    </UPageGrid>
  </div>
  <div class="p-5">
    <h2 class="pb-5">Website Display</h2>
    <UPageGrid>
      <UPageCard
          v-for="(card, index) in DisplayCards"
          :key="index"
          v-bind="card"
      />
    </UPageGrid>
  </div>

  <div class="p-5">
    <h2 class="text-4xl">Documentation</h2>
    <div class="w-full text-gray-500 italic pt-5">
      <p>Nothing to see here yet. Enjoy some NMIXX in the meantime!</p>
      <p>Honestly, the site should be pretty simple and self-explanatory.</p>
    </div>
    <div class="w-full pt-5">
      <p><s>The video below provides an overview of the admin tools:</s></p>
    </div>
    <div class="flex">
      <iframe class="justify-center py-5" width="560" height="315" src="https://www.youtube.com/embed/a6uc6GvxY6I?si=OaZHKwgRtctLuyjk" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
    </div>
    <div>
      <h3 class="text-2xl">Adding Content</h3>
      <p>There are two ways to add content – either by using the main page for it or by adding for example events or a new era on the Edit Other page. Whereever you can link content to a page or wrapper there's a button somewhere to add new content as well.</p>
    </div>
  </div>
</template>

<style scoped>
</style>