////
//// 🌒 Browser dark mode module
////
//// The easy way to manage your dark mode web app.
////

import gleam/bool
import gleam/option.{type Option, None, Some}
import gleam/result

import gbr/js/document
import gbr/js/element
import gbr/js/global
import gbr/js/storage
import gbr/js/token_list

// Alias
//

type DarkMode =
  BrowserDarkMode

/// Browser dark mode type
///
/// - name: Name of key storage in local storage
/// - selector: Where is the class setting dark mode
/// - class: Class style setting dark mode
///
pub opaque type BrowserDarkMode {
  BrowserDarkMode(name: String, selector: String, class: String)
}

/// New default browser dark mode type
///
pub fn new() {
  let name = const_key_storage
  let selector = const_element_selector
  let class = const_class_darkmode

  BrowserDarkMode(name:, selector:, class:)
}

/// Set name to storage state to toggle dark mode in your app
///
/// - in: Dark mode info
/// - name: Local storage key name to manage dark mode state,
///   e.g. name="browser/darkmode"
///
pub fn name(in: DarkMode, name: String) -> DarkMode {
  BrowserDarkMode(..in, name:)
}

/// Set selector that set class to toggle dark mode in your app
///
/// - in: Dark mode info
/// - selector: Selector element to set dark mode, e.g. selector="body"
///
pub fn selector(in: DarkMode, selector: String) -> DarkMode {
  BrowserDarkMode(..in, selector:)
}

/// Set class that set dark mode in your app
///
/// - in: Dark mode info
/// - class: Class style to set dark mode, e.g. class="dark"
///
pub fn class(in: DarkMode, class: String) -> DarkMode {
  BrowserDarkMode(..in, class:)
}

/// Is enabled dark mode from match media class
///
/// - in: Dark mode info
///
pub fn is_enabled(in: DarkMode) -> Result(Bool, String) {
  let BrowserDarkMode(name:, class:, ..) = in

  use db <- result.map(storage.local())

  let get_item = storage.get_item(db, name)

  case get_item {
    Ok(item) -> item == bool.to_string(True)
    Error(_) -> global.match_media("(prefers-color-scheme: " <> class <> ")")
  }
}

/// Set dark mode from user media class
///
pub fn from_media(in: DarkMode) -> Result(Bool, String) {
  let BrowserDarkMode(selector:, class:, ..) = in

  use enabled <- result.try(is_enabled(in))
  use el <- result.map(document.query_selector(selector))

  case enabled {
    True -> {
      el
      |> element.class_list()
      |> token_list.add_one(class)
      True
    }
    False -> {
      el
      |> element.class_list()
      |> token_list.remove_one(class)
      False
    }
  }
}

/// Toggle dark mode
///
/// - force: If included, turns the toggle into a one way-only operation.
///
pub fn toggle(in: DarkMode, force: Option(Bool)) -> Result(Bool, String) {
  let BrowserDarkMode(name:, selector:, class:) = in
  use el <- result.try(document.query_selector(selector))
  let enabled =
    el
    |> element.class_list()
    |> token_list.toggle(class, force)

  use db <- result.try(storage.local())
  use _ <- result.map(storage.set_item(db, name, bool.to_string(enabled)))

  enabled
}

/// Adds `class_name` to the first element matching `selector`.
pub fn add_class(selector: String, class_name: String) -> Nil {
  case document.query_selector(selector) {
    Ok(el) -> el |> element.class_list() |> token_list.add_one(class_name)
    Error(_) -> Nil
  }
}

/// Removes `class_name` from the first element matching `selector`.
pub fn remove_class(selector: String, class_name: String) -> Nil {
  case document.query_selector(selector) {
    Ok(el) -> el |> element.class_list() |> token_list.remove_one(class_name)
    Error(_) -> Nil
  }
}

/// Toggles `class_name` on the first element matching `selector`.
pub fn toggle_class(
  selector: String,
  class_name: String,
  force: Option(Bool),
) -> Bool {
  case document.query_selector(selector) {
    Ok(el) -> el |> element.class_list() |> token_list.toggle(class_name, force)
    Error(_) ->
      case force {
        Some(value) -> value
        None -> True
      }
  }
}

/// Subscribes to system dark-mode preference changes and returns a disposer.
pub fn on_prefers_dark(callback: fn(Bool) -> Nil) -> fn() -> Nil {
  global.on_media_query_change("(prefers-color-scheme: dark)", callback)
}

// --- Interno

const const_key_storage = "browser/darkmode"

const const_element_selector = "body"

const const_class_darkmode = "dark"
