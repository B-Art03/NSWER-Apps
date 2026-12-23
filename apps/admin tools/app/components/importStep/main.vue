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
        <ImportStepImporter/>
      </div>
    </template>
    <template #addEditContent>
      <div class="p-5">
        <ImportStepForm></ImportStepForm>
      </div>
    </template>
    <template #review>
      <ImportStepReview/>
    </template>
  </UStepper>
</template>

<style scoped>

</style>