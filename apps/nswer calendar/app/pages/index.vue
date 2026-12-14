<script setup lang="ts">

</script>

<template>
  <UBanner color="secondary" icon="i-lucide-info" title="App Version 0.0.1 – This App is currently being developed and version 1.0 is scheduled to release around NMIXX's 5th anniversary." close/>
  <div class="flex justify-center">
    <UButton icon="i-lucide-calendar" size="md" color="secondary" variant="solid" class="button">
      <NuxtLink to="/views">Go To Calendar</NuxtLink>
    </UButton>
  </div>

</template>

<style scoped>
div {
  padding: 1rem;
}

button {
  padding: 1rem;
  padding-left: 100px;
  padding-right: 100px;
}
</style>