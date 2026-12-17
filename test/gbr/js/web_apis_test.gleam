import gleam/javascript/promise
import gleam/option
import gleam/string

import gbr/js/broadcast_channel
import gbr/js/clipboard
import gbr/js/darkmode
import gbr/js/date
import gbr/js/env
import gbr/js/file
import gbr/js/global
import gbr/js/location
import gbr/js/navigator.{ShareUnavailable}
import gbr/js/storage
import gbr/js/test_harness as h
import gbr/js/url_search_params
import gbr/js/web_locks

pub fn date_now_ms_and_perf_now_ms_test() {
  assert date.now_ms() > 0
  assert date.perf_now_ms() >=. 0.0
}

pub fn url_search_params_immutable_crud_test() {
  let p0 = url_search_params.new("?tenant=guaru&activate=tok1")
  assert url_search_params.get(p0, "tenant") == Ok("guaru")
  assert url_search_params.has(p0, "activate") == True
  assert url_search_params.get(p0, "missing") == Error(Nil)

  let p1 = url_search_params.delete(p0, "activate")
  assert url_search_params.has(p0, "activate") == True
  assert url_search_params.has(p1, "activate") == False
  assert url_search_params.to_string(p1) == "tenant=guaru"
  assert url_search_params.to_list(p1) == [#("tenant", "guaru")]

  let p2 = url_search_params.set(p1, "mode", "lab")
  assert url_search_params.get(p2, "mode") == Ok("lab")

  let p3 = url_search_params.append(p2, "mode", "dev")
  assert url_search_params.size(p3) == 3
  assert url_search_params.has_value(p3, "mode", "dev") == True
  assert url_search_params.keys(p3) == ["tenant", "mode", "mode"]
  assert url_search_params.values(p3) == ["guaru", "lab", "dev"]

  let p4 = url_search_params.delete_value(p3, "mode", "lab")
  assert url_search_params.get_all(p4, "mode") == ["dev"]

  let p5 = url_search_params.sort(url_search_params.new("z=1&a=2"))
  assert url_search_params.to_string(p5) == "a=2&z=1"

  let dispose = darkmode.on_prefers_dark(fn(_) { Nil })
  dispose()
  darkmode.add_class("#missing", "dark")
  darkmode.remove_class("#missing", "dark")
  assert darkmode.toggle_class("#missing", "dark", option.None) == True
}

pub fn env_defaults_when_missing_test() {
  assert env.get("GBR_JS_NON_EXISTENT_VAR_999") == Error(Nil)
  assert env.get_or("GBR_JS_NON_EXISTENT_VAR_999", "fallback") == "fallback"
  assert env.get_bool("GBR_JS_NON_EXISTENT_VAR_999") == False
  assert env.get_list("GBR_JS_NON_EXISTENT_VAR_999", ",") == []
}

pub fn location_missing_and_global_print_fail_cleanly_test() {
  h.install_dom()
  h.remove_location()
  assert case location.hostname() {
    Error(msg) -> string.contains(msg, "Error get location hostname")
    Ok(_) -> False
  }
  assert case global.print() {
    Error(msg) -> string.contains(msg, "Error window print")
    Ok(_) -> False
  }
  assert case file.download_bytes("x.bin", "application/octet-stream", <<1>>) {
    Error(msg) -> string.contains(msg, "Error download x.bin")
    Ok(_) -> False
  }
  h.restore_dom()
}

pub fn navigator_clipboard_storage_and_locks_fallbacks_test() {
  h.install_dom()
  assert storage.has_opfs() == False
  assert web_locks.is_supported() == False
  assert navigator.can_share("t", "m") == False

  use share_res <- promise.await(navigator.share("t", "m"))
  assert case share_res {
    Error(ShareUnavailable(_)) -> True
    _ -> False
  }

  use clip_res <- promise.await(clipboard.write_text("pix"))
  assert case clip_res {
    Error(msg) -> string.contains(msg, "Error clipboard writeText")
    Ok(_) -> False
  }

  use lock_res <- promise.await(
    web_locks.request("l", False, fn(_) { promise.resolve(1) }),
  )
  assert case lock_res {
    Error(msg) -> string.contains(msg, "navigator.locks")
    Ok(_) -> False
  }

  assert case broadcast_channel.open("ch", fn(_) { Nil }) {
    Ok(bc) -> broadcast_channel.close(bc) == Ok(Nil)
    Error(_) -> True
  }

  h.restore_dom()
  promise.resolve(Nil)
}
