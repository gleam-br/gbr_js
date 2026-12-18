import gleam/option.{None, Some}
import gleam/string

import gbr/js/darkmode
import gbr/js/document
import gbr/js/element
import gbr/js/storage
import gbr/js/test_harness as h

pub fn darkmode_is_enabled_and_from_media_test() {
  h.install_dom()
  let dm =
    darkmode.new()
    |> darkmode.name("app/theme")
    |> darkmode.selector("body")
    |> darkmode.class("dark")

  h.set_match_media(True)
  assert darkmode.is_enabled(dm) == Ok(True)
  assert darkmode.from_media(dm) == Ok(True)
  assert h.class_list_contains(element.class_list(document.body()), "dark")
    == True

  h.set_match_media(False)
  assert darkmode.from_media(dm) == Ok(False)
  assert h.class_list_contains(element.class_list(document.body()), "dark")
    == False

  let assert Ok(db) = storage.local()
  let assert Ok(Nil) = storage.set_item(db, "app/theme", "True")
  assert darkmode.is_enabled(dm) == Ok(True)
  let assert Ok(Nil) = storage.set_item(db, "app/theme", "dark")
  assert darkmode.is_enabled(dm) == Ok(True)
  let assert Ok(Nil) = storage.set_item(db, "app/theme", "light")
  assert darkmode.is_enabled(dm) == Ok(False)

  darkmode.apply_to_document(True, "dark")
  let assert Ok(html_el) = document.query_selector("html")
  assert h.class_list_contains(element.class_list(html_el), "dark") == True
  darkmode.apply_to_document(False, "dark")
  assert h.class_list_contains(element.class_list(html_el), "dark") == False

  h.restore_dom()
}

pub fn darkmode_toggle_and_missing_selector_test() {
  h.install_dom()
  let dm = darkmode.new()

  assert darkmode.toggle(dm, Some(True)) == Ok(True)
  assert darkmode.is_enabled(dm) == Ok(True)
  assert darkmode.toggle(dm, None) == Ok(False)
  assert darkmode.is_enabled(dm) == Ok(False)

  let missing = darkmode.selector(dm, "#does-not-exist")
  assert case darkmode.toggle(missing, Some(True)) {
    Error(msg) -> string.contains(msg, "#does-not-exist")
    Ok(_) -> False
  }
  assert case darkmode.from_media(missing) {
    Error(msg) -> string.contains(msg, "#does-not-exist")
    Ok(_) -> False
  }

  h.restore_dom()
}
