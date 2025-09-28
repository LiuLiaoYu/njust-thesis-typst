# 南京理工大学学位论文 Typst 模板

## 格式

### 分类号和 UDC

分类号为《中国图书馆分类法》规定的分类编号，UDC为《国际十进分类法》规定的分类编号。

可见[分类号查询 - 学位论文专题 - LibGuides at Southern University of Science and Technology](https://sustech.libguides.com/c.php?g=927975&amp;p=6709389)

例：

分类号：`TP183`(T 工业技术 / TP 自动化技术、计算机技术 / TP1 自动化基础理论 / TP18 人工智能理论 / TP183 人工神经网络与计算)

UDC：`004.8`(人工智能)

### 密级

密级的格式：`{保密级别} ★ {保密期限}`

例：`秘密 ★ 3年`

无保密要求可不填

### 字体

|              |                 |     |
| ------------ | --------------- | --- |
| 楷体         | KaiTi           |     |
| 黑体         | SimHei          |     |
| 宋体         | SimSun          |     |
| 方正魏碑简体 | FZWeiBei-S03S   |     |
| 华文中宋     | STZhongsong     |     |
| Times        | Times New Roman |     |

待完善

## 使用

```shell
typst init "@preview/njust-thesis-typst:0.1.0"
```

### 枚举量

|             |     |
| ----------- | --- |
| thesis-type |     |
|             |     |

## 打印格式

注释以下代码，是奇数页跳转生效

```typst
#show pagebreak.where(to: "odd"): it => { pagebreak(weak: true) }
```

## 已知问题 & 需优化

1. [ ] 代码需重新优化
2. [ ] 中英文文献引用"等"和"et al."无法正确使用 (一种解决方法：<https://typst.dev/guide/FAQ/bib-etal-lang.html>)
