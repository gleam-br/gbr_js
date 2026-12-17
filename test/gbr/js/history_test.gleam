import gleam/string

import gbr/js/history
import gbr/js/test_harness as h

pub fn history_push_and_replace_test() {
  h.install_dom()

  assert history.push("/dashboard") == Ok(Nil)
  assert h.get_history_count() == 1
  assert h.get_last_history_url() == "/dashboard"

  assert history.replace("/settings") == Ok(Nil)
  assert h.get_history_count() == 2
  assert h.get_last_history_url() == "/settings"

  h.remove_history()
  assert case history.push("/fail") {
    Error(msg) -> string.contains(msg, "Error push history")
    Ok(_) -> False
  }
  assert case history.replace("/fail") {
    Error(msg) -> string.contains(msg, "Error replace history")
    Ok(_) -> False
  }

  h.restore_dom()
}
