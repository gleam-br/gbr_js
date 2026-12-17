//// Typed environment variable reader (`import.meta.env` + `process.env`).

import gleam/list
import gleam/string

/// Reads an environment variable by `key`, preserving empty strings as
/// `Ok("")`.
@external(javascript, "./internal/env.ffi.mjs", "getEnv")
pub fn get(key: String) -> Result(String, Nil)

/// Reads `key` or returns `default` when absent.
pub fn get_or(key: String, default: String) -> String {
  case get(key) {
    Ok(val) -> val
    Error(Nil) -> default
  }
}

/// Reads a boolean environment flag (`"true"` / `"1"`, case-insensitive).
pub fn get_bool(key: String) -> Bool {
  case get(key) {
    Ok(val) ->
      case val |> string.trim |> string.lowercase {
        "true" | "1" -> True
        _ -> False
      }
    Error(Nil) -> False
  }
}

/// Splits a delimited environment variable into trimmed non-empty strings.
pub fn get_list(key: String, separator: String) -> List(String) {
  case get(key) {
    Error(Nil) -> []
    Ok(val) ->
      string.split(val, separator)
      |> list.map(string.trim)
      |> list.filter(fn(item) { item != "" })
  }
}
