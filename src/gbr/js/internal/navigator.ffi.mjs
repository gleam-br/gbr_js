/**
 * FFI para `navigator.onLine`, eventos de conectividade e Web Share API.
 */
import { maybe, newOk, newError, getError } from "./util_ffi.mjs";

export function isOnline() {
  return maybe(() => {
    if (typeof globalThis?.navigator?.onLine !== "boolean") {
      throw new Error("navigator.onLine is not available");
    }
    return globalThis.navigator.onLine;
  }, "Error navigator isOnline");
}

export function onConnectivityChange(onChange) {
  return maybe(() => {
    const win = globalThis.window;
    if (typeof win?.addEventListener !== "function") {
      throw new Error("window.addEventListener is not available");
    }
    const onOnline = () => onChange(true);
    const onOffline = () => onChange(false);
    win.addEventListener("online", onOnline);
    win.addEventListener("offline", onOffline);
    return () => {
      win.removeEventListener?.("online", onOnline);
      win.removeEventListener?.("offline", onOffline);
    };
  }, "Error subscribe connectivity");
}

export function canShare(title, text) {
  const nav = globalThis?.navigator;
  if (typeof nav?.share !== "function") {
    return false;
  }
  if (typeof nav.canShare === "function") {
    try {
      return Boolean(nav.canShare({ title, text }));
    } catch {
      return false;
    }
  }
  return true;
}

export async function shareText(title, text) {
  const nav = globalThis?.navigator;
  if (typeof nav?.share !== "function") {
    return newError(["unavailable", "navigator.share is not available"]);
  }
  if (typeof nav.canShare === "function") {
    try {
      if (!nav.canShare({ title, text })) {
        return newError(["unavailable", "share payload not supported"]);
      }
    } catch (err) {
      return newError(["unavailable", getError(err)]);
    }
  }
  try {
    await nav.share({ title, text });
    return newOk(undefined);
  } catch (err) {
    if (err?.name === "AbortError") {
      return newError(["abort", getError(err)]);
    }
    return newError(["failed", getError(err)]);
  }
}
