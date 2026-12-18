<script setup lang="ts">
import * as z from 'zod'
import type { FormSubmitEvent } from '@nuxt/ui'

const schema = z.object({
  title: z.string().min(1, 'Title is required'),
  link: z.string().url({ protocol: /^https?$/, error: 'Enter a valid link' }),
  category: z.string({ error: 'Pick a category' }).min(1, 'Pick a category'),
  description: z.string().max(500, 'Max 500 characters').optional()
})

type Schema = z.output<typeof schema>

const state = reactive<Partial<Schema>>({
  title: undefined,
  link: undefined,
  category: undefined,
  description: undefined
})

const toast = useToast()
async function onSubmit(event: FormSubmitEvent<Schema>) {
  toast.add({ title: 'Success', description: 'The form has been submitted.', color: 'success' })
  console.log(event.data)
}
</script>

<template>
  <div class="w-full mx-auto py-5">
    <UForm :schema="schema" :state="state" class="p-10 rounded-md space-y-3" @submit="onSubmit">
      <h1 class="text-4xl">Add Content</h1>
      <UFormField label="Title" name="title" size="lg">
        <UInput v-model="state.link" />
      </UFormField>

      <UFormField label="Link" name="link" size="lg">
        <UInput v-model="state.link" />
      </UFormField>

      <UFormField label="Category" name="category" size="lg">
        <USelect v-model="state.category" :options="[{ label: 'News', value: 'news' }, { label: 'Blog', value: 'blog' }, { label: 'Tutorial', value: 'tutorial' }]" />
      </UFormField>

      <UFormField label="Description" name="description" size="lg">
        <UTextarea v-model="state.description" />
      </UFormField>

      <UButton class="mt-3" block label="Add Content" type="submit" size="lg"/>
    </UForm>
  </div>
</template>

<style scoped>
</style>