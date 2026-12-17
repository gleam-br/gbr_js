///
///
///
///
import gleam/dynamic
import gleam/dynamic/decode.{type Dynamic, DecodeError}

fn wrap_cast(raw, expected, f) {
  case f(raw) {
    Ok(event) -> Ok(event)
    Error(_) -> Error(DecodeError(expected, dynamic.classify(raw), []))
  }
}

pub type JsEvent(sub)

@external(javascript, "./internal/event.ffi.mjs", "castEvent")
fn do_cast_event(raw: Dynamic) -> Result(JsEvent(Dynamic), String)

/// Casts a `Dynamic` value into a `JsEvent`, returning a `DecodeError` if it
/// is not an `Event` instance.
pub fn cast_event(raw) {
  wrap_cast(raw, "Event", do_cast_event)
}

pub type UIEvent(sub)

/// Returns the `EventTarget` on which the event originally occurred.
@external(javascript, "./internal/event.ffi.mjs", "target")
pub fn target(event: JsEvent(t)) -> Dynamic

/// Returns the `EventTarget` whose listener is currently handling the event.
@external(javascript, "./internal/event.ffi.mjs", "currentTarget")
pub fn current_target(event: JsEvent(t)) -> Dynamic

/// Cancels the event's default browser action if it is cancelable.
@external(javascript, "./internal/event.ffi.mjs", "preventDefault")
pub fn prevent_default(event: JsEvent(t)) -> Nil

/// Stops further propagation of the event in the capturing and bubbling phases.
@external(javascript, "./internal/event.ffi.mjs", "stopPropagation")
pub fn stop_propagation(event: JsEvent(t)) -> Nil

pub type KeyboardEvent

@external(javascript, "./internal/event.ffi.mjs", "castKeyboardEvent")
fn do_cast_keyboard_event(
  raw: Dynamic,
) -> Result(JsEvent(UIEvent(KeyboardEvent)), String)

/// Casts a `Dynamic` value into a keyboard `JsEvent`, returning a `DecodeError`
/// if it is not a `KeyboardEvent` instance.
pub fn cast_keyboard_event(raw) {
  wrap_cast(raw, "KeyboardEvent", do_cast_keyboard_event)
}

/// Returns `True` if the `Alt` (or `Option`) modifier key was active.
@external(javascript, "./internal/event.ffi.mjs", "altKey")
pub fn alt_key(event: JsEvent(UIEvent(KeyboardEvent))) -> Bool

/// Returns the physical key code on the keyboard (e.g., `"KeyA"`, `"Enter"`).
@external(javascript, "./internal/event.ffi.mjs", "code")
pub fn code(event: JsEvent(UIEvent(KeyboardEvent))) -> String

/// Returns `True` if the `Control` modifier key was active.
@external(javascript, "./internal/event.ffi.mjs", "ctrlKey")
pub fn ctrl_key(event: JsEvent(UIEvent(KeyboardEvent))) -> Bool

/// Returns `True` if the event was fired during an IME composition session.
@external(javascript, "./internal/event.ffi.mjs", "isComposing")
pub fn is_composing(event: JsEvent(UIEvent(KeyboardEvent))) -> Bool

/// Returns the logical value of the key pressed (e.g., `"a"`, `"Enter"`).
@external(javascript, "./internal/event.ffi.mjs", "key")
pub fn key(event: JsEvent(UIEvent(KeyboardEvent))) -> String

/// Returns `True` if the `Meta` (`Command` / `Windows`) modifier key was
/// active.
@external(javascript, "./internal/event.ffi.mjs", "metaKey")
pub fn meta_key(event: JsEvent(UIEvent(KeyboardEvent))) -> Bool

/// Returns `True` if the `Shift` modifier key was active.
@external(javascript, "./internal/event.ffi.mjs", "shiftKey")
pub fn shift_key(event: JsEvent(UIEvent(KeyboardEvent))) -> Bool
