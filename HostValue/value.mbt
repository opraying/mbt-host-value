///|
/// One guest argument admitted across a host call boundary.
///
/// Values are owned (strings and bytes are copied in), so a handler may keep
/// them past the call. Engines must not coerce guest values (`toString` /
/// `valueOf`) when producing a `HostArg`.
#derive(Debug, Eq)
pub(all) enum HostArg {
  Undef
  Null
  Bool(Bool)
  Number(Double)
  Str(String)
  Bytes(Bytes)
}

///|
pub extend HostArg with @debug.Debug::{to_repr}

///|
pub extend HostArg with Eq::{equal, not_equal}

///|
pub impl Show for HostArg with fn output(self, logger) {
  match self {
    Undef => logger.write_string("Undef")
    Null => logger.write_string("Null")
    Bool(b) => logger.write_string("Bool(\{b})")
    Number(n) => logger.write_string("Number(\{n})")
    Str(s) => logger.write_string("Str(\{s})")
    Bytes(b) => logger.write_string("Bytes(len=\{b.length()})")
  }
}

///|
/// Value returned to the guest.
///
/// - `Void` and `Undef` both surface as `undefined`; `Void` marks "no result".
/// - `Int` is a 32-bit integer fast lane (engines may avoid boxing a double).
/// - `Numbers` surfaces as a `Float64Array` (or plain array) of doubles.
/// - `Bytes` surfaces as a fresh `Uint8Array`; `ExternalBytes` lets the engine
///   wrap the buffer without copying when it can.
#derive(Debug, Eq)
pub(all) enum HostRet {
  Void
  Undef
  Null
  Bool(Bool)
  Number(Double)
  Int(Int32)
  Str(String)
  Numbers(Array[Double])
  Bytes(Bytes)
  ExternalBytes(Bytes)
}

///|
pub extend HostRet with @debug.Debug::{to_repr}

///|
pub extend HostRet with Eq::{equal, not_equal}

///|
pub impl Show for HostRet with fn output(self, logger) {
  match self {
    Void => logger.write_string("Void")
    Undef => logger.write_string("Undef")
    Null => logger.write_string("Null")
    Bool(b) => logger.write_string("Bool(\{b})")
    Number(n) => logger.write_string("Number(\{n})")
    Int(n) => logger.write_string("Int(\{n})")
    Str(s) => logger.write_string("Str(\{s})")
    Numbers(xs) => logger.write_string("Numbers(len=\{xs.length()})")
    Bytes(b) => logger.write_string("Bytes(len=\{b.length()})")
    ExternalBytes(b) => logger.write_string("ExternalBytes(len=\{b.length()})")
  }
}

///|
/// The argument at `index` as a string, or `""` when absent or not a string.
pub fn arg_str(args : ArrayView[HostArg], index : Int32) -> String {
  if index < 0 || index >= args.length() {
    return ""
  }
  match args[index] {
    Str(s) => s
    _ => ""
  }
}

///|
/// The argument at `index` as a number, or `None` when absent or not a number.
pub fn arg_number(args : ArrayView[HostArg], index : Int32) -> Double? {
  if index < 0 || index >= args.length() {
    return None
  }
  match args[index] {
    Number(n) => Some(n)
    _ => None
  }
}

///|
/// The argument at `index` as a bool, or `None` when absent or not a bool.
pub fn arg_bool(args : ArrayView[HostArg], index : Int32) -> Bool? {
  if index < 0 || index >= args.length() {
    return None
  }
  match args[index] {
    Bool(b) => Some(b)
    _ => None
  }
}

///|
/// The argument at `index` as bytes, or `None` when absent or not bytes.
pub fn arg_bytes(args : ArrayView[HostArg], index : Int32) -> Bytes? {
  if index < 0 || index >= args.length() {
    return None
  }
  match args[index] {
    Bytes(b) => Some(b)
    _ => None
  }
}

///|
pub extend HostArg with Show::{output, to_string}

///|
pub extend HostRet with Show::{output, to_string}
