/**
 * Módulo c/ funções javascript globais
 */
import {
  maybe,
  maybeAsync,
  maybeNonNull,
  newOk,
  newError,
} from "./util_ffi.mjs";

export function self() {
  return globalThis;
}

export function setTimeout(delay, callback) {
  return globalThis.setTimeout(callback, delay);
}

export function clearTimeout(timer) {
  globalThis.clearTimeout(timer);
}

export function setInterval(delay, callback) {
  return globalThis.setInterval(callback, delay);
}

export function clearInterval(timer) {
  globalThis.clearInterval(timer);
}

export function encodeURI(value) {
  return globalThis.encodeURI(value);
}

export function decodeURI(value) {
  return globalThis.decodeURI(value);
}

export function decodeURIComponent(value) {
  return globalThis.decodeURIComponent(value);
}

export function alert(message) {
  globalThis.alert(message);
}

export function prompt(message, defaultValue) {
  const result = maybeNonNull(
    () => globalThis.prompt(message, defaultValue),
    `Error prompt=${message}`,
  );
  return result.isOk() ? newOk(result[0]) : newError(undefined);
}

export function addEventListener(type, listener) {
  return globalThis.addEventListener(type, listener);
}

export function document(w) {
  return w.document;
}

export async function requestWakeLock() {
  return await maybeAsync(
    () => globalThis.navigator.wakeLock.request("screen"),
    "Error requesting wake lock",
  );
}

export function focus(w) {
  return w.focus();
}

export function innerHeight(w) {
  return w.innerHeight;
}

export function innerWidth(w) {
  return w.innerWidth;
}

export function outerHeight(w) {
  return w.outerHeight;
}

export function outerWidth(w) {
  return w.outerWidth;
}

export function screenX(w) {
  return w.screenX;
}

export function screenY(w) {
  return w.screenY;
}

export function screenTop(w) {
  return w.screenTop;
}

export function screenLeft(w) {
  return w.screenLeft;
}

export function scrollX(w) {
  return w.scrollX;
}

export function scrollY(w) {
  return w.scrollY;
}

export function scrollTo(x, y) {
  return globalThis.scrollTo(x, y);
}

export function open(url, target, features) {
  return maybeNonNull(
    () => globalThis.open(url, target, features),
    `Error open url=${url} target=${target}`,
  );
}

export function close(w) {
  w.close();
}

export function closed(w) {
  return w.closed;
}

export function queueMicrotask(callback) {
  return globalThis.queueMicrotask(callback);
}

export function requestAnimationFrame(callback) {
  return globalThis.requestAnimationFrame(callback);
}

export function cancelAnimationFrame(requestId) {
  return globalThis.cancelAnimationFrame(requestId);
}

export function getCurrentPosition(success, error) {
  if (!globalThis.navigator?.geolocation) {
    error("Geolocation is not supported");
    return;
  }
  globalThis.navigator.geolocation.getCurrentPosition(success, error);
}

export function matchMedia(selector) {
  const mql = globalThis?.window?.matchMedia?.(selector);
  return Boolean(mql?.matches);
}

export function onMediaQueryChange(selector, callback) {
  const media = globalThis?.window?.matchMedia?.(selector);
  if (!media) {
    return () => {};
  }
  const handler = () => callback(Boolean(media.matches));
  media.addEventListener("change", handler);
  handler();
  return () => {
    media.removeEventListener?.("change", handler);
  };
}

export function print() {
  return maybe(() => {
    const fnPrint = globalThis.window?.print ?? globalThis.print;
    if (typeof fnPrint !== "function") {
      throw new Error("window.print is not available");
    }
    fnPrint.call(globalThis.window ?? globalThis);
  }, "Error window print");
}

export function listen(type, listener) {
  return maybe(() => {
    const target = globalThis.window ?? globalThis;
    if (typeof target?.addEventListener !== "function") {
      throw new Error("addEventListener is not available");
    }
    target.addEventListener(type, listener);
    return () => {
      target.removeEventListener?.(type, listener);
    };
  }, `Error listen ${type}`);
}
