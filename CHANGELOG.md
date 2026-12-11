# Changelog

## 0.2.0

- New package `CapTable`: declarative capability tables. `TypeDesc` type
  descriptors (scalars, `Opt`, `Enum`, `Record`, `List`, `Tagged` unions,
  `Ref` to named types, `Json`), `OpSpec[H]` (typed parameters, result,
  handler), `EventSpec` (`State` / `Stream`, payload, buffer,
  `survives_reload`, compatibility `poll_op`) and `CapTable[H]` with
  `names()`, `dispatch` (arguments checked against the descriptors; bad
  arity or types are `bad_args` with the op, position and parameter name),
  `check_payload` and `to_dts()` (TypeScript declaration of the namespace).
- `HostValue` is unchanged.

## 0.1.0

- First release: `HostArg`, `HostRet`, `HostError` / `HostErrorCode`.
