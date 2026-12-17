////
//// Global window history javascript element
////

/// Pushes a new entry with `url` onto the browser session history stack.
@external(javascript, "./internal/history.ffi.mjs", "pushState")
pub fn push(url: String) -> Result(Nil, String)

/// Replaces the current browser session history entry with `url`.
@external(javascript, "./internal/history.ffi.mjs", "replaceState")
pub fn replace(url: String) -> Result(Nil, String)
