////
//// Core javascript module
////
//// Manage globalThis instance

import gleam/javascript/promise.{type Promise}
import gleam/option.{type Option}

pub type Global =
  Object

pub type Window =
  Global

pub type Object

pub type TimerID

/// Um valor inteiro longo, o ID da requisicao, que identifica de forma unica a
/// entrada na lista de callbacks. Trata-se de um valor diferente de zero; nao
/// se deve fazer outra suposicao sobre esse valor. Pode ser passado para
/// window.cancelAnimationFrame() para cancelar o callback de atualizacao.
pub type RequestID

/// https://developer.mozilla.org/en-US/docs/Web/API/WakeLockSentinel
///
pub type WakeLockSentinel

/// Invokes a synchronous `method` by name on `app` passing `req` (when non-
/// empty), returning `Ok(Some(value))`, `Ok(None)`, or `Error(message)`.
pub fn try_execute(
  app: a,
  method: String,
  req: b,
) -> Result(Option(c), String) {
  try_execute_(app, "sync", method, req)
}

/// Invokes an async `method` by name on `app` passing `req` (when non-empty),
/// returning a `Promise` with `Ok(Some(value))`, `Ok(None)`, or `Error`.
pub fn try_execute_async(
  app: a,
  method: String,
  req: b,
) -> Promise(Result(Option(c), String)) {
  try_execute_(app, "async", method, req)
}

/// Returns `True` when running inside a browser environment with
/// `window.navigator.userAgent` available.
@external(javascript, "./internal/core.ffi.mjs", "isBrowser")
pub fn is_browser() -> Bool

/// Returns `True` if the current browser user agent matches Internet Explorer.
@external(javascript, "./internal/core.ffi.mjs", "isIE")
pub fn is_ie() -> Bool

/// Returns `True` if the current browser user agent matches Microsoft Edge.
@external(javascript, "./internal/core.ffi.mjs", "isEdge")
pub fn is_edge() -> Bool

/// Returns `True` if the current browser user agent matches Mozilla Firefox.
@external(javascript, "./internal/core.ffi.mjs", "isFirefox")
pub fn is_firefox() -> Bool

/// Returns the JavaScript `globalThis` object for the current runtime.
@external(javascript, "./internal/core.ffi.mjs", "global")
pub fn global() -> Global

/// Creates and returns a new empty JavaScript object (`{}`).
@external(javascript, "./internal/core.ffi.mjs", "newObject")
pub fn new_object() -> Object

/// Reads a top-level `property` from `in`, returning `None` if it is `null` or
/// `undefined`.
@external(javascript, "./internal/core.ffi.mjs", "getObjectKey")
pub fn get_object_key(in: Object, property: String) -> Option(Object)

/// Reads a nested `property` inside `in[inner]`, returning `None` if either
/// level is `null` or `undefined`.
@external(javascript, "./internal/core.ffi.mjs", "getObjectInnerKey")
pub fn get_object_inner_key(
  in: Object,
  inner: String,
  property: String,
) -> Option(a)

/// Executes a synchronous callback and wraps its result in `Result(Option(b),
/// String)`, capturing thrown JS errors prefixed with `prefix_error`.
@external(javascript, "./internal/core.ffi.mjs", "try_")
pub fn try(cb: fn() -> b, prefix_error: String) -> Result(Option(b), String)

/// Executes an async callback returning a `Promise`, capturing rejections or
/// thrown errors prefixed with `prefix_error`.
@external(javascript, "./internal/core.ffi.mjs", "tryAsync_")
pub fn try_async(
  cb: fn() -> Promise(b),
  prefix_error: String,
) -> Promise(Result(Option(b), String))

@external(javascript, "./internal/core.ffi.mjs", "tryExecute_")
fn try_execute_(app: a, mode: String, method: String, req: b) -> d
