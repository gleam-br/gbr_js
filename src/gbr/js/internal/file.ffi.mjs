import { BitArray, fromBitArray, maybe } from "./util_ffi.mjs";

export function new_(fileBits, fileName) {
  return new File([fromBitArray(fileBits)], fileName);
}

export async function bytes(file) {
  return new BitArray(new Uint8Array(await file.arrayBuffer()));
}

export function text(file) {
  return file.text();
}

export function name(file) {
  return file.name;
}

export function mime(file) {
  return file.type;
}

export function size(file) {
  return file.size;
}

export function createObjectURL(file) {
  return URL.createObjectURL(file);
}

export function revokeObjectURL(url) {
  URL.revokeObjectURL(url);
}

export function downloadBytes(filename, mimeType, bitArray) {
  return maybe(() => {
    const doc = globalThis.document;
    if (!doc?.body || typeof doc.createElement !== "function") {
      throw new Error("document.body is not available");
    }
    if (typeof globalThis.Blob !== "function") {
      throw new Error("Blob API is not available");
    }
    const urlApi = globalThis.URL;
    if (typeof urlApi?.createObjectURL !== "function") {
      throw new Error("URL.createObjectURL is not available");
    }
    const bytesData = fromBitArray(bitArray);
    const type = mimeType || "application/octet-stream";
    const blob = new globalThis.Blob([bytesData], { type });
    const url = urlApi.createObjectURL(blob);
    const anchor = doc.createElement("a");
    anchor.style.display = "none";
    anchor.href = url;
    anchor.download = filename;
    anchor.rel = "noopener noreferrer";
    doc.body.appendChild(anchor);
    anchor.click();
    globalThis.setTimeout(() => {
      anchor.remove?.();
      urlApi.revokeObjectURL?.(url);
    }, 1000);
  }, `Error download ${filename}`);
}

