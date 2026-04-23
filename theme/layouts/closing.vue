<template>
  <div class="slidev-layout bull-closing">
    <img class="logo" src="/bull-logo-white.png" alt="Bull" />
    <div class="content">
      <slot />
    </div>
    <div class="bottom-bar">
      <span v-if="$frontmatter?.presenter">{{ $frontmatter.presenter }}</span>
      <span v-if="$frontmatter?.date">{{ $frontmatter.date }}</span>
    </div>
  </div>
</template>

<style scoped>
.bull-closing {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: #8b1a0a;
  background-image: url('/bg-section-red.jpg');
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
  font-size: 3rem;
  color: #fff;
  line-height: 1.15;
  margin: 0;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.4rem;
  color: rgba(255, 255, 255, 0.9);
  margin: 0.6rem 0 0;
}

.content :deep(p) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 400;
  font-size: 1.05rem;
  color: rgba(255, 255, 255, 0.75);
  margin: 0.5rem 0 0;
}

.bottom-bar {
  position: absolute;
  bottom: 1.5rem;
  left: 2.5rem;
  right: 2.5rem;
  display: flex;
  gap: 2rem;
  font-family: 'Roboto', sans-serif;
  font-size: 0.8rem;
  color: rgba(255, 255, 255, 0.6);
}
</style>
