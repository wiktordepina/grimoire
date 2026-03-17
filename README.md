# Grimoire

A collection of documents, code snippets, and gists — hosted with
[MkDocs](https://www.mkdocs.org/) on GitHub Pages.

## Contents

- **[Mechina](docs/Mechina/)** — narrative documentation of the Mechina saga
  (symphonic metal concept albums)

## Development

This repo uses [pre-commit](https://pre-commit.com/) hooks to prevent accidentally
committing sensitive information (secrets, API keys, PII) to a public repository.

**Install prerequisites:**

```bash
pip install pre-commit
# or: brew install pre-commit
```

**Install the hooks (once, after cloning):**

```bash
pre-commit install
```

Hooks will now run automatically on every `git commit`. To scan the entire repo manually:

```bash
pre-commit run --all-files
```

## Links

- **Site:** *coming soon*
- **Repo:** [github.com/wiktordepina/grimoire](https://github.com/wiktordepina/grimoire)
