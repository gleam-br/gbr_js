//// Immutable functional wrapper for the standard `URLSearchParams` API.

/// Opaque handle to a `URLSearchParams` instance.
pub type UrlSearchParams

/// Creates a `UrlSearchParams` from a query string (with or without `?`).
@external(javascript, "./internal/url_search_params.ffi.mjs", "newParams")
pub fn new(query: String) -> UrlSearchParams

/// Creates a `UrlSearchParams` from a list of `#(key, value)` pairs.
@external(javascript, "./internal/url_search_params.ffi.mjs", "fromList")
pub fn from_list(entries: List(#(String, String))) -> UrlSearchParams

/// Returns the first value for `key`, or `Error(Nil)` if absent.
@external(javascript, "./internal/url_search_params.ffi.mjs", "getParam")
pub fn get(params: UrlSearchParams, key: String) -> Result(String, Nil)

/// Returns all values associated with `key`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "getAll")
pub fn get_all(params: UrlSearchParams, key: String) -> List(String)

/// Returns `True` if `key` exists in `params`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "hasParam")
pub fn has(params: UrlSearchParams, key: String) -> Bool

/// Returns a new `UrlSearchParams` setting `key` to `value`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "setParam")
pub fn set(
  params: UrlSearchParams,
  key: String,
  value: String,
) -> UrlSearchParams

/// Returns a new `UrlSearchParams` removing all entries for `key`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "deleteParam")
pub fn delete(params: UrlSearchParams, key: String) -> UrlSearchParams

/// Returns all `#(key, value)` pairs in insertion order.
@external(javascript, "./internal/url_search_params.ffi.mjs", "entries")
pub fn to_list(params: UrlSearchParams) -> List(#(String, String))

/// Serializes `params` to a query string without a leading `?`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "toString")
pub fn to_string(params: UrlSearchParams) -> String

/// Returns the total number of search parameter entries.
@external(javascript, "./internal/url_search_params.ffi.mjs", "size")
pub fn size(params: UrlSearchParams) -> Int

/// Returns `True` if `(key, value)` exists in `params`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "hasValue")
pub fn has_value(params: UrlSearchParams, key: String, value: String) -> Bool

/// Returns a new `UrlSearchParams` appending `(key, value)`.
@external(javascript, "./internal/url_search_params.ffi.mjs", "appendParam")
pub fn append(
  params: UrlSearchParams,
  key: String,
  value: String,
) -> UrlSearchParams

/// Returns a new `UrlSearchParams` removing only `(key, value)` entries.
@external(javascript, "./internal/url_search_params.ffi.mjs", "deleteValue")
pub fn delete_value(
  params: UrlSearchParams,
  key: String,
  value: String,
) -> UrlSearchParams

/// Returns a new `UrlSearchParams` sorted by parameter key name.
@external(javascript, "./internal/url_search_params.ffi.mjs", "sortParams")
pub fn sort(params: UrlSearchParams) -> UrlSearchParams

/// Returns all parameter key names in insertion order.
@external(javascript, "./internal/url_search_params.ffi.mjs", "keys")
pub fn keys(params: UrlSearchParams) -> List(String)

/// Returns all parameter values in insertion order.
@external(javascript, "./internal/url_search_params.ffi.mjs", "values")
pub fn values(params: UrlSearchParams) -> List(String)

/// Runs `callback(key, value)` for each entry in insertion order.
@external(javascript, "./internal/url_search_params.ffi.mjs", "forEachParam")
pub fn for_each(
  params: UrlSearchParams,
  callback: fn(String, String) -> Nil,
) -> Nil
