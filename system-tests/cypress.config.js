import {defineConfig} from 'cypress';
import {execFileSync} from 'child_process';

export default defineConfig({
  e2e: {
    video: false,
    baseUrl: 'https://local.rosalution.cgds/rosalution',
    chromeWebSecurity: false,
    fixturesFolder: './fixtures',
    downloadsFolder: 'cypress/downloads',
    screenshotsFolder: 'cypress/screenshots',
    videosFolder: 'cypress/videos',
    specPattern: './e2e/**/*.cy.js',
    supportFile: './support/e2e.js',
    trashAssetsBeforeRuns: true,
    setupNodeEvents(on, config) {
      on('task', {
        resetDatabase() {
          execFileSync('docker', ['compose', 'exec', '-T', 'rosalution-db', 'mongosh', '/tmp/fixtures/seed.js'], {
            stdio: 'pipe',
          })
          return null
        }
      })
    },
  },
});
