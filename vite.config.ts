import { defineConfig } from 'vite';
import { cloudflare } from "@cloudflare/vite-plugin";
import { resolve } from "node:path";
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  plugins: [cloudflare(), tailwindcss()],
  environments: {
    client: {
      build: {
        emptyOutDir: true,
        rollupOptions: {
          input: "src/app.js",
          output: {
            entryFileNames: "[name].js",
            chunkFileNames: "[name].js",
            assetFileNames: "[name][extname]",
          },
        },
      },
    },
  },
  server: {
    allowedHosts: true,
    host: '0.0.0.0',
    port: 4000,
    watch: {
      usePolling: true,
    },
  }
})
