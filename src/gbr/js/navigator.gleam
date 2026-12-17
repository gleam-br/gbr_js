//// Bindings to `navigator` connectivity (`onLine`) and Web Share API.

import gleam/javascript/promise.{type Promise}

/// Classified error from `navigator.share`.
pub type ShareError {
  ShareAborted
  ShareUnavailable(String)
  ShareFailed(String)
}

/// Reads `navigator.onLine`, returning `Error` when unavailable.
@external(javascript, "./internal/navigator.ffi.mjs", "isOnline")
pub fn is_online() -> Result(Bool, String)

/// Subscribes to `online` and `offline` events on `window`, returning a
/// cleanup disposer (`fn() -> Nil`) or `Error` if unavailable.
@external(javascript, "./internal/navigator.ffi.mjs", "onConnectivityChange")
pub fn on_connectivity_change(
  on_change: fn(Bool) -> Nil,
) -> Result(fn() -> Nil, String)

/// Returns `True` if `navigator.share` is available (and `canShare` allows it).
@external(javascript, "./internal/navigator.ffi.mjs", "canShare")
pub fn can_share(title: String, text: String) -> Bool

/// Invokes `navigator.share({ title, text })`, distinguishing user abort
/// (`ShareAborted`) from unavailability (`ShareUnavailable`) and runtime
/// errors.
pub fn share(title: String, text: String) -> Promise(Result(Nil, ShareError)) {
  use raw <- promise.map(do_share(title, text))
  case raw {
    Ok(Nil) -> Ok(Nil)
    Error(#("abort", _)) -> Error(ShareAborted)
    Error(#("unavailable", reason)) -> Error(ShareUnavailable(reason))
    Error(#(_, reason)) -> Error(ShareFailed(reason))
  }
}

@external(javascript, "./internal/navigator.ffi.mjs", "shareText")
fn do_share(
  title: String,
  text: String,
) -> Promise(Result(Nil, #(String, String)))
