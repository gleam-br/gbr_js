import gleam/javascript/array
import gleam/javascript/promise
import gleam/string

import gbr/js/file
import gbr/js/file_system
import gbr/js/test_harness as h

pub fn file_system_directory_ops_test() {
  h.install_dom()

  use dir_res <- promise.await(file_system.show_directory_picker())
  let assert Ok(root) = dir_res
  assert file_system.name(root) == "root"

  use sub_res <- promise.await(file_system.get_directory_handle(
    root,
    "docs",
    True,
  ))
  let assert Ok(sub) = sub_res
  assert file_system.name(sub) == "docs"

  use fh_res <- promise.await(file_system.get_file_handle(
    root,
    "note.txt",
    True,
  ))
  let assert Ok(fh) = fh_res
  assert file_system.name(fh) == "note.txt"

  use entries_res <- promise.await(file_system.all_entries(root))
  let assert Ok(#(dirs, files)) = entries_res
  assert array.size(dirs) == 1
  assert array.size(files) == 1

  use rm_res <- promise.await(file_system.remove_entry(root, "note.txt", False))
  assert rm_res == Ok(Nil)

  h.restore_dom()
  promise.resolve(Nil)
}

pub fn file_system_write_and_read_test() {
  h.install_dom()

  use dir_res <- promise.await(file_system.show_directory_picker())
  let assert Ok(root) = dir_res
  use fh_res <- promise.await(file_system.get_file_handle(
    root,
    "data.txt",
    True,
  ))
  let assert Ok(fh) = fh_res

  use writer_res <- promise.await(file_system.create_writable(fh))
  let assert Ok(writer) = writer_res
  use write_res <- promise.await(file_system.write(writer, <<"gleam fs":utf8>>))
  assert write_res == Ok(Nil)
  use close_res <- promise.await(file_system.close(writer))
  assert close_res == Ok(Nil)

  use f_res <- promise.await(file_system.get_file(fh))
  let assert Ok(f) = f_res
  use text <- promise.await(file.text(f))
  assert text == "gleam fs"

  h.restore_dom()
  promise.resolve(Nil)
}

pub fn file_system_pickers_and_errors_test() {
  h.install_dom()

  use open_res <- promise.await(file_system.show_open_file_picker())
  let assert Ok(opened) = open_res
  assert array.size(opened) == 1

  use save_res <- promise.await(file_system.show_save_file_picker())
  let assert Ok(saved) = save_res
  assert file_system.name(saved) == "saved.txt"

  h.set_picker_fails(True)
  use err_res <- promise.await(file_system.show_directory_picker())
  assert case err_res {
    Error(msg) -> string.contains(msg, "Picker cancelled")
    Ok(_) -> False
  }

  h.restore_dom()
  promise.resolve(Nil)
}
