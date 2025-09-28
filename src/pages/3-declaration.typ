#import "../common/common.typ": *

#let font-1 = f(size3, font-set.宋体, w: "bold")
#let font-2 = f(size4, font-set.宋体)

#let declaration-page() = {
  pagebreak(to: "odd", weak: true)
  set text(..font-2)

  show "，": box("，", width: 1em)
  show "。": box("。", width: 1em)

  let signature-line = grid(
    columns: (auto, 6em, auto),
    column-gutter: (0pt, 6.25em),
    inset: (bottom: 0.1em),
    "研究生签名： ", [], [年#h(1em)月#h(1em)日],
    grid.hline(start: 1, end: 2, stroke: 0.5pt),
  )

  context {
    set par(
      justify: true,
      first-line-indent: 2em,
      leading: 31.2pt - measure("高").height,
    )

    v(31.2pt - 1.4em)
    align(center)[#text(..font-1)[#fixed-width("声明", width: 3em)]]
    [本学位论文是我在导师的指导下取得的研究成果，尽我所知，在本学位论文中，除了加以标注和致谢的部分外，不包含其他人已经发表或公布过的研究成果，也不包含我为获得任何教育机构的学位或学历而使用过的材料。与我一同工作的同事对本学位论文做出的贡献均已在论文中作了明确的说明。]
    v(31.2pt + 0.3em)
    signature-line

    v(31.2pt * 3 + 0.3em)
    align(center)[#text(..font-1)[学位论文使用授权声明]]
    v(31.2pt)
    [南京理工大学有权保存本学位论文的电子和纸质文档，可以借阅或上网公布本学位论文的部分或全部内容，可以向有关部门或机构送交并授权其保存、借阅或上网公布本学位论文的部分或全部内容。对于保密论文，按保密的有关规定和程序处理。]
    v(31.2pt * 2 + 0.3em)
    signature-line
  }
}
