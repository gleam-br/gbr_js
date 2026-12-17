//// Bindings to the Web File System Access API.
////
//// See https://developer.mozilla.org/en-US/docs/Web/API/File_System_API

import gleam/javascript/array.{type Array}
import gleam/javascript/promise.{type Promise}

import gbr/js/file.{type File}

pub type DirectoryHandle

pub type FileHandle

pub type WritableFileStream

/// Opens the browser directory picker and resolves with the selected
/// `DirectoryHandle`.
@external(javascript, "./internal/file_system.ffi.mjs", "showDirectoryPicker")
pub fn show_directory_picker() -> Promise(Result(DirectoryHandle, String))

/// Returns the entry name of a `DirectoryHandle` or `FileHandle`.
@external(javascript, "./internal/file_system.ffi.mjs", "name")
pub fn name(handle: a) -> String

/// Retrieves a child `DirectoryHandle` by `name`, creating it when `create` is
/// `True`.
@external(javascript, "./internal/file_system.ffi.mjs", "getDirectoryHandle")
pub fn get_directory_handle(
  directory: DirectoryHandle,
  name: String,
  create: Bool,
) -> Promise(Result(DirectoryHandle, String))

/// Retrieves a child `FileHandle` by `name`, creating it when `create` is
/// `True`.
@external(javascript, "./internal/file_system.ffi.mjs", "getFileHandle")
pub fn get_file_handle(
  directory: DirectoryHandle,
  name: String,
  create: Bool,
) -> Promise(Result(FileHandle, String))

/// Removes a file or subdirectory named `name` from `directory`, optionally
/// deleting contents recursively.
@external(javascript, "./internal/file_system.ffi.mjs", "removeEntry")
pub fn remove_entry(
  directory: DirectoryHandle,
  name: String,
  recursive: Bool,
) -> Promise(Result(Nil, String))

/// Lists all entries inside `directory`, returning a tuple of subdirectories
/// and files `#(dirs, files)`.
@external(javascript, "./internal/file_system.ffi.mjs", "allEntries")
pub fn all_entries(
  directory: DirectoryHandle,
) -> Promise(Result(#(Array(DirectoryHandle), Array(FileHandle)), String))

/// Opens the browser file picker and resolves with the selected `FileHandle`s.
@external(javascript, "./internal/file_system.ffi.mjs", "showOpenFilePicker")
pub fn show_open_file_picker() -> Promise(Result(Array(FileHandle), String))

/// Opens the browser save-file picker and resolves with the target
/// `FileHandle`.
@external(javascript, "./internal/file_system.ffi.mjs", "showSaveFilePicker")
pub fn show_save_file_picker() -> Promise(Result(FileHandle, String))

/// Reads the underlying Web `File` snapshot from `file`.
@external(javascript, "./internal/file_system.ffi.mjs", "getFile")
pub fn get_file(file: FileHandle) -> Promise(Result(File, String))

/// Creates a `WritableFileStream` for writing binary data to `file`.
@external(javascript, "./internal/file_system.ffi.mjs", "createWritable")
pub fn create_writable(
  file: FileHandle,
) -> Promise(Result(WritableFileStream, String))

/// Writes raw `data` bytes into an open `WritableFileStream`.
@external(javascript, "./internal/file_system.ffi.mjs", "write")
pub fn write(
  stream: WritableFileStream,
  data: BitArray,
) -> Promise(Result(Nil, String))

/// Flushes and closes an open `WritableFileStream`.
@external(javascript, "./internal/file_system.ffi.mjs", "close")
pub fn close(stream: WritableFileStream) -> Promise(Result(Nil, String))
