#import "@local/zsf:0.1.0": *

#newcol()

= PRECEDENCES <ch:precedence>
#idx("Operatorrangfolge")

#tabular(cols: (0.42, 3.5, 0.62), rows: "tight", colsep: "tight", align: center,
  [Prio], [Operatoren], [Assoz.],
  [1], [#raw("::")], [L → R],
  [2], [#raw("a++"), #raw("a--"), #raw("type(a)"), #raw("type{a}"), #raw("a()"), #raw("a[]"), #raw("a.b"), #raw("a->b")], [L → R],
  [3], [#raw("++a"), #raw("--a"), #raw("+a"), #raw("-a"), #raw("!a"), #raw("~a"), #raw("(type)a"), #raw("*a"), #raw("&a"), #raw("sizeof"), #raw("new"), #raw("delete")], [R → L],
  [4], [#raw("a.*b"), #raw("a->*b")], [L → R],
  [5], [#raw("a*b"), #raw("a/b"), #raw("a%b")], [L → R],
  [6], [#raw("a+b"), #raw("a-b")], [L → R],
  [7], [#raw("a<<b"), #raw("a>>b")], [L → R],
  [8], [#raw("a<=>b")], [L → R],
  [9], [#raw("a<b"), #raw("a>b"), #raw("a<=b"), #raw("a>=b")], [L → R],
  [10], [#raw("a==b"), #raw("a!=b")], [L → R],
  [11], [#raw("a&b")], [L → R],
  [12], [#raw("a^b")], [L → R],
  [13], [#raw("a|b")], [L → R],
  [14], [#raw("a&&b")], [L → R],
  [15], [#raw("a||b")], [L → R],
)
