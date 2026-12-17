import gleam/javascript/array
import gleam/javascript/promise
import gleam/string

import gbr/js/document
import gbr/js/element
import gbr/js/global
import gbr/js/test_harness as h

pub fn document_query_and_properties_test() {
  h.install_dom()

  let body = document.body()
  let div = document.create_element("div")
  element.set_attribute(div, "id", "app")
  element.append_child(body, div)
  let text = document.create_text_node("hi")
  element.append_child(div, text)

  assert document.query_selector("#app") == Ok(div)
  assert case document.query_selector("#missing") {
    Error(msg) -> string.contains(msg, "Error doc query=#missing")
    Ok(_) -> False
  }
  assert array.size(document.query_selector_all("div")) == 1
  assert document.get_element_by_id("app") == Ok(div)
  assert case document.get_element_by_id("nope") {
    Error(msg) -> string.contains(msg, "Error doc by id=nope")
    Ok(_) -> False
  }
  assert array.size(document.get_elements_by_tag_name("div")) == 1

  assert document.ready_state() == "complete"
  assert document.hidden() == False
  assert document.visibility_state() == "visible"
  assert document.title() == "Initial Title"
  document.set_title("New Title")
  assert document.title() == "New Title"

  let counter = h.make_counter()
  document.add_event_listener("custom", fn(_) {
    let _ = h.counter_inc(counter)
    Nil
  })
  h.trigger_document_event("custom")
  assert h.counter_get(counter) == 1

  h.restore_dom()
}

pub fn document_fullscreen_test() {
  h.install_dom()
  let doc = global.document(global.self())
  let el = document.create_element("section")

  assert case document.fullscreen_element(doc) {
    Error(msg) -> string.contains(msg, "Error doc full screen")
    Ok(_) -> False
  }

  use fs_res <- promise.await(element.request_fullscreen(el))
  assert fs_res == Ok(Nil)
  assert document.fullscreen_element(doc) == Ok(el)

  use exit_ok <- promise.await(document.exit_fullscreen(doc))
  assert exit_ok == Ok(Nil)

  h.set_document_exit_fullscreen_fails(True)
  use exit_err <- promise.await(document.exit_fullscreen(doc))
  assert case exit_err {
    Error(msg) -> string.contains(msg, "Exit fullscreen failed")
    Ok(_) -> False
  }

  h.restore_dom()
  promise.resolve(Nil)
}
