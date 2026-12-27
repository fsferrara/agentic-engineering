# Repository Guidelines

## Project Structure & Module Organization

This repository is a Markdown-first handbook with reusable agent resources:

- `book/` contains the published material, organized into numbered parts; each part and chapter uses a `README.md` as its entry point.
- `skills/<category>/<skill>/` stores reusable skills, with instructions in `SKILL.md` and optional `references/` or `assets/`.
- Agent definitions live under `agents/<role>/`.
- Use `drafts/` for unfinished material.

## Build, Test, and Development Commands

There is no documentation build step; content must render directly on GitHub.

## Coding Style & Naming Conventions

Follow `.editorconfig`.

Keep Markdown scannable with descriptive headings, short paragraphs, relative links, and fenced command examples. Use lowercase kebab-case for skill directories (for example, `skills/testing/test-driven-development/`).
