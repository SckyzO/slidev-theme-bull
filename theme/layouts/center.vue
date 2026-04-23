<template>
  <div class="slidev-layout bull-center">
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
.bull-center {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: var(--bull-bg);
  background-image: url('/bg-content-bottom.jpg');
  background-size: cover;
  background-position: center;
}

html.dark .bull-center {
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
  padding: 2rem 4rem 3rem;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 700;
  font-size: 2.4rem;
  color: var(--bull-heading);
  margin: 0 0 0.8rem;
  line-height: 1.2;
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.3rem;
  color: var(--bull-text-muted);
  margin: 0 0 1rem;
}

.content :deep(p),
.content :deep(li) {
  font-size: 1rem;
  color: var(--bull-text);
  line-height: 1.65;
}

.content :deep(strong) {
  color: var(--bull-red);
  font-weight: 600;
}
</style>
