#{
  v(2cm)
  align(center, text(20pt, weight: "bold")[MATH2069 Test 4 Part 2])
  v(2cm)
  outline(depth: 1)
}

#set heading(numbering: (..n) => {
  let n = n.pos()
  numbering(("Q1.", "a)").at(n.len() - 1), n.last())
})
#show heading.where(depth: 1): it => {
  pagebreak()
  it
}
#set image(width: 50%)
#show image: it => align(center, it)
#let ee(n) = $times 10^(#n)$
#let vv(n) = $harpoon(#n)$

=
Consider the two curves in $RR^3$ defined parametrically by
$
  r_1(t) = t^2 i + 2t j + (t^2 + 8)k "for" t in RR,
$
and
$
  r_2(s) = (s^2 + s - 5)i + (s + 5)j + s^2k "for" s in RR.
$

==
Find the value $t_0$ such that $r_1(t_0)$ is the unique point of intersection of the two curves.
#divider()

Equate coefficients.

$
      t^2 & = s^2 + s - 5 \
       2t & = s + 5 \
  t^2 + 8 & = s^2 \
$
Then solve for $s$ and $t$
$
   8 & = -s + 5 "subtracting the first equation from the third" \
   s & = -3 \
  2t & = s + 5 \
   t & = (5 - 3)/2 \
     & = 1
$

==
Find $abs(cos theta)$, where $theta$ is the angle between the curves at the point of intersection.
#divider()

First find the direction the functions are pointing in at the point of intersection.
$
   r_1'(1) & = vec(2t, 2, 2t) = vec(2, 2, 2) \
  r_2'(-3) & = vec(2s + 1, 1, 2s) = vec(-5, 1, -6)
$

Given two vectors

$
         a dot b & = norm(a)norm(b)cos theta \
       cos theta & = (a dot b)/(norm(a)norm(b)) \
                 & = (-5 times 2 + 2 times 1 - 6 times 2)/(sqrt(2^2 + 2^2 + 2^2)sqrt((-5)^2 + 1^2 + (-6)^2)) \
                 & = -20/(sqrt(12)sqrt(62)) \
  abs(cos theta) & = 10/sqrt(186)
$

==
Find the value of $s_1$ for which the tangent line to $r_2(s)$ at the point $r_2(s_1)$ is perpendicular to the plane $y = z$.
#divider()

To be perpendicular to a plane, the line must be parallel to the plane's normal.

$
        0x + 1y - 1z & = 0 \
                   v & = vec(0, 1, -1) \
             r_2'(s) & = vec(0, 1, -1) \
  vec(2s + 1, 1, 2s) & = vec(0, 1, -1) \
                  2s & = -1 \
                   s & = -1/2
$

==
Find bounds $a,b in RR$ and a function $f(t)$ such that the length of the curve $r_1(t)$ from $t=4$ to $t=7$ is given by the integral
$
  integral_a^b f(t) dif t.
$
Enter $a$, $b$ and $f(t)$, in order and separated by commas, in the following box:
#divider()

The length of a parametric equation is given by
$
  L & = integral_a^b norm(r'_1(t)) dif t \
    & = integral_4^7 sqrt((2t)^2 + 2^2 + (2t)^2) dif t \
    & = integral_4^7 sqrt(8t^2 + 4) dif t \
  a & = 4, b = 7, f(t) = sqrt(8t^2 + 4)
$

=
For each $t in RR$, the point $(-1/2, 0)$ is a critical point of the function
$
  f(x, y) = -2t x^2 - 2t x - 5(t - 8)y^2 + 13.
$
#divider()

Two determine between local min / max / saddle point. Find the discriminant of the function.

$
  D & = f_(x x)f_(y y) - f_(x y)^2 \
    & = -4t times -10(t - 8) - 0^2 \
    & = 40t(t - 8) \
$

When $D$ is positive, then it is a local min if $f_(x x) or f_(y y)$ is negative and a local max if it is positive.

When $D$ is negative then it is a saddle point.

==
Select all values of $t$ such that $f(x, y)$ has a saddle point at $(-1/2, 0)$ from the following list:
- $t in RR$
- $t in (0, 8)$
- $t in (-8, 8)$
- $t in (8, oo)$
- $t in (-8, oo)$
- $t in (-oo, 0)$
- $t in (-oo, 8)$
- $t = 0$
- $t = 8$
#divider()

$D$ is negative for $t in (0, 8)$.

==
Select all values of $t$ such that $f(x, y)$ has a local minimum at $(-1/2, 0)$ from the following list:
- $t in RR$
- $t in (0, 8)$
- $t in (-8, 8)$
- $t in (8, oo)$
- $t in (-8, oo)$
- $t in (-oo, 0)$
- $t in (-oo, 8)$
- $t = 0$
- $t = 8$
#divider()

$D$ is positive and $f_(x x)$ is negative for $t in (-infinity, 0]$.

==
Select all values of $t$ such that $f(x, y)$ has a local maximum at $(-1/2, 0)$ from the following list:
- $t in RR$
- $t in (0, 8)$
- $t in (-8, 8)$
- $t in (8, oo)$
- $t in (-8, oo)$
- $t in (-oo, 0)$
- $t in (-oo, 8)$
- $t = 0$
- $t = 8$
#divider()

$D$ is positive and $f_(x x)$ is positive for $t in [8, infinity)$.
