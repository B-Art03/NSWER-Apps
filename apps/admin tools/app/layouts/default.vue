<script setup lang="ts">
import type { NavigationMenuItem } from '@nuxt/ui'

const route = useRoute()

const items = computed<NavigationMenuItem[]>(() => [
  {
    label: 'Calendar',
    to: '/views',
    active: route.path.startsWith('/views')
  },
  {
    label: 'Search',
    to: '/search',
    active: route.path.startsWith('/search')
  },
  {
    label: 'Wiki',
    to: '/wiki',
    active: route.path.startsWith('/wiki')
  },
  {
    label: 'NSWER',
    to: '/nswer',
    active: route.path.startsWith('/nswer')
  }
])

const items2: NavigationMenuItem[] = [
  {
    label: 'Figma Kit',
    to: 'https://go.nuxt.com/figma-ui',
    target: '_blank'
  },
  {
    label: 'Playground',
    to: 'https://stackblitz.com/edit/nuxt-ui',
    target: '_blank'
  },
  {
    label: 'Releases',
    to: 'https://github.com/nuxt/ui/releases',
    target: '_blank'
  }
]

const openSettings = ref(false)
</script>
<template>
  <div>
    <header class="shadow-sm">
      <h1 class="heading mx-auto p-4">NSWER Calendar Admin Tools</h1>
      <nav class="container mx-auto p-4 flex justify-between">
        <ul class="flex gap-4">
          <li><NuxtLink to="/">Home</NuxtLink></li>
          <li><NuxtLink to="/import">Import & Add Content</NuxtLink></li>
          <li><NuxtLink to="/editcontent">Edit Existing Content</NuxtLink></li>
          <li><NuxtLink to="/editdisplay">Edit Website Display</NuxtLink></li>
          <li><NuxtLink to="/transcribe">Transcribe Content</NuxtLink></li>
        </ul>
        <UColorModeButton />
      </nav>
    </header>
    <hr>
  </div>
  <div class="container mx-auto p-4">
    <slot />
  </div>
  <footer>
    <p>This site provides tools you need to maintain the NSWER Calendar. You can manipulate pretty much all content from here. Editing the underlying structure and functionality is not possible. However, you're welcome to check out the code on GitHub and make pull requests.</p>
    <p>(put github link here or in footer)</p>
  </footer>
  <UHeader :ui="{ root: 'static' }">
    <template #title>
      <img src="/icon-green.svg" alt="My Site" class="h-6 w-auto">
    </template>

    <UNavigationMenu :items="items" color="primary" :ui="{
      list: 'gap-2',
      link: 'px-5 py-2.5 text-base'
      }"/>

    <template #right>
      <UColorModeButton class="button"/>

      <UModal
          v-model:open="openSettings"
          title="Settings"
          description="Manage your preferences"
          :ui="{
      content: 'max-w-[95vw] w-[95vw] h-[90vh]',
      body: 'overflow-y-auto'
    }"
      >
        <UButton label="Settings" icon="i-lucide-settings" color="neutral" variant="ghost" aria-label="Settings"/>

        <template #body>
          <Settings></Settings>
        </template>

        <template #footer="{ close }">
          <UButton label="Cancel" color="neutral" variant="outline" @click="close" />
          <UButton label="Save" />
        </template>
      </UModal>
    </template>

    <template #body>
      <UNavigationMenu :items="items" orientation="vertical" class="-mx-2.5" />
    </template>

  </UHeader>

  <UMain>
    <div>
      <slot />
    </div>
  </UMain>
  <UFooter>
    <template #left>
      <p>...</p>
    </template>

    <UNavigationMenu :items="items2" variant="link" />

    <template #right>
      <UButton
          icon="i-simple-icons-discord"
          color="neutral"
          variant="ghost"
          to="https://go.nuxt.com/discord"
          target="_blank"
          aria-label="Discord"
      />
      <UTooltip text="Open on GitHub" :kbds="['meta', 'G']">
        <UButton
            color="neutral"
            variant="ghost"
            to="https://github.com/nuxt/ui"
            target="_blank"
            icon="i-simple-icons-github"
            aria-label="GitHub"
            class="button"
        />
      </UTooltip>
    </template>
  </UFooter>
</template>

<style scoped>
  .router-link-exact-active {
    color: #12b488;
  }
</style>