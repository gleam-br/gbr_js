import gleam/string

import gbr/js/location
import gbr/js/test_harness as h

pub fn location_load_and_reload_test() {
  h.install_dom()

  assert location.load("https://gleam.run/") == Ok(Nil)
  assert h.get_location_href() == "https://gleam.run/"

  assert location.reload() == Ok(Nil)
  assert h.get_location_reloads() == 1

  h.remove_location()
  assert case location.load("https://fail.test/") {
    Error(msg) -> string.contains(msg, "Error set location href")
    Ok(_) -> False
  }
  assert case location.reload() {
    Error(msg) -> string.contains(msg, "Error reload location")
    Ok(_) -> False
  }

  h.restore_dom()
}
