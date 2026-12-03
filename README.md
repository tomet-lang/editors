<!-- Generated from tmtroot/readme.tmt. Edit that, then `tomet-convert .`. -->

# Tomet Editors

Tomet in editors: the language server, and the support for each editor that runs it.

## What is here

- `lsp` (`tomet-lsp`) -- The language server: diagnostics, formatting, hover, symbols, goto-definition and completions, over standard input and output. Specified under `tmtroot/spec/lsp`.
- `vscode` -- The VS Code extension (`tomet-lang.tomet`).
- `zed` -- The Zed extension.
- `helix` -- The Helix configuration.
- `neovim` -- The Neovim plugin.

The editors run `tomet-lsp` from `$PATH`. The tree-sitter grammars are `tomet`'s (`crates/tree-sitter-tomet`, `crates/tree-sitter-cotomet`); the queries each editor carries are taken from there with `catasto` (`catasto.ctmt`), so `catasto check` fails when one differs from `tomet`'s.

## Building and Testing

```bash
just build
just test
just clippy
just docs-check
```

The Nix packages are `tomet-lsp` and `vscodeExtension`.

