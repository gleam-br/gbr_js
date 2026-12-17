////
//// Global window location javascript element
////

/// Navigates the current window to `href` by setting `location.href`.
@external(javascript, "./internal/location.ffi.mjs", "load")
pub fn load(href: String) -> Result(Nil, String)

/// Reloads the current page via `location.reload()`.
@external(javascript, "./internal/location.ffi.mjs", "reload")
pub fn reload() -> Result(Nil, String)
