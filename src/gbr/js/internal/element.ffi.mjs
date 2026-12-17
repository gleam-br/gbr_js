import {
  maybe,
  maybeAsync,
  maybeNonNull,
  maybeInstanceOf,
  checkNull,
  newOk,
  newError,
} from "./util_ffi.mjs";

export function cast(raw) {
  return maybeInstanceOf(raw, globalThis.Element, "Error cast element");
}

export function getAttribute(element, name) {
  return maybeNonNull(
    () => element.getAttribute(name),
    `Error get attr=${name}`,
  );
}

export function setAttribute(element, name, value) {
  element.setAttribute(name, value);
}

export function addEventListener(element, type, listener) {
  element.addEventListener(type, listener);
  return () => element.removeEventListener(type, listener);
}

export function setInnerHTML(element, content) {
  element.innerHTML = content;
}

export function innerText(element) {
  return element.innerText;
}

export function setInnerText(element, content) {
  element.innerText = content;
}

export function insertAdjacentElement(target, position, element) {
  return maybeNonNull(
    () => target.insertAdjacentElement(position, element),
    `Error ${target} insert ${position} adj ${element}`,
  );
}

export function insertAdjacentHTML(target, position, html) {
  return maybe(
    () => target.insertAdjacentHTML(position, html),
    `Error ${target} insert ${position} html ${html}`,
  );
}

export function insertAdjacentText(target, position, text) {
  return maybe(
    () => target.insertAdjacentText(position, text),
    `Error ${target} insert ${position} text ${text}`,
  );
}

export function nextElementSibling(element) {
  return maybeNonNull(
    () => element.nextElementSibling,
    "Error next sibling",
  );
}

export function closest(element, selector) {
  return maybeNonNull(
    () => element.closest(selector),
    `Error closest=${selector}`,
  );
}

export async function requestFullscreen(element) {
  return await maybeAsync(
    () => element.requestFullscreen(),
    "Error request fullscreen",
  );
}

export function scrollIntoView(element) {
  element.scrollIntoView({ behavior: "smooth", block: "nearest" });
}

export function scrollHeight(element) {
  return element.scrollHeight;
}

export function scrollLeft(element) {
  return element.scrollLeft;
}

export function scrollTop(element) {
  return element.scrollTop;
}

export function scrollWidth(element) {
  return element.scrollWidth;
}

export function setScrollLeft(element, value) {
  element.scrollLeft = value;
}

export function setScrollTop(element, value) {
  element.scrollTop = value;
}

export function value(element) {
  return checkNull(element.value, "Error get value");
}

export function setValue(element, value) {
  element.value = value;
}

export function selectionStart(element) {
  return checkNull(element.selectionStart, "Error get selectionStart");
}

export function setSelectionRange(element, start, end) {
  element.setSelectionRange(start, end);
}

export function focus(element) {
  element.focus();
}

export function blur(element) {
  element.blur();
}

export function appendChild(parent, child) {
  parent.appendChild(child);
}

export function remove(element) {
  element.remove();
}

export function datasetGet(el, key) {
  if (el?.dataset && key in el.dataset) {
    return newOk(el.dataset[key]);
  }

  return newError(`Dataset key not found: ${key}`);
}

export function getChecked(el) {
  return el.checked;
}

export function setTextContent(element, text) {
  element.textContent = text;
}

export function contains(element, other) {
  return element.contains(other);
}

export function classList(element) {
  return element.classList;
}
