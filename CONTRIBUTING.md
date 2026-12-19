# Contributing to Qray OS

Qray OS is in early design. We welcome reproducible Servo compatibility reports, small HTML or Rust/Wasm test cases and feedback on how apps should handle permissions and separate user profiles.

## Propose a change

1. Search existing issues. For new APIs, dependencies, permissions or major design changes, open a proposal explaining the user problem and alternatives.
2. Fork the repository and create a focused branch from `main`.
3. Include a regression test for behavioral changes. For platform-specific work, record the OS, hardware, toolchain and relevant runtime versions.
4. Review your changes, stage only the files you intend to share and run the checks below. Open a pull request explaining how others can verify the result.

Use synthetic data. Report suspected vulnerabilities through [security reporting](SECURITY.md). Follow the [code of conduct](CODE_OF_CONDUCT.md) and the [asset approval rules](AGENTS.md). Keep working materials private. A clean checkout must work without them.

## Local checks

Run these from the repository root after staging your proposed changes.

```sh
bash .github/scripts/check-repository.sh
git diff --cached --check
git diff --cached --stat
```

The project has no Cargo workspace yet. Once a root Cargo.toml exists, commit the workspace Cargo.lock and run the same Rust checks as CI. The toolchain file pins Rust, rustfmt and Clippy.

```sh
cargo fmt --all -- --check
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo test --workspace --locked
RUSTDOCFLAGS="-D warnings" cargo doc --workspace --no-deps --locked
```

Report any skipped or blocked tests. Distinguish measured results from design goals and include reproduction steps for benchmarks.

## License

Contributions are made under the [MIT License](LICENSE). Only submit work you have the right to share. Identify any third-party material and preserve required notices.
