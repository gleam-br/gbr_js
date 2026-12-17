////
//// Javascript document
////
//// - https://developer.mozilla.org/en-US/docs/Web/API/Document
////

import gleam/javascript/array.{type Array}
import gleam/javascript/promise.{type Promise}

import gbr/js/element.{type JsElement}
import gbr/js/event.{type JsEvent}

pub type JsDocument

/// Returns the first element matching the CSS `selector`, or an error if none
/// is found.
@external(javascript, "./internal/document.ffi.mjs", "querySelector")
pub fn query_selector(selector: String) -> Result(JsElement, String)

/// Returns an `Array` of all elements matching the CSS `selector`.
@external(javascript, "./internal/document.ffi.mjs", "querySelectorAll")
pub fn query_selector_all(selector: String) -> Array(JsElement)

/// Registers an event `listener` on `document` for events of `type_`.
@external(javascript, "./internal/document.ffi.mjs", "addEventListener")
pub fn add_event_listener(type_: String, listener: fn(JsEvent(t)) -> Nil) -> Nil

/// Creates a new DOM element with the specified HTML `tag_name`.
@external(javascript, "./internal/document.ffi.mjs", "createElement")
pub fn create_element(tag_name: String) -> JsElement

/// Creates a new DOM text node containing `content`.
@external(javascript, "./internal/document.ffi.mjs", "createTextNode")
pub fn create_text_node(content: String) -> JsElement

/// Returns the `<body>` element of the current document.
@external(javascript, "./internal/document.ffi.mjs", "body")
pub fn body() -> JsElement

/// Finds an element by its `id` attribute, returning an error if not found.
@external(javascript, "./internal/document.ffi.mjs", "getElementById")
pub fn get_element_by_id(id: String) -> Result(JsElement, String)

/// Returns an `Array` of all elements in the document with the given
/// `tag_name`.
@external(javascript, "./internal/document.ffi.mjs", "getElementsByTagName")
pub fn get_elements_by_tag_name(tag_name: String) -> Array(JsElement)

/// Returns the loading state of the document (`"loading"`, `"interactive"`,
/// or `"complete"`).
@external(javascript, "./internal/document.ffi.mjs", "readyState")
pub fn ready_state() -> String

/// Get the `hidden` attribute value of the current document.
/// See https://developer.mozilla.org/en-US/docs/Web/API/Document/hidden
@external(javascript, "./internal/document.ffi.mjs", "hidden")
pub fn hidden() -> Bool

/// Get the `visibilityState` attribute value of the current document
/// (`"visible"` or `"hidden"`).
/// See
/// https://developer.mozilla.org/en-US/docs/Web/API/Document/visibilityState
@external(javascript, "./internal/document.ffi.mjs", "visibilityState")
pub fn visibility_state() -> String

/// Get the `title` attribute value of the current document.
/// See https://developer.mozilla.org/en-US/docs/Web/API/Document/title
@external(javascript, "./internal/document.ffi.mjs", "title")
pub fn title() -> String

/// Set the `title` attribute value of the current document.
/// See https://developer.mozilla.org/en-US/docs/Web/API/Document/title
@external(javascript, "./internal/document.ffi.mjs", "setTitle")
pub fn set_title(title: String) -> Nil

/// Returns the Element currently being presented in fullscreen mode in this
/// document.
@external(javascript, "./internal/document.ffi.mjs", "fullscreenElement")
pub fn fullscreen_element(document: JsDocument) -> Result(JsElement, String)

/// Requests that the element currently in fullscreen mode on this document be
/// taken out of fullscreen mode, restoring the previous state of the screen.
@external(javascript, "./internal/document.ffi.mjs", "exitFullscreen")
pub fn exit_fullscreen(document: JsDocument) -> Promise(Result(Nil, String))
