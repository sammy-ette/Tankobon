import lustre/attribute
import lustre/element
import lustre/element/html

fn render(
  children: List(element.Element(msg)),
  attrs: List(attribute.Attribute(msg)),
) -> element.Element(msg) {
  html.button(
    [
      attribute.class(
        "outline-none transition-all duration-200 active:not-disabled:scale-[95%] rounded-lg text-sm disabled:opacity-40 disabled:cursor-not-allowed",
      ),
      ..attrs
    ],
    children,
  )
}

pub fn button(
  label: String,
  attrs: List(attribute.Attribute(msg)),
) -> element.Element(msg) {
  render([element.text(label)], [attribute.class("px-4 py-2"), ..attrs])
}

pub fn icon(
  icon_class: String,
  attrs: List(attribute.Attribute(msg)),
) -> element.Element(msg) {
  render(
    [
      html.i(
        [attribute.class("leading-none text-2xl"), attribute.class(icon_class)],
        [],
      ),
    ],
    [attribute.class("inline-flex items-center justify-center"), ..attrs],
  )
}

pub fn icon_label(
  icon_class: String,
  label: String,
  attrs: List(attribute.Attribute(msg)),
) -> element.Element(msg) {
  render(
    [
      html.i([attribute.class("leading-none " <> icon_class)], []),
      element.text(label),
    ],
    [attribute.class("inline-flex items-center gap-1.5 px-3 py-2"), ..attrs],
  )
}

pub fn primary() -> attribute.Attribute(msg) {
  attribute.class("bg-pink-600 hover:not-disabled:bg-pink-700 text-white")
}

pub fn secondary() -> attribute.Attribute(msg) {
  attribute.class(
    "bg-zinc-200 hover:not-disabled:bg-zinc-300 dark:bg-zinc-800 dark:hover:not-disabled:bg-zinc-700",
  )
}

pub fn ghost() -> attribute.Attribute(msg) {
  attribute.class(
    "text-zinc-600 hover:text-zinc-900 dark:text-zinc-400 dark:hover:text-white",
  )
}

pub fn danger() -> attribute.Attribute(msg) {
  attribute.class(
    "border border-red-500 text-red-600 hover:not-disabled:bg-red-50 dark:text-red-500 dark:hover:not-disabled:bg-red-500/10 font-bold",
  )
}
