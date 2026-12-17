import gleam/javascript/promise.{type Promise}

pub type File

/// Creates a Web `File` from raw `bits` and a file `name`.
@external(javascript, "./internal/file.ffi.mjs", "new_")
pub fn new(bits: BitArray, name: String) -> File

/// Resolves with the file contents decoded as a UTF-8 string.
@external(javascript, "./internal/file.ffi.mjs", "text")
pub fn text(file: File) -> Promise(String)

/// Resolves with the raw binary contents of `file` as a `BitArray`.
@external(javascript, "./internal/file.ffi.mjs", "bytes")
pub fn bytes(file: File) -> Promise(BitArray)

/// Returns the file name without path information.
@external(javascript, "./internal/file.ffi.mjs", "name")
pub fn name(file: File) -> String

/// Returns the MIME type string of `file` (or `""` if unknown).
@external(javascript, "./internal/file.ffi.mjs", "mime")
pub fn mime(file: File) -> String

/// Returns the size of `file` in bytes.
@external(javascript, "./internal/file.ffi.mjs", "size")
pub fn size(file: File) -> Int

/// Creates a `blob:` object URL representing `object` for use in the browser.
@external(javascript, "./internal/file.ffi.mjs", "createObjectURL")
pub fn create_object_url(object: File) -> String

/// Revokes an object URL previously created by `create_object_url`.
@external(javascript, "./internal/file.ffi.mjs", "revokeObjectURL")
pub fn revoke_object_url(url: String) -> Nil

/// Triggers a browser file download for binary `bytes` with explicit
/// `filename` and `mime_type`, returning `Error` if DOM/Blob APIs fail.
@external(javascript, "./internal/file.ffi.mjs", "downloadBytes")
pub fn download_bytes(
  filename: String,
  mime_type: String,
  bytes: BitArray,
) -> Result(Nil, String)
