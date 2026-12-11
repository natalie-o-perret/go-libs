// Package gosql is a zero-reflection, generics-native SQL library for Go 1.27+.
//
// No reflection. No struct tags. No code generation. Pure generics, explicit
// column bindings, and railway-oriented error handling via Result[T,E].
//
// It provides two packages:
//
//   - [github.com/natalie-o-perret/go-libs/sql/scan]: Mapper[T] — explicit column → field bindings
//   - [github.com/natalie-o-perret/go-libs/sql/query]: Query[T], QueryOne[T], QueryAll[T], Exec, WithTx[T]
//
// Designed as a companion to [github.com/natalie-o-perret/go-libs/functionalish]:
// query results are returned as result.Result[seq.Seq[T], error] or
// result.Result[option.Option[T], error], enabling seamless railway pipelines.
package gosql
