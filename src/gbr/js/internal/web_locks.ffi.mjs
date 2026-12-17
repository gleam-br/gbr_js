/**
 * FFI para a Web Locks API (`navigator.locks`).
 */
import { maybeAsync, newOk, newError, getError } from "./util_ffi.mjs";

export function isSupported() {
  return typeof globalThis?.navigator?.locks?.request === "function";
}

export async function isHeld(name) {
  return await maybeAsync(async () => {
    const queryFn = globalThis?.navigator?.locks?.query;
    if (typeof queryFn !== "function") {
      return false;
    }
    const snap = await globalThis.navigator.locks.query();
    return Boolean(snap?.held?.some((lock) => lock.name === name));
  }, `Error web_locks isHeld ${name}`);
}

export function request(name, steal, onAcquired) {
  const locks = globalThis?.navigator?.locks;
  if (typeof locks?.request !== "function") {
    return Promise.resolve(newError("navigator.locks is not available"));
  }
  const opts = steal ? { steal: true } : {};
  return new Promise((resolveOuter) => {
    locks
      .request(name, opts, async () => {
        let releaseFn = () => {};
        const hold = new Promise((res) => {
          releaseFn = res;
        });
        try {
          const acquired = await onAcquired(releaseFn);
          resolveOuter(newOk(acquired));
        } catch (err) {
          releaseFn();
          resolveOuter(newError(getError(err)));
          return;
        }
        return hold;
      })
      .catch((err) => resolveOuter(newError(getError(err))));
  });
}
