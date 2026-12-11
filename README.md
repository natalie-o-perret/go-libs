# go-libs

Protocol, SQL, structured-data, OpenAPI and functional programming libraries for Go.

## Modules

Each directory with a `go.mod` is its own Go module, with its own dependencies,
README and version tags (`<dir>/vX.Y.Z`).

| Directory | Module | Scope |
| --- | --- | --- |
| [`functionalish`](functionalish) | `github.com/natalie-o-perret/go-libs/functionalish` | Lazy sequences, option, result and tuple types |
| [`data`](data) | `github.com/natalie-o-perret/go-libs/data` | Codecs, traversal, transformations and rendering |
| [`sql`](sql) | `github.com/natalie-o-perret/go-libs/sql` | Zero-reflection, generics-native SQL with explicit column bindings |
| [`api-docs`](api-docs) | `github.com/natalie-o-perret/go-libs/api-docs` | OpenAPI 3.1 from Go types, Scalar and Swagger UI |
| [`protocols/ftp`](protocols/ftp) | `github.com/natalie-o-perret/go-libs/protocols/ftp` | FTP and FTPS client library and server |
| [`protocols/irc`](protocols/irc) | `github.com/natalie-o-perret/go-libs/protocols/irc` | IRC client, server, bouncer and protocol packages |
| [`protocols/sftp`](protocols/sftp) | `github.com/natalie-o-perret/go-libs/protocols/sftp` | SFTP client library and server |
| [`protocols/torrent`](protocols/torrent) | `github.com/natalie-o-perret/go-libs/protocols/torrent` | BitTorrent client library and CLI (BEP 3) |

```sh
go get github.com/natalie-o-perret/go-libs/functionalish@latest
```

## Development

`go.work` links every module, so changes in one module are picked up by the others locally.
CI runs each module on its own with `GOWORK=off`.

```sh
cd sql
go test ./...
```

## Releases

Merging to `main` tags every module that changed, based on its conventional commits:
`feat` bumps the minor version, `fix` and `perf` bump the patch version.
A breaking change bumps the minor version below v1.
From v1 on, it needs a new `/vN` module path, so the release job stops and asks for it.

## History

These modules used to live in their own repositories, now archived:
[go-functionalish](https://github.com/natalie-o-perret/go-functionalish),
[go-data](https://github.com/natalie-o-perret/go-data),
[go-sql](https://github.com/natalie-o-perret/go-sql),
[go-api-docs](https://github.com/natalie-o-perret/go-api-docs) and
[go-protocols](https://github.com/natalie-o-perret/go-protocols).
Their full git history is kept here.

## Licence

MIT. Each module keeps its own `LICENSE`, and `api-docs` keeps its third-party notices.
