<template>
  <div
    v-show="laserActive"
    class="bull-laser"
    :style="{ left: `${x}px`, top: `${y}px` }"
  />
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { laserActive, toggleLaser, disableLaser } from './setup/laser-state'

const x = ref(-100)
const y = ref(-100)

function onMouseMove(e) {
  x.value = e.clientX
  y.value = e.clientY
}

function onKeyDown(e) {
  if (e.ctrlKey || e.metaKey || e.altKey) return
  if (e.key === 'l' || e.key === 'L') toggleLaser()
  if (e.key === 'Escape') disableLaser()
}

onMounted(() => {
  window.addEventListener('mousemove', onMouseMove, { passive: true })
  window.addEventListener('keydown', onKeyDown)
})

onUnmounted(() => {
  window.removeEventListener('mousemove', onMouseMove)
  window.removeEventListener('keydown', onKeyDown)
  disableLaser()
})
</script>

<style>
.bull-laser {
  position: fixed;
  width: 22px;
  height: 22px;
  border-radius: 50%;
  background: radial-gradient(
    circle,
    rgba(255, 255, 255, 0.95) 0%,
    rgba(255, 85, 57, 1) 35%,
    rgba(255, 85, 57, 0.4) 65%,
    transparent 80%
  );
  box-shadow:
    0 0 6px 2px rgba(255, 85, 57, 0.8),
    0 0 18px 6px rgba(255, 85, 57, 0.35);
  transform: translate(-50%, -50%);
  pointer-events: none;
  z-index: 9999;
}

html.bull-laser-active,
html.bull-laser-active * {
  cursor: none !important;
}
</style>
