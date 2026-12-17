////
//// Global window location javascript element
////

/// Navigates the current window to `href` by setting `location.href`.
@external(javascript, "./internal/location.ffi.mjs", "load")
pub fn load(href: String) -> Result(Nil, String)

/// Reloads the current page via `location.reload()`.
@external(javascript, "./internal/location.ffi.mjs", "reload")
pub fn reload() -> Result(Nil, String)

/// Returns `location.href` or an error if `location` is unavailable.
@external(javascript, "./internal/location.ffi.mjs", "href")
pub fn href() -> Result(String, String)

/// Returns `location.origin` or an error if `location` is unavailable.
@external(javascript, "./internal/location.ffi.mjs", "origin")
pub fn origin() -> Result(String, String)

/// Returns `location.hostname` or an error if `location` is unavailable.
@external(javascript, "./internal/location.ffi.mjs", "hostname")
pub fn hostname() -> Result(String, String)

/// Returns `location.pathname` or an error if `location` is unavailable.
@external(javascript, "./internal/location.ffi.mjs", "pathname")
pub fn pathname() -> Result(String, String)

/// Returns `location.search` or an error if `location` is unavailable.
@external(javascript, "./internal/location.ffi.mjs", "search")
pub fn search() -> Result(String, String)

/// Returns `location.hash` or an error if `location` is unavailable.
@external(javascript, "./internal/location.ffi.mjs", "hash")
pub fn hash() -> Result(String, String)
