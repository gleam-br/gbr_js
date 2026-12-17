///
///
///
///
import gleam/dynamic.{type Dynamic}
import gleam/dynamic/decode
import gleam/javascript/promise
import gleam/option.{type Option}
import gleam/string

pub type GeolocationPosition {
  GeolocationPosition(
    latitude: Float,
    longitude: Float,
    altitude: Option(Float),
    accuracy: Float,
    altitude_accuracy: Option(Float),
    heading: Option(Float),
    speed: Option(Float),
    // separate timestamp field in native object
    timestamp: Float,
  )
}

/// Returns a `Decoder` that decodes a native `GeolocationPosition` JS object.
pub fn decoder() {
  use timestamp <- decode.field("timestamp", decode.float)
  use n <- decode.field("coords", {
    use latitude <- decode.field("latitude", decode.float)
    use longitude <- decode.field("longitude", decode.float)
    use altitude <- decode.field("altitude", decode.optional(decode.float))
    use accuracy <- decode.field("accuracy", decode.float)
    use altitude_accuracy <- decode.field(
      "altitudeAccuracy",
      decode.optional(decode.float),
    )
    use heading <- decode.field("heading", decode.optional(decode.float))
    use speed <- decode.field("speed", decode.optional(decode.float))
    decode.success(GeolocationPosition(
      latitude,
      longitude,
      altitude,
      accuracy,
      altitude_accuracy,
      heading,
      speed,
      timestamp,
    ))
  })
  decode.success(n)
}

/// Requests the device's current position using raw `success` and `error`
/// callbacks from `navigator.geolocation.getCurrentPosition`.
@external(javascript, "./internal/global.ffi.mjs", "getCurrentPosition")
pub fn get_current_position(
  success: fn(Dynamic) -> Nil,
  error: fn(Dynamic) -> Nil,
) -> Nil

/// Requests and decodes the device's current `GeolocationPosition` as a
/// `Promise(Result(GeolocationPosition, String))`.
pub fn current_position() {
  use resolve <- promise.new()
  use position <-
    get_current_position(_, fn(error) { resolve(Error(string.inspect(error))) })

  case decode.run(position, decoder()) {
    Ok(position) -> Ok(position)
    Error(reason) -> Error(string.inspect(reason))
  }
  |> resolve()
}
