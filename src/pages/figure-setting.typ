// #import "./4-thesis-body.typ": *
#import "../template/components/components.typ": *


#let heading1-center-font = (
  size: word-font-size.size3,
  font: ("Times New Roman", "SimSun"),
  weight: "bold",
)

#let heading1-center(body) = {
  set text(
    ..heading1-center-font,
    top-edge: "ascender",
    bottom-edge: "descender",
  )
  // v(18pt)
  align(center, heading(body, level: 1, numbering: none))
  // v(18pt)
}


#show: reference-setting.with(bibs: "../reference.bib")

#pagebreak(weak: true)
#heading1-center(fixed-width("参考文献", width: 4em))
#bibliography(
  "./reference.bib",
  style: "gb-7714-2015-numeric",
  title: none,
  full: true,
)


#show: main.with()


= 参考文献