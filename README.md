# opraying/host-value

Engine-neutral value model for MoonBit hosts that expose capabilities to an embedded
or external JavaScript engine (`native + js`, zero dependencies).

| Type | Role |
| --- | --- |
| `HostArg` | One owned guest argument (`Undef`/`Null`/`Bool`/`Number`/`Str`/`Bytes`) |
| `HostRet` | Value returned to the guest (adds `Void`, `Int`, `Numbers`, `ExternalBytes`) |
| `HostError` / `HostErrorCode` | Structured failure; guests branch on the stable `code` name |

Engines (`opraying/hermes` `HostSession`, browser realms) and hosts share these types,
so a capability handler is written once and served to any engine.
## CapTable

`opraying/host-value/CapTable` describes a capability namespace declaratively, so
hosts, engines and TypeScript declarations share one source:

| Type | Role |
| --- | --- |
| `TypeDesc` | Shape of an argument, result or event payload (`Str`, `Int`, `Num`, `Bool`, `Bytes`, `Opt`, `Enum`, `Record`, `List`, `Tagged` unions, `Ref` to a named type, `Json`) |
| `OpSpec[H]` | Op name, typed parameters, result and handler `(H, Array[HostArg]) -> Result[HostRet, HostError]` |
| `EventSpec` | Host-to-guest channel: `State` / `Stream`, payload type, buffer size, reload survival, optional compatibility pull op |
| `CapTable[H]` | `names()`, `dispatch(host, op, args)` (arguments checked first: bad arity or types are `bad_args`), `check_payload`, `to_dts()` |

Structured values (`Record`, `List`, `Tagged`, `Json`) travel as JSON text. `to_dts()`
emits `export declare namespace <ns>` with the named types, one function per op
(hidden ops excluded) and an `on<Channel>Event(cb): () => void` helper per channel.
