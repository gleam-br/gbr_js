import gbr/js/timer

const default_max_items = 5

pub fn timer_evicts_oldest_when_exceeding_max_test() {
  let q0 = timer.new("test-prefix", default_max_items)
  let tid1 = timer.timer_id_for(q0, 1)
  let #(q1, _) = timer.push(q0, "a")
  timer.set_timeout(tid1, 5000, fn() { Nil })
  assert timer.has_timer(tid1) == True

  let #(q2, _) = timer.push(q1, "b")
  let #(q3, _) = timer.push(q2, "c")
  let #(q4, _) = timer.push(q3, "d")
  let #(q5, _) = timer.push(q4, "e")
  let #(q6, _) = timer.push(q5, "f")

  assert timer.length(q6) == default_max_items
  assert timer.has_timer(tid1) == False
  let _ = timer.clear_all(q6)
  Nil
}
