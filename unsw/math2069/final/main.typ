#import "@preview/cetz:0.5.3"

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

=
Let
$
  I = integral.double_Omega y^2 - 49x^2 dif x dif y,
$
where $Omega$ is the parallelogram in $RR^2$ bounded by the lines
$
  y = 7x + 2, quad y = -7x + 2, quad y = 7x + 3 quad "and" quad y = -7x + 3.
$
Consider the change of variables $u(x, y) = y + 7x$ and $v(x, y) = y - 7x$.

==
Compute the Jacobian $J(u, v)$ of the change of variables, expressing your answer solely in terms of the new variables $u$ and $v$.
#divider()

The Jacobian is $norm(mat(x_u, x_v; y_u, y_v)) = norm(mat(u_x, u_y; v_x, v_y))^(-1)$
$
  norm(mat(u_x, u_y; v_x, v_y))^(-1) & = norm(mat(7, 1; -7, 1))^(-1) \
                                     & = abs(7 + 7)^(-1) \
                                     & = 1/14
$

==
Express the integrand $y^2 - 49x^2$ solely in terms of the new variables $u$ and $v$.
#divider()

$
  y^2 - 49x^2 & = (y + 7x)(y - 7x) \
              & = u times v
$

==
Let $Gamma$ be the region in the $u v$-plane that corresponds to the region of integration $Omega$. That is, let
$
  Gamma = {(u(x, y), v(x, y)) | (x, y) in Omega}.
$
Complete the following inequalities so that they describe the region $Gamma$:
#divider()

$
  y = 7x + 2 quad y - 7x = 2 quad v = 2 \
  y = -7x + 2 quad y + 7x = 2 quad u = 2 \
  y = 7x + 3 quad y - 7x = 3 quad v = 3 \
  y = -7x + 3 quad y + 7x = 3 quad u = 3 \
$

Thus
$
  2 <= u <= 3 \
  2 <= v <= 3 \
$

==
Find a function $f(u, v)$ such that
$
  I = integral.double_Gamma f(u, v) dif u dif v.
$
#divider()

The formula for variable change is
$
  & integral.double_Omega f(x, y) dif x dif y \
  & = integral.double_Gamma f(x(u, v), y(u, v)) J dif u dif v \
$

Thus
$
  f(x) & = f(x(u, v), y(u, v)) J \
       & = u times v times 1/14 \
       & = 1/14 u v
$

=
Let $E$ be the solid region in $RR^3$ defined by the inequalities
$
  3^2 <= x^2 + y^2 <= 4^2 - z^2.
$
Define
$
  I = integral.triple_E x^2 + y^2 dif x dif y dif z.
$

==
Express the integral $I$ in cylindrical coordinates by finding functions $alpha(theta)$, $beta(theta)$, $gamma(r, theta)$ and $g(r, theta, z)$ such that
$
  I = integral_0^(2 pi) integral_(alpha(theta))^(beta(theta)) integral_(-gamma(r, theta))^(gamma(r, theta)) g(r, theta, z) dif z dif r dif theta.
$
Enter the functions in the following boxes:
#divider()

First convert the inequalities to cylindrical coords.
$
  3^2 <= x^2 + y^2 <= 4^2 - z^2 \
  3^2 <= r^2 <= 4^2 - z^2 \
$

$g(r, theta, z)$ can be found by converting the original integrand to cylindrical coords and multiplying by the Jacobian.

$
  x^2 + y^2 & = r^2 "Then multiply by the jacobian" r \
            & =r^3
$

$gamma(r, theta)$ is the min and max $z$ at $(r, theta)$.

Since we have $r^2 <= 4^2 - z^2$,
$
  gamma(r, theta) & = sqrt(16 - r^2)
$

$alpha(theta)$ to $beta(theta)$ is the maximum range of which $r$ can be in $E$.

Therefore
$
  alpha(theta) & = 3 \
   beta(theta) & = 4 quad (4^2 - z^2) "is maximised when" z = 0 \
$

==
Express the integral $I$ in spherical coordinates by finding functions $delta(theta)$, $epsilon.alt(theta, phi)$, $zeta(theta, phi)$ and $h(rho, theta, phi)$ such that
$
  I = integral_0^(2 pi) integral_(delta(theta))^(pi - delta(theta)) integral_(epsilon.alt(theta, phi))^(zeta(theta, phi)) h(rho, theta, phi) dif rho dif phi dif theta.
$
Enter the functions in the following boxes:
#divider()

$h(rho, theta, phi)$ is the integrand converted into spherical coordinates.

$
  x^2 + y^2 = rho^2 sin^2(phi) "memorize"
$

$zeta(theta, phi)$ is the maximum value $rho$ can take given $theta$ and $phi$ while $epsilon(theta, phi)$ is the minimum value.

We have
$
  3^2 & <= x^2 + y^2 \
      & <= rho^2 sin^2(phi) \
  rho & = 3/sin(phi)
$
as the minimum constraint.

$
        x^2 + y^2 & <= 4^2 - z^2 \
  x^2 + y^2 + z^2 & < = 4^2 \
         rho <= 4
$
Thus $zeta(theta, phi) = 4$ and $epsilon(theta, phi) = 3/sin(phi)$.

Finally, $delta(theta)$ is the starting angle of the region.
At the point where the cylinder meets the edge of the sphere, it makes a right angle triangle with hypotenuse $r = 4$ and a opposite side length of $3$.
Thus $delta(theta) = arcsin(3/4)$.

=
Let $W$ be the work done by the force
$
  F(x, y, z) = z i + y j + x k
$
along the elliptical helix $C$ parametrised by
$
  r(t) = 4 cos t i + 6 sin t j - 5t k
$
from $t = -9 pi$ to $t = 2 pi$.

==
Find a nonconstant function $w(t)$ such that
$
  W = integral_(-9 pi)^(2 pi) w(t) dif t.
$
#divider()

==
Find a scalar field $phi.alt(x, y, z)$ such that $F = nabla phi.alt$ and $phi.alt(0, 0, 0) = -14$.
#divider()

==
Calculate $W$.
#divider()
