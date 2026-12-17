pub type Date

/// Returns a `Date` representing the current system date and time.
@external(javascript, "./internal/date.ffi.mjs", "now")
pub fn now() -> Date

/// Formats a `Date` as an ISO 8601 UTC string (`YYYY-MM-DDTHH:mm:ss.sssZ`).
@external(javascript, "./internal/date.ffi.mjs", "toISOString")
pub fn to_iso_string(date: Date) -> String

/// Parses a date `string` into a JavaScript `Date` instance.
@external(javascript, "./internal/date.ffi.mjs", "new_")
pub fn new(string: String) -> Date

/// Returns the four-digit year of `date` in local time.
@external(javascript, "./internal/date.ffi.mjs", "year")
pub fn year(date: Date) -> Int

/// Returns the zero-based month (`0` = January to `11` = December) in local
/// time.
@external(javascript, "./internal/date.ffi.mjs", "month")
pub fn month(date: Date) -> Int

/// Returns the day of the month (`1`–`31`) of `date` in local time.
@external(javascript, "./internal/date.ffi.mjs", "date")
pub fn date(date: Date) -> Int

/// Returns the day of the week (`0` = Sunday to `6` = Saturday) in local time.
@external(javascript, "./internal/date.ffi.mjs", "day")
pub fn day(date: Date) -> Int

/// Returns the hour (`0`–`23`) of `date` in local time.
@external(javascript, "./internal/date.ffi.mjs", "hours")
pub fn hours(date: Date) -> Int

/// Returns the minutes (`0`–`59`) of `date` in local time.
@external(javascript, "./internal/date.ffi.mjs", "minutes")
pub fn minutes(date: Date) -> Int

/// Returns the seconds (`0`–`59`) of `date` in local time.
@external(javascript, "./internal/date.ffi.mjs", "seconds")
pub fn seconds(date: Date) -> Int

/// Returns the Unix timestamp in milliseconds since 1970-01-01T00:00:00Z.
@external(javascript, "./internal/date.ffi.mjs", "getTime")
pub fn get_time(date: Date) -> Int

/// Returns the numeric timestamp in milliseconds since Unix epoch (`Date.now`).
@external(javascript, "./internal/date.ffi.mjs", "nowMs")
pub fn now_ms() -> Int

/// Returns high-resolution monotonic milliseconds (`performance.now`),
/// falling back to `Date.now` when `performance` is unavailable.
@external(javascript, "./internal/date.ffi.mjs", "perfNowMs")
pub fn perf_now_ms() -> Float
