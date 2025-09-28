#import "../common/common.typ": *

#show "——": text(top-edge: "x-height", "——")

#let pattern-1 = regex(`[-a-zA-Z\d]{2,}|——`.text)

#let split-content(content) = {
  if content == [ ] { return " " }
  if type(content) == str { return content }
  if content.has("text") { return content.text }
  if content.has("children") { return content.children.map(split-content) }
  if content.has("body") { split-content(content.body) }
  return content
}

#let split-brick(content) = {
  wrap-array(split-content(content))
    .map(x => {
      if type(x) == str {
        let arr = ()
        let start = 0
        for match in x.matches(pattern-1) {
          if match.start > start {
            arr.push(x.slice(start, match.start).clusters())
          }
          arr.push(match.text)
          start = match.end
        }
        arr.push(x.slice(start).clusters())
        return arr.flatten().filter(x => x.match(regex("^ *$")) == none)
      }
      return x
    })
    .flatten()
}

#let rotate-box(deg: 90deg, body) = context {
  let w = measure(body).width
  let b = box(align(center + horizon, body), height: w, width: w)
  return rotate(deg, b, origin: center + horizon)
}

#let rotate-content(body, spacing: 6pt) = {
  let bricks = split-brick(body).map(x => {
    if type(x) == str and x.match(pattern-1) != none or type(x) == content {
      return rotate-box(x)
    }
    return x
  })
  box(align(center, stack(dir: ttb, ..bricks, spacing: spacing)), width: 1em)
}

#let book-ridge-page(info: (:), size: size4s, spacing: 6pt) = {
  pagebreak(to: "odd", weak: true)
  set text(..f(size, font-set.楷体))
  set align(center)
  stack(
    dir: ttb,
    rotate-content(remove-linebreak(info.标题), spacing: spacing),
    1fr,
    rotate-content("南京理工大学", spacing: spacing),
  )
}

// example
// #let k = [$Gamma(x)=0$ Riemann Hypothesis #"AlTi合金3-用高温 —— 抗氧化涂层" $"Ti"_2"Al"_3$ 工艺、结构与性能研究1]
// #rotate-content(k)

