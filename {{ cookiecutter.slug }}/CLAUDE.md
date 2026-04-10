# CLAUDE.md

## What This Is

{{ cookiecutter.description }}

<!--REFINE-->

Rendered from `cookiecutter pryoninc:cookiecutter-typescript-package`.

## Repository Structure

```
.claude/    # Your settings and scratchpad for ideas, brainstorms, plans, etc.
build/      # Tar exports from `npm pack`
coverage/   # Test coverage reports from `vitest`
dist/       # Compiled .js from `npm run build`
docs/       # Human-readable package documentation
src/        # Package source code (TypeScript)
test/       # Unit + integration tests
```

## Commands (in rendered projects / hello-typescript)

```bash
npm run login     # Authenticate `npm install` with Google Artifact Registry
npm install       # Install dependencies
npm run build     # tsc + tsc-alias (postbuild rewrites path aliases)
npm run check     # Type-check only (tsc --noEmit)
npm run lint      # ESLint + Prettier check on src/
npm run format    # Auto-fix: Prettier + ESLint on src/ and .md files
npm run clean     # git clean everything except .env files
npm run shell     # Interactive tsx REPL
npm test          # Lint (pretest hook) then Vitest with coverage
```

## Key Conventions

- **ESM-only** (`"type": "module"`) — imports need `.js` extensions in `src/**/*.ts` files
- Path alias `@pryon/<slug>` maps to `./src` in both `tsconfig.json` and
  `vitest.config.ts`; `tsc-alias` rewrites aliases in compiled output
- Self-referencing dev dependency (`"@pryon/<slug>": "file:src"`) enables import
  testing
- Vitest runs sequentially (`fileParallelism: false`); integration tests under
  `test/integration/` are excluded from default runs
- `@dotenvx/dotenvx` loaded in `vitest.config.ts` for env var support
- ESLint uses flat config with `typescript-eslint` strict + stylistic presets;
  `no-explicit-any`, `no-inferrable-types`, `no-non-null-assertion`, and
  `no-unused-vars` are off
- Prettier: 2-space indent, trailing commas, semicolons
- `profile.sh` handles CI auth (Bitbucket Pipelines + gcloud) and exports
  `NPM_TOKEN`/`NPM_REGISTRY`
- Publishing: `npm pack` creates tarball in `build/`; Bitbucket Pipelines
  publishes on `v*` tags

## Formatting/Linting

- Prettier: 80 char width, 2-space indent, trailing commas, semicolons,
  collapsed object wrap
- ESLint: flat config (`eslint.config.mjs`) using `typescript-eslint` strict +
  stylistic presets