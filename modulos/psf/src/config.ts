// URL base de la API.
// - En desarrollo (npm run dev): el backend local en http://localhost:3000
// - En producción: la misma web, bajo /api
// Se puede forzar con VITE_API_URL.
export const API: string =
  import.meta.env.VITE_API_URL ?? (import.meta.env.DEV ? 'http://localhost:3000' : '/api')
