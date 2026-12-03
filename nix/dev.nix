{
  pkgs,
  mkShell,
  fenix,
  tomet,
  tomet-convert,
  twrit,
  catasto,
  sisho,
  ...
}:
let
  rustToolchain = fenix.combine [
    (fenix.stable.withComponents [
      "cargo"
      "clippy"
      "rustc"
      "rust-src"
      "rustfmt"
      "rust-analyzer"
    ])
    fenix.targets.wasm32-wasip2.stable.rust-std
  ];
in
mkShell {
  buildInputs = with pkgs; [
    tomet
    tomet-convert
    twrit
    catasto
    sisho
    just

    #= Build
    pkg-config

    #= Rust
    rustToolchain
    cargo-edit
    cargo-outdated
    cargo-nextest

    #= VS Code extension @dir(vscode)
    nodejs
  ];

  shellHook = ''
    echo "🦀📚 Rust Tomet (editors)"
  '';
}
