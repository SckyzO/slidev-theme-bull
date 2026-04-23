<template>
  <div class="slidev-layout bull-image-left">
    <div
      class="image-pane"
      :style="{
        backgroundImage: `url('${$frontmatter.image}')`,
        backgroundSize: $frontmatter.backgroundSize || 'cover',
        backgroundPosition: 'center',
      }"
    />
    <div class="content-pane">
      <slot />
    </div>
  </div>
</template>

<style scoped>
/*
  Usage:
  ---
  layout: image-left
  image: /screenshot.png
  backgroundSize: contain   # optionnel, défaut: cover
  ---
  # Titre
  Contenu à droite de l'image.
*/

.bull-image-left {
  width: 100%;
  height: 100%;
  display: grid;
  grid-template-columns: 1fr 1fr;
  overflow: hidden;
  background-color: var(--bull-bg);
}

.image-pane {
  background-color: var(--bull-surface);
  background-repeat: no-repeat;
}

.content-pane {
  padding: 2rem 2.5rem 3rem;
  overflow-y: auto;
  border-left: 3px solid var(--bull-red);
}

.content-pane :deep(h1) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 700;
  font-size: 1.85rem;
  color: var(--bull-heading);
  margin: 0 0 1rem;
  padding-bottom: 0.4rem;
  border-bottom: 3px solid var(--bull-red);
}

.content-pane :deep(h2) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 1.05rem;
  color: var(--bull-heading);
  margin: 0.8rem 0 0.4rem;
}

.content-pane :deep(h3) {
  font-family: 'Montserrat', sans-serif;
  font-weight: 600;
  font-size: 0.88rem;
  color: var(--bull-red);
  margin: 0.6rem 0 0.25rem;
  text-transform: uppercase;
  letter-spacing: 0.03em;
}

.content-pane :deep(p),
.content-pane :deep(li) {
  font-size: 0.9rem;
  color: var(--bull-text);
  line-height: 1.65;
}

.content-pane :deep(ul),
.content-pane :deep(ol) {
  padding-left: 1.3rem;
  margin: 0.4rem 0;
}

.content-pane :deep(strong) {
  color: var(--bull-red);
  font-weight: 600;
}
</style>
