import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  build: {
    outDir: 'dist', // This matches the build-result in your mta.yaml
    emptyOutDir: true,
  },
  server: {
    port: 3000,
    proxy: {
      // Redirects local frontend calls to your CAP service running on 4004
      '^/api': {
        target: 'http://localhost:4004',
        changeOrigin: true,
      },
      // If you use OData specifically, add this route too
      '^/odata': {
        target: 'http://localhost:4004',
        changeOrigin: true,
      }
    }
  }
})