<script setup lang="ts">
import * as z from 'zod'
import type { FormSubmitEvent } from '@nuxt/ui'

const schema = z.object({
  link: z.string().url({ protocol: /^https?$/, error: 'Enter a valid link' })
})

type Schema = z.output<typeof schema>

const state = shallowReactive<Partial<Schema>>({
  link: undefined
})

async function onAutoFill() {
  state.link = 'https://example.com'
}

const toast = useToast()
async function onSubmit(event: FormSubmitEvent<Schema>) {
  toast.add({ title: 'Post Added', description: 'The post and its content have been added to the database.', color: 'success' })
  console.log(event.data)
}
</script>

<template>
  <div>
    <!--  This is empty so that in the Content Page there is the option to go directly to Step 2. That way I don't have bring the stepper in here.  -->

    <USeparator color="primary" type="solid" label="OR" class="py-5"/>

    <h3 class="text-xl">1 Insert Link</h3>
    <div class="flex gap-2 py-5">
      <UInput v-model="state.link" class="w-full" type="url" />
      <UButton class="w-[15%] justify-center" size="sm" @click="onAutoFill">Auto-Fill Info</UButton>
    </div>

    <USeparator color="primary" type="solid" label="OR" class="py-5"/>

    <div>
      <h3 class="text-xl">2 Edit Existing Content</h3>

      <div class="flex gap-2 py-5">
        <UInput variant="outline" placeholder="Search..." size="xl" class="w-[90%] py-5"/>
        <UButton class="w-[15%] h-[40px] justify-center" size="sm" @click="onAutoFill">Search</UButton>
      </div>
    </div>

    <USeparator color="primary" type="solid" label="OR" class="py-5"/>

    <div>
      <h3 class="text-xl">3 Choose from the Feed</h3>
      <ContentStack></ContentStack>
    </div>
  </div>
</template>

<style scoped>

</style>