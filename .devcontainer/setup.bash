#!/bin/bash

uv sync --python 3.13

uv run pre-commit install

git config gpg.program gpg2
git config commit.gpgsign true
git config tag.gpgsign true

echo "source /usr/share/bash-completion/completions/git" >> ~/.bashrc
