<h3> Criar Vite App PWA </h3>
Service Workers

1.
```cmd
npm create @vite-pwa/pwa@latest
```

2.
/vite.config.js

```js
export default defineConfig({
  base: "/snot-inventory/", // Nome do Rep
```

Outros Pontos Importantes:

```js
    registerType: 'prompt',
    injectRegister: 'auto',

    pwaAssets: {
      disabled: false,
      config: false,
    },

    manifest: {
      name: 'snot-inventory',
      short_name: 'snot',
      description: 'snot-inventory',
      theme_color: '#ffffff',
    },

    workbox: {
      globPatterns: ['**/*.{js,css,html,svg,png,ico}'],
      cleanupOutdatedCaches: true,
      clientsClaim: true,
    },

    devOptions: {
      enabled: false,
      navigateFallback: 'index.html',
      suppressWarnings: true,
      type: 'module',
    },
```




<h3> GitHub Actions </h3>
Parecido a Docker Compose. Quando realizamos algo para o GitHub podemos definir automatismos.



