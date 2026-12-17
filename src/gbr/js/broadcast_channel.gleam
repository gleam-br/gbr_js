//// Bindings to the standard W3C `BroadcastChannel` API.

import gleam/dynamic.{type Dynamic}

/// Opaque handle to a `BroadcastChannel`.
pub type BroadcastChannel

/// Opens a `BroadcastChannel` named `name` and registers `on_message`.
@external(javascript, "./internal/broadcast_channel.ffi.mjs", "open")
pub fn open(
  name: String,
  on_message: fn(Dynamic) -> Nil,
) -> Result(BroadcastChannel, String)

/// Posts a structured-clone `payload` to the channel.
@external(javascript, "./internal/broadcast_channel.ffi.mjs", "post")
pub fn post(channel: BroadcastChannel, payload: Dynamic) -> Result(Nil, String)

/// Closes the channel and releases its underlying listener.
@external(javascript, "./internal/broadcast_channel.ffi.mjs", "close")
pub fn close(channel: BroadcastChannel) -> Result(Nil, String)
