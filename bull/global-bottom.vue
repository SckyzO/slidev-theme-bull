<template>
  <div
    v-if="!noFooterLayouts.includes($nav.currentLayout) && $renderContext !== 'overview'"
    class="bull-footer"
  >
    <img src="/bull-logo-color.png" class="footer-logo footer-logo-light" alt="Bull" />
    <img src="/bull-logo-white.png" class="footer-logo footer-logo-dark" alt="Bull" />
    <span class="footer-counter">{{ $nav.currentPage }} / {{ $nav.total }}</span>
  </div>
</template>

<script setup>
const noFooterLayouts = ['cover', 'section', 'section-blue', 'section-grey', 'quote', 'closing']
</script>

<style>
.bull-footer {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 2.4rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 2rem;
  border-top: 1px solid rgba(255, 85, 57, 0.2);
  z-index: 10;
}

.footer-logo {
  height: 1.1rem;
  object-fit: contain;
}

.footer-logo-dark  { display: none; }
.footer-logo-light { display: block; }
html.dark .footer-logo-light { display: none; }
html.dark .footer-logo-dark  { display: block; }

.footer-counter {
  font-family: 'Montserrat', sans-serif;
  font-size: 0.72rem;
  font-weight: 500;
  color: #7f7f7f;
  letter-spacing: 0.05em;
}

html.dark .footer-counter {
  color: #64748b;
}
</style>
