#import "../common/common.typ": *

#let font-header-footer = f(size5, font-set.宋体)
#let font-degree = f(32pt, font-set.楷体, w: "bold")

#let font-title = f(size1s, font-set.黑体, w: "bold")
#let font-sub-title = f(size2, font-set.黑体, w: "bold")
#let font-author = f(size2s, font-set.楷体, w: "bold")

#let font-item-key = f(size4, font-set.宋体, w: "bold")
#let font-item-value = f(size4, font-set.楷体, w: "bold")
#let font-supervisor-name = f(size3, font-set.楷体, w: "bold")


#let parse-classifi-level(level) = {
  if level == "" { return "" }
  if type(level) == content { return level }
  if type(level) == str {
    let arr = level.split("-")
    return [#arr.at(0) ★ #arr.at(1) 年]
  }
  if type(level) == array { return [#level.at(0) ★ #level.at(1) 年] }
  level
}


#let parse-supervisor-name(names) = {
  if names == "" or names == none { return "" }
  if names == () { return ("",) }
  if type(names) == str {
    let arr = names.split("-")
    return [#text(..font-supervisor-name, name-padding(arr.at(0))) #h(1em) #name-padding(arr.at(1))]
  }
  if type(names) == dictionary {
    return [
      #text(..font-supervisor-name, name-padding(names.name))
      #h(1em)
      #name-padding(names.prof-title)
      #if "anno" in names.keys() { text(size: size5)[#names.anno] }
    ]
  }
  if type(names) == array { return names.map(parse-supervisor-name) }
  names // type(names) == content
}


#let head-entries(info: (:)) = {
  set text(..font-header-footer)
  grid(
    columns: (auto, 9.5em, auto, 9.5em),
    rows: 20pt,
    align: (bottom + left, bottom + center),
    inset: (bottom: 2pt),
    column-gutter: (0pt, 33%, 0pt),
    stroke: (x, y) => if calc.odd(x) and x + y < 4 { (bottom: 0.5pt) } else { (:) },
    [分类号], [#info.分类号], [密级], [#parse-classifi-level(info.密级)],
    [UDC#super(text(font: font-set.华文中宋, "注1"))], [#info.UDC],
  )
}

#let title(info: (:)) = {
  show grid.cell.where(y: 0): set text(..font-title)
  show grid.cell.where(y: 1): set text(..font-sub-title)
  set par(leading: size2 * 1.3)
  grid(
    columns: (90%,),
    rows: (size1s * 1.3, size2 * 1.3),
    row-gutter: 20pt - 2pt * 2,
    inset: 0.3em,
    stroke: (bottom: 0.5pt),
    [#info.标题],
    [#info.副标题],
  )
  v(2pt)
  text(..f(size4s, font-set.宋体), "（题名和副题名）")
}

#let author(info: (:)) = {
  grid(
    columns: (33%,),
    rows: size2s,
    inset: (bottom: 0.1em),
    stroke: (x, y) => if y < 1 { (bottom: 0.5pt) } else { (:) },
    text(..font-author, info.作者),
  )
  v(2pt)
  text(..f(size4s, font-set.宋体), "（作者姓名）")
}

#let entries(
  info: (:),
  keep-supervisor-empty: true,
  entry-align: center,
  entry-underline-width: 19em,
  entry-left-padding: 3em,
) = {
  set text(..font-item-key)
  show grid.cell.where(x: 2): set text(..font-item-value)

  let supervisors = parse-supervisor-name(wrap-array(info.指导教师姓名))
  if supervisors.len() <= 1 and keep-supervisor-empty {
    supervisors.push("")
  }
  let w = if entry-align == left { entry-left-padding } else { 0em }
  grid(
    columns: (6em, w, entry-underline-width - w),
    rows: 28pt,
    align: (x, y) => if x == 0 { bottom } else if y < supervisors.len() { bottom + entry-align } else { bottom + entry-align },
    inset: (bottom: 2pt),
    column-gutter: (0.5em, 0em),
    stroke: (x, y) => (bottom: if x > 0 { 1pt } else { 0pt }),
    fixed-width("指导教师姓名"), ..supervisors.map(x => ("", "", [#h(0em)#x])).flatten().slice(1),
    fixed-width("学位类别"), [], [#info.学位类别],
    fixed-width("学科名称"), [], [#info.学科名称],
    fixed-width("研究方向"), [], [#info.研究方向],
    fixed-width("论文提交时间"), [], [#display-date-ym(date: info.论文提交时间)],
  )
}

#let cover-I(
  info: (:),
) = {
  pagebreak(to: "odd", weak: true)
  // set text(top-edge: "ascender", bottom-edge: "descender")
  set par(spacing: 2pt)
  set align(center)

  v(-2pt)
  // 头部编号
  head-entries(info: info)
  v(size1)
  // 图片
  image("../res/njust.jpg", width: 12.52cm)
  v(10pt)
  // 论文字样
  text(..font-degree, fixed-width(info.论文类别 + "学位论文", width: 62%))
  v(48pt)
  // 标题和副标题
  title(info: info)
  v(18pt + 20pt + 2pt * 2)
  // 作者
  author(info: info)
  v(20pt * 2 + 2pt * 3)
  entries(info: info)
  v(40pt)
  align(left, text(..font-header-footer)[#h(0.5em)注1：注明《国际十进分类法UDC》的类号。])
}
