// Cookies are shared across localhost ports. Keep the two workshops independent.
export const tokenCookie = 'gestus-' + new URL(import.meta.env.VITE_API_URL || 'http://localhost:8080').port;
