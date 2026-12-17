import gleam/javascript/promise
import gleam/string

import gbr/js/global
import gbr/js/test_harness as h

pub fn global_uri_and_window_metrics_test() {
  h.install_dom()
  let win = global.self()

  assert global.encode_uri("https://a.com/a b") == "https://a.com/a%20b"
  assert global.decode_uri("https://a.com/a%20b") == "https://a.com/a b"
  assert global.decode_uri_component("a%2Fb") == "a/b"

  assert global.inner_height(win) == 768
  assert global.inner_width(win) == 1024
  assert global.outer_height(win) == 800
  assert global.outer_width(win) == 1280
  assert global.screen_x(win) == 10
  assert global.screen_y(win) == 20
  assert global.screen_top(win) == 25
  assert global.screen_left(win) == 15
  assert global.scroll_x(win) == 30
  assert global.scroll_y(win) == 40

  global.scroll_to(100, 200)
  assert h.get_last_scroll() == #(100, 200)

  global.focus(win)
  assert h.is_window_focused() == True
  assert global.closed(win) == False
  global.close(win)
  assert h.is_window_closed() == True

  h.restore_dom()
}

pub fn global_dialogs_open_events_and_raf_test() {
  h.install_dom()

  global.alert("hello")
  assert h.get_last_alert() == "hello"

  h.set_prompt_value("yes")
  assert global.prompt("confirm?") == Ok("yes")
  h.set_prompt_null()
  assert global.prompt("confirm?") == Error(Nil)

  assert case global.open("https://gleam.run", "_blank", "") {
    Ok(_) -> True
    Error(_) -> False
  }
  h.set_popup_blocked(True)
  assert case global.open("https://gleam.run", "_blank", "") {
    Error(msg) -> string.contains(msg, "Value is null")
    Ok(_) -> False
  }

  let counter = h.make_counter()
  global.dom_content_loaded(fn(_) {
    let _ = h.counter_inc(counter)
    Nil
  })
  h.trigger_window_event("DOMContentLoaded")
  assert h.counter_get(counter) == 1

  let raf_counter = h.make_counter()
  let id =
    global.request_animation_frame(fn(_) {
      let _ = h.counter_inc(raf_counter)
      Nil
    })
  h.trigger_raf(id, 16.0)
  assert h.counter_get(raf_counter) == 1
  global.cancel_animation_frame(id)
  assert h.has_raf(id) == False

  h.set_match_media(True)
  assert global.match_media("(prefers-color-scheme: dark)") == True

  h.restore_dom()
}

pub fn global_timers_and_microtask_test() {
  h.install_dom()

  let micro = h.make_counter()
  global.queue_microtask(fn() {
    let _ = h.counter_inc(micro)
    Nil
  })

  let timeout_c = h.make_counter()
  let t1 =
    global.set_timeout(10, fn() {
      let _ = h.counter_inc(timeout_c)
      Nil
    })
  let t2 =
    global.set_timeout(10, fn() {
      let _ = h.counter_inc(timeout_c)
      Nil
    })
  global.clear_timeout(t2)

  let interval_c = h.make_counter()
  let iv =
    global.set_interval(5, fn() {
      let _ = h.counter_inc(interval_c)
      Nil
    })

  use _ <- promise.await(h.wait_ms(30))
  global.clear_interval(iv)
  let _ = t1
  assert h.counter_get(micro) == 1
  assert h.counter_get(timeout_c) == 1
  assert h.counter_get(interval_c) >= 1

  h.restore_dom()
  promise.resolve(Nil)
}

pub fn global_wakelock_test() {
  h.install_dom()

  use wl_ok <- promise.await(global.request_wake_lock())
  assert case wl_ok {
    Ok(_) -> True
    Error(_) -> False
  }

  h.set_wake_lock_fails(True)
  use wl_err <- promise.await(global.request_wake_lock())
  assert case wl_err {
    Error(msg) -> string.contains(msg, "WakeLock denied")
    Ok(_) -> False
  }

  h.restore_dom()
  promise.resolve(Nil)
}
