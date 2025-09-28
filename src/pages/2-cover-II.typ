#import "../common/common.typ": *

#let font-1 = f(size2s, font-set.魏碑)
#let font-2 = f(size1s, font-set.黑体, w: "bold")
#let font-3 = f(size2s, font-set.楷体, w: "bold")
#let font-4 = f(size2s, font-set.宋体, w: "bold")

#let font-en-1 = f(size2s, font-set.Times)
#let font-en-2 = f(size2, font-set.Times, w: "bold")
#let font-en-3 = (..f(size2s, font-set.Times), style: "italic")
#let font-en-4 = (..f(size2s, font-set.Times, w: "bold"), style: "italic")


#let parse-supervisor-name(names) = {
  if names == "" or names == none { return "" }
  if names == () { return ("",) }
  if type(names) == str {
    let arr = names.split("-")
    return [#name-padding(arr.at(0)) #h(1em) #name-padding(arr.at(1))]
  }
  if type(names) == dictionary {
    return [
      #name-padding(names.name)
      #h(1em)
      #name-padding(names.prof-title)
      #if "anno" in names.keys() { text(size: size5)[#names.anno] }
    ]
  }
  if type(names) == array { return names.map(parse-supervisor-name) }
  names // type(names) == content
}


#let cover-II(info: (:)) = {
  set align(center)
  set par(leading: 1.2em)
  block(
    height: 100%,
    stack(
      dir: ttb,
      text(..font-1, fixed-width(info.论文类别 + "学位论文", width: 8em)),
      v(1fr),
      text(..font-2, info.标题),
      v(1.5fr),
      text(..font-3)[
        #let supervisors = parse-supervisor-name(wrap-array(info.指导教师姓名))
        #fixed-width("作者", width: 4em)：#info.作者
        // #h(2em)
        #grid(
          columns: (5em, auto),
          align: left,
          rows: size2s,
          // [#fixed-width("作者", width: 4em)：], info.作者,
          // "","",
          "", "",
          "", "",
          [指导教师：], ..supervisors.intersperse(""),
        )
      ],
      v(2fr),
      text(..font-4)[
        #fixed-width("南京理工大学", width: 6em + 5 * 6pt)\
        #display-date-ym(date: info.论文提交时间)
      ],
    ),
  )
}

#let cover-II-en(info: (:)) = {
  set align(center)
  block(
    height: 100%,
    stack(
      dir: ttb,
      // 博士、硕士使用 Dissertation 都可以，美制下硕士使用 Thesis
      // 硕士 Master's Degree
      // 硕专 Professional Master's Degree
      // 博士(不分工程) Ph.D. (Doctor of Philosophy)。工程博士可写作 D.Eng. (Doctor of Engineering)
      text(..font-en-1, thesis-degree.at(info.论文类别) + " Dissertation"),
      v(1.5fr),
      text(..font-en-2, info.标题en),
      v(0.5fr),
      [#text(..font-en-3, "By") \ #text(..font-en-4, info.作者en)],
      v(1fr),
      // 不论正副职称，可以统一称 Prof.
      grid(
        columns: 2,
        rows: font-en-3.size,
        align: left,
        text(..font-en-3, "Supervised by "),
        ..wrap-array(info.指导教师姓名en).map(x => text(..font-en-3, "Prof. ") + text(..font-en-4, x)).intersperse("").flatten(),
      ),
      v(4fr),
      text(..font-en-1)[
        Nanjing University of Science & Technology\
        #display-date-ym-en(date: info.论文提交时间)
      ],
    ),
  )
}

#let cover-II-page(info: (:)) = {
  pagebreak(to: "odd", weak: true)
  cover-II(info: info)
  pagebreak(to: "odd", weak: true)
  cover-II-en(info: info)
}
