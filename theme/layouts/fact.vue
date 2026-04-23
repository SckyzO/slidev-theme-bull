<template>
  <div class="slidev-layout bull-fact">
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
/*
  Usage:
  ---
  layout: fact
  ---
  # 99.9 %
  SLA de disponibilité garanti sur les 7 régions
  H1 = grande stat / chiffre  |  p = description sous le chiffre
*/

.bull-fact {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: var(--bull-bg);
  background-image: url('/bg-content-bottom.jpg');
  background-size: cover;
  background-position: center;
}

html.dark .bull-fact {
  background-image: none;
}

.content {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  padding: 2rem 5rem 3rem;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 800;
  font-size: 5rem;
  color: var(--bull-red);
  line-height: 1;
  margin: 0 0 0.6rem;
  letter-spacing: -0.02em;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.4rem;
  color: var(--bull-heading);
  margin: 0 0 0.5rem;
}

.content :deep(p) {
  font-family: 'Roboto', sans-serif;
  font-size: 1rem;
  color: var(--bull-text-muted);
  margin: 0;
  line-height: 1.5;
  max-width: 480px;
}
</style>
