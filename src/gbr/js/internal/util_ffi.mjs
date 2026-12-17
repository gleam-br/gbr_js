/**
 * Módulo c/ funções utilitárias FFI compartilhadas.
 */
import {
  BitArray as BitArrayInner,
  Result$Ok,
  Result$Error,
  toList as toListInner,
} from "../../../gleam.mjs";

import {
  toBitArray as toBitArrayInner,
} from "../../../../gleam_stdlib/gleam.mjs";

import {
  Option$Some,
  Option$None,
  unwrap as opt_unwrap,
} from "../../../../gleam_stdlib/gleam/option.mjs";

export const unwrap = opt_unwrap;
export const BitArray = BitArrayInner;
export const toBitArray = (array) => toBitArrayInner(array);
export const toList = (array) => toListInner(array);

export const newOk = Result$Ok;
export const newError = Result$Error;
export const newSome = (value) => Option$Some(value);
export const newNone = () => Option$None();

export function fromBitArray(bits) {
  if (bits instanceof BitArrayInner) {
    if (bits.bitOffset === 0 && bits.bitSize % 8 === 0) {
      return bits.rawBuffer;
    }
    const byteLen = Math.floor(bits.bitSize / 8);
    const out = new Uint8Array(byteLen);
    for (let i = 0; i < byteLen; i += 1) {
      out[i] = bits.byteAt(i);
    }
    return out;
  }
  if (bits instanceof Uint8Array) {
    return bits;
  }
  throw new TypeError("Expected Gleam BitArray or Uint8Array");
}

export const getError = (error) => {
  if (error === null || error === undefined) {
    return "Unknown error";
  }
  if (typeof error === "string") {
    return error;
  }
  if (error instanceof globalThis.Error && error.message) {
    return error.message;
  }
  if (error.message) {
    return String(error.message);
  }
  try {
    return JSON.stringify(error);
  } catch {
    return String(error);
  }
};

export function checkNull(value, errMsg = "Value") {
  if (value !== null && value !== undefined) {
    return newOk(value);
  }
  return newError(`${errMsg} : Value is null`);
}

export function maybe(cb, errMsg) {
  try {
    return newOk(cb());
  } catch (error) {
    return newError(`${errMsg} : ${getError(error)}`);
  }
}

export function maybeNonNull(cb, errMsg) {
  try {
    return checkNull(cb(), errMsg);
  } catch (error) {
    return newError(`${errMsg} : ${getError(error)}`);
  }
}

export async function maybeAsync(cb, errMsg) {
  try {
    return newOk(await cb());
  } catch (error) {
    return newError(`${errMsg} : ${getError(error)}`);
  }
}

export function maybeInstanceOf(obj, whatsInstanceOf, errMsg) {
  try {
    if (!whatsInstanceOf) {
      return newError(`${errMsg} not found: ${whatsInstanceOf}`);
    }

    if (!(obj instanceof whatsInstanceOf)) {
      return newError(
        `${errMsg} ${typeof obj} not instance of ${whatsInstanceOf}`,
      );
    }

    return newOk(obj);
  } catch (error) {
    return newError(`${errMsg} instance of: ${getError(error)}`);
  }
}
