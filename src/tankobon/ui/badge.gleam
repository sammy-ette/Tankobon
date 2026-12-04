import lustre/attribute
import lustre/element
import lustre/element/html
import tankobon/ui/palette

pub fn badge(
  label: String,
  attrs: List(attribute.Attribute(msg)),
) -> element.Element(msg) {
  html.span(
    [
      attribute.class("px-2 py-1 rounded text-xs font-normal flex-shrink-0"),
      ..attrs
    ],
    [element.text(label)],
  )
}

pub fn pending() -> attribute.Attribute(msg) {
  attribute.class(
    "bg-zinc-300 text-zinc-700 dark:bg-zinc-700 dark:text-zinc-300",
  )
}

pub fn running() -> attribute.Attribute(msg) {
  attribute.class(palette.info)
}

pub fn completed() -> attribute.Attribute(msg) {
  attribute.class(palette.success)
}

pub fn failed() -> attribute.Attribute(msg) {
  attribute.class(palette.error)
}

pub fn warning() -> attribute.Attribute(msg) {
  attribute.class(palette.warn)
}

pub fn processing() -> attribute.Attribute(msg) {
  attribute.class(palette.purple)
}
