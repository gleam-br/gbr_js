import gbr/js/date

pub fn date_new_and_getters_test() {
  let d = date.new("2025-06-15T12:30:45.000Z")

  assert date.to_iso_string(d) == "2025-06-15T12:30:45.000Z"
  assert date.get_time(d) == 1_749_990_645_000
  assert date.year(d) == 2025
  assert date.month(d) == 5
  assert date.date(d) >= 14 && date.date(d) <= 16
  assert date.day(d) >= 0 && date.day(d) <= 6
  assert date.hours(d) >= 0 && date.hours(d) <= 23
  assert date.minutes(d) == 30 || date.minutes(d) == 0
  assert date.seconds(d) == 45
}

pub fn date_now_test() {
  let current = date.now()
  assert date.get_time(current) > 1_700_000_000_000
  assert date.year(current) >= 2024
}
