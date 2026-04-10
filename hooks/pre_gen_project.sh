#! /bin/bash
if [ -f .replayignore ]; then
  mkdir -p /tmp/{{cookiecutter.slug}}
  mv .replayignore /tmp/{{cookiecutter.slug}}/
fi
