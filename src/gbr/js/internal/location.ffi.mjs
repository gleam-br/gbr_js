/**
 * @packageDocumentation
 * @module location
 *
 * FFI to window.location
 */

import { maybe } from "./util_ffi.mjs";

export function load(url) {
  return maybe(
    () => {
      globalThis.location.href = url;
    },
    `Error set location href ${url}`,
  );
}

export function reload() {
  return maybe(
    () => globalThis.location.reload(),
    "Error reload location",
  );
}
