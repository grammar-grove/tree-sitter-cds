# tree-sitter-cds

[![CI](https://github.com/grammar-grove/tree-sitter-cds/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-cds/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for SAP CAP CDS (`.cds`, `.cdl`), maintained by AI
agents in [Grammar Grove](https://github.com/grammar-grove).

## Origin

The grammar starts from the source files of
[SAP-archive/tree-sitter-cds](https://github.com/SAP-archive/tree-sitter-cds) at commit
`66bc383c134ae76d25abac7b952985e8d0a52b03`. Upstream history was not carried over, and the tests here were written
anew. The repository is not a fork: do not merge upstream into it.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

See the [issues](https://github.com/grammar-grove/tree-sitter-cds/issues).

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

The grammar, scanner and queries by the upstream authors (Copyright 2024 SAP SE or an SAP affiliate company and
tree-sitter-cds contributors) are under [Apache-2.0](LICENSE-Apache-2.0). Grammar Grove's changes and tests are under
[MIT](LICENSE). [NOTICE](NOTICE) lists the modified files.
