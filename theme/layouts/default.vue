<template>
  <div class="slidev-layout bull-default">
    <div class="content">
      <slot />
    </div>
  </div>
</template>

<style scoped>
.bull-default {
  width: 100%;
  height: 100%;
  position: relative;
  overflow: hidden;
  background-color: var(--bull-bg);
  background-image: url('/bg-content-bottom.jpg');
  background-size: cover;
  background-position: center;
}

html.dark .bull-default {
  background-image: none;
}

.content {
  position: absolute;
  inset: 0;
  padding: 1.8rem 2.5rem 3rem 2.5rem;
  overflow-y: auto;
}

.content :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 700;
  font-size: 1.85rem;
  color: var(--bull-heading);
  margin: 0 0 1rem;
  padding-bottom: 0.4rem;
  border-bottom: 3px solid var(--bull-red);
}

.content :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.15rem;
  color: var(--bull-heading);
  margin: 1rem 0 0.4rem;
}

.content :deep(h3) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 0.95rem;
  color: var(--bull-red);
  margin: 0.7rem 0 0.3rem;
  text-transform: uppercase;
  letter-spacing: 0.03em;
}

.content :deep(p),
.content :deep(li) {
  font-size: 0.9rem;
  color: var(--bull-text);
  line-height: 1.65;
}

.content :deep(ul),
.content :deep(ol) {
  padding-left: 1.4rem;
  margin: 0.4rem 0;
}

.content :deep(li + li) {
  margin-top: 0.25rem;
}
</style>
