<script setup lang="ts">
import * as z from 'zod'
import type { FormSubmitEvent } from '@nuxt/ui'
import { CalendarDate } from '@internationalized/date'
import { en } from '@nuxt/ui/locale'

const schema = z.object({
  title: z.string().min(1, 'Title is required'),
  link: z.string().url({ protocol: /^https?$/, error: 'Enter a valid link' }),
  category: z.string({ error: 'Pick a category' }).min(1, 'Pick a category'),
  description: z.string().max(500, 'Max 500 characters').optional(),
  publishDate: z.instanceof(CalendarDate, { message: 'Pick a date' }).optional()
})

type Schema = z.output<typeof schema>

const state = shallowReactive<Partial<Schema>>({
  title: undefined,
  link: undefined,
  category: undefined,
  description: undefined,
  publishDate: undefined
})

async function onAutoFill() {
  state.title = 'Sample Title'
  state.link = 'https://example.com'
  state.category = 'news'
  state.description = 'Sample description'
  state.publishDate = new CalendarDate(2022, 2, 22)
}

const inputDate = useTemplateRef('inputDate')

const toast = useToast()
async function onSubmit(event: FormSubmitEvent<Schema>) {
  toast.add({ title: 'Post Added', description: 'The post and its content have been added to the database.', color: 'success' })
  console.log(event.data)
}

async function onCancel() {
  toast.add({ title: 'Reset', description: 'Form Data has been cleared. You may start again.', color: 'warning' })
  console.log(event.data)
}

</script>

<template>
  <div class="w-full mx-auto">
    <UForm :schema="schema" :state="state" class="p-5 rounded-md space-y-3" @submit="onSubmit">
      <h1 class="text-4xl">Add New Content</h1>
      <div class="w-full text-gray-500 italic">
        <p>To get started insert a link in the form and click on the auto-fill button or choose content from the feed and fill the form from there.</p>
        <p>If you have multiple links, that don't lead to the same content, or you only have time to save them now you can add them to the Content Stack below.</p>
      </div>
      <h2 class="text-2xl">New Post</h2>
      <div class="w-full text-gray-500 italic">
        <p>To get started create a new post. The way the system works you create a post then add content to it.</p>
      </div>

      <UFormField label="Link" name="link" size="lg" required>
        <div class="flex gap-2">
          <UInput v-model="state.link" class="w-full" type="url" />
          <UButton class="w-[15%] justify-center" size="sm" @click="onAutoFill">Auto-Fill Info</UButton>
        </div>
      </UFormField>

      <UFormField label="Title" name="title" size="lg" required>
        <UInput v-model="state.title" class="w-full"/>
      </UFormField>



      <UFormField label="Category" name="category" size="lg" required>
        <USelect v-model="state.category" :items="[{ label: 'News', value: 'news' }, { label: 'Blog', value: 'blog' }, { label: 'Tutorial', value: 'tutorial' }]" class="w-full" />
      </UFormField>

      <UFormField label="Description" name="description" size="lg">
        <UTextarea v-model="state.description" class="w-full" />
      </UFormField>

      <div class="flex gap-2">
        <UFormField label="Date Published" name="publishDate" size="lg">
          <!--        <UInput v-model="state.date" class="w-full" type="date" />-->
          <UInputDate ref="inputDate" v-model="state.publishDate" locale="en-CA" class="w-full">
            <template #trailing>
              <UPopover :reference="inputDate?.inputsRef[3]?.$el">
                <UButton
                    color="neutral"
                    variant="link"
                    size="sm"
                    icon="i-lucide-calendar"
                    aria-label="Select a date"
                    class="px-0"
                />

                <template #content>
                  <UCalendar v-model="state.publishDate" class="p-2" />
                </template>
              </UPopover>
            </template>
          </UInputDate>
        </UFormField>
        <UFormField label="Time Published (KST)" name="publishTime" size="lg">
          <UInputTime ref="inputDate" v-model="state.publishTime" locale="en-CA" class="w-full" />
        </UFormField>
      </div>


      <UButton class="mt-10" block label="Add Content" type="submit" size="lg"/>
      <UButton class="mt-2" color="neutral" block label="Reset" @click="onCancel" size="lg"/>
    </UForm>
  </div>
</template>

<style scoped>
</style>