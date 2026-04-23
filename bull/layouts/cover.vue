<template>
  <div class="slidev-layout bull-cover">
    <img class="logo" src="/bull-logo-color.png" alt="Bull" />
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
.bull-cover {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: #001845;
  background-image: url('/bg-cover.jpg');
  background-size: cover;
  background-position: center;
}

.logo {
  position: absolute;
  top: 1.8rem;
  left: 2.5rem;
  height: 2.2rem;
  z-index: 10;
}

.content {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 5rem 3.5rem 3rem 3rem;
  width: 58%;
}

.content :deep(h1) {
  font-family: 'Montserrat', Arial, sans-serif;
  font-weight: 800;
  font-size: 2.8rem;
  color: #fff;
  line-height: 1.15;
  margin: 0 0 1.2rem;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.3rem;
  color: #fff;
  margin: 0 0 0.4rem;
}

.content :deep(p) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 400;
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.85);
  margin: 0.25rem 0;
}
</style>
