<script setup lang="ts">
import type { NavigationMenuItem } from '@nuxt/ui'

const route = useRoute()

const items = computed<NavigationMenuItem[]>(() => [
  {
    label: 'Add Content',
    to: '/import',
    active: route.path.startsWith('/import')
  },
  {
    label: 'Edit Content',
    to: '/editcontent',
    active: route.path.startsWith('/editcontent')
  },
  {
    label: 'Edit Website Display',
    to: '/editdisplay',
    active: route.path.startsWith('/editdisplay')
  },
  {
    label: 'Transcribe Content',
    to: '/transcribe',
    active: route.path.startsWith('/transcribe')
  }
])

const openSettings = ref(false)
</script>
<template>
  <footer>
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
  <hr>
  <UFooter>
    <p>This site provides tools you need to maintain the NSWER Calendar. You can manipulate pretty much all content from here. Editing the underlying structure and functionality is not possible. However, you're welcome to check out the code on GitHub and make pull requests.</p>

    <template #right>
      <UTooltip text="DM me">
        <UButton
            icon="i-simple-icons-x"
            color="neutral"
            variant="ghost"
            to="https://x.com/NMIXXBricks"
            target="_blank"
            aria-label="Twitter"
        />
      </UTooltip>
      <UTooltip text="View Project on GitHub">
        <UButton
            color="neutral"
            variant="ghost"
            to="https://github.com/B-Art03/NSWER-Apps"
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

</style>