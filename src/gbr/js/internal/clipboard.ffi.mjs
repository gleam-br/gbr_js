/**
 * FFI para a Async Clipboard API (`navigator.clipboard`).
 */
import { maybeAsync } from "./util_ffi.mjs";

export async function writeText(text) {
  return await maybeAsync(() => {
    const clip = globalThis?.navigator?.clipboard;
    if (typeof clip?.writeText !== "function") {
      throw new Error("navigator.clipboard.writeText is not available");
    }
    return clip.writeText(text);
  }, "Error clipboard writeText");
}

export async function readText() {
  return await maybeAsync(() => {
    const clip = globalThis?.navigator?.clipboard;
    if (typeof clip?.readText !== "function") {
      throw new Error("navigator.clipboard.readText is not available");
    }
    return clip.readText();
  }, "Error clipboard readText");
}
