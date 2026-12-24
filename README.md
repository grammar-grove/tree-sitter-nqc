# tree-sitter-nqc

[![CI](https://github.com/grammar-grove/tree-sitter-nqc/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-nqc/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for NQC, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

The grammar starts from the source files of
[tree-sitter-grammars/tree-sitter-nqc](https://github.com/tree-sitter-grammars/tree-sitter-nqc) at commit
`14e6da1627aaef21d2b2aa0c37d04269766dcc1d`. Upstream history was not carried over, and the tests here were written
anew. The repository is not a fork: do not merge upstream into it.

`grammar/c.js` is the C grammar that NQC extends, vendored from
[grammar-grove/tree-sitter-c](https://github.com/grammar-grove/tree-sitter-c) by `mise run grammars:sync` in the
polyrepo so that generating needs no packages. Do not edit it; change `grammar.js`.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

The grammar extends C, so it also accepts C that the NQC compiler rejects, such as pointers and `struct`. As in
tree-sitter-c, macros are not expanded: a `#define` body is one token, and a macro that expands to part of a statement
can give an error.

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

[MIT](LICENSE). The copyright lines cover the upstream grammar (Amaan Qureshi), `grammar/c.js` and the C part of
`queries/highlights.scm` from [tree-sitter-c](https://github.com/grammar-grove/tree-sitter-c) (Max Brunsfeld),
`queries/tags.scm` taken from [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack)
(Kreuzberg, Inc.) and the changes made here.
