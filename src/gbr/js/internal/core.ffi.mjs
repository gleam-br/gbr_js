/**
 * @packageDocumentation
 * @module core
 *
 * FFI to core javascript functions
 */

import {
  newOk,
  newError,
  newSome,
  newNone,
  unwrap,
  BitArray,
  toBitArray,
  checkNull,
  getError,
  maybeInstanceOf,
} from "./util_ffi.mjs";

export {
  newOk,
  newError,
  unwrap,
  BitArray,
  toBitArray,
  checkNull,
  getError,
};

function getUserAgent() {
  return typeof globalThis.window === "object" && globalThis.window?.navigator
    ? globalThis.window.navigator.userAgent
    : undefined;
}

/** Is running in a browser environment */
export function isBrowser() {
  const ua = getUserAgent();
  return ua !== undefined && ua === globalThis.window.navigator.userAgent;
}

/** Is browser Internet Explorer */
export function isIE() {
  const ua = getUserAgent();
  return ua ? ua.includes("MSIE ") || ua.includes("Trident/") : false;
}

/** Is browser Edge */
export function isEdge() {
  const ua = getUserAgent();
  return ua ? ua.includes("Edge/") || ua.includes("Edg/") : false;
}

/** Is browser Firefox */
export function isFirefox() {
  const ua = getUserAgent();
  return ua ? ua.includes("Firefox") : false;
}

/**
 * Return globalThis instance
 *
 * @returns Instance of globalThis
 */
export function global() {
  return globalThis;
}

export function newObject() {
  return {};
}

export function isObjectEmpty(result) {
  return (
    result === null ||
    result === undefined ||
    (typeof result === "object" && Object.keys(result).length === 0)
  );
}

export function setObjectKey(result, key, value) {
  if (!result) result = {};
  result[key] = value;
  return result;
}

export function setObjectInnerKey(result, parent, key, value) {
  if (!result) result = {};
  if (!result[parent]) result[parent] = {};
  result[parent][key] = value;
  return result;
}

export function getObjectKey(result, key) {
  if (
    result !== null &&
    result !== undefined &&
    result[key] !== undefined &&
    result[key] !== null
  ) {
    return newSome(result[key]);
  }
  return newNone();
}

export function getObjectInnerKey(result, parent, key) {
  if (
    result !== null &&
    result !== undefined &&
    result[parent] !== undefined &&
    result[parent] !== null &&
    result[parent][key] !== undefined &&
    result[parent][key] !== null
  ) {
    return newSome(result[parent][key]);
  }
  return newNone();
}

/**
 * Executes app method in mode, 'sync' or 'async', with req param.
 */
export function tryExecute_(app, mode, fn, req) {
  if (!app || typeof app !== "object") {
    const err = newError("Try execute app is null or is not a object type");
    return mode === "async" ? Promise.resolve(err) : err;
  }

  const exe = mode === "async" ? tryAsync_ : try_;
  const hasReq = !isObjectEmpty(req);

  return exe(
    () => (hasReq ? app[`${fn}`](req) : app[`${fn}`]()),
    `exec ${mode} ${fn} ${hasReq ? "w/" : "without"} request`,
  );
}

/**
 * Execute callback, mode 'sync', returning Result(Option(a), String).
 */
export function try_(cb, errMsg) {
  try {
    const result = cb();

    if (result !== undefined && result !== null) {
      return newOk(newSome(result));
    }

    return newOk(newNone());
  } catch (error) {
    return newError(`${errMsg} : ${getError(error)}`);
  }
}

/**
 * Execute callback, mode 'async', returning Promise(Result(Option(a), String)).
 */
export async function tryAsync_(cb, errMsg) {
  try {
    const result = await cb();

    if (result !== undefined && result !== null) {
      return newOk(newSome(result));
    }

    return newOk(newNone());
  } catch (error) {
    return newError(`${errMsg} : ${getError(error)}`);
  }
}

/**
 * Execute the check if object instance is instance of a type.
 */
export function tryInstanceOf_(instance, whatsInstanceOf, errMsg) {
  return maybeInstanceOf(instance, whatsInstanceOf, errMsg);
}
