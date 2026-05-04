import { defineConfig } from 'cypress';
import createBundler from '@bahmutov/cypress-esbuild-preprocessor';
import { addCucumberPreprocessorPlugin } from '@badeball/cypress-cucumber-preprocessor';
import { createEsbuildPlugin } from '@badeball/cypress-cucumber-preprocessor/esbuild';

export default defineConfig({
  e2e: {
    // -------------------------------------------------------------------------
    // BDD: Gherkin en español
    // Los archivos .feature viven en docs/07_tests/bdd/
    // Los step definitions viven en cypress/e2e/
    // -------------------------------------------------------------------------
    specPattern: 'cypress/e2e/**/*.cy.{ts,tsx}',

    async setupNodeEvents(on, config) {
      // Plugin de Cucumber (Gherkin)
      await addCucumberPreprocessorPlugin(on, config);

      on(
        'file:preprocessor',
        createBundler({
          plugins: [createEsbuildPlugin(config)],
        })
      );

      return config;
    },

    // URL base de la app en entorno de test
    baseUrl: process.env.CYPRESS_BASE_URL || 'http://localhost:3000',

    // Timeouts (ms)
    defaultCommandTimeout: 8000,
    requestTimeout: 10000,
    responseTimeout: 10000,
    pageLoadTimeout: 30000,

    // Viewport por defecto
    viewportWidth: 1280,
    viewportHeight: 720,

    // Capturas en fallo — útil para debugging en CI
    screenshotOnRunFailure: true,
    video: false, // Activar en CI si se necesita auditoría visual

    // Reintentos automáticos en CI
    retries: {
      runMode: 2,   // CI: reintenta 2 veces antes de marcar como fallido
      openMode: 0,  // Local: sin reintentos para feedback inmediato
    },

    // Variables de entorno para tests
    // Valores reales en cypress.env.json (gitignoreado) o en CI secrets
    env: {
      // Idioma de Gherkin — no modificar
      GHERKIN_LANGUAGE: 'es',

      // Credenciales de test (sobreescribir en cypress.env.json local)
      TEST_ADMIN_USER: 'admin_test',
      TEST_ADMIN_PASSWORD: '',

      TEST_ANALISTA_USER: 'analista_test',
      TEST_ANALISTA_PASSWORD: '',

      // URL de la API interna
      API_BASE_URL: 'http://localhost:3000/api',
    },
  },
});
