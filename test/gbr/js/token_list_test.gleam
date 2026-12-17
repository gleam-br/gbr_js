import gleam/javascript/array
import gleam/option.{None, Some}

import gbr/js/document
import gbr/js/element
import gbr/js/test_harness as h
import gbr/js/token_list

pub fn token_list_operations_test() {
  h.install_dom()

  let el = document.create_element("div")
  let list = element.class_list(el)

  token_list.add(list, array.from_list(["a", "b"]))
  token_list.add_one(list, "c")
  assert h.class_list_contains(list, "a") == True
  assert h.class_list_contains(list, "b") == True
  assert h.class_list_contains(list, "c") == True

  token_list.remove(list, array.from_list(["a"]))
  token_list.remove_one(list, "b")
  assert h.class_list_contains(list, "a") == False
  assert h.class_list_contains(list, "b") == False

  assert token_list.toggle(list, "dark", None) == True
  assert token_list.toggle(list, "dark", None) == False
  assert token_list.toggle(list, "dark", Some(True)) == True
  assert token_list.toggle(list, "dark", Some(True)) == True
  assert token_list.toggle(list, "dark", Some(False)) == False

  assert token_list.replace(list, "c", "d") == True
  assert h.class_list_contains(list, "d") == True
  assert token_list.replace(list, "missing", "x") == False

  h.restore_dom()
}
