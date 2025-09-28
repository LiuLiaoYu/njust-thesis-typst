#import "../common/common.typ": *
#import "@preview/hydra:0.5.1": hydra
#import "@preview/i-figured:0.2.4": show-figure

#let font-main = f(size4s, font-set.宋体)
#let font-header = f(size5s, font-set.宋体)
#let font-heading-center = f(size3, font-set.宋体, w: "bold")

#let font-index-1 = f(size4, font-set.宋体, w: "bold")
#let font-index-2 = f(size4s, font-set.宋体)

#let font-heading-1 = f(size3s, font-set.宋体, w: "bold")
#let font-heading-2 = f(size4, font-set.宋体, w: "bold")
#let font-heading-3 = f(size4s, font-set.宋体, w: "bold")


#let heading-replace(body) = {
  for ele in body.children {
    if ele.func() == heading {
      let len = ele.body.text.clusters().len()
      let y = if len < 4 and len > 1 {
        fixed-width(ele.body.text, width: 4em)
      } else {
        ele.body.text
      }

      if ele.body.text.ends-with("目录") {
        heading(y, outlined: false)
        // set par(leading: 20pt - 10pt)
        // outline()
      } else {
        heading(y)
      }
    } else {
      ele
    }
  }
}

#let to-tight-string(content) = {
  if content == none {
    return ""
  }
  if content.func() == box {
    return [#content.body.children.filter(x => type(x) != fraction).join()]
  }
  content
}


#let prelude-content(info: (:), body) = context {
  // 页码
  pagebreak(to: "odd", weak: true)
  counter(page).update(num => 1)

  // 页眉
  set page(
    header: context if is-odd-page() {
      word-header-bar("硕士学位论文", "", remove-linebreak(info.标题), font-style: font-header)
    } else {
      word-header-bar(to-tight-string(hydra(1)), "", "硕士学位论文", font-style: font-header)
    },
    header-ascent: count-header-ascent(top: 3cm, from-top: 2cm, size: font-header.size),
  )

  // 页脚-罗马数字页码
  set page(
    footer: context if is-odd-page() {
      align(right)[#counter(page).display("I")]
    } else {
      align(left)[#counter(page).display("I")]
    },
    footer-descent: 0.3 * size5s,
    numbering: "I",
  )

  // heading
  show heading.where(level: 1, numbering: none): it => {
    pagebreak(to: "odd", weak: true)
    set block(below: 18pt, above: 18pt, height: 20pt)
    align(center, text(..font-heading-center, it))
  }

  // 目录样式

  set outline(title: none, depth: 3, indent: size4s * 1.5)
  show outline.entry.where(level: 1): it => text(..font-index-1, it)
  show outline.entry: it => text(..font-index-2, it)

  // context problem?
  show outline: it => {
    set par(leading: 20pt - size4s)
    { it }
  }
  // show outline: it => {
  //   it
  // }

  set text(..font-main)
  let line-spacing = 20pt - measure("高").height
  set par(first-line-indent: 2em, leading: line-spacing, spacing: line-spacing)

  show figure: show-figure.with(numbering: "1-1")
  show figure.where(kind: image): set figure(supplement: "图")
  show: fix-indent.with()
  show: heading-replace.with()


  body
}


#let main-content(body) = {
  pagebreak(to: "odd", weak: true)
  counter(page).update(n => 1)

  // 页脚-数字页码
  set page(
    footer: context if is-odd-page() {
      align(right)[\- #counter(page).display("1") -]
    } else {
      align(left)[\- #counter(page).display("1") -]
    },
    numbering: "1",
    footer-descent: 0.3 * size5s,
  )

  // heading 编号
  set heading(numbering: "1.1")
  show heading.where(level: 1): set block(below: 18pt * 0.7, above: 18pt * 1.3, height: 20pt)
  show heading.where(level: 2): set block(below: 12pt * 0.7, above: 12pt * 1.3, height: 20pt)
  show heading.where(level: 3): set block(below: 6pt * 0.7, above: 6pt * 1.3, height: 20pt)


  body
}


#let finale-content(body) = {
  set heading(numbering: none)
  show heading.where(level: 1, numbering: none): it => {
    // pagebreak(weak: true)
    set block(below: 18pt, above: 18pt)
    align(center, text(..font-heading-center, it))
  }

  set bibliography(style: "gb-7714-2015-numeric", title: none)

  show: heading-replace.with()

  body
}

