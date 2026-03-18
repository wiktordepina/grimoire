# Grimoire

A collection of documents, code snippets, and gists — hosted with
[MkDocs](https://www.mkdocs.org/) on GitHub Pages.

## Contents

- **[Mechina](docs/Mechina/)** — narrative documentation of the Mechina saga
  (symphonic metal concept albums)

## Development

### Local site preview

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
mkdocs serve  # http://127.0.0.1:8000
```

### Pre-commit hooks

This repo uses [pre-commit](https://pre-commit.com/) hooks to prevent accidentally
committing sensitive information (secrets, API keys, PII) to a public repository.

```bash
pip install pre-commit
pre-commit install
```

Hooks run automatically on every `git commit`. To scan the entire repo manually:

```bash
pre-commit run --all-files
```

## Links

- **Site:** [wiktordepina.github.io/grimoire](https://wiktordepina.github.io/grimoire/)
- **Repo:** [github.com/wiktordepina/grimoire](https://github.com/wiktordepina/grimoire)
