/**
 * FFI para File System Access API usando maybeAsync de util_ffi.mjs.
 */
import { maybeAsync } from "./util_ffi.mjs";

export async function showDirectoryPicker() {
  return await maybeAsync(
    () => globalThis.showDirectoryPicker(),
    "Error showDirectoryPicker",
  );
}

export function name(handle) {
  return handle.name;
}

export async function getDirectoryHandle(directoryHandle, entryName, create) {
  return await maybeAsync(
    () => directoryHandle.getDirectoryHandle(entryName, { create }),
    `Error getDirectoryHandle=${entryName}`,
  );
}

export async function getFileHandle(directoryHandle, entryName, create) {
  return await maybeAsync(
    () => directoryHandle.getFileHandle(entryName, { create }),
    `Error getFileHandle=${entryName}`,
  );
}

export async function removeEntry(directoryHandle, entryName, recursive) {
  return await maybeAsync(
    () => directoryHandle.removeEntry(entryName, { recursive }),
    `Error removeEntry=${entryName}`,
  );
}

export async function allEntries(directoryHandle) {
  return await maybeAsync(async () => {
    const dirs = [];
    const files = [];
    for await (const entry of directoryHandle.values()) {
      if (entry.kind === "file") {
        files.push(entry);
      } else {
        dirs.push(entry);
      }
    }
    return [dirs, files];
  }, "Error allEntries");
}

export async function showOpenFilePicker() {
  return await maybeAsync(
    () => globalThis.showOpenFilePicker(),
    "Error showOpenFilePicker",
  );
}

export async function showSaveFilePicker() {
  return await maybeAsync(
    () => globalThis.showSaveFilePicker(),
    "Error showSaveFilePicker",
  );
}

export async function getFile(fileHandle) {
  return await maybeAsync(
    () => fileHandle.getFile(),
    "Error getFile",
  );
}

export async function createWritable(fileHandle) {
  return await maybeAsync(
    () => fileHandle.createWritable(),
    "Error createWritable",
  );
}

export async function write(writableStream, bitArray) {
  return await maybeAsync(
    () => writableStream.write(bitArray.rawBuffer),
    "Error write",
  );
}

export async function close(writableStream) {
  return await maybeAsync(
    () => writableStream.close(),
    "Error close",
  );
}
