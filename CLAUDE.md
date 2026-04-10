# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

A [Cookiecutter](https://cookiecutter.readthedocs.io/) template for bootstrapping new TypeScript packages at Pryon. Generated packages are ESM-only, published to Google Artifact Registry via Bitbucket Pipelines.

Usage: `cookiecutter pryoninc:cookiecutter-typescript-package` (requires Pryon cookiecutter alias).

## Repository Structure

- `cookiecutter.json` — template variables (author, slug, version, etc.)
- `{{ cookiecutter.slug }}/` — the Jinja2 template directory; files here use `{{ cookiecutter.* }}` substitution
- `hooks/post_gen_project.sh` — post-generation hook: `git init`, `npm install`, initial commit, optional push to Bitbucket
- `hello-typescript/` — **git submodule** (`pryoninc/hello-typescript`) containing the rendered example of this template

## Working with the Template

- Edit template files inside `{{ cookiecutter.slug }}/` — these are the source of truth
- After template changes, re-render and update the `hello-typescript/` example to match
- The `hello-typescript` submodule has its own repo; changes to it need to be committed/pushed there separately
- Template files contain Jinja2 expressions (e.g., `@pryon/{{ cookiecutter.slug }}`) — keep these intact when editing

## Commands (in rendered projects / hello-typescript)

```bash
npm install                  # Install dependencies
npm run build                # tsc + tsc-alias (postbuild rewrites path aliases)
npm run check                # Type-check only (tsc --noEmit)
npm run lint                 # ESLint + Prettier check on src/
npm run format               # Auto-fix: Prettier + ESLint on src/ and .md files
npm test                     # Lint (pretest hook) then Vitest with coverage
npm run clean                # git clean everything except .env files
npm run login                # Authenticate with Google Artifact Registry
npm run shell                # Interactive tsx REPL
```

## Key Conventions

- **ESM-only** (`"type": "module"`) — imports need `.js` extensions in source `.ts` files
- Path alias `@pryon/<slug>` maps to `./src` in both `tsconfig.json` and `vitest.config.ts`; `tsc-alias` rewrites aliases in compiled output
- Self-referencing dev dependency (`"@pryon/<slug>": "file:src"`) enables import testing
- Vitest runs sequentially (`fileParallelism: false`); integration tests under `test/integrations/` are excluded from default runs
- `@dotenvx/dotenvx` loaded in `vitest.config.ts` for env var support
- ESLint uses flat config with `typescript-eslint` strict + stylistic presets; `no-explicit-any`, `no-inferrable-types`, `no-non-null-assertion`, and `no-unused-vars` are off
- Prettier: 2-space indent, trailing commas, semicolons
- `profile.sh` handles CI auth (Bitbucket Pipelines + gcloud) and exports `NPM_TOKEN`/`NPM_REGISTRY`
- Publishing: `npm pack` creates tarball in `build/`; Bitbucket Pipelines publishes on `v*` tags
