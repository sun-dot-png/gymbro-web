import { defineConfig } from "astro/config";
import tailwindcss from "@tailwindcss/vite";

const api = "http://localhost:3000";

const onlyNonGet = {
  target: api,
  bypass: (req) => (req.method === "GET" ? req.url : null),
};

export default defineConfig({
  vite: {
    plugins: [tailwindcss()],
    server: {
      proxy: {
        "/api": api,
        "/check-auth": api,
        "/logout": api,
        "/forgot-password": api,
        "/reset-password": api,
        "/login": onlyNonGet,
        "/register": onlyNonGet,
      },
    },
  },
});