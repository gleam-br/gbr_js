//// Functional JavaScript combinators and timer helpers.

import gleam/javascript/array.{type Array}

import gbr/js/core.{type TimerID}

/// Returns the lowercase JavaScript runtime type name of `value` (e.g.,
/// `"string"`, `"number"`, `"array"`, `"null"`).
@external(javascript, "./internal/fn.ffi.mjs", "type")
pub fn type_of(value: a) -> String

/// Returns `True` when `type_of(value)` equals `expected`.
@external(javascript, "./internal/fn.ffi.mjs", "is")
pub fn is_type(expected: String, value: a) -> Bool

/// Returns `arg` unchanged.
@external(javascript, "./internal/fn.ffi.mjs", "identity")
pub fn identity(arg: a) -> a

/// Returns a reversed shallow copy of `collection` without mutating it.
@external(javascript, "./internal/fn.ffi.mjs", "reverse")
pub fn reverse(collection: Array(a)) -> Array(a)

/// Returns an `Array` of the own enumerable property names of `object`.
@external(javascript, "./internal/fn.ffi.mjs", "properties")
pub fn properties(object: a) -> Array(String)

/// Returns `True` if `haystack` contains `needle`.
@external(javascript, "./internal/fn.ffi.mjs", "contains")
pub fn contains(haystack: Array(a), needle: a) -> Bool

/// Wraps `handler` so repeated calls with the same argument return a cached
/// result.
@external(javascript, "./internal/fn.ffi.mjs", "memoize")
pub fn memoize(handler: fn(a) -> b) -> fn(a) -> b

/// Schedules `handler` to run once after `ms` milliseconds.
@external(javascript, "./internal/fn.ffi.mjs", "delay")
pub fn delay(handler: fn() -> anything, ms: Int) -> TimerID

/// Flipped version of `delay` accepting `ms` before `handler`.
@external(javascript, "./internal/fn.ffi.mjs", "delayFor")
pub fn delay_for(ms: Int, handler: fn() -> anything) -> TimerID

/// Returns a new function that invokes `handler` after `ms` milliseconds.
@external(javascript, "./internal/fn.ffi.mjs", "delayed")
pub fn delayed(handler: fn(a) -> anything, ms: Int) -> fn(a) -> TimerID

/// Flipped version of `delayed` accepting `ms` before `handler`.
@external(javascript, "./internal/fn.ffi.mjs", "delayedFor")
pub fn delayed_for(ms: Int, handler: fn(a) -> anything) -> fn(a) -> TimerID

/// Returns a throttled wrapper that runs `handler` at most once per `ms`
/// window.
@external(javascript, "./internal/fn.ffi.mjs", "throttle")
pub fn throttle(handler: fn(a) -> anything, ms: Int) -> fn(a) -> Nil

/// Returns a debounced wrapper that runs `handler` only after `ms`
/// milliseconds of inactivity.
@external(javascript, "./internal/fn.ffi.mjs", "debounce")
pub fn debounce(handler: fn(a) -> anything, ms: Int) -> fn(a) -> Nil
