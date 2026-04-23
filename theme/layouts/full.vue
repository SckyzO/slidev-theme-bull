<template>
  <div class="slidev-layout bull-full">
    <slot />
  </div>
</template>

<style scoped>
/*
  Usage:
  ---
  layout: full
  ---
  Contenu plein écran sans padding — idéal pour screenshots, dashboards, diagrammes.
*/

.bull-full {
  width: 100%;
  height: 100%;
  overflow: hidden;
  background-color: var(--bull-bg);
}
</style>
