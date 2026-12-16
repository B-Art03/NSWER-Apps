<script setup lang="ts">

</script>

<template>
  <!-- Temporary Banner for Updates and Release Info -->
  <UBanner color="secondary" icon="i-lucide-info" title="App Version 0.0.1 – This App is currently being developed and version 1.0 is scheduled to release around NMIXX's 5th anniversary." close/>

  <!-- Go to Calendar Button -->
  <div class="flex justify-center">
    <UButton icon="i-lucide-calendar" size="md" color="secondary" variant="solid" class="button">
      <NuxtLink to="/views">Go To Calendar</NuxtLink>
    </UButton>

    <USeparator label="or go directly to your preferred view" />

    <CalendarViewSelector></CalendarViewSelector>
  </div>

  <!-- Featured -->
  <div>
    <Featured></Featured>
<!--    <NuxtLink to="/nswer" class="text-blue-500 hover:underline mt-2 inline-block">Learn More</NuxtLink>-->
  </div>

  <!-- Preferences -->
  <div>
    <h2>Preferences</h2>
    <Settings></Settings>
  </div>

  <!-- About Section -->
  <div>
    <About></About>
  </div>
</template>

<style scoped>
button {
  padding: 1rem 100px;
  margin: 1rem;
}

div {
  margin-bottom: 2rem;
}
</style>