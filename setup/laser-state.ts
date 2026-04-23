import { ref } from 'vue'

export const laserActive = ref(false)

export function toggleLaser() {
  laserActive.value = !laserActive.value
  if (typeof document !== 'undefined')
    document.documentElement.classList.toggle('bull-laser-active', laserActive.value)
}

export function disableLaser() {
  laserActive.value = false
  if (typeof document !== 'undefined')
    document.documentElement.classList.remove('bull-laser-active')
}
