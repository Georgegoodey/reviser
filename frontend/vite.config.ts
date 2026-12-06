import react from "@vitejs/plugin-react";
import { fileURLToPath } from "node:url";
import { defineConfig } from "vite";

export default defineConfig({
  plugins: [react()],
  resolve: { alias: { "@": fileURLToPath(new URL("./src", import.meta.url)) } },
  server: {
    port: 5173,
    // The API lives on 127.0.0.1:8000 (not "localhost", which can try IPv6 first and stall).
    proxy: { "/api": "http://127.0.0.1:8000" },
  },
});
