//// Bindings to Web Storage (`localStorage`/`sessionStorage`) and
//// `StorageManager` (`navigator.storage` / OPFS).

import gleam/javascript/promise.{type Promise}

import gbr/js/file_system.{type DirectoryHandle}

/// A Storage object (local or session).
///
/// See https://developer.mozilla.org/en-US/docs/Web/API/Storage
pub type Storage

/// The browser `StorageManager` (`navigator.storage`).
pub type StorageManager

/// Quota estimate returned by `StorageManager.estimate()`.
pub type StorageEstimate {
  StorageEstimate(usage_bytes: Int, quota_bytes: Int)
}

/// Returns `True` if Origin Private File System (`getDirectory`) is available.
@external(javascript, "./internal/storage.ffi.mjs", "hasOpfs")
pub fn has_opfs() -> Bool

/// Obtains `navigator.storage` (`StorageManager`), or an error if unavailable.
@external(javascript, "./internal/storage.ffi.mjs", "getStorage")
pub fn manager() -> Result(StorageManager, String)

/// Estimates storage quota and usage via `storageManager.estimate()`.
pub fn estimate(
  storage_manager: StorageManager,
) -> Promise(Result(StorageEstimate, String)) {
  use raw <- promise.map(do_estimate(storage_manager))
  case raw {
    Ok(#(quota, usage)) ->
      Ok(StorageEstimate(usage_bytes: usage, quota_bytes: quota))
    Error(err) -> Error(err)
  }
}

@external(javascript, "./internal/storage.ffi.mjs", "estimate")
fn do_estimate(
  storage_manager: StorageManager,
) -> Promise(Result(#(Int, Int), String))

/// Returns the OPFS root `DirectoryHandle` via `storageManager.getDirectory()`.
@external(javascript, "./internal/storage.ffi.mjs", "getDirectory")
pub fn get_directory(
  storage_manager: StorageManager,
) -> Promise(Result(DirectoryHandle, String))

/// Requests persistent storage permission via `storageManager.persist()`.
@external(javascript, "./internal/storage.ffi.mjs", "persist")
pub fn persist(storage_manager: StorageManager) -> Promise(Result(Bool, String))

/// Checks if storage is currently persisted via `storageManager.persisted()`.
@external(javascript, "./internal/storage.ffi.mjs", "persisted")
pub fn persisted(
  storage_manager: StorageManager,
) -> Promise(Result(Bool, String))

/// Attempts to get the local storage object, fails if it's not available.
@external(javascript, "./internal/storage.ffi.mjs", "localStorage")
pub fn local() -> Result(Storage, String)

/// Attempts to get the session storage object, fails if it's not available.
@external(javascript, "./internal/storage.ffi.mjs", "sessionStorage")
pub fn session() -> Result(Storage, String)

/// Returns the amount of items in the storage.
@external(javascript, "./internal/storage.ffi.mjs", "length")
pub fn length(storage: Storage) -> Int

/// Returns the key of the item with the index `index`, if it exists.
@external(javascript, "./internal/storage.ffi.mjs", "key")
pub fn key(storage: Storage, index: Int) -> Result(String, String)

/// Returns the item with the specified key, if it exists.
@external(javascript, "./internal/storage.ffi.mjs", "getItem")
pub fn get_item(storage: Storage, key: String) -> Result(String, String)

/// Adds or updates an item with the specified key.
/// Returns an error if the storage is full.
@external(javascript, "./internal/storage.ffi.mjs", "setItem")
pub fn set_item(
  storage: Storage,
  key: String,
  value: String,
) -> Result(Nil, String)

/// Removes an item with the specified key.
@external(javascript, "./internal/storage.ffi.mjs", "removeItem")
pub fn remove_item(storage: Storage, key: String) -> Result(Nil, String)

/// Clears the storage of all items.
@external(javascript, "./internal/storage.ffi.mjs", "clear")
pub fn clear(storage: Storage) -> Result(Nil, String)
