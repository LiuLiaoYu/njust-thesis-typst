#import "@preview/cuti:0.2.1": show-cn-fakebold
#show: show-cn-fakebold

#import "@local/njust-thesis-typst:0.1.0": *

#import "@preview/subpar:0.2.0": grid as subfigure

// #import "@preview/i-figured:0.2.4"
// #i-figured.outline()

#show pagebreak.where(to: "odd"): it => { pagebreak(weak: true) }

#let info = (
  分类号: "TP183", // 中图法
  UDC: "004.8",
  密级: "", // "秘密-1" | ("秘密", 1) | [秘密 ★ 1年]; 可使用 classifi-level 枚举量
  标题: [基于浓度扩散模型的\ 活性源石地表骤变预测], // "..." | [...]; 可插入换行控制上下行的断点; 目前最多支持两行标题
  副标题: "", // 同标题，可不填，目前多行标题会和副标题冲突
  作者: "凡明",
  指导教师姓名: (
    "凯尔希-教授",
    "可露希尔-副教授",
    // [#text(..font-supervisor-name)[曼弗雷德] #h(0.5em) 教 授 #text(size: size5)[（卡兹戴尔国防大学）]],
    // (name: "凡明", prof-title: "副教授"),
  ), // "xxx-职称" | (name: xxx, prof-title: 职称, anno: 标注) | [...]; 最多三位，超出需要调整排版
  标题en: "",
  作者en: "Ming Fan",
  指导教师姓名en: ("Kal'tsit", "Closure"), // 统一称 Prof. xxx
  学位类别: "工学硕士",
  学科名称: "源石勘探",
  研究方向: "高浓度源石块域动力模型",
  论文提交时间: datetime(year: 2025, month: 4, day: 1),
  论文类别: thesis-type.硕士, // 使用 thesis-type 枚举量
)



#let page-setting = (
  paper: "a4",
  margin: (top: 3cm, bottom: 2.4cm, inside: 2.5cm, outside: 2.5cm),
)


#set page(..page-setting)
#set text(lang: "zh")


// 封面
#cover-I(info: info)

// 封二(含英文)
#cover-II-page(info: info)

// 书脊(可选，不用则注释掉)
#book-ridge-page(info: info)

// 声明
#declaration-page()


// 正文部分
#show: prelude-content.with(info: info)

= 摘要

= Abstract

= 目录

#let a = [
  #set par(leading: 10pt)
  #outline()
]

#a
// #block(outline())


= 图表目录

// #i-figured.outline()







#show: main-content.with()

= 绪论


== 标题2
== 标题2

=== 标题3


#figure(
  rect(),
  kind: image,
  caption: "方形",
)

#subfigure(
  align: center,
  figure(rect(), caption: [
    An image of the andromeda galaxy.
  ]), <test4-a>,
  figure(
    rect(),
    caption: [
      A sunset illuminating the sky above a mountain range.
    ],
  ),
  <test4-b>,
  columns: (1fr, 1fr),
  caption: [A figure composed of two sub figures.],
  label: <test4>,
)

= 标题1
== 标题2
== 标题2
=== 标题3



#show: finale-content.with()

= 致谢


我想要感谢......

我想要感谢......

我想要感谢......

我想要感谢......



= 参考文献

#bibliography("./reference.bib", full: true)


= 附录

攻读硕士学位期间发表的论文和出版著作情况：

攻读硕士学位期间参加的科学研究情况：

攻读硕士学位期间学术成果获奖情况：

