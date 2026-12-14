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

function openSettings() {
  console.log('Opening Settings')
}

</script>

<template>
  <UHeader :ui="{ root: 'static' }">
    <template #title>
      <img src="/icon-green.svg" alt="My Site" class="h-6 w-auto">
    </template>

    <UNavigationMenu :items="items" />

    <template #right>
      <UColorModeButton class="button"/>

      <UTooltip text="Open Settings"">
        <UButton
            color="neutral"
            variant="ghost"
            @click="openSettings"
            icon="i-lucide-settings"
            aria-label="Settings"
            class="button"
        />
      </UTooltip>
    </template>
    <template #body>
      <UNavigationMenu :items="items" orientation="vertical" class="-mx-2.5" />
    </template>
    <template #bottom>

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
.router-link-exact-active {
  color: #51cbe8;
}
</style>