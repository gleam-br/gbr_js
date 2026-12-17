//// Bindings to the standard W3C Web Locks API (`navigator.locks`).

import gleam/javascript/promise.{type Promise}

/// Returns `True` if `navigator.locks.request` is available.
@external(javascript, "./internal/web_locks.ffi.mjs", "isSupported")
pub fn is_supported() -> Bool

/// Queries whether a lock named `name` is currently held.
@external(javascript, "./internal/web_locks.ffi.mjs", "isHeld")
pub fn is_held(name: String) -> Promise(Result(Bool, String))

/// Acquires an exclusive Web Lock named `name` (optionally with `steal`),
/// invoking `on_acquired(release_fn)` and holding the lock until `release_fn`
/// is called.
@external(javascript, "./internal/web_locks.ffi.mjs", "request")
pub fn request(
  name: String,
  steal: Bool,
  on_acquired: fn(fn() -> Nil) -> Promise(a),
) -> Promise(Result(a, String))
