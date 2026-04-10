# Cookiecutter TypeScript Package

Cookiecutter Typescript Package is a `cookiecutter` template that makes generating
new Python packages at Pryon easier and more standardized!

## Prerequisites

- Bitbucket Access
- Install `Node.js (LTS)`
- Install `TypeScript`
- `pip install cookiecutter`

## Usage

[`cookiecutter`][0] prompts you for variables listed in this template's
`cookiecutter.json`.

```shell
$ cookiecutter pryoninc:cookiecutter-typescript-express
You've downloaded /Users/cdimarebaits/.cookiecutters/cookiecutter-typescript-package before. Is it okay to delete and re-download it? [y/n] (y):
Enter passphrase for key '/Users/cdimarebaits/.ssh/id_rsa':
  [1/7] author (Christian DiMare-Baits):
  [2/7] username (cdimarebaits):
  [3/7] email (cdimarebaits@pryoninc.com):
  [4/7] name (Hello Package): Test Package
  [5/7] slug (test-package):
  [6/7] version (0.0.0):
  [7/7] description (Example package template.):

...
```

The new package is generated in your current working directory.

```shell
$ ls ./test-package
total 208K
   0 drwxr-xr-x 3 cdimarebaits staff   96 Dec 24  2024 src/
   0 drwxr-xr-x 4 cdimarebaits staff  128 Apr  9 22:11 test/
   0 -rw-r--r-- 1 cdimarebaits staff    0 Apr  9 22:09 .env
...
```

## Hooks

`cookiecutter` runs any [`hooks`][1] around the rendering process configured by
the template.

The `post_gen_hook.sh` runs after the template is rendered and:

- initializes `git`, `claude`, and `node_modules`;
- generates an initial commit; and
- soft-attempts to push to Bitbucket.

```shell
$ cd ./test-express && git log
commit 665f447c5a5188dcf972ed9cf19abe980f5bcdd2 (HEAD -> main)
Author: Christian DiMare-Baits <cdimarebaits@pryoninc.com>
Date:   Mon Aug 26 09:51:32 2024 -0500

    Generated from pryoninc:cookiecutter-typescript-package

```

## Replay

`cookiecutter` supports [`--replay / --replay-file`][2] flags to enable you to
re-render a template with the same inputs. This is useful when you want to
distribute templated changes to a large number of output projects.

`cookiecutter` _does not_ retain a complete history of your renders for you; it
only caches the previous run.

This template includes the following files to support `replay`-ability:

- `.replay.json`: Target `--replay-file` containing the repos previous inputs.
- `.replayignore`: Tells `post_gen_hook.sh` which files not to overwrite.

> NOTE: `.replayignore` is a custom feature of Pryon's templates

[0]: https://cookiecutter.readthedocs.io/en/stable/README.html
[1]: https://cookiecutter.readthedocs.io/en/stable/advanced/hooks.html
[2]: https://cookiecutter.readthedocs.io/en/stable/advanced/replay.html
