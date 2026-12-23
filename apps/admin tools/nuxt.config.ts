// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  modules: ['@nuxt/image', '@nuxt/ui', ['@pinia/nuxt', {autoImports: ['defineStore', 'acceptHMRUpdate']}]],
  imports : {
    dirs: ['stores']
  },
  css: ['~/assets/css/main.css'],
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  colorMode: {
    preference: 'light'
    }
})
