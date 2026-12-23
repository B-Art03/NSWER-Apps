import { defineStore } from 'pinia'

export const useActiveContentStore = defineStore('activeContent', {
    state: () => ({
        emptyContent: {
            id: null,
            link : '',
            title: '',
        },
        activeContent: null,
    }),
    actions: {
    },
    getters: {
    }
})

if (import.meta.hot) {
  import.meta.hot.accept(acceptHMRUpdate(useActiveContentStore, import.meta.hot))
}