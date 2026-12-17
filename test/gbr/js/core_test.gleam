import gleam/javascript/promise
import gleam/option.{None, Some}
import gleam/string

import gbr/js/core
import gbr/js/test_harness as h

pub fn browser_detection_test() {
  h.install_dom()
  assert core.is_browser() == True
  assert core.is_firefox() == True
  assert core.is_ie() == False
  assert core.is_edge() == False

  h.set_user_agent("Mozilla/5.0 (Windows NT 10.0) Edg/120.0")
  assert core.is_edge() == True
  assert core.is_firefox() == False

  h.set_user_agent("Mozilla/5.0 (compatible; MSIE 10.0; Trident/6.0)")
  assert core.is_ie() == True

  h.set_window_missing()
  assert core.is_browser() == False
  assert core.is_firefox() == False
  h.restore_dom()
}

pub fn object_key_and_inner_key_test() {
  let inner =
    core.new_object()
    |> h.set_prop("count", 0)
    |> h.set_prop("flag", False)
    |> h.set_prop("empty", "")

  let root =
    core.new_object()
    |> h.set_prop("nested", inner)

  assert core.get_object_key(root, "missing") == None
  assert core.get_object_key(root, "nested") == Some(inner)
  assert core.get_object_inner_key(root, "nested", "count") == Some(0)
  assert core.get_object_inner_key(root, "nested", "flag") == Some(False)
  assert core.get_object_inner_key(root, "nested", "empty") == Some("")
  assert core.get_object_inner_key(root, "nested", "absent") == None
  assert core.get_object_inner_key(root, "absent", "count") == None
}

pub fn try_sync_test() {
  assert core.try(fn() { 42 }, "ok") == Ok(Some(42))
  assert core.try(fn() { 0 }, "zero") == Ok(Some(0))
  assert core.try(fn() { h.js_null() }, "null") == Ok(None)

  let err = core.try(fn() { h.throw_sync("kaboom") }, "prefix")
  assert case err {
    Error(msg) ->
      string.contains(msg, "prefix") && string.contains(msg, "kaboom")
    Ok(_) -> False
  }
}

pub fn try_async_test() {
  use res_ok <- promise.await(core.try_async(
    fn() { promise.resolve(99) },
    "async-ok",
  ))
  assert res_ok == Ok(Some(99))

  use res_null <- promise.await(core.try_async(
    fn() { promise.resolve(h.js_null()) },
    "async-null",
  ))
  assert res_null == Ok(None)

  use res_err <- promise.await(core.try_async(
    fn() { h.reject_async("rejected") },
    "async-err",
  ))
  assert case res_err {
    Error(msg) ->
      string.contains(msg, "async-err") && string.contains(msg, "rejected")
    Ok(_) -> False
  }
  promise.resolve(Nil)
}

pub fn try_execute_sync_and_async_test() {
  let app = h.make_core_app()
  let req = h.make_name_req("Gleam")
  let empty = core.new_object()

  assert core.try_execute(app, "greet", req) == Ok(Some("hello Gleam"))
  assert core.try_execute(app, "ping", empty) == Ok(Some("pong"))
  assert core.try_execute(app, "zero", empty) == Ok(Some(0))
  assert core.try_execute(app, "empty", empty) == Ok(None)
  assert case core.try_execute(app, "fail", empty) {
    Error(msg) -> string.contains(msg, "sync boom")
    Ok(_) -> False
  }
  assert case core.try_execute(h.js_null(), "ping", empty) {
    Error(msg) -> string.contains(msg, "not a object")
    Ok(_) -> False
  }

  use async_ok <- promise.await(core.try_execute_async(app, "asyncGreet", req))
  assert async_ok == Ok(Some("async Gleam"))

  let fail_call = core.try_execute_async(app, "asyncFail", empty)
  use async_err <- promise.await(fail_call)
  assert case async_err {
    Error(msg) -> string.contains(msg, "async boom")
    Ok(_) -> False
  }

  use invalid_app <- promise.await(core.try_execute_async(
    h.js_null(),
    "ping",
    empty,
  ))
  assert case invalid_app {
    Error(msg) -> string.contains(msg, "not a object")
    Ok(_) -> False
  }
  promise.resolve(Nil)
}
