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

/// Um ​​valor inteiro longo, o ID da requisição, que identifica de forma única a entrada na
/// lista de callbacks. Trata-se de um valor diferente de zero; no entanto, não se deve
/// fazer nenhuma outra suposição a respeito desse valor. É possível passar esse valor para
/// window.cancelAnimationFrame() a fim de cancelar a requisição de callback de atualização.
pub type RequestID

/// https://developer.mozilla.org/en-US/docs/Web/API/WakeLockSentinel
///
pub type WakeLockSentinel

@external(javascript, "./dom/core.ffi.mjs", "isBrowser")
pub fn is_browser() -> Bool

@external(javascript, "./dom/core.ffi.mjs", "isIE")
pub fn is_ie() -> Bool

@external(javascript, "./dom/core.ffi.mjs", "isEdge")
pub fn is_edge() -> Bool

@external(javascript, "./dom/core.ffi.mjs", "isFirefox")
pub fn is_firefox() -> Bool

@external(javascript, "./dom/core.ffi.mjs", "global")
pub fn global() -> Global

@external(javascript, "./dom/core.ffi.mjs", "newObject")
pub fn new_object() -> Object

@external(javascript, "./dom/core.ffi.mjs", "getObjectKey")
pub fn get_object_key(in: Object, property: String) -> Option(Object)

@external(javascript, "./dom/core.ffi.mjs", "getObjectInnerKey")
pub fn get_object_inner_key(
  in: Object,
  inner: String,
  property: String,
) -> Option(a)

@external(javascript, "./dom/core.ffi.mjs", "try_")
pub fn try(cb: fn(a) -> b, prefix_error: String) -> Result(Option(b), String)

@external(javascript, "./dom/core.ffi.mjs", "tryAsync_")
pub fn try_async(
  cb: fn(a) -> b,
  prefix_error: String,
) -> Promise(Result(Option(b), String))

pub fn try_execute(app: a, cb: fn(b) -> c, req: b) -> Result(c, String) {
  try_execute_(app, "sync", cb, req)
}

pub fn try_execute_async(
  app: a,
  cb: fn(b) -> c,
  req: b,
) -> Promise(Result(c, String)) {
  try_execute_(app, "async", cb, req)
}

@external(javascript, "./dom/core.ffi.mjs", "tryExecute_")
fn try_execute_(app: a, mode: String, cb: fn(b) -> c, req: b) -> d
