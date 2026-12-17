import { checkNull, maybeAsync, maybeNonNull } from "./util_ffi.mjs";

export function querySelector(query) {
  return maybeNonNull(
    () => globalThis.document.querySelector(query),
    `Error doc query=${query}`,
  );
}

export function querySelectorAll(query) {
  return Array.from(globalThis.document.querySelectorAll(query));
}

export function addEventListener(type, listener) {
  return globalThis.document.addEventListener(type, listener);
}

export function createElement(tagName) {
  return globalThis.document.createElement(tagName);
}

export function createTextNode(content) {
  return globalThis.document.createTextNode(content);
}

export function body() {
  return globalThis.document.body;
}

export function getElementById(id) {
  return maybeNonNull(
    () => globalThis.document.getElementById(id),
    `Error doc by id=${id}`,
  );
}

export function getElementsByTagName(tagName) {
  return Array.from(globalThis.document.getElementsByTagName(tagName));
}

export function readyState() {
  return globalThis.document.readyState;
}

export function hidden() {
  return globalThis.document.hidden;
}

export function visibilityState() {
  return globalThis.document.visibilityState;
}

export function title() {
  return globalThis.document.title;
}

export function setTitle(title) {
  globalThis.document.title = title;
}

export function fullscreenElement(doc) {
  return checkNull(doc.fullscreenElement, "Error doc full screen");
}

export async function exitFullscreen(doc) {
  return await maybeAsync(
    () => doc.exitFullscreen(),
    "Error doc exit full screen",
  );
}
