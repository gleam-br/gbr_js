import gleam/dynamic
import gleam/dynamic/decode.{DecodeError}

import gbr/js/event
import gbr/js/test_harness as h

pub fn cast_event_and_methods_test() {
  h.install_dom()

  let raw = h.make_native_event("click")
  let assert Ok(evt) = event.cast_event(raw)
  let _ = event.target(evt)
  let _ = event.current_target(evt)
  event.stop_propagation(evt)
  event.prevent_default(evt)
  assert h.is_default_prevented(evt) == True

  let invalid = event.cast_event(dynamic.string("not-an-event"))
  assert case invalid {
    Error(DecodeError(expected: "Event", ..)) -> True
    _ -> False
  }

  h.restore_dom()
}

pub fn cast_keyboard_event_test() {
  h.install_dom()

  let raw =
    h.make_keyboard_event("Enter", "Enter", True, False, True, True, False)
  let assert Ok(kbd) = event.cast_keyboard_event(raw)

  assert event.key(kbd) == "Enter"
  assert event.code(kbd) == "Enter"
  assert event.alt_key(kbd) == True
  assert event.ctrl_key(kbd) == False
  assert event.meta_key(kbd) == True
  assert event.shift_key(kbd) == True
  assert event.is_composing(kbd) == False

  let invalid = event.cast_keyboard_event(dynamic.int(123))
  assert case invalid {
    Error(DecodeError(expected: "KeyboardEvent", ..)) -> True
    _ -> False
  }

  h.restore_dom()
}
