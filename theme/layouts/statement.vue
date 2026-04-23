<template>
  <div class="slidev-layout bull-statement">
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
/*
  Usage:
  ---
  layout: statement
  ---
  # L'observabilité est un prérequis, pas une option.
  Fond navy, texte blanc centré — pour une affirmation forte.
*/

.bull-statement {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-image: url('/bg-section-navy.jpg');
  background-size: cover;
  background-position: center;
}

.content {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  padding: 2rem 6rem;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 800;
  font-size: 2.8rem;
  color: #fff;
  line-height: 1.2;
  margin: 0 0 1rem;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 500;
  font-size: 1.3rem;
  color: rgba(255, 255, 255, 0.75);
  margin: 0;
}

.content :deep(p) {
  font-family: 'Roboto', sans-serif;
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.65);
  margin: 0.5rem 0 0;
  line-height: 1.6;
}

.content :deep(strong) {
  color: var(--bull-red);
}
</style>
