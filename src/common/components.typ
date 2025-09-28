// reference: https://typst.dev/guide/FAQ/character-intersperse.html
#let fixed-width(str, width: auto) = {
  box(width: width, stack(dir: ltr, ..str.clusters().intersperse(1fr)))
  // block(width: width, body + linebreak(justify: true))
}

// reference: https://typst.dev/guide/FAQ/text-shadow.html
#let shadowed-text(shadow-color: "#c0c0c0", offset: (0.05em, 0.05em), it) = {
  box(
    stack(
      dir: ltr,
      spacing: 0pt,
      place(
        dx: offset.at(0),
        dy: offset.at(1),
        text(fill: rgb(shadow-color))[#it],
      ),
      text[#it],
      // context 0.01em.to-absolute(),
    ),
  )
}


#let word-header-bar(
  left-side,
  center-side,
  right-side,
  font-style: (),
  underline: true,
) = {
  let underline_ = line(start: (0% - 1.5pt, 0%), end: (100% + 1.5pt, 0%), stroke: 0.5pt) // 下划线左右各出 1.5pt
  // 默认的基线对齐，单倍行距
  set text(..font-style)
  grid(
    // columns: (1fr,) * 3,
    columns: 3,
    align: (left, center, right),
    inset: (x, y) => if y == 0 { (x: 0pt, bottom: 0.3 * font-style.size + 1pt) } else { 0pt },
    stroke: none,
    left-side, center-side, right-side,
    if underline { grid.cell(colspan: 3, underline_) },
  )
}

#let display-date-ym(date: datetime.today()) = {
  date.display("[year] 年 [month padding:none] 月")
}

#let display-date-ym-en(date: datetime.today()) = {
  date.display("[month repr:long], [year]")
}



