import type { NavOperations, ShortcutOptions } from '@slidev/types'
import { defineShortcutsSetup } from '@slidev/types'

export default defineShortcutsSetup((nav: NavOperations, base: ShortcutOptions[]) => {
  return [
    ...base,

    // Télécommande / présentateur physique
    { key: 'Enter',     fn: () => nav.next(),      autoRepeat: false },
    { key: 'Backspace', fn: () => nav.prev(),      autoRepeat: false },
    { key: 'PageDown',  fn: () => nav.next(),      autoRepeat: false },
    { key: 'PageUp',    fn: () => nav.prev(),      autoRepeat: false },

    // Navigation directe
    { key: 'Home',      fn: () => nav.go(1),       autoRepeat: false },
    { key: 'End',       fn: () => nav.go(nav.total), autoRepeat: false },
  ]
})
