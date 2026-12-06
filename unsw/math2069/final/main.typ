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
#let divider() = block(
  above: 6pt,
  below: 1em,
  width: 100%,
  line(length: 100%, stroke: 1pt + luma(150)),
)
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

$W = F dot s$ thus
$
  W & = integral F dot dif r \
    & = integral F(r(t)) dot r'(t) dif t quad (r'(t) = (dif r)/(dif t)) \
    & = integral_(-9pi)^(2pi) vec(-5t, 6sin t, 4 cos t) dot vec(-4sin t, 6cos t, -5) dif t \
    & = 20t sin t + 36 sin t cos t - 20 cos t
$

==
Find a scalar field $phi.alt(x, y, z)$ such that $F = nabla phi.alt$ and $phi.alt(0, 0, 0) = -14$.
#divider()

Since $F = nabla phi$,
$
  phi_x & = z \
  phi_y & = y \
  phi_z & = x \
$

Integrating $phi_x & = z$ by $x$ gives
$
  phi & = x z + g(z, y) \
$
Since we know $phi_z = z$
$
          phi_z & = x + g_z = x \
  therefore g_z & = 0
$
Finally,
$
  phi_y & = g_y = y \
      g & = 1/2 y^2 + C \
$

Given the criteria $phi(0, 0, 0) = -14$
$
            phi & = x z + 1/2 y^2 + C \
              C & = -14 \
  therefore phi & = x z + 1/2 y^2 - 14
$

==
Calculate $W$.
#divider()

Since $F = nabla phi$, we have $h'(t) = F(r(t)) dot r'(t)$, thus $h'(t) = w(t)$.
$
  W & = integral_(-9pi)^(2pi) h'(t) dif t \
  W & = h(2pi) - h(-9pi) \
    & = phi(r(2pi)) - phi(r(-9pi)) \
    & = phi(4, 0, -10pi) - phi(-4, 0, 45pi) \
    & = -40pi - 14 - (-180pi - 14) \
    & = 140pi
$

=
Consider the vector field
$
  F(x, y, z) = (6 + 8x) i + (8 sin x + x^3 z) j + ((x^3 + 3) y) k.
$
#divider()

For $F(x, y, z) = P(x, y, z) i + Q(x, y, z) j + R(x, y, z) k$
==
Calculate the divergence of $F$.
#divider()

$
  "div" F = nabla dot F & = P_x + Q_y + R_z & = 8 + 0 + 0 & = 8
$

==
Calculate the curl of $F$.
#divider()

$
  "curl" F = nabla times F & = abs(mat(i, j, k; delta_x, delta_y, delta_z; P, Q, R))
  & = vec(x^3 + 3 - x^3, -3y x^2, 8 cos x + 3 z x^2)
  & = vec(3, -3y x^2, 8 cos x + 3 z x^2)
$

==
Let $C$ be a smooth, simple closed curve in the $y z$-plane that has length $L$ and encloses a region of area $A$. Calculate
$
  integral.cont_C F dot dif r,
$
where $C$ is traversed *clockwise* when viewed from the positive $x$-axis.
#divider()

By Stokes theorem for a line integral
$
  integral.cont_C F dot dif r & = integral.double_S (nabla times F) dot n dif S
$
$n$ points in a direction such that $n$ and the direction of $C$ follow the right hand rule.
Since $C$ is in the $y\-z$ plane and traversed clockwise, $n = -i$.

$
  integral.cont_C F dot dif r & = integral.double_S (nabla times F) dot -i dif S = -3 A quad \
$$
  ("curl" F dot -i "is the negative of only the i component of the curl")
$

==
Let $S$ be a smooth, closed and bounded surface in $RR^3$ that has surface area $B$ and encloses a region of volume $V$. Calculate the outward flux of $F$ across the surface $S$, and enter your answer in the following box:
#divider()

By the divergence theorem

By the Divergence theorem,
$
  "flux" & = integral.surf_S F dot n dif S \
         & = integral.triple_E nabla dot F dif V \
         & = integral.triple_E 8 dif V \
         & = 8V
$

=
Consider the one-sheeted hyperboloid parameterised by
$
  x = -cosh(u) cos(v), quad y = cosh(u) sin(v), quad z = -sinh(u)
$
where $u in [-1, 1]$ and $v in [0, 2 pi]$. A plot of the surface is given below:

#image("assets/q7.png")

#divider()

==
Find the tangent vectors $T_u$ and $T_v$.
#divider()

$
  T_u & = vec(-sinh(u)cos(v), sinh(u)sin(v), -cosh(u)) \
  T_v & = vec(cosh(u)sin(v), cosh(u)cos(v), 0) \
$

==
Find $T_u times T_v$.

To check your answer, you are given that when $v = pi$ and $u = ln(2)$,
$
  T_u times T_v = vec(-25\/16, 0, -15\/16).
$
#divider()

$
  T_u times T_v & = abs(vec(-cosh^2(u)cos(v), -cosh^2(u)sin(v), -sinh(u)cosh(u)sin^2(v) - sinh(u)cosh(u)cos^2(v))) \
                & = abs(vec(cosh^2(u)cos(v), -cosh^2(u)sin(v), -sinh(u)cosh(u))) \
$

==
By considering the $z$ component of $T_u times T_v$, determine which of the following normals orients the surface with outward pointing normals.

- $n = T_u times T_v$
- $n = -T_u times T_v$
#divider()

Choose a value for $u$, lets say $u > 0$. Converting this to cartesian coordinates, we can tell that this is the bottom half of the surface as $z = -sinh(u)$ which is negative when $u > 0$.

$T_u times T_v$'s $z$ component is $-sinh(u) times cosh(u)$ which is negative for $u > 0$. However, for the normal to be pointing out in the bottom half of the surface, it should face up and be positive.

Therefore, $n = -T_u times T_v$.

==
The surface above is chosen to be *oriented with the outward normal* $n$ from part (c). For the vector field
$
  F = x i + y j - z k,
$
write $F dot n$ as a function $f(u, v)$.
#divider()

$
  F(u, v) = -cosh(u)cos(v) i + cosh(u)sin(v) j + sinh(u) k
$

$
  F dot n & = vec(-cosh(u)cos(v), cosh(u)sin(v), sinh(u)) dot -t_u times t_v \
          & = vec(-cosh(u)cos(v), cosh(u)sin(v), sinh(u)) dot vec(-cosh^2(u)cos(v), cosh^2(u)sin(v), sinh(u)cosh(u)) \
          & = cosh^3(u)cos^2(v) + cosh^3(u)sin^2(v) + sinh^2(u)cosh(u) \
          & = cosh^3(u) + sinh^2(u)cosh(u) \
          & = cosh(u)(cosh^2(u) + sinh^2(u)) \
          & = cosh(u)(1 + 2sinh^2(u))
$

==
Hence calculate the flux integral which has the two equivalent forms:
$
  integral.double_S F dot dif S = integral.double_S F dot n dif S.
$

You might find the following identities useful:
$
    cos^2(x) + sin^2(x) = 1 quad quad & cos(2x) = 2 cos^2(x) - 1, \
  cosh^2(x) - sinh^2(x) = 1 quad quad & cosh(2x) = 2 cosh^2(x) - 1.
$
#divider()

$
  integral.double_S F dot dif S & = integral_0^(2pi) integral_(-1)^1 cosh(u)(1 + 2sinh^2(u))
  dif u dif v \
  & = 2 pi integral_(-1)^1 cosh(u)(1 + 2sinh^2(u))
  dif u \
  "Let" s & = sinh(u) \
  & = 2pi integral_(-sinh(1))^sinh(1) 1 + 2s^2 dif s \
  & = 2pi [s + 2/3s^3]_(-sinh(1))^(sinh(1)) \
  & = 2pi [sinh(1) + 2/3 sinh^3(1) + sinh(1) + 2/3 sinh^3(1)]
  & = 4pi [sinh(1) + 2/3 sinh^3(1)] \
  & = 4pi sinh(1) + 8/3 sinh^3(1) \
$

=
Consider the function $f: RR^2 -> RR$ defined by
$
  f(x, y) = (8x^33 + 9y^33)^(1\/33).
$
#divider()

==
For $(x, y) != (0, 0)$, find the partial derivatives of $f(x, y)$:
$
  (partial f) / (partial x) quad "and" quad (partial f) / (partial y).
$
#divider()

Using the chain rule

$
  (partial f)/(partial x) & = 1/33(8x^33 + 9y^33)^(-32/33) times 8 dot 33 x^32 & = (8x^32)/(8x^33 + 9y^33)^(32/33) \
  (partial f)/(partial y) & = 1/33(8x^33 + 9y^33)^(-32/33) times 9 dot 33 y^32 & = (9y^32)/(8x^33 + 9y^33)^(32/33) \
$


==
For positive integers $n$, find the following limits:
$
  lim_(n -> infinity) (partial f) / (partial x) (0, 1 / n), quad
  lim_(n -> infinity) (partial f) / (partial x) (1 / n, 1 / n).
$
Does $lim_((x, y) -> (0, 0)) (partial f) / (partial x) (x, y)$ exist?
#divider()

$
    (partial f)/(partial x)(0, 1/n) & = (8 dot 0^32)/(8 dot 0^33 + 9 dot (1/n)^33)^(32/33) \
                                    & = 0 \
  (partial f)/(partial x)(1/n, 1/n) & = (8 dot (1/n)^32)/(8 dot (1/n)^33 + 9 dot (1/n)^33)^(32/33) \
                                    & = (8 dot n^(-32))/(8 dot n^(-33) + 9 dot n^(-33))^(32/33) \
                                    & = (8 dot n^(-32))/(n^(-33) (8 + 9))^(32/33) \
                                    & = (8 dot n^(-32))/(17^(32/33) n^(-32)) \
                                    & = 8/17^(32/33)
$

It does not exist as you end up with $0/0$.


==
Find the values of
$
  (partial f) / (partial x) (0, 0) quad "and" quad (partial f) / (partial y) (0, 0).
$
#divider()

Using first principles,
$
  (partial f)/(partial x)(0, 0) & = lim_(h->0) (f(0+h, 0) - f(0, 0))/h \
                                & = (8h^33)^(1\/33) \
                                & = 8^(1/33) \
  (partial f)/(partial y)(0, 0) & = lim_(h->0) (f(0, 0+h) - f(0, 0))/h \
                                & = (9h^33)^(1\/33) \
                                & = 9^(1/33)
$


==
Recall that $(partial f) / (partial bold(v)) (bold(x)_0)$, the directional derivative of $f$ at $bold(x)_0$ in the direction of $bold(v) != bold(0)$, is defined via
$
  (partial f) / (partial bold(v)) (bold(x)_0) = lim_(h -> 0) (f(bold(x)_0 + h hat(bold(v))) - f(bold(x)_0)) / h,
$
where $hat(bold(v)) = bold(v) / norm(bold(v))$.

What are the values of $nabla f(bold(0)) dot hat(bold(v))$ and $(partial f) / (partial bold(v)) (bold(0))$ where $bold(v) = vec(6, 1)$?

Is $f$ a differentiable function at the origin? Explain your answer.
#divider()

$
  hat(v) = 1/norm(v) v & = 1/sqrt(37) vec(6, 1) \
$

$
  nabla f(0) dot hat(v) & = vec(8^(1/33), 9^(1/33)) dot 1/sqrt(37) vec(6, 1) & = (6 dot 8^(1/33) + 9^(1/33))/sqrt(37)
$

$
  (partial f)/(partial v)(0) & = lim_(h->0) (f(h hat(v)) - f(0))/h \
                             & = (8 dot (6/sqrt(37) h)^33 + 9 dot (1/sqrt(37) h)^33)^(1\/33) / h \
                             & = h(8 dot (6/sqrt(37))^33 + 9 dot (1/sqrt(37))^33)^(1/33) / h \
                             & = (8 dot 6^33 + 9)^(1/33)/sqrt(37)
$

=
Let
$
  A = {z in CC "such that" |"Im"(z)| <= 10}
$
and
$
  B = {z in CC "such that" "Im"(z) != 5}.
$
#divider()

Set is open if the set does not include any points on its boundary.
Therefore $A$ and not open and $B$ is open.

Set is path connected if there is a path through the set from any point to any other point.
$A$ is an infinitely long rectangle meaning it is path connected.
$B$ is separated by the line $Im(z) = 5$ meaning it is not path connected.

A set is a domain if it is both open and path connected. Thus neither $A$ or $B$ is a domain.

==
Let
$
  D = {z in CC "such that" 5 < |z| < 7 "and" pi / 12 < "Arg"(z) < pi / 6},
$
and define $f: CC without {0} -> CC$ by
$
  f(z) = i z^3 / (|z|^5).
$
Find real numbers $alpha$, $beta$, $gamma$ and $delta$ such that the image of $D$ under $f$ is equal to the set
$
  {z in CC "such that" alpha < |z| < beta "and" gamma < "Arg"(z) < delta}.
$
Enter the values in the following boxes:
#divider()

By substituting $z = r e^(i theta)$ into the map, we can find how the map changes $abs(z)$ and $angle z$.

$
  f(z) & = i z^3/abs(z)^5
  & = i (r e^(i theta))^3/abs(r e^(i theta))^5
  & = i r^3 e^(i 3 theta) dot 1/r^5
  & = 1/r^2 e^(i(3 theta + pi/2))
$

Thus, our new bounds are $1/5^2 = 1/25, 1/7^2 = 1/49, 3 dot pi/12 + pi/2 = 3 pi/4, 3 dot pi/6 + pi/2 = pi$.

Therefore
$
  alpha & = 1/49 quad
          beta & = 1/25 quad
                 gamma & = 3 pi/4 quad
                         delta & = pi
$

=
Let $f(x + i y) = u(x, y) + i v(x, y)$ for $(x, y) in RR^2$, where
$
  u(x, y) = x^2 - y^2 - 3x + cos(x) cosh(y)
$
is *harmonic* on $RR^2$, and $v(x, y)$ is the harmonic conjugate for $u(x, y)$ on $RR^2$ such that $v(0, 0) = 0$.

==
Find $u_x (x, y)$ and $u_y (x, y)$.
#divider()

$
  u_x & = 2x - 3 - sin x cosh y \
  u_y & = -2y + cos x sinh y
$

==
Find $f'(i)$.
#divider()

Since $f$ is analytic
$
     f' & = u_x - i u_y \
  f'(i) & = f'(0, 1) = -3 + i(2 - sinh(1))
$

==
Find $v(x, y)$.
#divider()

From part d)
$
  f(z) & = z^2 - 3z + cos(z)
$
Substituting $z = x + i y$ gives
$
  f(x + i y) & = (x + i y)^2 - 3(x + i y) + cos(x + i y) \
             & = x^2 + 2i x y - y^2 - 3x - 3i y + cos(x)cos(i y) - sin(x)sin(i y) \
             & = x^2 - y^2 - 3x + cos(x)cosh(y) + i (2x y - 3y - sin(x)sinh(y)) \
$
Since $f(x + i y) = u(x, y) + i v(x, y)$, $v(x, y) = 2 x y - 3y - sin(x)sinh(y)$

==
Find $f(z)$ for $z in CC$, expressing your answer solely in terms of known entire functions of $z$ (e.g., polynomials, exponential, trigonometric and hyperbolic functions).
#divider()

Since $f'$ is analytic, it is determined by its values on the real axis, thus we can set $y = 0$ and replace $x$ with $z$.
$
  f'(z) & = 2z - 3 - sin(z) \
   f(z) & = z^2 - 3z + cos(z)
$

=
==
Find $log(-sqrt(3) + i)$, expressing your answer in terms of an arbitrary integer $k$.
#divider()

$
  log(z) & = ln abs(z) + i arg(z) \
         & = ln sqrt(sqrt(3)^2 + 1^2) + i arctan(-1/sqrt(3)) \
         & = ln 2 + i ((5pi)/6 + 2k pi)
$

==
Find $"Log"(-sqrt(3) + i)$.
#divider()

The principle log ensures that $-pi < arg(z) < pi$.
Thus
$
  "Log"(-sqrt(3) + i) = ln 2 + i (5 pi)/6
$

==
Let $log_alpha (z)$ be the branch of the logarithm function defined by the choice of argument
$
  6 pi < arg_alpha (z) <= 8 pi.
$
Find $log_alpha (-sqrt(3) + i)$.
#divider()

$
  6pi < (5 pi)/6 + 2 k pi <= 8pi \
  6pi < (41 pi)/6 <= 8 pi
$

Therefore
$
  log_alpha (-sqrt(3) + i) = ln 2 + i (41 pi)/6
$

==
Consider the function
$
  f(z) = log_alpha (i z - 5 + 2 i).
$
Find a complex number $w$ in the domain of $f$ such that the function is *not* analytic at $w$.
#divider()

Not analytic when parameter of the log is on the branch cut.

Branch cut is at $6pi$ or $0pi$. Thus if $i z - 5 + 2 i$ is real and positive the function won't be analytic.

$
  Re(i z - 5 + 2 i) & > 0 \
             -y - 5 & > 0 \
                  y & < -5 \
  Im(i z - 5 + 2 i) & = 0 \
              x + 2 & = 0 \
                  x & = -2
$

=
Let $gamma$ be the line segment from $0$ to $5 + 5i$, parametrised as
$
  gamma(t) = (5 + 5i) t, quad 0 <= t <= 1,
$
and let $f(z) = e^(6|z|)$.

==
Find the derivative of the parametrisation $gamma'(t)$.
#divider()

$
  gamma'(t) = 5 + 5i
$

==
Find $f(gamma(t))$ as a function of $t$.
#divider()

$
         f(z) & = e^(6abs(z)) \
  f(gamma(t)) & = e^(6 abs((5 + 5i)t)) & = e^(6 sqrt(50 t^2)) & = e^(30sqrt(2) t)
$

==
Evaluate
$
  I = "Re"(integral_gamma e^(6|z|) dif z).
$
#divider()

$
  integral_gamma f(z) dif z & = integral_gamma f(gamma(t)) gamma'(t) dif t
  & = integral_0^1 e^(30 sqrt(2) t) (5 + 5i) dif t \
  & = (5 + 5i) [1/(30 sqrt(2)) e^(30 sqrt(2) t)]_0^1
  & = (5 + 5i) [e^(30sqrt(2)) - 1]/(30sqrt(2)) \
  Re(integral_gamma f(z) dif z) & = 5[e^(30sqrt(2)) - 1]/(30sqrt(2))
  & = (sqrt(2)[e^(30sqrt(3)) - 1])/12
$

==
Define functions $f: CC -> CC$ and $g: CC -> CC$ by
$
  f(x + i y) = (e^(4x) cos(4y)) / (x - 3 + i y) quad "and" quad g(x + i y) = (e^(4x) sin(4y)) / (x - 3 + i y)
$
for all $x, y in RR$. Let $gamma$ be the contour given by the circle $|z - 3| = 4$, oriented anti-clockwise. Given that
$
  integral.cont_gamma g(z) dif z = 0,
$
find
$
  J = integral.cont_gamma f(z) dif z.
$
#divider()

$
  J & = J + i integral.cont_gamma g(z) dif z = integral.cont_gamma f + g i dif z quad "since g integral = 0" \
    & = integral.cont_gamma (e^(4x) cos(4 y) + e^4x sin(4y))/(x - 3 + i y) dif z \
    & = integral.cont_gamma (e^(4x)e^(i 4 y))/(x + i y - 3) dif z \
    & = integral.cont_gamma e^(4z)/(z - 3) dif z \
    & = 2 pi i e^(4 dot 3) quad "using the cauchy integration (z = 3 is within the contour)" \
    & = 2 pi i e^12
$

=
==
Consider the function
$
  f(z) = 2 / (z + 4) + 5 / (z - 16 i).
$
There are three maximal regions for Laurent series expansions of $f(z)$ about the point $z_0 = -8 i$, which can be described by the inequalities
$
  |z + 8 i| < R_1, quad R_1 < |z + 8 i| < R_2 quad "and" quad R_2 < |z + 8 i|.
$
What are $R_1$ and $R_2$?
#divider()

The regions for a a Laurent series are bounded by circle centered at $z_0$ with a radius the distance of the function's singularities from $z_0$.

Thus, the two bounds we have are
$
     abs(-4 + 8i) & = 4 sqrt(5) \
  abs(-16 i + 8i) & = 24 \
$

Thus $R_1 = 4 sqrt(5), R_2 = 24$.

==
Now consider the function
$
  g(z) = 5 / (z - 16 i).
$
Find constants $a$ and $b$ such that the function can be rewritten as
$
  g(z) = a / (1 - b (z + 8 i)).
$
#divider()

$
            5/(z - 16i) & = a/(1 - b(z + 8i)) \
       5 - 5b z - 40b i & = z a - 16 i a \
                      a & = -5b \
             5 - 40 b i & = -16 i a \
  16 dot 5 b i - 40 b i & = 5 \
                      b & = -i/24 \
                      a & = (5 i)/24
$

==
Let
$
  sum_(n=-oo)^(oo) c_n (z + 8 i)^n
$
be the Laurent series for $g(z)$ about $z_0 = -8 i$ that is valid at the point $-33 i$. Find the coefficients $c_(-3)$ and $c_9$.
#divider()

The bounds for $g(z)$ is $abs(16i + 8i) = 24$.

Since $abs(-33i + 8i) = 25 > 24$, we are in the outer region.

Thus we can rewrite $g(z)$ as
$
  a/(1 - b(z + 8i)) & = a/(1 - b omega) & = -a/(b omega)/(1 - 1/(b omega)) quad "where" omega = z + 8 i
$

Thus,
$
  g(z) = -a/(b omega) sum (1/(b omega))^n = -a/(b omega) sum b^(-n)omega^(-n) = -sum a b^(-n - 1) omega^(-n-1)
$

Thus,
$
  c_(-3) & = -a b^(-3) \
         & = -(5i)/24 dot (-i/24)^(-3) \
         & = -2880
$
Since we are in the outer region, there are no positive powers so $c_9 = 0$.

=
==
Consider the integral
$
  I = integral_0^(2 pi) 1/(6 + 3 cos(theta)) dif theta.
$
By using the substitution $z = e^(i theta)$ this integral is equivalent to
$
  integral.cont_(abs(z) = 1) a/(z^2 + b z + c) dif z,
$
for some constants $a$, $b$ and $c$. Find these constants.
#divider()

By euler's formula
$
  z + 1/z = e^(i theta) + e^(-i theta) = cos(theta) + i sin(theta) + cos(theta) - i sin theta = 2 cos(theta) \
  cos(theta) = (z + 1/z)/2
$

$
  (dif z)/(dif theta) = i e^(i theta) quad
  dif z = i z dif theta quad
  dif theta = 1/(i z) dif z
$

Thus
$
  I = integral 1/(6 + 3 cos theta) dif theta = integral 1/(6 + 3 (z + 1/z)/2) 1/(i z) dif z \
  = integral 1/(6 i z + 3/2 i z^2 + 3/2 i) dif z
  = integral -(2/3 i)/(z^2 + 4 z + 1) dif z
$
Therefore $a = -2/3 i quad b = 4 quad c = 1$.

==
Now suppose you are given the identity
$
  integral_0^(2 pi) e^(5 i theta)/(24 + 6 cos(theta)) dif theta
  = -(2i)/6 integral.cont_(abs(z) = 1) z^5/((z - (sqrt(15) - 4))(z - (-sqrt(15) - 4))) dif z.
$
Evaluate the integrals
$
  J = integral_0^(2 pi) cos(5 theta)/(24 + 6 cos theta) dif theta
  quad "and" quad
  K = integral_0^(2 pi) sin(5 theta)/(24 + 6 cos theta) dif theta.
$
#divider()

$
  J + i K = integral (cos(5 theta) + sin(5 theta))/(24 + 6 cos theta) dif theta = -(2 i)/6 integral_(abs(z) = 1) z^5/(z - (sqrt(15) - 4)(z - (-sqrt(15) - 4))) dif z
$

This integral has the roots $sqrt(15) - 4$ and $-sqrt(15) - 4$.
Since only $sqrt(15) - 4$ is within $abs(z) = 1$, the integral equals
$
  2 pi i dot -(2 i)/6 dot (sqrt(15) - 4)^5/(sqrt(15) - 4 - (-sqrt(15) - 4)) & = 1/3 pi dot (sqrt(15) - 4)^5/sqrt(15)
$

=
==
Consider the function $f$ defined by the expression
$
  f(z) = (sin(2z) + (3 + 3i) z)/(-5 z^2 + 3 i z).
$
This function has two singularities $a, b in CC$, with $abs(a) < abs(b)$. Find the values of the singularities of $f$.
#divider()

Singularities occur when
$
  -5z^2 + 3 i z & = 0 \
     z(3i - 5z) & = 0 \
$
$
  z = 0 "or" 3i - 5z = 0 \
  z = 3i/5
$

==
Next, consider the function $g$ defined by the expression
$
  g(z) = ((e^(-2 i z) - e^(-2 z)) sin(3 pi z))/((3 z^6 - 8 z^5)(z - 2i)).
$
You are given that this function has three singularities, $0$, $8/3$ and $2i$. Classify these singularities.
#divider()

The singularity order is the order of zero in denominator subtract order of zero in numerator.

$
  g(z) & = ((e^(-2 i z) - e^(-2 z)) sin(3 pi z))/(z^5(3z - 8)(z - 2i)) \
$

Singularity $0$
$
  (0 dot 0)/(0^5) "order is" 5 - 2 = 3 \
$
Singularity $8/3$
$
  (0)/(0) "order is" 1 - 1 = 0 \
$
Singularity $2i$
$
  1/0 "order is" 1 - 0 = 1 \
$

==
Now, consider the function $h$ defined by the expression
$
  h(z) = (cos(2z) - cosh(2z))/((z + 4)(3z + (9 + 9i))).
$
You are given that this function has two singularities, $-4$ and $-3 - 3i$, and that both are simple poles. Calculate the residues of these singularities.
#divider()

First singularity $z = -4$
$
  h(z) = (cos(8) - cosh(8))/(-13 + 9 + 9i) = (cos(8) - cosh(8))/(9i - 3)
$

Second is $z = -3 - 3i$
$
  h(z) = (cos(6 + 6i) - cosh(6 + 6i))/(3(-3 - 3i + 4)) = (cos(6 + 6i) - cosh(6 + 6i))/(3 - 9i)
$

=
==
In this question, we shall be interested in using complex methods to evaluate real improper integrals. First, consider the improper integral
$
  integral_(-infinity)^infinity (cos(2x) dif x)/(3x^2 + 12x + 15). quad (*)
$
Based solely on the behaviour of the integrand of $(*)$, briefly explain why this improper integral must converge.
#divider()

The denominator is
$
  3x^2 + 12x + 15 = 3((x + 2)^2 + 1) > 0,
$
so the integrand is continuous on $RR$. Since $abs(cos(2x)) <= 1$,
$
  abs(cos(2x)/(3x^2 + 12x + 15)) <= 1/(3x^2 + 12x + 15) tilde 1/(3x^2) "as" abs(x) -> infinity.
$
By comparison with $integral 1/x^2 dif x$, which converges at infinity, the integral converges (absolutely).

==
Now, consider the contour $C = C_1 + C_2$, where
$
  C_1: z(x) = x, quad -R <= x <= R, \
  C_2: z(theta) = R e^(i theta), quad 0 <= theta <= pi,
$
and $R$ is "sufficiently large". To calculate $(*)$ via complex methods, we use the residue theorem on
$
  integral.cont_C f(z) dif z.
$
Find the integrand $f(z)$ and the smallest possible valid bound $R > dots$.
#divider()

Take
$
  f(z) = e^(2 i z)/(3z^2 + 12z + 15),
$
since $Re(e^(2 i x)) = cos(2x)$ on the real line, and $e^(2 i z)$ is bounded in the upper half plane.

The poles occur when
$
  3z^2 + 12z + 15 & = 0 \
     z^2 + 4z + 5 & = 0 \
                z & = -2 plus.minus i
$
Both have modulus $sqrt(4 + 1) = sqrt(5)$, so for $C$ to enclose the pole $-2 + i$ we need
$
  R > sqrt(5).
$

==
Now, consider the new contour integral
$
  integral_(C_2) (3 e^(i z) dif z)/(z^2 - 4z + 4),
$
where $C_2$ is the semicircular contour (without the diameter along the real line) for appropriately large $R$. Then, by the #underline[#h(2cm)], we find that
$
  abs(integral_(C_2) (3 e^(i z) dif z)/(z^2 - 4z + 4)) <= dots -> 0
$
as $R -> infinity$. (Enter the smallest possible valid bound via standard methods.)
#divider()

By the ML-inequality (estimation lemma), $abs(integral_C g(z) dif z) <= M L$ where $abs(g(z)) <= M$ on $C$ and $L$ is the length of $C$.

On $C_2$, with $z = x + i y$ and $y >= 0$:
$
  abs(e^(i z)) = e^(-y) <= 1, \
  abs(z^2 - 4z + 4) = abs(z - 2)^2 >= (abs(z) - 2)^2 = (R - 2)^2.
$
So
$
  abs((3 e^(i z))/(z^2 - 4z + 4)) <= 3/(R - 2)^2.
$
The length of $C_2$ is $pi R$, so
$
  abs(integral_(C_2) (3 e^(i z) dif z)/(z^2 - 4z + 4)) <= (3 pi R)/(R - 2)^2 -> 0 "as" R -> infinity.
$
