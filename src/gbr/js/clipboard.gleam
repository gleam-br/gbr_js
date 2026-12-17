//// Bindings to the Async Clipboard API (`navigator.clipboard`).

import gleam/javascript/promise.{type Promise}

/// Writes `text` to the system clipboard, returning `Error` on denial or
/// unsupported/insecure contexts.
@external(javascript, "./internal/clipboard.ffi.mjs", "writeText")
pub fn write_text(text: String) -> Promise(Result(Nil, String))

/// Reads text from the system clipboard, returning `Error` on denial or
/// unsupported contexts.
@external(javascript, "./internal/clipboard.ffi.mjs", "readText")
pub fn read_text() -> Promise(Result(String, String))
