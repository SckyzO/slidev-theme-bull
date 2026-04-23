<template>
  <div class="slidev-layout bull-two-cols-header">
    <div class="header">
      <slot />
    </div>
    <div class="cols">
      <div class="col-left"><slot name="left" /></div>
      <div class="col-right"><slot name="right" /></div>
    </div>
  </div>
</template>

<style scoped>
.bull-two-cols-header {
  width: 100%;
  height: 100%;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  background-color: var(--bull-bg);
  background-image: url('/bg-content-bottom.jpg');
  background-size: cover;
  background-position: center;
}

html.dark .bull-two-cols-header {
  background-image: none;
}

.header {
  flex-shrink: 0;
  padding: 1.8rem 2.5rem 0.6rem;
}

.header :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 700;
  font-size: 1.85rem;
  color: var(--bull-heading);
  margin: 0;
  padding-bottom: 0.4rem;
  border-bottom: 3px solid var(--bull-red);
}

.header :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 500;
  font-size: 0.95rem;
  color: var(--bull-text-muted);
  margin: 0.3rem 0 0;
}

.header :deep(p) {
  font-size: 0.9rem;
  color: var(--bull-text-muted);
  margin: 0.2rem 0 0;
}

.cols {
  flex: 1;
  min-height: 0;
  display: grid;
  grid-template-columns: 1fr 1fr;
  padding: 0.8rem 2.5rem 3rem;
  overflow: hidden;
}

.col-left {
  padding-right: 1.5rem;
  overflow-y: auto;
}

.col-right {
  padding-left: 1.5rem;
  border-left: 2px solid var(--bull-border);
  overflow-y: auto;
}

.col-left :deep(h2),
.col-right :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.05rem;
  color: var(--bull-heading);
  margin: 0.6rem 0 0.4rem;
}

.col-left :deep(h3),
.col-right :deep(h3) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 0.88rem;
  color: var(--bull-red);
  margin: 0.5rem 0 0.2rem;
  text-transform: uppercase;
  letter-spacing: 0.03em;
}

.col-left :deep(p),
.col-left :deep(li),
.col-right :deep(p),
.col-right :deep(li) {
  font-size: 0.88rem;
  color: var(--bull-text);
  line-height: 1.6;
}

.col-left :deep(ul),
.col-left :deep(ol),
.col-right :deep(ul),
.col-right :deep(ol) {
  padding-left: 1.3rem;
  margin: 0.3rem 0;
}

.col-left :deep(li + li),
.col-right :deep(li + li) {
  margin-top: 0.2rem;
}

.col-left :deep(strong),
.col-right :deep(strong) {
  color: var(--bull-red);
  font-weight: 600;
}
</style>
