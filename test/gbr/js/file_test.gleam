import gleam/javascript/promise
import gleam/string

import gbr/js/file

pub fn file_metadata_and_content_test() {
  let payload = <<"hello gleam":utf8>>
  let f = file.new(payload, "hello.txt")

  assert file.name(f) == "hello.txt"
  assert file.size(f) == 11
  assert file.mime(f) == ""
  assert string.starts_with(file.create_object_url(f), "blob:")

  use content <- promise.await(file.text(f))
  assert content == "hello gleam"

  use raw <- promise.await(file.bytes(f))
  assert raw == payload
  promise.resolve(Nil)
}
