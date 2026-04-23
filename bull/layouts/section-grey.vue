<template>
  <div class="slidev-layout bull-section-grey">
    <img class="logo" src="/bull-logo-color.png" alt="Bull" />
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
.bull-section-grey {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: #d0d0d0;
  background-image: url('/bg-content.jpg');
  background-size: cover;
  background-position: center;
}

/* dark: fond ardoise foncé — distinct de section-blue (navy) */
html.dark .bull-section-grey {
  background-image: none;
  background-color: #1e293b;
}

.logo {
  position: absolute;
  top: 1.8rem;
  left: 2.5rem;
  height: 2rem;
  z-index: 10;
}

html.dark .logo {
  content: url('/bull-logo-white.png');
}

.content {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 0 3.5rem;
  width: 62%;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 800;
  font-size: 2.4rem;
  color: var(--bull-navy);
  line-height: 1.2;
  margin: 0;
}

html.dark .content :deep(h1) {
  color: #fff;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.3rem;
  color: var(--bull-dark);
  margin: 0.5rem 0 0;
}

html.dark .content :deep(h2) {
  color: rgba(255,255,255,0.85);
}

.content :deep(p) {
  font-family: 'Montserrat', sans-serif;
  font-size: 1rem;
  color: var(--bull-gray-mid);
  margin: 0.6rem 0 0;
}

html.dark .content :deep(p) {
  color: rgba(255,255,255,0.65);
}
</style>
