//// Test harness bindings for isolated DOM/Browser mocking in Node.js.

import gleam/dynamic.{type Dynamic}
import gleam/javascript/promise.{type Promise}

import gbr/js/core.{type Object, type RequestID}
import gbr/js/element.{type JsElement}
import gbr/js/event.{type JsEvent}
import gbr/js/token_list.{type DomTokenList}

pub type Counter

@external(javascript, "./test_dom_ffi.mjs", "installDom")
pub fn install_dom() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "restoreDom")
pub fn restore_dom() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setUserAgent")
pub fn set_user_agent(ua: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setWindowMissing")
pub fn set_window_missing() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setMatchMedia")
pub fn set_match_media(matches: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setPromptValue")
pub fn set_prompt_value(value: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setPromptNull")
pub fn set_prompt_null() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setPopupBlocked")
pub fn set_popup_blocked(blocked: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setWakeLockFails")
pub fn set_wake_lock_fails(fails: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setStorageThrows")
pub fn set_storage_throws(which: String, should_throw: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "removeStorage")
pub fn remove_storage(which: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "removeHistory")
pub fn remove_history() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "removeLocation")
pub fn remove_location() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "getHistoryCount")
pub fn get_history_count() -> Int

@external(javascript, "./test_dom_ffi.mjs", "getLastHistoryUrl")
pub fn get_last_history_url() -> String

@external(javascript, "./test_dom_ffi.mjs", "getLocationHref")
pub fn get_location_href() -> String

@external(javascript, "./test_dom_ffi.mjs", "getLocationReloads")
pub fn get_location_reloads() -> Int

@external(javascript, "./test_dom_ffi.mjs", "getLastAlert")
pub fn get_last_alert() -> String

@external(javascript, "./test_dom_ffi.mjs", "getLastScroll")
pub fn get_last_scroll() -> #(Int, Int)

@external(javascript, "./test_dom_ffi.mjs", "isWindowClosed")
pub fn is_window_closed() -> Bool

@external(javascript, "./test_dom_ffi.mjs", "isWindowFocused")
pub fn is_window_focused() -> Bool

@external(javascript, "./test_dom_ffi.mjs", "triggerWindowEvent")
pub fn trigger_window_event(type_: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "triggerDocumentEvent")
pub fn trigger_document_event(type_: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "triggerElementEvent")
pub fn trigger_element_event(el: JsElement, type_: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "triggerRaf")
pub fn trigger_raf(id: RequestID, timestamp: Float) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "hasRaf")
pub fn has_raf(id: RequestID) -> Bool

@external(javascript, "./test_dom_ffi.mjs", "setDataset")
pub fn set_dataset(el: JsElement, key: String, value: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setChecked")
pub fn set_checked(el: JsElement, checked: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "isFocused")
pub fn is_focused(el: JsElement) -> Bool

@external(javascript, "./test_dom_ffi.mjs", "isScrolledIntoView")
pub fn is_scrolled_into_view(el: JsElement) -> Bool

@external(javascript, "./test_dom_ffi.mjs", "getInnerHtml")
pub fn get_inner_html(el: JsElement) -> String

@external(javascript, "./test_dom_ffi.mjs", "getTextContent")
pub fn get_text_content(el: JsElement) -> String

@external(javascript, "./test_dom_ffi.mjs", "getAdjacentCount")
pub fn get_adjacent_count(el: JsElement) -> Int

@external(javascript, "./test_dom_ffi.mjs", "getLastAdjacentKind")
pub fn get_last_adjacent_kind(el: JsElement) -> String

@external(javascript, "./test_dom_ffi.mjs", "getLastAdjacentPosition")
pub fn get_last_adjacent_position(el: JsElement) -> String

@external(javascript, "./test_dom_ffi.mjs", "setElementFullscreenFails")
pub fn set_element_fullscreen_fails(el: JsElement, fails: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setDocumentExitFullscreenFails")
pub fn set_document_exit_fullscreen_fails(fails: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "classListContains")
pub fn class_list_contains(list: DomTokenList, token: String) -> Bool

@external(javascript, "./test_dom_ffi.mjs", "makeNativeEvent")
pub fn make_native_event(type_: String) -> Dynamic

@external(javascript, "./test_dom_ffi.mjs", "isDefaultPrevented")
pub fn is_default_prevented(evt: JsEvent(a)) -> Bool

@external(javascript, "./test_dom_ffi.mjs", "makeKeyboardEvent")
pub fn make_keyboard_event(
  key: String,
  code: String,
  alt: Bool,
  ctrl: Bool,
  meta: Bool,
  shift: Bool,
  composing: Bool,
) -> Dynamic

@external(javascript, "./test_dom_ffi.mjs", "setGeolocationPayload")
pub fn set_geolocation_payload(payload: Dynamic) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "setGeolocationError")
pub fn set_geolocation_error(err: String) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "removeGeolocation")
pub fn remove_geolocation() -> Nil

@external(javascript, "./test_dom_ffi.mjs", "makeGeoPosition")
pub fn make_geo_position(
  lat: Float,
  lon: Float,
  alt: Float,
  acc: Float,
  alt_acc: Float,
  heading: Float,
  speed: Float,
  ts: Float,
) -> Dynamic

@external(javascript, "./test_dom_ffi.mjs", "makeGeoPositionNullOptionals")
pub fn make_geo_position_null_optionals(
  lat: Float,
  lon: Float,
  acc: Float,
  ts: Float,
) -> Dynamic

@external(javascript, "./test_dom_ffi.mjs", "makeCoreApp")
pub fn make_core_app() -> Object

@external(javascript, "./test_dom_ffi.mjs", "setProp")
pub fn set_prop(obj: Object, key: String, value: a) -> Object

@external(javascript, "./test_dom_ffi.mjs", "throwSync")
pub fn throw_sync(msg: String) -> a

@external(javascript, "./test_dom_ffi.mjs", "rejectAsync")
pub fn reject_async(msg: String) -> Promise(a)

@external(javascript, "./test_dom_ffi.mjs", "jsNull")
pub fn js_null() -> a

@external(javascript, "./test_dom_ffi.mjs", "makeNameReq")
pub fn make_name_req(name: String) -> Object

@external(javascript, "./test_dom_ffi.mjs", "setPickerFails")
pub fn set_picker_fails(fails: Bool) -> Nil

@external(javascript, "./test_dom_ffi.mjs", "makeCounter")
pub fn make_counter() -> Counter

@external(javascript, "./test_dom_ffi.mjs", "counterInc")
pub fn counter_inc(counter: Counter) -> Int

@external(javascript, "./test_dom_ffi.mjs", "counterGet")
pub fn counter_get(counter: Counter) -> Int

@external(javascript, "./test_dom_ffi.mjs", "waitMs")
pub fn wait_ms(ms: Int) -> Promise(Nil)
