# host-value (`mbt-host-value`)

Engine-neutral host ↔ guest value model (`opraying/host-value`, `supported_targets = "native+js"`, zero dependencies): the `HostArg` / `HostRet` / `HostError` types shared by MoonBit hosts and embedded JS engines. Declarative capability tables live in `opraying/caps/CapTable`; this module is only the value model those tables are built on.

## Layout

| Path | Role |
| --- | --- |
| `HostValue/` | `HostArg`, `HostRet`, `HostError` / `HostErrorCode` value model (zero FFI, zero engine imports) |
| `scripts/` | `ci.sh`, `check-fmt.sh`, `setup-env.sh`, `pack-sdk.sh` |
| `README.md`, `CHANGELOG.md` | Human introduction and release notes |

## Invariants

- **Zero dependencies**: stdlib only (`moonbitlang/core/debug` for `Debug`); no engine imports, no FFI declarations.
- **Strict target isolation**: must compile with `moon check --deny-warn` and pass tests on both `--target native` and `--target js`.
- **Value model only**: capability tables, dispatch, and `to_dts()` belong to `opraying/caps/CapTable`. Stable `HostErrorCode` names are part of the guest-visible contract — rename only with a major version bump.
- **Single-process checking & loop bans**: run one `moon check --deny-warn` invocation per target; never loop `for p in ...; moon check "$p"`, never `rm -rf _build` as a first move, and never run `ci.sh` per save.
- **No machine-local paths or credentials**: resolve tools via `PATH` and `MOON_HOME`.
- **Publish target**: publish to the local registry only.

## Forced Recipes

| # | Situation | Command (from repo root) | Forbidden substitutes |
| --- | --- | --- | --- |
| R1 | Format & check after a small edit | `./scripts/check-fmt.sh` then `moon check --deny-warn --target native && moon check --deny-warn --target js` | skipping either target |
| R2 | Refresh `.mbti` interface | `moon info --target native` then `moon check --deny-warn --target native` | hand-editing `pkg.generated.mbti` |
| R3 | Whole-module 0-warning check (`native` + `js`) | `moon check --deny-warn --target native && moon check --deny-warn --target js` | per-package loops |
| R4 | Unit tests (`native` + `js`) | `moon test --target native && moon test --target js` | testing only one target |
| R5 | Formatting check | `./scripts/check-fmt.sh` | skipping the format check |
| R6 | Full CI gate (**once** at end) | `./scripts/ci.sh` | running `ci.sh` per save |
| R7 | Consumer SDK tarball | `./scripts/pack-sdk.sh --check` | packing without `--check` |
| R14 | Clean rebuild if needed | `moon clean && ./scripts/ci.sh` | deleting `_build/` mid-loop |

## Guardrails

- **Write-if-changed**: hand-written source tree (no codegen emitter); keep `moon info` and `moonfmt` idempotent so warm `moon check` stays incremental.
- **Regression check**: after modifying build or packaging scripts, run `../../mbt-platforms/verify-script-ux.sh` and `../../mbt-platforms/bench-platforms.py --help`.
