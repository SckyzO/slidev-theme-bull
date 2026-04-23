<template>
  <button
    class="slidev-icon-btn"
    :class="laserActive ? 'bull-nav-laser-on' : 'bull-nav-laser-off'"
    :title="laserActive ? 'Laser pointer actif — L pour désactiver' : 'Activer le laser pointer — L'"
    @click="toggleLaser"
  >
    <!-- Icône laser pointer : point central + rayons -->
    <svg
      width="1.2em"
      height="1.2em"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      stroke-width="2"
      stroke-linecap="round"
    >
      <circle cx="12" cy="12" r="2.5" fill="currentColor" stroke="none" />
      <line x1="12" y1="2"  x2="12" y2="5.5" />
      <line x1="12" y1="18.5" x2="12" y2="22" />
      <line x1="2"  y1="12" x2="5.5"  y2="12" />
      <line x1="18.5" y1="12" x2="22" y2="12" />
      <line x1="4.93" y1="4.93"  x2="7.4"  y2="7.4" />
      <line x1="16.6" y1="16.6" x2="19.07" y2="19.07" />
      <line x1="4.93" y1="19.07" x2="7.4"  y2="16.6" />
      <line x1="16.6" y1="7.4"  x2="19.07" y2="4.93" />
    </svg>
  </button>
</template>

<script setup>
import { laserActive, toggleLaser } from './setup/laser-state'
</script>

<style>
.bull-nav-laser-off {
  opacity: 0.5;
}
.bull-nav-laser-off:hover {
  opacity: 1;
}
.bull-nav-laser-on {
  opacity: 1;
  color: #ff5539 !important;
  filter: drop-shadow(0 0 4px rgba(255, 85, 57, 0.6));
}
</style>
