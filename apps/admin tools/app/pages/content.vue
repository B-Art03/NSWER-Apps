<script setup lang="ts">
import type { StepperItem } from '@nuxt/ui'
import { storeToRefs} from "pinia";

const activeContentStore = useActiveContentStore();
const { activeContent } = storeToRefs(activeContentStore);

const items: StepperItem[] = [
  {
    title: 'Start',
    slot: 'start',
    icon: 'i-lucide-compass'
  }, {
    title: 'Add or Edit Content',
    slot: 'addEditContent',
    icon: 'i-lucide-book-open'
  }, {
    title: 'Review',
    slot: 'review',
    icon: 'i-lucide-check-circle'
  }
]

const stepper =  useTemplateRef('stepper')


</script>

<template>
  <div class="py-5">
    <div class="flex justify-between px-5 mt-5">
      <UButton
          label="Previous"
          color="neutral"
          variant="outline"
          :disabled="!stepper?.hasPrev"
          @click="stepper?.prev()"
      />
      <UButton
          label="Next"
          :disabled="!stepper?.hasNext"
          @click="stepper?.next()"
      />
  </div>
  </div>
    <UStepper ref="stepper" disabled :items="items" class="w-full">
      <template #start>
        <div class="p-5">
          <ContentImporter/>
        </div>
      </template>
      <template #addEditContent>
        <div class="p-5">
          <ContentForm></ContentForm>
        </div>
      </template>
        <template #review>
          <div class="p-5">
            <h2 class="text-4xl">Review</h2>
            <div class="w-full text-gray-500 italic pt-5">
              <p>On this page you can review the content you have added or edited. You can also review the display of the website and other categories.</p>
            </div>
          </div>
      </template>
    </UStepper>

</template>

<style scoped>

</style>