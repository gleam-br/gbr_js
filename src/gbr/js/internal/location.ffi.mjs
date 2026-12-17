/**
 * @packageDocumentation
 * @module location
 *
 * FFI to window.location
 */

import { maybe, maybeNonNull } from "./util_ffi.mjs";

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

export function href() {
  return maybeNonNull(
    () => globalThis.location?.href,
    "Error get location href",
  );
}

export function origin() {
  return maybeNonNull(
    () => globalThis.location?.origin,
    "Error get location origin",
  );
}

export function hostname() {
  return maybeNonNull(
    () => globalThis.location?.hostname,
    "Error get location hostname",
  );
}

export function pathname() {
  return maybeNonNull(
    () => globalThis.location?.pathname,
    "Error get location pathname",
  );
}

export function search() {
  return maybeNonNull(
    () => globalThis.location?.search,
    "Error get location search",
  );
}

export function hash() {
  return maybeNonNull(
    () => globalThis.location?.hash,
    "Error get location hash",
  );
}
