/**
 * FFI imutavel (clone-on-write) para a Web API `URLSearchParams`.
 */
import { newOk, newError, toList } from "./util_ffi.mjs";

export function newParams(query) {
  return new URLSearchParams(query || "");
}

export function fromList(entries) {
  return new URLSearchParams(entries.toArray());
}

export function getParam(params, key) {
  const val = params.get(key);
  return val !== null ? newOk(val) : newError(undefined);
}

export function getAll(params, key) {
  return toList(params.getAll(key));
}

export function hasParam(params, key) {
  return params.has(key);
}

export function setParam(params, key, value) {
  const next = new URLSearchParams(params);
  next.set(key, value);
  return next;
}

export function deleteParam(params, key) {
  const next = new URLSearchParams(params);
  next.delete(key);
  return next;
}

export function entries(params) {
  return toList(Array.from(params.entries()));
}

export function toString(params) {
  return params.toString();
}
