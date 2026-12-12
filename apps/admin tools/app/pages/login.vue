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
  <h1>NSWER Calendar Admin Tools</h1>
  <h2>Log In</h2>
  <p>This is not the Main NSWER Calendar site. You need an existing account with admin permissions for this. Head over to (insert link later) to use the main service.</p>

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