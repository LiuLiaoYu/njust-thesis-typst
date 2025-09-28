#let wrap-array(ele) = {
  if type(ele) != array { (ele,) } else { ele }
}

// 两个字的名称插入空间隔
#let name-padding(name, pad: " ") = {
  if name.clusters().len() == 2 { return name.clusters().intersperse(pad).join() }
  name
}

// 去除换行符等符号
#let remove-linebreak(content) = {
  if content == [ ] { return "" }
  if type(content) == str { return content.replace(regex("\n| "), "") }
  if content.has("text") { return content.text.replace("\n", "") }
  if content.has("children") {
    return content.children.filter(x => x != linebreak()).map(remove-linebreak).join()
  }
  content
}

// [为什么第一段没有缩进？ | Typst 中文社区导航](https://guide.typst.dev/FAQ/first-line-indent.html)
#let fix-indent(body) = {
  let fakepar = context {
    let b = par(box())
    b
    v(-measure(b + b).height)
  }
  show heading: it => it + fakepar // 标题后缩进
  show math.equation.where(block: true): it => it + fakepar // 公式后缩进
  show figure: it => it + fakepar // 图表后缩进
  show enum.item: it => it + fakepar
  show list.item: it => it + fakepar // 列表后缩进
  body
}


#let is-odd-page() = calc.odd(here().page())
#let is-even-page() = calc.even(here().page())
#let is-first-page() = here().page() == 1
