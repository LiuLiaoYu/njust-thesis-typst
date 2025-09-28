

#let page-setting = (
  paper: "a4",
  margin: (top: 3cm, bottom: 2.4cm, inside: 3cm, outside: 2.5cm),
)

#let odd-page-margin(margin) = {
  margin.insert("left", margin.remove("inside"))
  margin.insert("right", margin.remove("outside"))
  return margin
}


#let even-page-margin(margin) = {
  margin.insert("left", margin.remove("outside"))
  margin.insert("right", margin.remove("inside"))
  return margin
}

// #let auto-odd-pagebreak(page: (), print: false) = {
//   if print {
//     pagebreak(to: "odd", weak: true)
//   } else {
//     set page(margin: odd-page-margin(page.margin))
//     pagebreak(weak: true)
//   }
// }

// #odd-page-margin(margin: page-setting.margin)
// #page-setting.margin
// #set page(
//   margin: (inside: 3cm, outside: 2.5cm, top: 3cm, bottom: 2.4cm),
//   numbering: "1",
// )


#show pagebreak.where(to: "odd", weak: true): it => [
  #counter(page).step()
  #context counter(page).at(here())
  // #pagebreak()
  // #show: page.with(margin: (left: 6cm, top: 10cm))
]

// set page(margin: (left: 6cm, top: 10cm))
// set page(margin: (left: 6em, top: 10em))
//   show: page.with(margin: (left: 6cm, top: 10cm))
//   // pagebreak(weak: true)
//   // counter().step()
//   // pagebreak()
//   // pagebreak()
//   // [12312]
//   [#it]
// }


// #pagebreak(to: "odd", weak: true)
// #box(width: 100%, height: 100%, stroke: 1pt)

// #set page(margin: odd-page-margin(page-setting.margin))
// #set page(margin: (left: 6cm, top: 10cm))
#pagebreak(to: "odd", weak: true)
#box(width: 100%, height: 100%, stroke: 1pt)
#box(width: 100%, height: 100%, stroke: 1pt)
// #box(width: 100%, height: 100%, stroke: 1pt)
// 123