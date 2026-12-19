#import "deps.typ": marginalia, zebraw
#import marginalia: note as margin-note
#import zebraw: zebraw

// HTML export drops pad and rect, contents included, so indented and boxed use
// styled divs there.
#let indented(body) = context if target() == "html" {
  html.elem("div", attrs: (style: "margin: .5em 2em"), body)
} else {
  pad(left: 2em, top: .5em, bottom: .5em, right: 2em, body)
}

#let colored-math(display: true, fill: none, body) = text(fill: fill, if display { [$ #body $] } else { [$#body$] })
#let mblue = colored-math.with(fill: color.rgb("#0000FB"))
#let mred = colored-math.with(fill: color.rgb("#FF0800"))
#let mpurple = colored-math.with(fill: purple)

#let todo(note) = margin-note(numbering: none, block-style: (fill: yellow.lighten(75%), inset: 4pt, stroke: gray), {
  set text(size: 10pt)
  set par(justify: false)
  [TODO: #note]
})

#let boxed(display: true, body) = context {
  // Don't use $ body $; package intextual messes with display equations.
  let equation = if display { $std.math.display(body)$ } else { $#body$ }
  if target() == "html" {
    let padding = if display { "8pt 5pt" } else { "5pt" }
    let style = "width: fit-content; max-width: 100%; overflow-x: auto; margin: .5em 0; border: 1px solid; padding: " + padding
    html.elem("div", attrs: (style: style), equation)
  } else if display {
    rect(equation, inset: (top: 8pt, bottom: 8pt))
  } else {
    rect(equation)
  }
}

// dots
#let cdot = $dot.op$
#let cdots = math.class("relation", $dot thin dot thin dot$) // more spaced
#let vdots = $dots.v$
#let ddots = $dots.down$
#let vdotswithin(body) = context {
  let vdots-size = measure(vdots)
  let body-size = measure(body)
  place(
    center + horizon,
    dx: body-size.width / 2,
    dy: body-size.height / 2 - vdots-size.height / 2,
  )[#vdots]
}

// set operations
#let notin = sym.in.not
#let cap = sym.inter
#let bigcap = sym.inter.big
#let cup = sym.union
#let bigcup = sym.union.big
#let subseteq = sym.subset.eq
#let supseteq = sym.supset.eq
#let subsetneq = sym.subset.neq
#let oplus = sym.plus.o
#let setminus = sym.without

// integration and differentiation
#let int = math.integral
#let dx = $dif x$
#let dy = $dif y$
#let dz = $dif z$
#let ds = $dif s$
#let dt = $dif t$
#let du = $dif u$

#let num-regex = regex("^-?\d+$")
#let dvpdv(deg: none, dsym: none, ..sink) = {
  let args = sink.pos()
  assert(args.len() >= 1)
  let (y, xs) = if args.len() == 1 {
    (none, (args.at(0),))
  } else {
    (args.at(0), args.slice(1))
  }
  let resolved-deg = if deg != none {
    deg
  } else {
    let inferred-degree = 0
    for x in xs {
      if type(x) == content and x.func() == math.attach and x.has("t") {
        let exponent = x.t
        if type(exponent) == content and exponent.has("text") {
          if (exponent.text.contains(num-regex)) {
            inferred-degree += int(exponent.text)
          }
        } else {
          assert("could not infer degree; provide one explicitly")
        }
      } else {
        inferred-degree += 1
      }
    }
    inferred-degree
  }

  let xs-display = xs.map(x => $#dsym#x$).join()
  if resolved-deg == 1 {
    $(#dsym#y)/#xs-display$
  } else {
    $(#dsym^#resolved-deg#y)/#xs-display$
  }
}

#let dv = dvpdv.with(dsym: math.dif)
#let pdv = dvpdv.with(dsym: math.partial)

#let evaluated(expr, size: 100%) = $lr(#expr|, size: #size)$

// arrows
#let forward = [($==>$)]
#let backward = [($<==$)]
#let implies = $==>$
#let impliedby = $<==$
#let iff = $<==>$

// operators
#let cong = sym.tilde.equiv
#let sim = sym.tilde.op
#let to = sym.arrow
#let prod = sym.product
#let pm = sym.plus.minus

#let big(it) = math.lr(it, size: 125%)
#let Big(it) = math.lr(it, size: 150%)
#let smallskip = v(3pt)
#let medskip = v(6pt)
#let bigskip = v(12pt)
#let qquad = $wide$

// small matrix
#let smat = math.mat.with(column-gap: 0% + 0.5em, row-gap: 0% + 0.2em)
#let svec = math.vec.with(gap: 0% + 0.2em)
