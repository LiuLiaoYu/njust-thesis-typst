// 字号，后缀 s 表示小号
#let size0 = 42pt
#let size0s = 36pt
#let size1 = 26pt
#let size1s = 24pt
#let size2 = 22pt
#let size2s = 18pt
#let size3 = 16pt
#let size3s = 15pt
#let size4 = 14pt
#let size4s = 12pt
#let size5 = 10.5pt
#let size5s = 9pt
#let size6 = 7.5pt
#let size6s = 6.5pt
#let size7 = 5.5pt
#let size8 = 5pt

#let font-set = (
  楷体: ("Times New Roman", "KaiTi"),
  黑体: ("Times New Roman", "SimHei"),
  宋体: ("Times New Roman", "SimSun"),
  魏碑: ("Times New Roman", "FZWeiBei-S03S", "SimSun"), // 方正魏碑简体，可选
  华文中宋: ("Times New Roman", "STZhongsong"), // 可选
  Times: "Times New Roman",
)

// 方便字体设置
#let f(size, font, w: "regular") = (
  size: size,
  font: font,
  weight: w,
)
