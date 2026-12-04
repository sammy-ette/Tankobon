import gleam/option
import gleam/result
import gleam/string
import plinth/browser/document
import plinth/browser/dom_token_list
import plinth/browser/element
import plinth/javascript/storage

pub type Theme {
  Dark
  Light
  System
}

const storage_key = "tankobon_theme"

pub fn load() -> Theme {
  storage.local()
  |> result.try(fn(stg) { storage.get_item(stg, storage_key) })
  |> result.try(from_string)
  |> result.unwrap(Dark)
}

pub fn save(theme: Theme) -> Nil {
  case storage.local() {
    Ok(stg) -> {
      let _ = storage.set_item(stg, storage_key, to_string(theme))
      Nil
    }
    Error(_) -> Nil
  }
}

fn from_string(value: String) -> Result(Theme, Nil) {
  case value {
    "dark" -> Ok(Dark)
    "light" -> Ok(Light)
    "system" -> Ok(System)
    _ -> Error(Nil)
  }
}

fn to_string(theme: Theme) -> String {
  case theme {
    Dark -> "dark"
    Light -> "light"
    System -> "system"
  }
}

pub fn label(theme: Theme) -> String {
  theme |> to_string |> string.capitalise
}

pub fn cycle(theme: Theme) -> Theme {
  case theme {
    Dark -> Light
    Light -> System
    System -> Dark
  }
}

/// #app ships `dark` in the HTML template; light is the absence of both classes.
pub fn apply(theme: Theme) -> Nil {
  case document.query_selector("#app") {
    Ok(root) -> {
      let class_list = element.class_list(root)
      dom_token_list.toggle(
        class_list,
        "dark",
        force: option.Some(theme == Dark),
      )
      dom_token_list.toggle(
        class_list,
        "system",
        force: option.Some(theme == System),
      )
      Nil
    }
    Error(_) -> Nil
  }
}
