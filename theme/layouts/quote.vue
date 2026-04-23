<template>
  <div class="slidev-layout bull-quote">
    <img class="logo" src="/bull-logo-white.png" alt="Bull" />
    <div class="content">
      <div class="quote-mark">"</div>
      <slot />
    </div>
  </div>
</template>

<style scoped>
.bull-quote {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: #ff5539;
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
  padding: 0 5rem;
  text-align: center;
}

.quote-mark {
  font-family: 'Montserrat', sans-serif;
  font-weight: 800;
  font-size: 8rem;
  color: rgba(255, 255, 255, 0.25);
  line-height: 0.8;
  margin-bottom: 0.5rem;
  user-select: none;
}

.content :deep(p) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.6rem;
  color: #fff;
  line-height: 1.4;
  margin: 0;
  font-style: italic;
}

.content :deep(cite),
.content :deep(small) {
  display: block;
  margin-top: 1.5rem;
  font-family: 'Roboto', sans-serif;
  font-weight: 400;
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.75);
  font-style: normal;
}
</style>
