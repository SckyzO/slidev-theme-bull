<template>
  <div class="slidev-layout bull-three-cols">
    <div v-if="$frontmatter?.title" class="slide-title">
      <h1>{{ $frontmatter.title }}</h1>
    </div>
    <div class="cols" :class="{ 'with-title': $frontmatter?.title }">
      <div class="col"><slot /></div>
      <div class="col col-mid"><slot name="center" /></div>
      <div class="col col-right"><slot name="right" /></div>
    </div>
  </div>
</template>

<style scoped>
.bull-three-cols {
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

html.dark .bull-three-cols {
  background-image: none;
}

.slide-title {
  flex-shrink: 0;
  padding: 1.8rem 2.5rem 0;
}

.slide-title h1 {
  font-family: 'Montserrat', sans-serif;
  font-weight: 700;
  font-size: 1.85rem;
  color: var(--bull-heading);
  margin: 0 0 0.6rem;
  padding-bottom: 0.4rem;
  border-bottom: 3px solid var(--bull-red);
}

.cols {
  flex: 1;
  min-height: 0;
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  padding: 1.8rem 2.5rem 3rem;
  overflow: hidden;
}

.cols.with-title {
  padding-top: 0.8rem;
}

.col {
  padding-right: 1.2rem;
  overflow-y: auto;
}

.col-mid {
  padding: 0 1.2rem;
  border-left: 2px solid var(--bull-border);
}

.col-right {
  padding-left: 1.2rem;
  padding-right: 0;
  border-left: 2px solid var(--bull-border);
}

.col :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1rem;
  color: var(--bull-heading);
  margin: 0 0 0.6rem;
  padding-bottom: 0.3rem;
  border-bottom: 2px solid var(--bull-red);
}

.col :deep(h3) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 0.85rem;
  color: var(--bull-red);
  margin: 0.6rem 0 0.2rem;
  text-transform: uppercase;
  letter-spacing: 0.03em;
}

.col :deep(p),
.col :deep(li) {
  font-size: 0.85rem;
  color: var(--bull-text);
  line-height: 1.55;
}

.col :deep(ul),
.col :deep(ol) {
  padding-left: 1.2rem;
  margin: 0.3rem 0;
}

.col :deep(strong) {
  color: var(--bull-red);
  font-weight: 600;
}
</style>
