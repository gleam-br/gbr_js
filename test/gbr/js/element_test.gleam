import gleam/dynamic
import gleam/dynamic/decode.{DecodeError}
import gleam/javascript/promise
import gleam/string

import gbr/js/document
import gbr/js/element
import gbr/js/test_harness as h

pub fn element_cast_attrs_and_events_test() {
  h.install_dom()

  let el = document.create_element("button")
  assert element.cast(dynamic.string("x"))
    == Error(DecodeError("Element", "String", []))

  element.set_attribute(el, "role", "tab")
  assert element.get_attribute(el, "role") == Ok("tab")
  assert case element.get_attribute(el, "missing") {
    Error(msg) -> string.contains(msg, "Error get attr=missing")
    Ok(_) -> False
  }

  let counter = h.make_counter()
  let off =
    element.add_event_listener(el, "click", fn(_) {
      let _ = h.counter_inc(counter)
      Nil
    })
  h.trigger_element_event(el, "click")
  off()
  h.trigger_element_event(el, "click")
  assert h.counter_get(counter) == 1

  h.restore_dom()
}

pub fn element_dom_and_adjacent_test() {
  h.install_dom()

  let parent = document.create_element("div")
  let child1 = document.create_element("span")
  let child2 = document.create_element("p")
  element.append_child(parent, child1)
  element.append_child(parent, child2)

  assert element.contains(parent, child1) == True
  assert element.next_element_sibling(child1) == Ok(child2)
  assert case element.next_element_sibling(child2) {
    Error(msg) -> string.contains(msg, "Error next sibling")
    Ok(_) -> False
  }
  assert element.closest(child1, "div") == Ok(parent)
  assert case element.closest(child1, "section") {
    Error(msg) -> string.contains(msg, "Error closest=section")
    Ok(_) -> False
  }

  assert element.insert_adjacent_element(child1, element.BeforeBegin, child2)
    == Ok(child2)
  assert h.get_last_adjacent_position(child1) == "beforebegin"
  assert element.insert_adjacent_html(child1, element.AfterBegin, "<b>x</b>")
    == Ok(Nil)
  assert h.get_last_adjacent_kind(child1) == "html"
  assert element.insert_adjacent_text(child1, element.BeforeEnd, "plain")
    == Ok(Nil)
  assert h.get_last_adjacent_kind(child1) == "text"
  assert element.insert_adjacent_text(child1, element.AfterEnd, "tail")
    == Ok(Nil)
  assert h.get_adjacent_count(child1) == 4

  element.remove(child2)
  assert element.contains(parent, child2) == False
  h.restore_dom()
}

pub fn element_inputs_test() {
  h.install_dom()

  let input = document.create_element("input")
  element.set_inner_html(input, "<i>a</i>")
  assert h.get_inner_html(input) == "<i>a</i>"
  element.set_inner_text(input, "hello")
  assert element.inner_text(input) == "hello"
  element.set_text_content(input, "txt")
  assert h.get_text_content(input) == "txt"

  h.set_dataset(input, "id", "42")
  assert element.dataset_get(input, "id") == Ok("42")
  assert case element.dataset_get(input, "nope") {
    Error(msg) -> string.contains(msg, "Dataset key not found: nope")
    Ok(_) -> False
  }

  assert case element.value(input) {
    Error(msg) -> string.contains(msg, "Error get value")
    Ok(_) -> False
  }
  element.set_value(input, "gleam")
  assert element.value(input) == Ok("gleam")

  element.focus(input)
  assert h.is_focused(input) == True
  element.blur(input)
  assert h.is_focused(input) == False

  element.set_selection_range(input, 1, 3)
  assert element.selection_start(input) == Ok(1)
  h.set_checked(input, True)
  assert element.get_checked(input) == True
  h.restore_dom()
}

pub fn element_scroll_and_fullscreen_test() {
  h.install_dom()
  let box = document.create_element("div")

  element.scroll_into_view(box)
  assert h.is_scrolled_into_view(box) == True
  assert element.scroll_height(box) == 500.0
  assert element.scroll_width(box) == 300.0
  element.set_scroll_left(box, 12.0)
  element.set_scroll_top(box, 24.0)
  assert element.scroll_left(box) == 12.0
  assert element.scroll_top(box) == 24.0

  h.set_element_fullscreen_fails(box, True)
  use fs_err <- promise.await(element.request_fullscreen(box))
  assert case fs_err {
    Error(msg) -> string.contains(msg, "Fullscreen denied")
    Ok(_) -> False
  }

  h.restore_dom()
  promise.resolve(Nil)
}
