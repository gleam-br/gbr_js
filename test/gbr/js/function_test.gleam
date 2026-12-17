import gleam/javascript/array
import gleam/javascript/promise

import gbr/js/core
import gbr/js/function as js_fn
import gbr/js/test_harness as h

pub fn fn_pure_combinators_test() {
  assert js_fn.type_of("abc") == "string"
  assert js_fn.type_of(123) == "number"
  assert js_fn.is_type("boolean", True) == True
  assert js_fn.is_type("string", 123) == False
  assert js_fn.identity(42) == 42

  let arr = array.from_list([1, 2, 3])
  assert array.to_list(js_fn.reverse(arr)) == [3, 2, 1]
  assert array.to_list(arr) == [1, 2, 3]
  assert js_fn.contains(arr, 2) == True
  assert js_fn.contains(arr, 9) == False

  let obj =
    core.new_object()
    |> h.set_prop("a", 1)
    |> h.set_prop("b", 2)
  assert array.to_list(js_fn.properties(obj)) == ["a", "b"]

  let calls = h.make_counter()
  let double =
    js_fn.memoize(fn(x: Int) {
      let _ = h.counter_inc(calls)
      x * 2
    })
  assert double(5) == 10
  assert double(5) == 10
  assert double(6) == 12
  assert h.counter_get(calls) == 2
}

pub fn fn_delay_and_delayed_test() {
  let d_count = h.make_counter()
  let _ =
    js_fn.delay(
      fn() {
        let _ = h.counter_inc(d_count)
        Nil
      },
      5,
    )
  let _ =
    js_fn.delay_for(5, fn() {
      let _ = h.counter_inc(d_count)
      Nil
    })

  let delayed_fn =
    js_fn.delayed(
      fn(_: Int) {
        let _ = h.counter_inc(d_count)
        Nil
      },
      5,
    )
  let _ = delayed_fn(1)

  use _ <- promise.await(h.wait_ms(30))
  assert h.counter_get(d_count) == 3
  promise.resolve(Nil)
}

pub fn fn_throttle_and_debounce_test() {
  let th_count = h.make_counter()
  let throttled =
    js_fn.throttle(
      fn(_: Int) {
        let _ = h.counter_inc(th_count)
        Nil
      },
      15,
    )
  throttled(1)
  throttled(2)
  throttled(3)

  let db_count = h.make_counter()
  let debounced =
    js_fn.debounce(
      fn(_: Int) {
        let _ = h.counter_inc(db_count)
        Nil
      },
      15,
    )
  debounced(1)
  debounced(2)
  debounced(3)

  use _ <- promise.await(h.wait_ms(40))
  assert h.counter_get(th_count) == 1
  assert h.counter_get(db_count) == 1
  promise.resolve(Nil)
}
