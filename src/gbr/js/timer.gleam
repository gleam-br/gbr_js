//// GBR: Javascript Timer com limepeza de `TimerID`.

import gleam/int
import gleam/list

/// Fila opaca imutável de notificações `Toast` (máximo de 5 itens).
pub opaque type Model(timer) {
  Model(
    max: Int,
    prefix: String,
    next_identifier: Int,
    items: List(Timer(timer)),
  )
}

/// Notificação temporária vinculada a um identificador e `timer_id` único.
pub opaque type Timer(timer) {
  Timer(identifier: Int, timer_id: String, timer: timer)
}

/// Cria uma nova fila vazia de notificações `Toast`.
pub fn new(prefix, items max) -> Model(timer) {
  Model(prefix:, max:, items: [], next_identifier: 1)
}

/// Constrói o `timer_id` determinístico para um identificador numérico.
pub fn timer_id_for(model, identifier) -> String {
  let Model(prefix:, ..) = model

  prefix <> int.to_string(identifier)
}

/// Retorna a lista ordenada de itens ativos (do mais recente ao mais antigo).
pub fn to_list(model: Model(timer)) -> List(Timer(timer)) {
  let Model(items:, ..) = model
  items
}

/// Retorna a quantidade de itens ativos na fila.
pub fn length(model: Model(timer)) -> Int {
  let Model(items:, ..) = model
  list.length(items)
}

/// Informa se não há itens ativos na fila.
pub fn is_empty(model: Model(timer)) -> Bool {
  let Model(items:, ..) = model
  list.is_empty(items)
}

/// Insere um novo `Toast` no topo e cancela timers excedentes acima de 5 itens.
pub fn push(
  model: Model(timer),
  timer: timer,
) -> #(Model(timer), Timer(timer)) {
  let Model(max:, items:, next_identifier:, ..) = model

  let identifier = next_identifier
  let next_identifier = identifier + 1
  let timer_id = timer_id_for(model, identifier)
  let timer = Timer(identifier:, timer_id:, timer:)
  let #(kept, evicted) = list.split([timer, ..items], max)
  let Nil =
    evicted
    |> list.map(fn(removed) { removed.timer_id })
    |> list.each(clear_timeout)

  #(Model(..model, next_identifier:, items: kept), timer)
}

/// Remove o `Toast` com `identifier` e cancela imediatamente seu `timer_id`.
pub fn clear(model: Model(timer), identifier: Int) -> Model(timer) {
  let Model(items:, ..) = model

  let #(removed_items, items) =
    list.partition(items, fn(item) { item.identifier == identifier })
  let Nil =
    removed_items
    |> list.map(fn(removed) { removed.timer_id })
    |> list.each(clear_timeout)

  Model(..model, items:)
}

/// Cancela os timers de todos os `Toast`s ativos e esvazia a fila.
pub fn clear_all(model: Model(timer)) -> Model(timer) {
  let Model(items:, ..) = model

  let Nil =
    items
    |> list.map(fn(item) { item.timer_id })
    |> list.each(clear_timeout)

  Model(..model, items: [])
}

/// Agenda timer nomeado com substituição idempotente por `timer_id`.
@external(javascript, "../../internal/javascript_ffi.mjs", "setTimeout")
pub fn set_timeout(timer_id: String, delay: Int, callback: callback) -> Nil

@external(javascript, "./internal/timer.ffi.mjs", "clearTimeout")
pub fn clear_timeout(timer_id: String) -> Nil

/// Informa se existe timer ativo com `timer_id`.
@external(javascript, "../../internal/javascript_ffi.mjs", "hasTimer")
pub fn has_timer(timer_id: String) -> Bool
