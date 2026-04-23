<template>
  <div class="slidev-layout bull-end">
    <img class="logo" src="/bull-logo-white.png" alt="Bull" />
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
/*
  Usage:
  ---
  layout: end
  ---
  Merci.
  Slide de fin minimaliste sur fond navy.
  Laissez le slot vide pour un fond pur, ou ajoutez un message court.
*/

.bull-end {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-image: url('/bg-section-navy.jpg');
  background-size: cover;
  background-position: center;
}

.logo {
  position: absolute;
  top: 1.8rem;
  left: 2.5rem;
  height: 2rem;
  z-index: 10;
}

.content {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  text-align: center;
  padding: 2rem 4rem;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 800;
  font-size: 3.5rem;
  color: #fff;
  margin: 0;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 500;
  font-size: 1.3rem;
  color: rgba(255, 255, 255, 0.7);
  margin: 0.6rem 0 0;
}

.content :deep(p) {
  font-family: 'Roboto', sans-serif;
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.55);
  margin: 0.4rem 0 0;
}
</style>
