////
//// Global window javascript element
////

import gleam/javascript/promise.{type Promise}

import gbr/js/core.{
  type Global, type RequestID, type TimerID, type WakeLockSentinel, type Window,
}
import gbr/js/document.{type JsDocument}
import gbr/js/event.{type JsEvent}

/// Returns the global object (`globalThis` / `window`).
pub fn self() -> Global {
  core.global()
}

/// Encodes a URI by escaping special characters while keeping URI delimiters.
@external(javascript, "./internal/global.ffi.mjs", "encodeURI")
pub fn encode_uri(a: String) -> String

/// Decodes a URI previously encoded with `encode_uri`.
@external(javascript, "./internal/global.ffi.mjs", "decodeURI")
pub fn decode_uri(a: String) -> String

/// Decodes a single URI component previously encoded with `encodeURIComponent`.
@external(javascript, "./internal/global.ffi.mjs", "decodeURIComponent")
pub fn decode_uri_component(a: String) -> String

/// Schedules `callback` to run once after `delay` milliseconds.
@external(javascript, "./internal/global.ffi.mjs", "setTimeout")
pub fn set_timeout(delay: Int, callback: fn() -> anything) -> TimerID

/// Cancels a timeout previously scheduled with `set_timeout`.
@external(javascript, "./internal/global.ffi.mjs", "clearTimeout")
pub fn clear_timeout(timer: TimerID) -> Nil

/// Repeatedly invokes `callback` every `delay` milliseconds.
@external(javascript, "./internal/global.ffi.mjs", "setInterval")
pub fn set_interval(delay: Int, callback: fn() -> anything) -> TimerID

/// Stops a repeating timer previously started with `set_interval`.
@external(javascript, "./internal/global.ffi.mjs", "clearInterval")
pub fn clear_interval(id: TimerID) -> Nil

/// Displays a browser modal alert dialog with message `a`.
@external(javascript, "./internal/global.ffi.mjs", "alert")
pub fn alert(a: String) -> Nil

/// Displays a browser prompt dialog with message `a`, returning `Error(Nil)`
/// if the user cancels.
@external(javascript, "./internal/global.ffi.mjs", "prompt")
pub fn prompt(a: String) -> Result(String, Nil)

/// Registers an event `listener` on the global `window` object for `type_`.
@external(javascript, "./internal/global.ffi.mjs", "addEventListener")
pub fn add_event_listener(type_: String, listener: fn(JsEvent(t)) -> Nil) -> Nil

/// Registers `listener` to run when the `DOMContentLoaded` event fires.
pub fn dom_content_loaded(listener: fn(JsEvent(t)) -> Nil) -> Nil {
  add_event_listener("DOMContentLoaded", listener)
}

/// Returns the `JsDocument` associated with `window`.
@external(javascript, "./internal/global.ffi.mjs", "document")
pub fn document(window: Window) -> JsDocument

/// Requests a screen wake lock to prevent the device from dimming or locking.
@external(javascript, "./internal/global.ffi.mjs", "requestWakeLock")
pub fn request_wake_lock() -> Promise(Result(WakeLockSentinel, String))

/// Brings `window` to the foreground and gives it keyboard focus.
@external(javascript, "./internal/global.ffi.mjs", "focus")
pub fn focus(window: Window) -> Nil

/// Returns the interior viewport height of `window` in pixels.
@external(javascript, "./internal/global.ffi.mjs", "innerHeight")
pub fn inner_height(window: Window) -> Int

/// Returns the interior viewport width of `window` in pixels.
@external(javascript, "./internal/global.ffi.mjs", "innerWidth")
pub fn inner_width(window: Window) -> Int

/// Returns the total browser window height including chrome in pixels.
@external(javascript, "./internal/global.ffi.mjs", "outerHeight")
pub fn outer_height(window: Window) -> Int

/// Returns the total browser window width including chrome in pixels.
@external(javascript, "./internal/global.ffi.mjs", "outerWidth")
pub fn outer_width(window: Window) -> Int

/// Returns the horizontal distance of `window` from the left of the screen.
@external(javascript, "./internal/global.ffi.mjs", "screenX")
pub fn screen_x(window: Window) -> Int

/// Returns the vertical distance of `window` from the top of the screen.
@external(javascript, "./internal/global.ffi.mjs", "screenY")
pub fn screen_y(window: Window) -> Int

/// Returns the vertical coordinate of `window` relative to the screen top.
@external(javascript, "./internal/global.ffi.mjs", "screenTop")
pub fn screen_top(window: Window) -> Int

/// Returns the horizontal coordinate of `window` relative to the screen left.
@external(javascript, "./internal/global.ffi.mjs", "screenLeft")
pub fn screen_left(window: Window) -> Int

/// Returns the horizontal scroll offset of `window` in pixels.
@external(javascript, "./internal/global.ffi.mjs", "scrollX")
pub fn scroll_x(window: Window) -> Int

/// Returns the vertical scroll offset of `window` in pixels.
@external(javascript, "./internal/global.ffi.mjs", "scrollY")
pub fn scroll_y(window: Window) -> Int

/// Scrolls the global window to the coordinates `(x, y)`.
@external(javascript, "./internal/global.ffi.mjs", "scrollTo")
pub fn scroll_to(x: Int, y: Int) -> Nil

/// Opens a new browser window or tab for `url`, returning an error if blocked.
@external(javascript, "./internal/global.ffi.mjs", "open")
pub fn open(
  url: String,
  name: String,
  features: String,
) -> Result(Window, String)

/// Closes the given `window`.
@external(javascript, "./internal/global.ffi.mjs", "close")
pub fn close(window: Window) -> Nil

/// Returns `True` if `window` has been closed.
@external(javascript, "./internal/global.ffi.mjs", "closed")
pub fn closed(window: Window) -> Bool

/// Queues `callback` to execute on the microtask queue before the next paint.
@external(javascript, "./internal/global.ffi.mjs", "queueMicrotask")
pub fn queue_microtask(callback: fn() -> Nil) -> Nil

/// Schedules `callback` to run before the next browser repaint, returning its
/// `RequestID`.
@external(javascript, "./internal/global.ffi.mjs", "requestAnimationFrame")
pub fn request_animation_frame(callback: fn(Float) -> Nil) -> RequestID

/// Cancels an animation frame callback previously scheduled by `request_id`.
@external(javascript, "./internal/global.ffi.mjs", "cancelAnimationFrame")
pub fn cancel_animation_frame(request_id: RequestID) -> Nil

/// Evaluates a CSS media query `selector` and returns whether it matches.
/// Matches CSS media query selector safely.
@external(javascript, "./internal/global.ffi.mjs", "matchMedia")
pub fn match_media(selector: String) -> Bool

/// Subscribes to changes on a CSS media query selector and emits current state.
@external(javascript, "./internal/global.ffi.mjs", "onMediaQueryChange")
pub fn on_media_query_change(
  selector: String,
  callback: fn(Bool) -> Nil,
) -> fn() -> Nil

/// Opens the browser print dialog (`window.print`), returning an error if
/// unavailable or if invocation throws.
@external(javascript, "./internal/global.ffi.mjs", "print")
pub fn print() -> Result(Nil, String)

/// Registers an event `listener` on `globalThis` and returns a cleanup
/// function (`removeEventListener`), or an error if unsupported.
@external(javascript, "./internal/global.ffi.mjs", "listen")
pub fn listen(
  type_: String,
  listener: fn(JsEvent(t)) -> Nil,
) -> Result(fn() -> Nil, String)
