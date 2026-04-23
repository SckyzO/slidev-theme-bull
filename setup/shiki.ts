import { defineShikiSetup } from '@slidev/types'
import promql from './promql.tmLanguage.json'

export default defineShikiSetup(() => {
  return {
    langs: [
      promql as any,
    ],
  }
})
