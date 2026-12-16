<script setup lang="ts">
import type { AuthFormField } from '@nuxt/ui'

const fields = ref<AuthFormField[]>([
  {
    name: 'email',
    type: 'text',
    label: 'Email'
  },
  {
    name: 'password',
    type: 'password',
    label: 'Password'
  }
])
</script>

<template>
  <h1>NSWER Calendar</h1>
  <h2>Log In</h2>
  <p>You do not need to have an account to use the page. You only need it to save preferences and save content.</p>

  <UAuthForm
      title="Login"
      description="Enter your credentials to access your account."
      icon="i-lucide-user"
      :fields="fields"
      class="max-w-md"
  />
</template>

<style scoped>

</style>