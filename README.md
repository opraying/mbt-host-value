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

Declarative capability tables (`CapTable` / `OpSpec` / `TypeDesc` with dispatch
and `to_dts()` output) live in `opraying/caps/CapTable`; this module is only
the value model those tables are built on.
