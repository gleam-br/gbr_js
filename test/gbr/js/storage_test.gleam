import gleam/string

import gbr/js/storage
import gbr/js/test_harness as h

pub fn storage_local_and_session_crud_test() {
  h.install_dom()

  let assert Ok(local) = storage.local()
  let assert Ok(session) = storage.session()

  assert storage.length(local) == 0
  assert storage.set_item(local, "theme", "dark") == Ok(Nil)
  assert storage.length(local) == 1
  assert storage.key(local, 0) == Ok("theme")
  assert case storage.key(local, 5) {
    Error(msg) -> string.contains(msg, "Value is null")
    Ok(_) -> False
  }
  assert storage.get_item(local, "theme") == Ok("dark")
  assert case storage.get_item(local, "missing") {
    Error(msg) -> string.contains(msg, "Value is null")
    Ok(_) -> False
  }
  assert storage.remove_item(local, "theme") == Ok(Nil)
  assert storage.length(local) == 0

  assert storage.set_item(session, "token", "abc") == Ok(Nil)
  assert storage.clear(session) == Ok(Nil)
  assert storage.length(session) == 0

  h.restore_dom()
}

pub fn storage_errors_test() {
  h.install_dom()

  let assert Ok(local) = storage.local()
  h.set_storage_throws("local", True)
  assert case storage.set_item(local, "k", "v") {
    Error(msg) ->
      string.contains(msg, "key=k")
      && string.contains(msg, "QuotaExceededError")
    Ok(_) -> False
  }

  h.remove_storage("local")
  h.remove_storage("session")
  assert case storage.local() {
    Error(msg) -> string.contains(msg, "localStorage")
    Ok(_) -> False
  }
  assert case storage.session() {
    Error(msg) -> string.contains(msg, "sessionStorage")
    Ok(_) -> False
  }

  h.restore_dom()
}
