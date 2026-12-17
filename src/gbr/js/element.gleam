////
//// Javascript element
////
//// - https://developer.mozilla.org/en-US/docs/Web/API/Element
////

import gleam/dynamic
import gleam/dynamic/decode.{type Dynamic, DecodeError}
import gleam/javascript/promise.{type Promise}

import gbr/js/event.{type JsEvent}
import gbr/js/token_list.{type DomTokenList}

pub type JsElement

@external(javascript, "./internal/element.ffi.mjs", "cast")
fn do_cast(raw: Dynamic) -> Result(JsElement, String)

/// Casts a `Dynamic` value into a `JsElement`, returning a `DecodeError` if it
/// is not a DOM `Element`.
pub fn cast(raw) {
  case do_cast(raw) {
    Ok(element) -> Ok(element)
    Error(_) -> Error(DecodeError("Element", dynamic.classify(raw), []))
  }
}

/// Attaches an event `listener` to `a` for events of type `b` and returns a
/// cleanup function that removes the listener.
@external(javascript, "./internal/element.ffi.mjs", "addEventListener")
pub fn add_event_listener(
  a: JsElement,
  b: String,
  c: fn(JsEvent(t)) -> Nil,
) -> fn() -> Nil

/// Reads the attribute `name` from `element`, returning an error if absent.
@external(javascript, "./internal/element.ffi.mjs", "getAttribute")
pub fn get_attribute(element: JsElement, name: String) -> Result(String, String)

/// Sets the attribute `name` on `element` to `value`.
@external(javascript, "./internal/element.ffi.mjs", "setAttribute")
pub fn set_attribute(element: JsElement, name: String, value: String) -> Nil

/// Replaces the HTML markup inside `element` with `value`.
@external(javascript, "./internal/element.ffi.mjs", "setInnerHTML")
pub fn set_inner_html(element: JsElement, value: String) -> Nil

/// Replaces the rendered text content (`innerText`) of `element`.
@external(javascript, "./internal/element.ffi.mjs", "setInnerText")
pub fn set_inner_text(element: JsElement, value: String) -> Nil

/// Returns the rendered text content (`innerText`) of `element`.
@external(javascript, "./internal/element.ffi.mjs", "innerText")
pub fn inner_text(element: JsElement) -> String

pub type Position {
  BeforeBegin
  AfterBegin
  BeforeEnd
  AfterEnd
}

fn position_to_string(position) {
  case position {
    BeforeBegin -> "beforebegin"
    AfterBegin -> "afterbegin"
    BeforeEnd -> "beforeend"
    AfterEnd -> "afterend"
  }
}

@external(javascript, "./internal/element.ffi.mjs", "insertAdjacentElement")
fn do_insert_adjacent_element(
  target: JsElement,
  position: String,
  element: JsElement,
) -> Result(JsElement, String)

/// Inserts `element` at `position` relative to `target`.
pub fn insert_adjacent_element(
  target: JsElement,
  position: Position,
  element: JsElement,
) -> Result(JsElement, String) {
  let position = position_to_string(position)
  do_insert_adjacent_element(target, position, element)
}

@external(javascript, "./internal/element.ffi.mjs", "insertAdjacentHTML")
fn do_insert_adjacent_html(
  target: JsElement,
  position: String,
  html: String,
) -> Result(Nil, String)

/// Parses `html` and inserts the resulting nodes at `position` relative to
/// `target`.
pub fn insert_adjacent_html(
  target: JsElement,
  position: Position,
  html: String,
) -> Result(Nil, String) {
  let position = position_to_string(position)
  do_insert_adjacent_html(target, position, html)
}

@external(javascript, "./internal/element.ffi.mjs", "insertAdjacentText")
fn do_insert_adjacent_text(
  target: JsElement,
  position: String,
  text: String,
) -> Result(Nil, String)

/// Inserts plain `text` as a text node at `position` relative to `target`.
pub fn insert_adjacent_text(
  target: JsElement,
  position: Position,
  text: String,
) -> Result(Nil, String) {
  let position = position_to_string(position)
  do_insert_adjacent_text(target, position, text)
}

/// Returns the immediately following sibling element, or an error if none.
@external(javascript, "./internal/element.ffi.mjs", "nextElementSibling")
pub fn next_element_sibling(element: JsElement) -> Result(JsElement, String)

/// Returns the closest ancestor (or `element` itself) matching `selector`.
@external(javascript, "./internal/element.ffi.mjs", "closest")
pub fn closest(
  element: JsElement,
  selector: String,
) -> Result(JsElement, String)

/// Requests that `element` be displayed in fullscreen mode.
@external(javascript, "./internal/element.ffi.mjs", "requestFullscreen")
pub fn request_fullscreen(element: JsElement) -> Promise(Result(Nil, String))

/// Smoothly scrolls `element` into the visible area of the viewport.
@external(javascript, "./internal/element.ffi.mjs", "scrollIntoView")
pub fn scroll_into_view(element: JsElement) -> Nil

/// Returns the total scrollable height of `element` in pixels.
@external(javascript, "./internal/element.ffi.mjs", "scrollHeight")
pub fn scroll_height(element: JsElement) -> Float

/// Returns the horizontal scroll offset of `element` in pixels.
@external(javascript, "./internal/element.ffi.mjs", "scrollLeft")
pub fn scroll_left(element: JsElement) -> Float

/// Returns the vertical scroll offset of `element` in pixels.
@external(javascript, "./internal/element.ffi.mjs", "scrollTop")
pub fn scroll_top(element: JsElement) -> Float

/// Returns the total scrollable width of `element` in pixels.
@external(javascript, "./internal/element.ffi.mjs", "scrollWidth")
pub fn scroll_width(element: JsElement) -> Float

/// Sets the horizontal scroll offset of `element` in pixels.
@external(javascript, "./internal/element.ffi.mjs", "setScrollLeft")
pub fn set_scroll_left(element: JsElement, value: Float) -> Nil

/// Sets the vertical scroll offset of `element` in pixels.
@external(javascript, "./internal/element.ffi.mjs", "setScrollTop")
pub fn set_scroll_top(element: JsElement, value: Float) -> Nil

/// Appends `child` as the last child node of `parent`.
@external(javascript, "./internal/element.ffi.mjs", "appendChild")
pub fn append_child(parent: JsElement, child: JsElement) -> Nil

/// Removes element `a` from its parent in the DOM tree.
@external(javascript, "./internal/element.ffi.mjs", "remove")
pub fn remove(a: JsElement) -> Nil

/// Reads a `data-*` attribute value by camelCase `key` from `element.dataset`.
@external(javascript, "./internal/element.ffi.mjs", "datasetGet")
pub fn dataset_get(element: JsElement, key: String) -> Result(String, String)

/// Returns the `value` property of a form control element, or an error if null.
@external(javascript, "./internal/element.ffi.mjs", "value")
pub fn value(element: JsElement) -> Result(String, String)

/// Sets the `value` property of a form control element.
@external(javascript, "./internal/element.ffi.mjs", "setValue")
pub fn set_value(element: JsElement, value: String) -> Nil

/// Moves keyboard focus to `element`.
@external(javascript, "./internal/element.ffi.mjs", "focus")
pub fn focus(element: JsElement) -> Nil

/// Removes keyboard focus from `element`.
@external(javascript, "./internal/element.ffi.mjs", "blur")
pub fn blur(element: JsElement) -> Nil

/// Returns the start index of the selected text in an input or textarea.
@external(javascript, "./internal/element.ffi.mjs", "selectionStart")
pub fn selection_start(element: JsElement) -> Result(Int, String)

/// Sets the text selection range from `start` to `end` on an input element.
@external(javascript, "./internal/element.ffi.mjs", "setSelectionRange")
pub fn set_selection_range(element: JsElement, start: Int, end: Int) -> Nil

/// Sets the plain `textContent` of `element`.
@external(javascript, "./internal/element.ffi.mjs", "setTextContent")
pub fn set_text_content(element: JsElement, text: String) -> Nil

/// Returns the boolean `checked` state of a checkbox or radio input.
@external(javascript, "./internal/element.ffi.mjs", "getChecked")
pub fn get_checked(element: JsElement) -> Bool

/// Returns `True` if `other` is `element` itself or a descendant of `element`.
@external(javascript, "./internal/element.ffi.mjs", "contains")
pub fn contains(element: JsElement, other: JsElement) -> Bool

/// Returns the live `DomTokenList` (`classList`) of CSS classes on `element`.
@external(javascript, "./internal/element.ffi.mjs", "classList")
pub fn class_list(element: JsElement) -> DomTokenList
