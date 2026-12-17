/**
 * FFI para a Web API `BroadcastChannel`.
 */
import { maybe } from "./util_ffi.mjs";

export function open(name, onMessage) {
  return maybe(() => {
    const Ctor = globalThis.BroadcastChannel;
    if (typeof Ctor !== "function") {
      throw new Error("BroadcastChannel is not available");
    }
    const bc = new Ctor(name);
    bc.onmessage = (ev) => onMessage(ev.data);
    return bc;
  }, `Error BroadcastChannel open ${name}`);
}

export function post(channel, payload) {
  return maybe(
    () => channel.postMessage(payload),
    "Error BroadcastChannel post",
  );
}

export function close(channel) {
  return maybe(() => channel.close(), "Error BroadcastChannel close");
}
