import gleam/dynamic/decode
import gleam/javascript/promise
import gleam/option.{None, Some}
import gleam/string

import gbr/js/geolocation.{GeolocationPosition}
import gbr/js/test_harness as h

pub fn geolocation_decoder_test() {
  let full =
    h.make_geo_position(-23.5, -46.6, 760.0, 10.0, 5.0, 90.0, 1.5, 1000.0)
  let assert Ok(pos) = decode.run(full, geolocation.decoder())

  assert pos
    == GeolocationPosition(
      latitude: -23.5,
      longitude: -46.6,
      altitude: Some(760.0),
      accuracy: 10.0,
      altitude_accuracy: Some(5.0),
      heading: Some(90.0),
      speed: Some(1.5),
      timestamp: 1000.0,
    )

  let sparse = h.make_geo_position_null_optionals(-22.9, -43.2, 20.0, 2000.0)
  let assert Ok(pos2) = decode.run(sparse, geolocation.decoder())
  assert pos2.altitude == None
  assert pos2.altitude_accuracy == None
  assert pos2.heading == None
  assert pos2.speed == None
}

pub fn geolocation_current_position_test() {
  h.install_dom()

  let payload = h.make_geo_position_null_optionals(-15.8, -47.9, 12.0, 3000.0)
  h.set_geolocation_payload(payload)
  use ok_res <- promise.await(geolocation.current_position())
  assert case ok_res {
    Ok(pos) -> pos.latitude == -15.8 && pos.longitude == -47.9
    Error(_) -> False
  }

  h.set_geolocation_error("Permission denied")
  use err_res <- promise.await(geolocation.current_position())
  assert case err_res {
    Error(msg) -> string.contains(msg, "Permission denied")
    Ok(_) -> False
  }

  h.remove_geolocation()
  use missing_res <- promise.await(geolocation.current_position())
  assert case missing_res {
    Error(msg) -> string.contains(msg, "not supported")
    Ok(_) -> False
  }

  h.restore_dom()
  promise.resolve(Nil)
}
