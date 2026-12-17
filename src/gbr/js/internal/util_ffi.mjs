/**
 * Módulo c/ funções utilitárias FFI compartilhadas.
 */
import {
  BitArray as BitArrayInner,
  Result$Ok,
  Result$Error,
} from "../../../gleam.mjs";

import {
  toBitArray as toBitArrayInner,
} from "../../../../gleam_stdlib/gleam.mjs";

import {
  Some,
  None,
  unwrap as opt_unwrap,
} from "../../../../gleam_stdlib/gleam/option.mjs";

export const unwrap = opt_unwrap;
export const BitArray = BitArrayInner;
export const toBitArray = (array) => toBitArrayInner(array);

export const newOk = Result$Ok;
export const newError = Result$Error;
export const newSome = (value) => new Some(value);
export const newNone = () => new None();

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
