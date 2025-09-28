#import "font.typ": *
#import "utils.typ": *
#import "components.typ": *
#import "enum.typ": *

#let count-header-ascent(top: 3cm, from-top: 2cm, size: size5s) = {
  top - from-top - 1pt - (size * 1.3) // 单倍行距
}
