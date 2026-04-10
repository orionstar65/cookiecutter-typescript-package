import "@dotenvx/dotenvx/config";
import { resolve, dirname } from 'path';
import { fileURLToPath } from 'url';
import { defineConfig } from 'vitest/config';

const __dirname = dirname(fileURLToPath(import.meta.url))

export default defineConfig({
  resolve: {
    alias: {
      '@pryon/{{ cookiecutter.slug }}': resolve(__dirname, 'src'),
    },
  },
  test: {
    exclude: ['node_modules', 'test/integration'],
    fileParallelism: false,
  },
})
