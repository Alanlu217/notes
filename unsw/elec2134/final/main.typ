#set document(title: "Circuit Analysis Revision Sheet")
#set page(paper: "a4", margin: (x: 1.6cm, y: 1.6cm), numbering: "1")
#set text(size: 9.5pt)
#set par(leading: 0.6em)
#set heading(numbering: "1.")
#set table(
  inset: 5pt,
  stroke: 0.5pt + luma(180),
  fill: (_, y) => if y == 0 { luma(228) },
)
#show heading.where(level: 1): it => context {
  let skip = query(<nobreak>).any(h => h.location() == it.location())
  if not skip { pagebreak(weak: true) }
  block(
    above: 1.3em,
    below: 0.7em,
    fill: rgb("#e8eef7"),
    inset: 5pt,
    radius: 2pt,
    width: 100%,
    it,
  )
}
#show heading.where(level: 2): set text(size: 10.5pt)

#let key(body) = block(
  fill: luma(244),
  stroke: 0.5pt + luma(190),
  inset: 7pt,
  radius: 3pt,
  width: 100%,
  body,
)

#import "@preview/cetz:0.3.4": canvas, draw
#import "@preview/cetz-plot:0.1.1": plot

#set figure(gap: 0.7em)
#show figure.caption: set text(size: 8.5pt)

#let col-v = rgb("#1f5fa8")
#let col-i = rgb("#c0392b")
#let col-g = rgb("#2e8b57")
#let col-o = rgb("#d68910")
#let wire = 0.9pt + black

// ---------- drawing helpers ----------
#let lab(p, body, anchor: "center") = draw.content(p, text(size: 8.5pt, body), anchor: anchor, padding: 0.05)

#let arc-at(c, r, a0, a1, ..args) = draw.arc(
  (c.at(0) + r * calc.cos(a0), c.at(1) + r * calc.sin(a0)),
  start: a0,
  stop: a1,
  radius: r,
  ..args,
)

#let arr(a, b, c: black, w: 1pt) = draw.line(a, b, stroke: c + w, mark: (end: "stealth", fill: c, scale: 0.7))

#let dbl-arr(a, b, c: black, w: 0.8pt) = draw.line(a, b, stroke: c + w, mark: (
  start: "stealth",
  end: "stealth",
  fill: c,
  scale: 0.6,
))

#let wr(..pts) = draw.line(..pts, stroke: wire)

#let jdot(p) = draw.circle(p, radius: 0.05, fill: black, stroke: none)

#let term(p) = draw.circle(p, radius: 0.06, fill: white, stroke: 0.8pt)

// two-terminal symbols, drawn along local +x
#let s-res(p, ang: 0deg) = draw.group({
  draw.translate(p)
  draw.rotate(ang)
  draw.line((0, 0), (0.2, 0), (0.3, 0.16), (0.45, -0.16), (0.6, 0.16), (0.75, -0.16), (0.9, 0.16), (1.0, 0), (1.2, 0))
})

// length = 0.4 + 0.2 n
#let s-ind(p, ang: 0deg, n: 4) = draw.group({
  draw.translate(p)
  draw.rotate(ang)
  draw.line((0, 0), (0.2, 0))
  for i in range(n) {
    draw.arc((0.2 + i * 0.2, 0), start: 180deg, delta: -180deg, radius: 0.1)
  }
  draw.line((0.2 + n * 0.2, 0), (0.4 + n * 0.2, 0))
})

#let s-cap(p, ang: 0deg) = draw.group({
  draw.translate(p)
  draw.rotate(ang)
  draw.line((0, 0), (0.5, 0))
  draw.line((0.5, -0.28), (0.5, 0.28), stroke: 1.4pt)
  draw.line((0.7, -0.28), (0.7, 0.28), stroke: 1.4pt)
  draw.line((0.7, 0), (1.2, 0))
})

#let s-src(p, ang: 0deg) = draw.group({
  draw.translate(p)
  draw.rotate(ang)
  draw.line((0, 0), (0.3, 0))
  draw.circle((0.6, 0), radius: 0.3, fill: white)
  draw.line((0.9, 0), (1.2, 0))
})

#let s-box(p, ang: 0deg) = draw.group({
  draw.translate(p)
  draw.rotate(ang)
  draw.line((0, 0), (0.2, 0))
  draw.rect((0.2, -0.17), (1.0, 0.17), fill: white)
  draw.line((1.0, 0), (1.2, 0))
})

// =====================================================
// 1. AC THEORY
// =====================================================
#let fig-phasors() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    // phasor diagram
    line((-0.4, 0), (4.4, 0), stroke: 0.6pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
    line((0, -1.9), (0, 2.4), stroke: 0.6pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
    lab((4.6, -0.25), [Re])
    lab((0.35, 2.5), [Im])
    arr((0, 0), (3.2, 1.17), c: col-v, w: 1.6pt)
    lab((3.5, 1.45), $bold(V)$)
    arr((0, 0), (2.25, -1.3), c: col-i, w: 1.6pt)
    lab((2.6, -1.6), $bold(I)$)
    arc-at((0, 0), 1.1, -30deg, 20deg, stroke: 0.8pt)
    lab((1.5, -0.1), $theta$)
    lab((2.0, -2.35), [inductive load: $I$ lags $V$])

    // impedance triangle
    line((6.6, -1), (9.8, -1), stroke: col-v + 1.4pt)
    line((9.8, -1), (9.8, 1.1), stroke: col-g + 1.4pt)
    line((6.6, -1), (9.8, 1.1), stroke: col-i + 1.4pt)
    rect((9.6, -1), (9.8, -0.8), stroke: 0.6pt)
    lab((8.2, -1.35), $R$)
    lab((10.15, 0.05), $X$)
    lab((7.9, 0.45), $abs(Z)$)
    arc-at((6.6, -1), 0.9, 0deg, 33deg, stroke: 0.8pt)
    lab((7.7, -0.8), $theta$)
    lab((8.2, -2.35), [$Z = R + j X, quad theta = tan^(-1)(X/R)$])
  }),
  caption: [Phasor diagram for an inductive load (left) and the impedance triangle (right). For a capacitive load, $X < 0$ and $I$ leads $V$.],
)

#let fig-waves() = figure(
  canvas(length: 1cm, {
    plot.plot(
      size: (13, 3.6),
      axis-style: "school-book",
      x-label: $omega t$,
      y-label: none,
      x-min: 0,
      x-max: 6.6,
      y-min: -1.35,
      y-max: 2.4,
      x-tick-step: none,
      x-ticks: ((calc.pi / 2, $pi / 2$), (calc.pi, $pi$), (3 * calc.pi / 2, $3 pi / 2$), (2 * calc.pi, $2 pi$)),
      y-tick-step: none,
      legend: "inner-north-east",
      {
        plot.add(
          domain: (0, 6.6),
          samples: 150,
          x => calc.cos(x),
          style: (stroke: col-v + 1.8pt),
          label: [$v(t)$ (also $i_R$)],
        )
        plot.add(
          domain: (0, 6.6),
          samples: 150,
          x => calc.sin(x),
          style: (stroke: col-i + 1.4pt),
          label: [$i_L$ (lags $90 degree$)],
        )
        plot.add(
          domain: (0, 6.6),
          samples: 150,
          x => -calc.sin(x),
          style: (stroke: (paint: col-g, thickness: 1.4pt, dash: "dashed")),
          label: [$i_C$ (leads $90 degree$)],
        )
      },
    )
  }),
  caption: [Phase relationships for R, L and C relative to the source voltage (ELI the ICE man).],
)

// =====================================================
// 2. AC POWER
// =====================================================
#let fig-power() = figure(
  grid(
    columns: (1fr, 1fr),
    align: horizon,
    canvas(length: 0.9cm, {
      import draw: *
      line((0, 0), (5, 0), stroke: col-v + 1.5pt)
      line((5, 0), (5, 3.4), stroke: (paint: gray, dash: "dotted"))
      line((0, 0), (5, 3.4), stroke: col-i + 1.5pt)
      line((0, 0), (5, 1.4), stroke: col-g + 1.5pt)
      dbl-arr((5.5, 1.4), (5.5, 3.4))
      lab((2.5, -0.35), $P$)
      lab((2.2, 2.1), $S_1$)
      lab((3.4, 0.55), $S_2$)
      lab((6.15, 2.4), $Q_C$)
      lab((5.3, 0.7), $Q_2$, anchor: "west")
      arc-at((0, 0), 1.0, 0deg, 34.2deg, stroke: 0.7pt)
      arc-at((0, 0), 2.0, 0deg, 15.6deg, stroke: 0.7pt)
      lab((1.3, 0.62), $theta_1$)
      lab((2.5, 0.2), $theta_2$)
      lab((2.8, -1.0), [correction: $Q_C = P(tan theta_1 - tan theta_2)$])
    }),
    canvas(length: 0.9cm, {
      import draw: *
      line((-0.3, 0), (5, 0), stroke: 0.6pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
      line((0, -2.8), (0, 2.9), stroke: 0.6pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
      lab((5.3, -0.25), $P$)
      lab((0.4, 3.0), $Q$)
      arr((0, 0), (3.11, 2.18), c: col-i, w: 1.5pt)
      arr((0, 0), (3.11, -2.18), c: col-v, w: 1.5pt)
      line((3.11, 0), (3.11, 2.18), stroke: (paint: gray, dash: "dotted"))
      line((3.11, 0), (3.11, -2.18), stroke: (paint: gray, dash: "dotted"))
      lab((3.4, 2.5), [inductive: $Q > 0$], anchor: "west")
      lab((3.4, 2.05), [pf lagging], anchor: "west")
      lab((3.4, -2.05), [capacitive: $Q < 0$], anchor: "west")
      lab((3.4, -2.5), [pf leading], anchor: "west")
    }),
  ),
  caption: [Left: power triangle and correction by a parallel capacitor ($theta_1 -> theta_2$, same $P$). Right: sign of $Q$ and pf naming.],
)

#let fig-pt() = figure(
  canvas(length: 1cm, {
    plot.plot(
      size: (13, 3.3),
      axis-style: "school-book",
      x-label: $omega t$,
      y-label: none,
      x-min: 0,
      x-max: 6.6,
      y-min: -0.6,
      y-max: 2.7,
      x-tick-step: none,
      x-ticks: ((calc.pi, $pi$), (2 * calc.pi, $2 pi$)),
      y-tick-step: none,
      legend: "inner-north-east",
      {
        plot.add(
          domain: (0, 6.6),
          samples: 200,
          x => calc.cos(0.6) + calc.cos(2 * x - 0.6),
          style: (stroke: col-v + 1.6pt),
          label: [$p(t)$],
        )
        plot.add-hline(
          calc.cos(0.6),
          style: (stroke: (paint: col-i, dash: "dashed", thickness: 1.2pt)),
          label: [average $P$],
        )
      },
    )
  }),
  caption: [Instantaneous power $p(t) = P + abs(S) cos(2 omega t - theta)$ pulses at twice the line frequency. The average is $P$ (shown for $theta = 0.6$ rad, in units of $V_m I_m / 2$).],
)

// =====================================================
// 3. RESONANCE
// =====================================================
#let fig-rlc() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    // frame
    wr((0, -1.0), (0, 0), (1.2, 0))
    s-res((1.2, 0))
    wr((2.4, 0), (3.4, 0))
    s-ind((3.4, 0))
    wr((4.6, 0), (7, 0), (7, -0.9))
    s-cap((7, -0.9), ang: -90deg)
    wr((7, -2.1), (7, -3), (0, -3), (0, -2.2))
    s-src((0, -2.2), ang: 90deg)
    lab((0, -1.6), $tilde$)
    lab((-0.75, -1.6), $V_s$)
    lab((1.8, 0.45), $R$)
    lab((4.0, 0.55), $L$)
    lab((7.55, -1.5), $C$)
    arr((5.1, 0.35), (6.1, 0.35), c: col-i)
    lab((5.6, 0.7), $I$)
    lab((3.5, -1.5), [series RLC: $omega_0 = 1 / sqrt(L C)$])
  }),
  caption: [Series RLC circuit driven by a sinusoidal source.],
)

#let fig-resonance() = {
  let qs = ((2, col-g), (5, col-o), (10, col-i))
  figure(
    grid(
      columns: (1fr, 1fr),
      canvas(length: 0.95cm, {
        plot.plot(
          size: (6.6, 4),
          x-label: $omega / omega_0$,
          y-label: $abs(I) / abs(I)_"max"$,
          x-min: 0.4,
          x-max: 1.8,
          y-min: 0,
          y-max: 1.1,
          x-tick-step: 0.4,
          y-tick-step: 0.25,
          legend: "inner-north-east",
          {
            for (q, c) in qs {
              plot.add(
                domain: (0.4, 1.8),
                samples: 300,
                x => 1 / calc.sqrt(1 + calc.pow(q * (x - 1 / x), 2)),
                style: (stroke: c + 1.4pt),
                label: [$Q = #q$],
              )
            }
            plot.add-hline(0.7071, style: (stroke: (paint: gray, dash: "dashed")))
            plot.add-vline(1, style: (stroke: (paint: gray, dash: "dotted")))
          },
        )
      }),
      canvas(length: 0.95cm, {
        plot.plot(
          size: (6.6, 4),
          x-label: $omega / omega_0$,
          y-label: [phase of $I$ (deg)],
          x-min: 0.4,
          x-max: 1.8,
          y-min: -90,
          y-max: 90,
          x-tick-step: 0.4,
          y-tick-step: 45,
          {
            for (q, c) in qs {
              plot.add(
                domain: (0.4, 1.8),
                samples: 300,
                x => -calc.atan(q * (x - 1 / x)).deg(),
                style: (stroke: c + 1.4pt),
              )
            }
            plot.add-vline(1, style: (stroke: (paint: gray, dash: "dotted")))
          },
        )
      }),
    ),
    caption: [Series RLC current magnitude (left, dashed line at $1/sqrt(2)$: half-power) and phase (right). Higher $Q$ gives a narrower peak and a steeper phase swing through $0 degree$ at $omega_0$.],
  )
}

// =====================================================
// 4. TRANSIENTS
// =====================================================
#let fig-first-order() = figure(
  canvas(length: 1cm, {
    plot.plot(
      size: (12, 4),
      x-label: $t$,
      y-label: [fraction of final change],
      x-min: 0,
      x-max: 5.2,
      y-min: 0,
      y-max: 1.15,
      x-tick-step: none,
      x-ticks: ((1, $tau$), (2, $2 tau$), (3, $3 tau$), (4, $4 tau$), (5, $5 tau$)),
      y-tick-step: 0.25,
      {
        plot.add(domain: (0, 5.2), samples: 120, x => 1 - calc.exp(-x), style: (stroke: col-v + 1.8pt))
        plot.add(
          ((1, 0.632), (2, 0.865), (3, 0.950), (4, 0.982)),
          style: (stroke: none),
          mark: "o",
          mark-size: 0.12,
          mark-style: (fill: col-o, stroke: none),
        )
        plot.add-hline(1, style: (stroke: (paint: gray, dash: "dashed")))
        plot.annotate({
          draw.content((1.45, 0.53), text(size: 8pt)[63.2%])
          draw.content((2.45, 0.77), text(size: 8pt)[86.5%])
          draw.content((3.45, 0.87), text(size: 8pt)[95.0%])
          draw.content((4.45, 0.91), text(size: 8pt)[98.2%])
        })
      },
    )
  }),
  caption: [First-order step response $x(t) = x(infinity) + [x(0^+) - x(infinity)] e^(-t/tau)$ (plotted as the fraction of the total change). Settled to within 1% after $5 tau$.],
)

#let fig-second-order() = {
  let under = z => x => {
    let wd = calc.sqrt(1 - z * z)
    1 - calc.exp(-z * x) * (calc.cos(wd * x) + z / wd * calc.sin(wd * x))
  }
  let s1 = -2 + calc.sqrt(3)
  let s2 = -2 - calc.sqrt(3)
  figure(
    canvas(length: 1cm, {
      plot.plot(
        size: (12, 4.4),
        x-label: $omega_0 t$,
        y-label: [normalised step response],
        x-min: 0,
        x-max: 14,
        y-min: 0,
        y-max: 1.6,
        x-tick-step: 2,
        y-tick-step: 0.5,
        legend: "inner-north-east",
        {
          plot.add(
            domain: (0, 14),
            samples: 300,
            under(0.3),
            style: (stroke: col-i + 1.6pt),
            label: [underdamped ($zeta = 0.3$)],
          )
          plot.add(
            domain: (0, 14),
            samples: 200,
            x => 1 - (1 + x) * calc.exp(-x),
            style: (stroke: col-g + 1.6pt),
            label: [critical ($zeta = 1$)],
          )
          plot.add(
            domain: (0, 14),
            samples: 200,
            x => 1 - (s2 * calc.exp(s1 * x) - s1 * calc.exp(s2 * x)) / (s2 - s1),
            style: (stroke: col-v + 1.6pt),
            label: [overdamped ($zeta = 2$)],
          )
          plot.add-hline(1, style: (stroke: (paint: gray, dash: "dashed")))
        },
      )
    }),
    caption: [Second-order step responses with $zeta = alpha / omega_0$. The underdamped curve overshoots by $e^(-pi alpha / omega_d)$ and rings at $omega_d$. Critical damping is the fastest response with no overshoot.],
  )
}

#let splane(o, poles, title, sub, double: false) = {
  let (ox, oy) = o
  draw.line((ox - 1.6, oy), (ox + 1.6, oy), stroke: 0.6pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
  draw.line((ox, oy - 1.5), (ox, oy + 1.5), stroke: 0.6pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
  for (px, py) in poles {
    draw.line((ox + px - 0.12, oy + py - 0.12), (ox + px + 0.12, oy + py + 0.12), stroke: col-i + 1.6pt)
    draw.line((ox + px - 0.12, oy + py + 0.12), (ox + px + 0.12, oy + py - 0.12), stroke: col-i + 1.6pt)
  }
  if double {
    draw.circle((ox + poles.at(0).at(0), oy), radius: 0.22, stroke: col-i + 0.8pt)
  }
  lab((ox, oy + 1.95), title)
  lab((ox, oy - 1.95), sub)
  lab((ox + 1.55, oy - 0.3), $sigma$)
  lab((ox + 0.35, oy + 1.45), $j omega$)
}

#let fig-splane() = figure(
  canvas(length: 0.95cm, {
    splane((2, 0), ((-1.3, 0), (-0.4, 0)), [*Overdamped*], [two real poles, $alpha > omega_0$])
    splane((7, 0), ((-0.8, 0),), [*Critically damped*], [double real pole, $alpha = omega_0$], double: true)
    splane((12, 0), ((-0.9, 0.9), (-0.9, -0.9)), [*Underdamped*], [complex pair $-alpha plus.minus j omega_d$])
  }),
  caption: [Pole locations in the $s$-plane. Poles further left decay faster. The imaginary part sets the ringing frequency.],
)

#let fig-laplace-models() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    // inductor model
    term((0, 0))
    wr((0, 0), (0.3, 0))
    s-box((0.3, 0))
    lab((0.9, 0.5), $s L$)
    s-src((1.5, 0))
    lab((1.95, 0), $-$)
    lab((2.25, 0), $+$)
    lab((2.1, -0.6), $L i(0)$)
    wr((2.7, 0), (3.0, 0))
    term((3.0, 0))
    arr((0.1, 0.85), (0.9, 0.85), c: col-i)
    lab((0.5, 1.15), $I$)
    lab((1.5, -1.4), [Inductor: $V = s L I - L i(0)$])

    // capacitor model
    term((6.2, 0))
    wr((6.2, 0), (6.5, 0))
    s-box((6.5, 0))
    lab((7.1, 0.55), $1 / (s C)$)
    s-src((7.7, 0))
    lab((8.15, 0), $+$)
    lab((8.45, 0), $-$)
    lab((8.3, -0.65), $v(0) / s$)
    wr((8.9, 0), (9.2, 0))
    term((9.2, 0))
    arr((6.3, 0.85), (7.1, 0.85), c: col-i)
    lab((6.7, 1.15), $I$)
    lab((7.7, -1.4), [Capacitor: $V = I / (s C) + v(0) / s$])
  }),
  caption: [Series $s$-domain models with the initial condition as a source (current $I$ enters the left terminal, $V$ measured across both terminals). The inductor source has $+$ on the right (it subtracts $L i(0)$). The capacitor source has $+$ on the left (it adds $v(0)/s$).],
)

#let fig-flow() = figure(
  canvas(length: 1cm, {
    let steps = (
      [Find $v_C (0^-)$ and $i_L (0^-)$ at DC],
      [Transform circuit to the $s$-domain],
      [Solve for $X(s)$ (nodal / divider)],
      [Partial fractions (complete the square)],
      [Inverse transform to get $x(t)$],
    )
    for (i, s) in steps.enumerate() {
      let x0 = i * 3.55
      draw.rect((x0, 0), (x0 + 3.1, 1.3), fill: luma(240), stroke: 0.7pt + col-v, radius: 4pt)
      draw.content((x0 + 1.55, 0.65), box(width: 2.8cm, align(center, text(size: 8pt, s))))
      if i < 4 {
        arr((x0 + 3.1, 0.65), (x0 + 3.55, 0.65), c: col-v)
      }
    }
  }),
  caption: [Laplace workflow for any transient problem. Then check $x(0^+)$ and $x(infinity)$.],
)

// =====================================================
// 5. TRANSFORMERS
// =====================================================
#let fig-ideal-xfmr() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    // primary
    term((0, 2.2))
    term((0, -0.2))
    wr((0, 2.2), (1.5, 2.2), (1.5, 1.8))
    s-ind((1.5, 0.2), ang: 90deg, n: 6)
    wr((1.5, 0.2), (1.5, -0.2), (0, -0.2))
    // core
    line((2.0, 0.2), (2.0, 1.8), stroke: 1.2pt)
    line((2.12, 0.2), (2.12, 1.8), stroke: 1.2pt)
    // secondary
    wr((2.6, 1.8), (2.6, 2.2), (4.4, 2.2), (4.4, 1.7))
    s-ind((2.6, 1.8), ang: -90deg, n: 6)
    s-box((4.4, 1.7), ang: -90deg)
    wr((2.6, 0.2), (2.6, -0.2), (4.4, -0.2), (4.4, 0.5))
    // dots
    circle((1.05, 1.75), radius: 0.07, fill: black)
    circle((3.05, 1.75), radius: 0.07, fill: black)
    // labels
    lab((2.06, -0.65), $N_1 : N_2$)
    lab((-0.3, 1.9), $+$)
    lab((-0.3, 0.1), $-$)
    lab((-0.75, 1.0), $V_1$)
    lab((3.5, 1.9), $+$)
    lab((3.5, 0.1), $-$)
    lab((3.95, 1.0), $V_2$)
    lab((5.0, 1.1), $Z_L$)
    arr((0.2, 2.5), (1.0, 2.5), c: col-i)
    lab((0.6, 2.8), $I_1$)
    arr((3.2, 2.5), (4.0, 2.5), c: col-i)
    lab((3.6, 2.8), $I_2$)
    lab((2.2, -1.35), $display(V_1 / V_2) = n, quad display(I_1 / I_2) = display(1 / n)$)
    // equivalent
    lab((6.1, 1.0), $arrow.r.double$)
    term((7.0, 2.2))
    term((7.0, -0.2))
    wr((7.0, 2.2), (8.6, 2.2), (8.6, 1.7))
    s-box((8.6, 1.7), ang: -90deg)
    wr((8.6, 0.5), (8.6, -0.2), (7.0, -0.2))
    lab((9.2, 1.1), $Z_"in"$, anchor: "west")
    lab((8.6, -0.9), $Z_"in" = n^2 Z_L$)
  }),
  caption: [Ideal transformer ($n = N_1 / N_2$, dots mark equal polarity) and its impedance reflected to the primary.],
)

#let fig-coupled() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    // coil 1
    term((0.2, 2.2))
    term((0.2, -0.2))
    wr((0.2, 2.2), (1.5, 2.2), (1.5, 1.8))
    s-ind((1.5, 0.2), ang: 90deg, n: 6)
    wr((1.5, 0.2), (1.5, -0.2), (0.2, -0.2))
    // coil 2
    term((4.8, 2.2))
    term((4.8, -0.2))
    wr((4.8, 2.2), (3.5, 2.2), (3.5, 1.8))
    s-ind((3.5, 0.2), ang: 90deg, n: 6)
    wr((3.5, 0.2), (3.5, -0.2), (4.8, -0.2))
    // dots at the top of each coil
    circle((1.0, 1.75), radius: 0.07, fill: black)
    circle((3.0, 1.75), radius: 0.07, fill: black)
    dbl-arr((1.9, 1.0), (3.0, 1.0), c: col-g)
    lab((2.45, 1.3), $M$)
    lab((0.7, 0.2), $L_1$)
    lab((4.3, 0.2), $L_2$)
    arr((0.5, 2.5), (1.2, 2.5), c: col-i)
    lab((0.85, 2.8), $I_1$)
    arr((4.5, 2.5), (3.8, 2.5), c: col-i)
    lab((4.15, 2.8), $I_2$)
    lab((2.5, -0.9), $M = k sqrt(L_1 L_2), quad 0 <= k <= 1$)
    lab((2.5, -1.5), [$V_1 = j omega L_1 I_1 + j omega M I_2$])
    lab((2.5, -2.1), [$V_2 = j omega M I_1 + j omega L_2 I_2$])
  }),
  caption: [Coupled inductors with both currents entering the dotted terminals, so $M$ enters with a plus sign.],
)

// =====================================================
// 6. TWO-PORTS
// =====================================================
#let fig-twoport() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    rect((0, 0), (3.2, 2.2), fill: luma(243), stroke: 1pt, radius: 4pt)
    lab((1.6, 1.4), [*Two-port*])
    lab((1.6, 0.8), $[Z], [Y], [h], [g], [T]$)
    term((-1.6, 1.9))
    term((-1.6, 0.3))
    wr((-1.6, 1.9), (0, 1.9))
    wr((-1.6, 0.3), (0, 0.3))
    term((4.8, 1.9))
    term((4.8, 0.3))
    wr((3.2, 1.9), (4.8, 1.9))
    wr((3.2, 0.3), (4.8, 0.3))
    arr((-1.3, 2.25), (-0.4, 2.25), c: col-i)
    lab((-0.85, 2.6), $I_1$)
    arr((4.5, 2.25), (3.6, 2.25), c: col-i)
    lab((4.05, 2.6), $I_2$)
    lab((-1.95, 1.9), $+$)
    lab((-1.95, 0.3), $-$)
    lab((-2.4, 1.1), $V_1$)
    lab((5.15, 1.9), $+$)
    lab((5.15, 0.3), $-$)
    lab((5.65, 1.1), $V_2$)
    lab((1.6, -0.5), [both currents point *into* the box])
  }),
  caption: [Two-port sign convention: $I_1$ and $I_2$ both flow into the network. For ABCD, use $-I_2$ (current leaving port 2).],
)

#let fig-tpi() = figure(
  grid(
    columns: (1fr, 1fr),
    align: horizon,
    canvas(length: 0.95cm, {
      import draw: *
      term((0, 1.6))
      term((0, 0))
      term((3.7, 1.6))
      term((3.7, 0))
      wr((0, 1.6), (0.3, 1.6))
      s-box((0.3, 1.6))
      wr((1.5, 1.6), (1.9, 1.6))
      s-box((1.9, 1.6))
      wr((3.1, 1.6), (3.7, 1.6))
      jdot((1.7, 1.6))
      wr((1.7, 1.6), (1.7, 1.3))
      s-box((1.7, 1.3), ang: -90deg)
      wr((1.7, 0.1), (1.7, 0))
      wr((0, 0), (3.7, 0))
      lab((0.9, 2.05), $Z_a$)
      lab((2.5, 2.05), $Z_b$)
      lab((2.25, 0.7), $Z_c$)
      lab((1.85, -0.6), [*T-network*])
    }),
    canvas(length: 0.95cm, {
      import draw: *
      term((0, 1.6))
      term((0, 0))
      term((4.3, 1.6))
      term((4.3, 0))
      wr((0, 1.6), (0.6, 1.6))
      jdot((0.6, 1.6))
      wr((0.6, 1.6), (1.0, 1.6))
      s-box((1.0, 1.6))
      wr((2.2, 1.6), (3.7, 1.6))
      jdot((3.7, 1.6))
      wr((3.7, 1.6), (4.3, 1.6))
      wr((0.6, 1.6), (0.6, 1.3))
      s-box((0.6, 1.3), ang: -90deg)
      wr((0.6, 0.1), (0.6, 0))
      wr((3.7, 1.6), (3.7, 1.3))
      s-box((3.7, 1.3), ang: -90deg)
      wr((3.7, 0.1), (3.7, 0))
      wr((0, 0), (4.3, 0))
      lab((1.6, 2.05), $Y_b$)
      lab((1.2, 0.7), $Y_a$)
      lab((4.3, 0.7), $Y_c$)
      lab((2.15, -0.6), [*$pi$-network*])
    }),
  ),
  caption: [T-network: $z_11 = Z_a + Z_c$, $z_12 = z_21 = Z_c$, $z_22 = Z_b + Z_c$. $pi$-network: $y_11 = Y_a + Y_b$, $y_12 = y_21 = -Y_b$, $y_22 = Y_b + Y_c$.],
)

#let fig-cascade() = figure(
  canvas(length: 0.95cm, {
    import draw: *
    term((0, 1.4))
    term((0, 0.2))
    term((8.4, 1.4))
    term((8.4, 0.2))
    wr((0, 1.4), (1.0, 1.4))
    wr((0, 0.2), (1.0, 0.2))
    rect((1.0, -0.1), (3.8, 1.7), fill: luma(243), stroke: 1pt, radius: 3pt)
    lab((2.4, 0.8), $display(mat(A_1, B_1; C_1, D_1))$)
    wr((3.8, 1.4), (4.6, 1.4))
    wr((3.8, 0.2), (4.6, 0.2))
    rect((4.6, -0.1), (7.4, 1.7), fill: luma(243), stroke: 1pt, radius: 3pt)
    lab((6.0, 0.8), $display(mat(A_2, B_2; C_2, D_2))$)
    wr((7.4, 1.4), (8.4, 1.4))
    wr((7.4, 0.2), (8.4, 0.2))
    lab((-0.55, 0.8), $V_1$)
    lab((8.95, 0.8), $V_2$)
    arr((0.1, 1.75), (0.8, 1.75), c: col-i)
    lab((0.45, 2.05), $I_1$)
    arr((8.3, 1.75), (7.6, 1.75), c: col-i)
    lab((7.95, 2.05), $I_2$)
    lab((4.2, -0.75), [$[T] = [T_1][T_2]$ #h(1em) (order matters)])
  }),
  caption: [Cascade connection: multiply the ABCD matrices in signal order. Series connection adds $[Z]$, parallel connection adds $[Y]$.],
)


#align(center)[
  #text(17pt, weight: "bold")[Circuit Analysis Revision Sheet] \
  #text(10pt)[AC theory, AC power, resonance, transients, transformers, two-port networks]
]

= AC Theory (Phasors) <nobreak>

#key[
  $ v(t) = V_m cos(omega t + phi) quad arrow.l.r quad bold(V) = V_m angle phi $
]

- Convert sine to cosine with $sin omega t = cos(omega t - 90 degree)$.
- Differentiating multiplies the phasor by $j omega$. Integrating divides it by $j omega$.
- This is the Laplace transform with $s = j omega$.

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  table.header[Element][$Z$][$Y$][Phase],
  [R], [$R$], [$1/R$], [$V$, $I$ in phase],
  [L], [$j omega L$], [$1/(j omega L)$], [$I$ lags $V$ by $90 degree$],
  [C], [$1/(j omega C) = -j/(omega C)$], [$j omega C$], [$I$ leads $V$ by $90 degree$],
)

_ELI the ICE man:_ voltage ($E$) leads current in an inductor (L), and current leads voltage in a capacitor (C).

*Key rules*

- $Z = R + j X$, $Y = G + j B$, and $Y = 1/Z$.
- Series impedances add. Parallel admittances add.
- Voltage divider: $V_x = V Z_x / Z_"tot"$. Current divider: $I_x = I Y_x / Y_"tot"$.
- Delta-wye with equal elements: $Z_Delta = 3 Z_Y$.
- All DC techniques carry over with complex numbers: nodal, mesh, superposition, Thévenin, Norton, source transformation.
- Sources at different frequencies need superposition. Add the results in the *time domain*, never as phasors.
- RMS of a sinusoid: $V_"rms" = V_m / sqrt(2)$.
- Polar and rectangular: $a + j b = r angle theta$, with $r = sqrt(a^2 + b^2)$ and $theta = tan^(-1)(b/a)$. Check the quadrant by hand when $a < 0$.

#fig-phasors()
#fig-waves()

= AC Power Analysis

All values are RMS unless stated.

#table(
  columns: (auto, 1fr, auto),
  table.header[Quantity][Formula][Unit],
  [Average (real) power], [$P = V_"rms" I_"rms" cos theta = I_"rms"^2 R$], [W],
  [Reactive power], [$Q = V_"rms" I_"rms" sin theta = I_"rms"^2 X$], [VAR],
  [Apparent power], [$abs(S) = V_"rms" I_"rms"$], [VA],
  [Complex power], [$S = bold(V) bold(I)^* = P + j Q$], [VA],
  [Power factor], [$"pf" = cos theta = P / abs(S)$], [–],
)

Here $theta = theta_v - theta_i$, the impedance angle.

- Inductive load: $Q > 0$, pf lagging. Capacitive load: $Q < 0$, pf leading.
- Power triangle: $abs(S)^2 = P^2 + Q^2$.
- Conservation: $sum S = 0$ over the whole circuit, so $sum P$ and $sum Q$ are each conserved.
- Useful forms: $S = abs(V)^2 / Z^*$ and $S = abs(I)^2 Z$.
- If given *peak* values, include the $1/2$: $P = 1/2 V_m I_m cos theta$.

*Power factor correction* (parallel capacitor, from $theta_1$ to $theta_2$)

#key[
  $ Q_C = P (tan theta_1 - tan theta_2), quad C = Q_C / (omega V_"rms"^2) $
]

*Maximum power transfer*

- Complex load: $Z_L = Z_"th"^*$, giving $P_"max" = abs(V_"th")^2 / (8 R_"th")$ for peak $V_"th"$.
- Purely resistive load: $R_L = abs(Z_"th")$.

#fig-power()
#fig-pt()

= AC Resonance

Resonance means $"Im"(Z) = 0$, so $V$ and $I$ are in phase.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[][Series RLC][Parallel RLC],
  [$omega_0$], [$1 / sqrt(L C)$], [$1 / sqrt(L C)$],
  [Impedance at $omega_0$], [minimum, $Z = R$], [maximum, $Z = R$],
  [$Q$], [$(omega_0 L)/R = 1/(omega_0 R C)$], [$R/(omega_0 L) = omega_0 R C$],
  [Bandwidth], [$B = omega_0 / Q = R/L$], [$B = omega_0 / Q = 1/(R C)$],
  [Damping $alpha$], [$R/(2L)$], [$1/(2 R C)$],
  [At resonance], [$V_L = V_C = Q V_s$], [$I_L = I_C = Q I_s$],
)

*Half-power frequencies* (where $abs(H) = abs(H)_"max" / sqrt(2)$)

#key[
  $
    omega_(1,2) = minus.plus B/2 + sqrt((B/2)^2 + omega_0^2), quad omega_0 = sqrt(omega_1 omega_2), quad B = omega_2 - omega_1
  $
]

- High-Q circuit ($Q > 10$): $omega_(1,2) approx omega_0 minus.plus B/2$.
- $zeta = alpha / omega_0$ and $Q = 1/(2 zeta)$.
- A series RLC is capacitive below resonance and inductive above. A parallel RLC is the reverse.
- *Q6 example:* $alpha = 1.5$ and $omega_0 = 10^3$, so $Q = omega_0 / (2 alpha) approx 333$. This very high Q explains the long ringing.

#fig-rlc()
#fig-resonance()

= Transient Analysis

== Initial and final conditions

- Capacitor voltage and inductor current are continuous: $v_C (0^+) = v_C (0^-)$ and $i_L (0^+) = i_L (0^-)$.
- At DC steady state, a capacitor is *open* and an inductor is *short*.
- At $t = 0^+$, a capacitor with initial voltage acts as a voltage source, and an inductor with initial current acts as a current source.

== First-order circuits

#key[
  $ x(t) = x(infinity) + [x(0^+) - x(infinity)] e^(-t/tau) $
]

- $tau = R_"th" C$ for RC circuits and $tau = L / R_"th"$ for RL circuits, with $R_"th"$ seen by the storage element.
- *Q4 example:* $x(0) = 10$, $x(infinity) = -5$, $tau = 1.5 dot 1/3 = 0.5$ s. So $v = -5 + 15 e^(-2t)$.

== Second-order circuits

$ x'' + 2 alpha x' + omega_0^2 x = "forcing" $

#table(
  columns: (auto, auto, 1fr),
  table.header[Case][Condition][Natural response],
  [Overdamped],
  [$alpha > omega_0$],
  [$A_1 e^(s_1 t) + A_2 e^(s_2 t)$, with $s = -alpha plus.minus sqrt(alpha^2 - omega_0^2)$],

  [Critically damped], [$alpha = omega_0$], [$(A_1 + A_2 t) e^(-alpha t)$],
  [Underdamped],
  [$alpha < omega_0$],
  [$e^(-alpha t)(A cos omega_d t + B sin omega_d t)$, with $omega_d = sqrt(omega_0^2 - alpha^2)$],
)

- Total response = forced (final value) + natural.
- You need two initial conditions: $x(0)$ and $x'(0)$.
- Get $x'(0)$ from $i_C = C (d v)/(d t)$ or $v_L = L (d i)/(d t)$. Forgetting this step is the most common mistake (Q6 used $v'(0) = i(0)/C$).
- Underdamped overshoot: $"%OS" = e^(-pi alpha / omega_d) times 100$, measured relative to the step size.

== Laplace method

+ Find $v_C (0^-)$ and $i_L (0^-)$.
+ Transform the circuit.
+ Solve the algebra in $s$.
+ Use partial fractions and complete the square.
+ Invert.

#table(
  columns: (auto, 1fr),
  table.header[Element][s-domain form],
  [Resistor], [$V = R I$],
  [Inductor], [$V = L (s I - i(0))$, or $I = V/(s L) + i(0)/s$],
  [Capacitor], [$I = C (s V - v(0))$],
  [Series L with R], [$I = (V + L i(0)) / (R + s L)$],
)

- Initial value theorem: $f(0^+) = lim_(s -> infinity) s F(s)$.
- Final value theorem: $f(infinity) = lim_(s -> 0) s F(s)$, valid only if all poles are in the left half-plane.
- Pole locations: real negative means overdamped, a complex pair means underdamped, the imaginary axis means undamped.

*Transforms to memorise*

$ delta(t) -> 1, quad u(t) -> 1/s, quad e^(-a t) -> 1/(s + a), quad t -> 1/s^2 $

$ sin omega t -> omega / (s^2 + omega^2), quad cos omega t -> s / (s^2 + omega^2), quad e^(-a t) f(t) -> F(s + a) $

*Partial fractions with a complex pair* (complete the square)

$ s^2 + b s + c = (s + a)^2 + omega^2, quad a = b/2, quad omega^2 = c - a^2 $

Rewrite $B s + C = B (s + a) + (C - a B)$. Then

$
  B (s + a) / ((s + a)^2 + omega^2) -> B e^(-a t) cos omega t, quad (C - a B)/omega dot omega / ((s + a)^2 + omega^2) -> (C - a B)/omega e^(-a t) sin omega t
$

*Worked examples from this chat*

- Q4: first order, with the sources combined into a Thévenin equivalent.
- Q5: two inductors with zero initial conditions, giving $V = 0.4 / ((s + 2)(s + 8))$ (overdamped).
- Q6: underdamped series RLC with $i(0) = 4$ A and $v(0) = 0$.

#fig-flow()
#fig-first-order()
#fig-second-order()
#fig-splane()
#fig-laplace-models()

= Transformers

== Ideal transformer

#key[
  $ n = N_1 / N_2, quad V_1 / V_2 = n, quad I_1 / I_2 = 1/n, quad S_1 = S_2 $
]

- With the dot convention, voltages have the same sign at the dotted terminals. With both currents entering the dots, $N_1 I_1 = -N_2 I_2$.
- Impedance reflected to the primary: $Z_"in" = n^2 Z_L$. Reflected to the secondary: $Z' = Z / n^2$.
- *Matching:* choose $n$ so that $n^2 R_L = R_s$, i.e. $n = sqrt(R_s / R_L)$, for maximum power transfer.

== Coupled inductors (linear transformer)

$ M = k sqrt(L_1 L_2), quad 0 <= k <= 1 $

$
  bold(V)_1 = j omega L_1 bold(I)_1 plus.minus j omega M bold(I)_2, quad bold(V)_2 = plus.minus j omega M bold(I)_1 + j omega L_2 bold(I)_2
$

The sign of $M$ is $+$ when both currents enter the dotted terminals, and $-$ otherwise.

- Series-connected coils: $L_"eq" = L_1 + L_2 plus.minus 2 M$, with $+$ for series aiding.
- Input impedance with load $Z_L$ on the secondary:

$ Z_"in" = R_1 + j omega L_1 + (omega^2 M^2) / (R_2 + j omega L_2 + Z_L) $

- Ideal limit: $k = 1$ and $L_1, L_2 -> infinity$ with $n = sqrt(L_1 / L_2)$.
- Efficiency: $eta = P_"out" / P_"in"$. Voltage regulation: $(V_"NL" - V_"FL") / V_"FL"$.
- Real transformer model: winding resistances $R_1, R_2$ in series, leakage reactances $X_1, X_2$, and a shunt branch with core loss $R_c$ in parallel with magnetising $X_m$.

#fig-ideal-xfmr()
#fig-coupled()

= Two-Port Networks

*Convention:* $I_1$ flows into port 1, $I_2$ flows into port 2, and the voltages are $V_1, V_2$.

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Type][Equations][Find by],
  [Z (impedance)], [$V_1 = z_11 I_1 + z_12 I_2$ \ $V_2 = z_21 I_1 + z_22 I_2$], [open-circuit a port ($I = 0$)],
  [Y (admittance)], [$I_1 = y_11 V_1 + y_12 V_2$ \ $I_2 = y_21 V_1 + y_22 V_2$], [short-circuit a port ($V = 0$)],
  [h (hybrid)],
  [$V_1 = h_11 I_1 + h_12 V_2$ \ $I_2 = h_21 I_1 + h_22 V_2$],
  [$h_11, h_21$: short port 2 \ $h_12, h_22$: open port 1],

  [g (inverse hybrid)], [$I_1 = g_11 V_1 + g_12 I_2$ \ $V_2 = g_21 V_1 + g_22 I_2$], [–],
  [ABCD (transmission)], [$V_1 = A V_2 - B I_2$ \ $I_1 = C V_2 - D I_2$], [cascade networks],
)

Use $-I_2$ in the ABCD equations, which is the current leaving port 2.

*Finding parameters.* Drive one port and open or short the other:

$
  z_11 = V_1 / I_1 |_(I_2 = 0), quad z_21 = V_2 / I_1 |_(I_2 = 0), quad y_11 = I_1 / V_1 |_(V_2 = 0), quad y_21 = I_2 / V_1 |_(V_2 = 0)
$

*Special properties*

- Reciprocal network: $z_12 = z_21$, $y_12 = y_21$, $h_12 = -h_21$, $A D - B C = 1$.
- Symmetrical network: $z_11 = z_22$ and $A = D$.
- $[Z] = [Y]^(-1)$.

*Conversion example*

$
  A = z_11 / z_21, quad B = Delta_z / z_21, quad C = 1 / z_21, quad D = z_22 / z_21, quad Delta_z = z_11 z_22 - z_12 z_21
$

*Interconnections*

- Series: add the $[Z]$ matrices.
- Parallel: add the $[Y]$ matrices.
- Cascade: multiply the ABCD matrices in order.

*Building blocks*

#table(
  columns: (1fr, 1fr, 1fr),
  table.header[Series $Z$][Shunt $Y$][Ideal transformer ($n = N_1 / N_2$)],
  [$display(mat(1, Z; 0, 1))$], [$display(mat(1, 0; Y, 1))$], [$display(mat(n, 0; 0, 1/n))$],
)

- T-network (series $Z_a$, $Z_b$ and shunt $Z_c$): $z_11 = Z_a + Z_c$, $z_12 = z_21 = Z_c$, $z_22 = Z_b + Z_c$.
- Pi-network (shunt $Y_a$, $Y_c$ and series $Y_b$): $y_11 = Y_a + Y_b$, $y_12 = y_21 = -Y_b$, $y_22 = Y_b + Y_c$.

*Terminated two-port* (load $Z_L$ on port 2, source impedance $Z_s$ on port 1)

#table(
  columns: (auto, 1fr, 1fr),
  table.header[Quantity][In ABCD][In z-parameters],
  [$Z_"in"$], [$(A Z_L + B) / (C Z_L + D)$], [$z_11 - (z_12 z_21) / (z_22 + Z_L)$],
  [$A_v = V_2 / V_1$], [$Z_L / (A Z_L + B)$], [$(z_21 Z_L) / (Delta_z + z_11 Z_L)$],
  [$A_i = I_2 / I_1$], [$-1 / (C Z_L + D)$], [$-z_21 / (z_22 + Z_L)$],
  [$Z_"out"$], [–], [$z_22 - (z_12 z_21) / (z_11 + Z_s)$],
)

#fig-twoport()
#fig-tpi()
#fig-cascade()

= Exam Habits That Catch the Usual Errors <nobreak>

- Write the sign convention before writing any KCL.
- State whether values are peak or RMS before computing power.
- Get both initial conditions before solving a second-order problem.
- Check answers with $x(0)$ and $x(infinity)$. All three questions in this chat passed those checks.
- Use $omega = 2 pi f$. Mixing up $f$ and $omega$ is a very common unit slip.
- In two-port problems, confirm the sign of $I_2$ before using ABCD.
