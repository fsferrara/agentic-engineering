# Repository Guidelines

## Project Structure & Module Organization

This repository is a Markdown-first handbook with reusable agent resources. `book/` contains the published material, organized into numbered parts; each part and chapter uses a `README.md` as its entry point. `skills/<category>/<skill>/` stores reusable skills, with instructions in `SKILL.md` and optional `references/`, `scripts/`, or `assets/`. Agent definitions live under `agents/<role>/`. Use `scripts/` for repository-wide utilities, `drafts/` for unfinished material, and `npm/Makefile` only for npm maintenance commands.

## Build, Test, and Development Commands

There is no documentation build step; content must render directly on GitHub.

- `./scripts/list-skills.sh` lists every tracked skill in a stable order.
- `./scripts/link-skills.sh` links repository skills into local agent-harness directories. Review its effects before running because it updates files under your home directory.
- `bash -n scripts/*.sh` checks top-level shell scripts for syntax errors.
- `make -C npm help` lists npm maintenance targets; for example, `make -C npm info` reports the local Node and npm configuration.

## Coding Style & Naming Conventions

Follow `.editorconfig`: UTF-8, final newline, spaces only, four-space indentation by default, and two spaces for Markdown, YAML, and JSON. Keep Markdown scannable with descriptive headings, short paragraphs, relative links, and fenced command examples. Name skill entry points exactly `SKILL.md`; use lowercase kebab-case for skill directories (for example, `skills/testing/test-driven-development/`). Shell scripts should use Bash, `set -euo pipefail`, and quoted variables.

## Testing Guidelines

The repository has no automated test suite or coverage threshold. Validate the artifact you changed: run `bash -n` for shell scripts, execute relevant utilities where safe, and inspect Markdown rendering and relative links. For skills, confirm that instructions, referenced files, and example paths agree. Avoid running destructive npm maintenance targets such as `nuke` during routine validation.

## Commit & Pull Request Guidelines

Recent history primarily uses Conventional Commit prefixes such as `feat:` and `fix:`. Write imperative, focused subjects under 72 characters and reference issues when relevant (`Fixes #12`). Use descriptive branches such as `fix/typo-in-chapter-3` or `content/new-prompt-patterns`.

Pull requests should explain the purpose and scope, link related issues, and note validation performed. Include screenshots only when rendered output materially changes. All changes require review for accuracy, consistency, and fit with the handbook; contributions are released under CC0.
