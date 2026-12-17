/**
 * Módulo c/ funções para manipulação do Web Storage API `Storage`.
 */
import {
  maybe,
  checkNull,
  maybeAsync,
} from "./util_ffi.mjs";

export function hasOpfs() {
  return typeof globalThis?.navigator?.storage?.getDirectory === "function";
}

export function getStorage() {
  return maybe(() => {
    const storage = globalThis?.navigator?.storage;
    if (storage && typeof storage === "object") {
      return storage;
    }
    throw new Error("No available storage manager!");
  }, "Error get storage");
}

export async function estimate(storageManager) {
  return await maybeAsync(async () => {
    const { quota, usage } = await storageManager.estimate();
    return [Math.round(quota || 0), Math.round(usage || 0)];
  }, "Error estimate");
}

export async function getDirectory(storageManager) {
  return await maybeAsync(
    () => storageManager.getDirectory(),
    "Error directory",
  );
}

export async function persist(storageManager) {
  return await maybeAsync(
    () => storageManager.persist(),
    "Error persist",
  );
}

export async function persisted(storageManager) {
  return await maybeAsync(
    () => storageManager.persisted(),
    "Error persisted",
  );
}

export function localStorage() {
  return maybe(() => {
    const storage = globalThis.localStorage;
    if (globalThis.Storage && storage instanceof globalThis.Storage) {
      return storage;
    }
    throw new Error("localStorage not available");
  }, "Error localStorage");
}

export function sessionStorage() {
  return maybe(() => {
    const storage = globalThis.sessionStorage;
    if (globalThis.Storage && storage instanceof globalThis.Storage) {
      return storage;
    }
    throw new Error("sessionStorage not available");
  }, "Error sessionStorage");
}

export function length(storage) {
  return storage.length;
}

export function key(storage, index) {
  return checkNull(storage.key(index), `Error key index=${index}`);
}

export function getItem(storage, keyName) {
  return checkNull(storage.getItem(keyName), `Error get item key=${keyName}`);
}

export function setItem(storage, keyName, keyValue) {
  return maybe(
    () => storage.setItem(keyName, keyValue),
    `Error set item key=${keyName} value=${keyValue}`,
  );
}

export function removeItem(storage, keyName) {
  return maybe(
    () => storage.removeItem(keyName),
    `Error remove item key=${keyName}`,
  );
}

export function clear(storage) {
  return maybe(
    () => storage.clear(),
    `Error clear ${typeof storage}`,
  );
}
