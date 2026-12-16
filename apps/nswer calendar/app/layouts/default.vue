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
      <p class="text-muted text-sm">Copyright © {{ new Date().getFullYear() }}</p>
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
      <UButton
          icon="i-simple-icons-x"
          color="neutral"
          variant="ghost"
          to="https://go.nuxt.com/x"
          target="_blank"
          aria-label="X"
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

<style>

</style>