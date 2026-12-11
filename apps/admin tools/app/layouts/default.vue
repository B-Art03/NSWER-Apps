<script setup lang="ts">
</script>
<template>
  <div>
    <header class="shadow-sm bg-white">
      <h1>NSWER Calendar Admin Tools</h1>
      <nav class="container mx-auto p-4 flex justify-between">
        <ul>
          <li><NuxtLink to="/">Home</NuxtLink></li>
          <li><NuxtLink to="/import">Import & Add Content</NuxtLink></li>
          <li><NuxtLink to="/editcontent">Edit Existing Content</NuxtLink></li>
          <li><NuxtLink to="/editdisplay">Edit Website Display</NuxtLink></li>
          <li><NuxtLink to="/transcribe">Transcribe Content</NuxtLink></li>
        </ul>
      </nav>
    </header>
    <hr>

    <p>This site provides tools you need to maintain the NSWER Calendar. You can manipulate pretty much all content from here. Editing the underlying structure and functionality is not possible. However, you're welcome to check out the code on GitHub and make pull requests.</p>
    <p>(put github link here or in footer)</p>
  </div>
  <div>
    <slot />
  </div>
</template>