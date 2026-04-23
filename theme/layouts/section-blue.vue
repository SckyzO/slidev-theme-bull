<template>
  <div class="slidev-layout bull-section-blue">
    <img class="logo" src="/bull-logo-white.png" alt="Bull" />
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
.bull-section-blue {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: #002055;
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
  padding: 0 3.5rem;
  width: 62%;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 800;
  font-size: 2.4rem;
  color: #fff;
  line-height: 1.2;
  margin: 0;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.3rem;
  color: rgba(255, 255, 255, 0.9);
  margin: 0.5rem 0 0;
}

.content :deep(p) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 400;
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.8);
  margin: 0.6rem 0 0;
}
</style>
