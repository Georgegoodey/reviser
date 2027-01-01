INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'calculus-optimisation';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'limits-continuity-derivatives', 0, $$Limits, continuity and derivatives$$, $note$A moving car has a speed at every instant. But speed is distance divided by time, and in a single instant no time passes. The way out is to take shorter and shorter times, and to ask which number the results approach.

### Limits

A **function** $f$ takes a number $x$ and gives back a number $f(x)$. Its **graph** is the curve of all points $(x, f(x))$.

Suppose that $f(x)$ gets and stays as close as you like to one number $L$, once $x$ is close enough to $a$ on either side. Then $L$ is the **limit** of $f(x)$ as $x$ approaches $a$: [1]

$$
\lim_{x \to a} f(x) = L
$$

Only the values near $a$ count. The value at $a$ itself is left out on purpose. So a limit says nothing about $f(a)$: it can equal $L$, it can be some other number, or $f$ can have no value at $a$ at all, in which case it is **undefined** there. [1]

There may also be no limit. For example, the values may approach one number from the left and a different one from the right. [1]

### Continuity

A function $f$ is **continuous** at $a$ if three things are true: [2]

- $f(a)$ is defined;
- the limit of $f(x)$ as $x$ approaches $a$ exists;
- the limit and $f(a)$ are the same number.

It is not enough that the limit exists: it must be the value of $f$ at $a$. [2]

### The derivative

Take a step $h$ from $a$. The average rate of change over this step is

$$
\frac{f(a + h) - f(a)}{h}
$$

It is also the **slope** of the straight line through the two points of the graph: how far the line goes up for each unit to the right. A negative slope means that it goes down. The limit of this fraction as $h$ approaches 0 is the **derivative** of $f$ at $a$, written $f'(a)$. If it exists, $f$ is **differentiable** at $a$. [3]

So the derivative is the rate at which $f$ is changing at that point. It is also the slope of the **tangent line**, the straight line through the point that the graph resembles more and more as you zoom in there. [3] It does not tell you how large $f(a)$ is.

Here $h$ may be positive or negative, so the slopes found from the left and from the right must approach the same number. At a **corner** they approach different numbers, and there is no derivative, although the graph has no break. [4]

The derivatives at all points together form a new function, $f'$. [4] Some rules give it directly: [5]

- A constant function, which has the same value everywhere, has derivative 0.
- $x^n$ has derivative $n x^{n-1}$, for $n = 1, 2, 3$ and so on. For example, $x^3$ gives $3x^2$.
- A sum is differentiated term by term, and a constant factor stays in front.

### Worked example

Let $f(x) = x^2$ for $x \le 1$, and $f(x) = 3 - 2x$ for $x > 1$. What happens at 1?

1. The value is $f(1) = 1$. From the left, $x^2$ approaches 1. From the right, $3 - 2x$ approaches 1 too. So $f$ is continuous at 1. [2]
2. For a step $h < 0$, the average rate is $\frac{(1 + h)^2 - 1}{h} = 2 + h$, which approaches 2.
3. For a step $h > 0$, it is $\frac{3 - 2(1 + h) - 1}{h} = -2$.
4. The two sides disagree, so $f$ has no derivative at 1. The graph has a corner. [4]

Now change only the value at 1, to $f(1) = 4$. The limit is still 1, but $f$ is no longer continuous there. [2]

### The usual mistake

Having a limit, being continuous and having a derivative are three different things. Every function that is differentiable at a point is continuous there, and every function that is continuous at a point has a limit there. Neither statement works backwards. [2] [4]$note$
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$OpenStax Calculus Volume 1: The Limit of a Function$$, 'https://openstax.org/books/calculus-volume-1/pages/2-2-the-limit-of-a-function#fs-id1170572280146'),
    (2, $$OpenStax Calculus Volume 1: Continuity$$, 'https://openstax.org/books/calculus-volume-1/pages/2-4-continuity#fs-id1170573262889'),
    (3, $$OpenStax Calculus Volume 1: Defining the Derivative$$, 'https://openstax.org/books/calculus-volume-1/pages/3-1-defining-the-derivative#fs-id1169739028315'),
    (4, $$OpenStax Calculus Volume 1: The Derivative as a Function$$, 'https://openstax.org/books/calculus-volume-1/pages/3-2-the-derivative-as-a-function#fs-id1169737931659'),
    (5, $$OpenStax Calculus Volume 1: Differentiation Rules$$, 'https://openstax.org/books/calculus-volume-1/pages/3-3-differentiation-rules#fs-id1169738828810')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('no-limit-from-two-sides', $card$A function settles on one number from the left of $a$ and on a different number from the right. What is its limit at $a$?$card$, $card$It has none. Both sides must approach the same number.$card$, 'https://openstax.org/books/calculus-volume-1/pages/2-2-the-limit-of-a-function#fs-id1170572334719'),
    ('derivative-as-limit', $card$The derivative of $f$ at $a$ is the limit of which fraction?$card$, $card$$\frac{f(a + h) - f(a)}{h}$, as $h$ approaches 0.$card$, 'https://openstax.org/books/calculus-volume-1/pages/3-1-defining-the-derivative#fs-id1169739028315'),
    ('tangent-line', $card$What is the tangent line to a graph at a point?$card$, $card$The straight line through the point whose slope is the derivative there.$card$, 'https://openstax.org/books/calculus-volume-1/pages/3-1-defining-the-derivative#fs-id1169739218205'),
    ('differentiable-so-continuous', $card$A function is differentiable at a point. Is it also continuous there?$card$, $card$Yes, always.$card$, 'https://openstax.org/books/calculus-volume-1/pages/3-2-the-derivative-as-a-function#fs-id1169737931659'),
    ('power-rule', $card$What is the derivative of $x^n$, for a positive whole number $n$?$card$, $card$$n x^{n-1}$$card$, 'https://openstax.org/books/calculus-volume-1/pages/3-3-differentiation-rules#fs-id1169738949189')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('limit-ignores-the-point', 'continuity-at-a-point', 'derivative-rate-of-change', 'corner-has-no-derivative');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'chain-rule-integrals', 1, $$The chain rule and integrals$$, $note$A derivative tells you how fast one quantity changes. Two questions follow. If one change drives another, how fast is the last one? And if you know the rate at every moment, how much has changed in total? Rates along a chain are multiplied. Rates over time are added up.

### The chain rule

Let $u$ depend on $x$, and let $y$ depend on $u$. Write $\frac{dy}{dx}$ for the derivative of $y$, seen as a function of $x$. If both derivatives on the right exist, the **chain rule** says: [1]

$$
\frac{dy}{dx} = \frac{dy}{du} \cdot \frac{du}{dx}
$$

A tiny step in $x$ is first multiplied by $\frac{du}{dx}$, which gives the step in $u$. That step is then multiplied by $\frac{dy}{du}$. This is why the rates are multiplied and not added. Take $\frac{dy}{du}$ at the value that $u$ has for this $x$. [1] Suppose that $u$ falls by 4 for each unit of $x$, and $y$ rises by $\frac{1}{2}$ for each unit of $u$. Then $y$ changes at the rate $\frac{1}{2} \cdot (-4) = -2$, so it falls by 2 for each unit of $x$.

### The definite integral

Let $f$ be continuous on the stretch from $a$ to $b$, with $a < b$. Cut the stretch into narrow strips. Multiply the width of each strip by the value of $f$ somewhere in it, and add the results. As all the strips get narrower, the sum approaches a limit, the **definite integral** of $f$ from $a$ to $b$: [2]

$$
\int_a^b f(x) \, dx
$$

Where the graph is below the $x$ axis, the line at height 0, $f(x)$ is negative, so those strips count as negative. The integral is therefore the area above the axis minus the area below it, the **net signed area**. If $f$ is a velocity, driving backwards is subtracted: you get the change in position, not the distance driven. [3]

### The fundamental theorem of calculus

Fix the left end $a$ and let the right end $x$ move. This gives a function of $x$, where $t$ stands for the positions from $a$ to $x$:

$$
F(x) = \int_a^x f(t) \, dt
$$

Move $x$ to the right by a tiny step $h$. The new strip has width $h$ and a height of about $f(x)$, so it adds about $f(x) \cdot h$. Divide by $h$, and the rate is $f(x)$. For a continuous $f$ this is exact in the limit: $F'(x) = f(x)$. The integral grows at a rate equal to the present value of $f$. The area collected so far does not matter, and neither does the slope of $f$. [4]

An **antiderivative** of $f$ is any function whose derivative is $f$. Adding a constant to an antiderivative gives another one, because constants have derivative 0. On an unbroken stretch there are no others: any two antiderivatives of $f$ differ by a constant. [5]

This gives a quick way to find an integral. If $f$ is continuous and $F$ is any antiderivative of it, then [6]

$$
\int_a^b f(x) \, dx = F(b) - F(a)
$$

Here is why. As a function of $x$, the integral from $a$ to $x$ is itself an antiderivative of $f$, so it is $F(x)$ plus a constant. It is 0 at $x = a$, so that constant is $-F(a)$. If you had used $F + C$ instead, for some constant $C$, both values would change by $C$, and the subtraction would remove it.

### Worked example

Take $f(x) = 3x^2 - 12$ from 0 to 3. An antiderivative is $F(x) = x^3 - 12x$, since its derivative is $3x^2 - 12$.

1. $F(3) = 27 - 36 = -9$ and $F(0) = 0$, so the integral is $-9$. [6]
2. $f$ is negative before $x = 2$ and positive after it. $F(2) = 8 - 24 = -16$.
3. From 0 to 2 the integral is $-16$: an area of 16 below the axis.
4. From 2 to 3 it is $-9 - (-16) = 7$: an area of 7 above the axis.
5. Check: $7 - 16 = -9$. [3]

### The usual mistake

People read an integral as the total area. In the example the total area is $16 + 7 = 23$, not $-9$. To find it, split the stretch wherever the sign of $f$ changes, and add the sizes of the parts. [3]$note$
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$OpenStax Calculus Volume 1: The Chain Rule$$, 'https://openstax.org/books/calculus-volume-1/pages/3-6-the-chain-rule#fs-id1169739353337'),
    (2, $$OpenStax Calculus Volume 1: The Definite Integral$$, 'https://openstax.org/books/calculus-volume-1/pages/5-2-the-definite-integral#fs-id1170572292984'),
    (3, $$OpenStax Calculus Volume 1: Area and the Definite Integral$$, 'https://openstax.org/books/calculus-volume-1/pages/5-2-the-definite-integral#fs-id1170572430386'),
    (4, $$OpenStax Calculus Volume 1: The Fundamental Theorem of Calculus, Part 1$$, 'https://openstax.org/books/calculus-volume-1/pages/5-3-the-fundamental-theorem-of-calculus#fs-id1170572229749'),
    (5, $$OpenStax Calculus Volume 1: Antiderivatives$$, 'https://openstax.org/books/calculus-volume-1/pages/4-10-antiderivatives#fs-id1165043404679'),
    (6, $$OpenStax Calculus Volume 1: The Fundamental Theorem of Calculus, Part 2$$, 'https://openstax.org/books/calculus-volume-1/pages/5-3-the-fundamental-theorem-of-calculus#fs-id1170572331198')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('chain-rule-where-to-evaluate', $card$The chain rule says $\frac{dy}{dx} = \frac{dy}{du} \cdot \frac{du}{dx}$. At which value of $u$ is $\frac{dy}{du}$ taken?$card$, $card$At the value that $u$ has for the given $x$.$card$, 'https://openstax.org/books/calculus-volume-1/pages/3-6-the-chain-rule#fs-id1169738923754'),
    ('integral-from-strips', $card$How is the definite integral of a continuous function built from narrow strips?$card$, $card$Multiply the width of each strip by the value of the function in it, and add. The integral is the limit as all the strips get narrower.$card$, 'https://openstax.org/books/calculus-volume-1/pages/5-2-the-definite-integral#fs-id1170572292984'),
    ('integral-of-velocity', $card$What does the integral of a velocity over a period of time give?$card$, $card$The change in position. Movement backwards is subtracted.$card$, 'https://openstax.org/books/calculus-volume-1/pages/5-2-the-definite-integral#fs-id1170572420092'),
    ('antiderivative-meaning', $card$What is an antiderivative of $f$?$card$, $card$A function whose derivative is $f$.$card$, 'https://openstax.org/books/calculus-volume-1/pages/4-10-antiderivatives#fs-id1165043404679')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('chain-rule-rates-multiply', 'integral-signed-area', 'ftc-rate-of-area', 'any-antiderivative-works');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'taylor-approximation', 2, $$Approximating with derivatives$$, $note$Many functions are hard to compute or to compare. Sums of powers of $x$, each multiplied by a number, are easy: they are called **polynomials**. The derivatives of a function at one point tell you which polynomial imitates it near that point.

### The tangent line

If $f$ is differentiable at $a$, its tangent line gives [1]

$$
f(x) \approx f(a) + f'(a)(x - a) \quad \text{for } x \text{ near } a
$$

The sign $\approx$ means "is about". The line matches the value and the slope of $f$ at $a$. Far from $a$ it can be a poor guide. [1]

### The next term

A line has the same slope everywhere, but the slope of $f$ usually changes. The rate at which the slope changes is the **second derivative** $f''$, the derivative of $f'$. [2] Match that too, and the approximation can curve: [3]

$$
f(x) \approx f(a) + f'(a)(x - a) + \frac{f''(a)}{2}(x - a)^2
$$

The 2 is there because the second derivative of $(x - a)^2$ is 2. More terms match more derivatives. The results are the **Taylor polynomials** of $f$ at $a$. [3] A function is called **smooth** if it has derivatives of every order: a second, a third and so on. [4]

### Points with slope zero

At a **local minimum**, no point nearby on either side has a lower value. At a **local maximum**, none has a higher one. If $f$ is differentiable at such a point, its derivative there is 0. [5]

The reverse is not certain. Let $f$ be smooth and $f'(a) = 0$. Then the $(x - a)^2$ term is the first one that can show a change. If $f''(a) > 0$, $a$ is a local minimum. If $f''(a) < 0$, it is a local maximum. If $f''(a) = 0$, this test says nothing, and all outcomes are still possible. [6] At 0, the functions $x^6$, $-x^6$ and $x^5$ all have first and second derivative 0. The first has a minimum there, the second a maximum, and the third keeps rising, so it has neither.

### Zero divided by zero

Let $f(x)$ and $g(x)$ both approach 0 as $x$ approaches $a$, with $g(x)$ not 0 near $a$. This alone does not settle what $\frac{f(x)}{g(x)}$ approaches. It depends on how fast each one shrinks, so every number is possible, and so is no limit at all. [7] [8]

If $f(a) = g(a) = 0$ and both have a derivative at $a$, with $g'(a)$ not 0, the tangent lines decide: the limit is $\frac{f'(a)}{g'(a)}$. [7] For example, $x^2 - 1$ and $4x - 4$ are both 0 at 1, with slopes 2 and 4. Their quotient approaches $\frac{1}{2}$.

### Worked example

Take $f(x) = x^3$ near 1. Then $f'(x) = 3x^2$ and $f''(x) = 6x$, so the value is 1, the slope is 3 and the second derivative is 6.

1. Tangent line at $x = 1.1$: $1 + 3 \cdot 0.1 = 1.3$. [1]
2. With the next term: $1.3 + \frac{6}{2} \cdot 0.1^2 = 1.33$. [3]
3. The true value is $1.1^3 = 1.331$.

### The usual mistake

If a function has derivatives of every order at $a$, the terms can go on without end. This is its **Taylor series**. It is tempting to think that the series must give back the function near $a$. It need not. Away from $a$ the sums may settle on no number, so that the series does not **converge**. Or they may converge to a wrong one. [9]

Let $f(x) = 0$ for $x \le 0$ and $f(x) = e^{-1/x}$ for $x > 0$, where $e$ is about 2.718. To the right of 0 this function starts so slowly that every derivative at 0 is 0. Its Taylor series at 0 is therefore 0 everywhere, but $f(x)$ is positive for every $x > 0$. [4] The derivatives at one point do not fix a function, not even close to that point.$note$
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$OpenStax Calculus Volume 1: Linear Approximations$$, 'https://openstax.org/books/calculus-volume-1/pages/4-2-linear-approximations-and-differentials#fs-id1165042639971'),
    (2, $$OpenStax Calculus Volume 1: Higher-Order Derivatives$$, 'https://openstax.org/books/calculus-volume-1/pages/3-2-the-derivative-as-a-function#fs-id1169738225636'),
    (3, $$OpenStax Calculus Volume 2: Taylor Polynomials$$, 'https://openstax.org/books/calculus-volume-2/pages/6-3-taylor-and-maclaurin-series#fs-id1167025234017'),
    (4, $$Wikipedia: Non-analytic smooth function$$, 'https://en.wikipedia.org/wiki/Non-analytic_smooth_function#An_example_function'),
    (5, $$OpenStax Calculus Volume 1: Local Extrema and Critical Points$$, 'https://openstax.org/books/calculus-volume-1/pages/4-3-maxima-and-minima#fs-id1165042086430'),
    (6, $$OpenStax Calculus Volume 1: The Second Derivative Test$$, 'https://openstax.org/books/calculus-volume-1/pages/4-5-derivatives-and-the-shape-of-a-graph#fs-id1165042355740'),
    (7, $$OpenStax Calculus Volume 1: L’Hôpital’s Rule$$, 'https://openstax.org/books/calculus-volume-1/pages/4-8-lhopitals-rule#fs-id1165043085155'),
    (8, $$Wikipedia: Indeterminate form 0/0$$, 'https://en.wikipedia.org/wiki/Indeterminate_form#Indeterminate_form_0/0'),
    (9, $$Wikipedia: Taylor series, Convergence and analyticity$$, 'https://en.wikipedia.org/wiki/Taylor_series#Convergence_and_analyticity')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('linear-approximation', $card$What is the tangent line approximation of $f(x)$ for $x$ near $a$?$card$, $card$$f(a) + f'(a)(x - a)$$card$, 'https://openstax.org/books/calculus-volume-1/pages/4-2-linear-approximations-and-differentials#fs-id1165042639971'),
    ('quadratic-taylor-coefficient', $card$What number multiplies $(x - a)^2$ in a Taylor polynomial of $f$ at $a$?$card$, $card$$\frac{f''(a)}{2}$$card$, 'https://openstax.org/books/calculus-volume-2/pages/6-3-taylor-and-maclaurin-series#fs-id1167025234017'),
    ('positive-second-derivative', $card$$f$ is smooth, $f'(a) = 0$ and $f''(a) > 0$. What kind of point is $a$?$card$, $card$A local minimum.$card$, 'https://openstax.org/books/calculus-volume-1/pages/4-5-derivatives-and-the-shape-of-a-graph#fs-id1165042355740'),
    ('quotient-of-slopes', $card$$f$ and $g$ are both 0 at $a$ and differentiable there, and $g'(a)$ is not 0. What does $\frac{f(x)}{g(x)}$ approach as $x$ approaches $a$?$card$, $card$$\frac{f'(a)}{g'(a)}$$card$, 'https://openstax.org/books/calculus-volume-1/pages/4-8-lhopitals-rule#fs-id1165043085155')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('second-order-taylor-term', 'second-derivative-zero', 'zero-over-zero', 'taylor-series-of-flat-function');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'gradient-jacobian', 3, $$The gradient and the Jacobian$$, $note$The height of a hill depends on two numbers: how far east you are, and how far north. The slope depends on the direction in which you walk. One **vector**, a list of numbers that you can picture as an arrow, holds the answer for all directions.

### Partial derivatives

A function $f(x, y)$ gives one number for each pair of numbers. Hold $y$ fixed and let only $x$ change. The ordinary derivative that you get is the **partial derivative** of $f$ with respect to $x$, written $\frac{\partial f}{\partial x}$. Hold $x$ fixed instead, and you get $\frac{\partial f}{\partial y}$. With more variables, all but one are held fixed. [1]

### The gradient

The **gradient** $\nabla f$ is the vector of all the partial derivatives, one entry for each variable: [2]

$$
\nabla f = \left( \frac{\partial f}{\partial x}, \frac{\partial f}{\partial y} \right)
$$

A function of two variables is **differentiable** at a point if a flat plane fits its graph there so well that the error becomes tiny even compared with the distance from the point. [3] For such a function, the gradient gives the slope in every direction. Let $u$ be a vector of length 1 that points where you want to go. The slope in that direction is the dot product: multiply matching entries and add. [2]

$$
\text{slope along } u = \nabla f \cdot u = |\nabla f| \cos \theta
$$

Here $|\nabla f|$ is the length of the gradient: square its entries, add, and take the square root. And $\theta$ is the angle between it and $u$. The number $\cos \theta$ is 1 if the two point the same way, 0 at a right angle, and $-1$ if they point in opposite ways. It is never outside this range. So, where the gradient is not zero: [2]

- $f$ rises fastest along the gradient, with slope $|\nabla f|$;
- $f$ falls fastest in the opposite direction, with slope $-|\nabla f|$.

This is about the slope at that one point. It does not say that the lowest point of $f$ lies in that direction.

### When partial derivatives are not enough

Partial derivatives look along two lines only. Let $f(x, y) = 0$ if $x = 0$ or $y = 0$, and let $f(x, y) = 1$ everywhere else. At $(0, 0)$ both partial derivatives are 0, as $f$ never changes along the axes. But $f$ is 1 at points as close to $(0, 0)$ as you like, so it is not continuous there. Along a diagonal it jumps, so it has no slope in that direction.

So partial derivatives that exist at a point guarantee very little there: not a slope in other directions, not continuity, and not differentiability. [4] If they also exist all around the point and are continuous at it, then $f$ is differentiable there. [3]

### The Jacobian

Now let a **map**, another word for a function, take $n$ numbers and give back $m$ numbers. Its **Jacobian matrix** has one row for each output and one column for each input. Each row holds the partial derivatives of one output. [5]

Let every output be differentiable at a point, and call the Jacobian there $J$. For a small change $h$ of the input, the output changes by about $Jh$, the matrix times the vector: each entry is the dot product of one row of $J$ with $h$. Multiplying by a matrix is a **linear map**, and no other linear map fits the change as well close to the point. [5] So $J$ plays the part that the slope of the tangent line plays for one variable.

### Worked example

Let $f(x, y) = x^2 + xy + 3y$ and $g(x, y) = xy$, at the point $(1, 1)$.

1. The partial derivatives of $f$ are $2x + y$ and $x + 3$. So $\nabla f = (3, 4)$, of length 5.
2. Along $u = (0.6, 0.8)$, the direction of the gradient, the slope is $1.8 + 3.2 = 5$. Along $-u$ it is $-5$. [2]
3. Along $(0.8, -0.6)$, at a right angle, it is $2.4 - 2.4 = 0$.
4. The gradient of $g$ is $(y, x) = (1, 1)$. The map that gives the pair $(f, g)$ has the Jacobian

$$
J = \begin{pmatrix} 3 & 4 \\ 1 & 1 \end{pmatrix}
$$

5. For $h = (0.1, -0.1)$, $Jh = (-0.1, 0)$. The true change is $(-0.1, -0.01)$. [5]

### The usual mistake

Do not take the largest partial derivative for the steepest slope. In the example it is 4, but the steepest slope is 5, in a direction between the axes. [2]$note$
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$OpenStax Calculus Volume 3: Partial Derivatives$$, 'https://openstax.org/books/calculus-volume-3/pages/4-3-partial-derivatives#fs-id1167794004707'),
    (2, $$OpenStax Calculus Volume 3: Gradient$$, 'https://openstax.org/books/calculus-volume-3/pages/4-6-directional-derivatives-and-the-gradient#fs-id1167793430971'),
    (3, $$OpenStax Calculus Volume 3: Differentiability$$, 'https://openstax.org/books/calculus-volume-3/pages/4-4-tangent-planes-and-linear-approximations#fs-id1167793220984'),
    (4, $$Wikipedia: Partial derivative, Definition$$, 'https://en.wikipedia.org/wiki/Partial_derivative#Definition'),
    (5, $$Boyd and Vandenberghe, Convex Optimization: Derivative and gradient$$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=654')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('slope-along-gradient', $card$How steep is a differentiable function in the direction of its gradient, where the gradient is not zero?$card$, $card$As steep as the length of the gradient.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-6-directional-derivatives-and-the-gradient#fs-id1167793430971'),
    ('differentiable-two-variables', $card$What does it mean that $f(x, y)$ is differentiable at a point?$card$, $card$A flat plane fits its graph there so well that the error is tiny even compared with the distance from the point.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-4-tangent-planes-and-linear-approximations#fs-id1167793220984'),
    ('continuous-partials', $card$What must hold for the partial derivatives of a function near a point, so that it is certainly differentiable at the point?$card$, $card$They exist all around the point and are continuous at it.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-4-tangent-planes-and-linear-approximations#fs-id1167793220984'),
    ('jacobian-shape', $card$A map takes $n$ numbers to $m$ numbers. How many rows and columns does its Jacobian matrix have?$card$, $card$$m$ rows, one for each output, and $n$ columns, one for each input.$card$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=654')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('partial-derivative-holds-fixed', 'gradient-vector', 'why-negative-gradient-is-steepest', 'partial-derivatives-not-enough', 'jacobian-best-linear-map');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'minima-convexity', 4, $$Minima and convex functions$$, $note$Derivatives describe a function close to one point, so on their own they only find points that are lowest nearby. For one kind of function, that is enough to know that nothing is lower anywhere.

### Points with gradient zero

A **local minimum** is a point with no lower value nearby. A **global minimum** has no lower value anywhere. For a maximum, read "higher" for "lower".

Let $f$ be differentiable at a local minimum, with room to move in every direction. Then its gradient there is zero, since otherwise a small step against the gradient would lead lower. For a differentiable function, the points with gradient zero are the **critical points**. [1] They are only candidates. To judge them, look at how $f$ curves.

### The Hessian

Differentiate each partial derivative again, with respect to each variable. The table of all these second partial derivatives is the **Hessian** matrix. If they are continuous, the matrix is symmetric: the order of the two variables does not matter. [2] They are continuous if $f$ is **smooth**, which for several variables means that it has continuous partial derivatives of every order. [8]

An **eigenvector** of a matrix is a vector, not zero, that the matrix only multiplies by a number. That number is its **eigenvalue**. For a function of two variables, a symmetric Hessian has two eigenvectors at right angles. At a critical point, the eigenvalues say how $f$ curves along these two directions: upwards if positive, downwards if negative. [2] So, if the second partial derivatives are continuous, there are these cases: [3]

- All eigenvalues positive: a local minimum.
- All eigenvalues negative: a local maximum.
- At least one positive and one negative: a **saddle point**. Along one direction $f$ rises on both sides, and along another it falls on both sides.
- Otherwise, some eigenvalue is zero and the rest do not have opposite signs. Then the test does not decide.

### Convex functions

Take two points on a graph and join them by a straight segment, called a **chord**. The function must be defined everywhere in between. It is **convex** if its graph never goes above any of its chords. Between the two points, the graph is on the chord or below it. It is **strictly convex** if the graph is strictly below the chord, except at the two ends. [4] A straight line is convex, but not strictly.

For a function of one variable on an unbroken stretch, with a second derivative everywhere, convex means the same as $f'' \ge 0$ everywhere. If $f'' > 0$ everywhere, $f$ is strictly convex. [5]

For a convex function, every local minimum is a global one. Suppose that $m$ is a local minimum and that some point $p$, perhaps far away, is lower. The chord from $m$ to $p$ goes down all the way. The graph is on it or below it, so there are points right next to $m$ that are lower than $m$. But then $m$ is not a local minimum. [6]

This does not say how many minima there are:

- A convex function may have many lowest points, if its graph has a flat bottom.
- A strictly convex function cannot have two. Between them the graph would dip below the chord that joins them, so lower than the lowest value. It has at most one. [7]
- It may have none, as it can keep falling for ever, more and more slowly. The function $2^{-x}$ does this on the whole number line. Its second derivative is positive, so it is strictly convex, and it halves with each step of 1 without reaching 0.

### Worked example

Let $f(x, y) = x^2 + 4xy + y^2$.

1. The gradient is $(2x + 4y, 4x + 2y)$. It is zero only at $(0, 0)$.
2. The Hessian is the same everywhere:

$$
H = \begin{pmatrix} 2 & 4 \\ 4 & 2 \end{pmatrix}
$$

3. $H$ takes $(1, 1)$ to $(6, 6)$ and $(1, -1)$ to $(-2, 2)$. The eigenvalues are 6 and $-2$.
4. The signs differ, so $(0, 0)$ is a saddle point. [3]
5. Check: $f(t, t) = 6t^2$ is positive, and $f(t, -t) = -2t^2$ is negative, for every $t$ except 0.

### The usual mistake

In the example, $f$ rises along the $x$ axis and along the $y$ axis, as $f(x, 0) = x^2$ and $f(0, y) = y^2$. That looks like a minimum, but the way down can lie between the axes. The eigenvalues cover all directions. [2]$note$
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$OpenStax Calculus Volume 3: Critical Points$$, 'https://openstax.org/books/calculus-volume-3/pages/4-7-maxima-minima-problems#fs-id1167794055256'),
    (2, $$Goodfellow, Bengio and Courville, Deep Learning: Jacobian and Hessian matrices$$, 'https://www.deeplearningbook.org/contents/numerical.html#pf8'),
    (3, $$Goodfellow, Bengio and Courville, Deep Learning: The second derivative test$$, 'https://www.deeplearningbook.org/contents/numerical.html#pfa'),
    (4, $$Boyd and Vandenberghe, Convex Optimization: Definition of a convex function$$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=81'),
    (5, $$Boyd and Vandenberghe, Convex Optimization: Second-order conditions$$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=85'),
    (6, $$Boyd and Vandenberghe, Convex Optimization: Local and global optima$$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=152'),
    (7, $$Boyd and Vandenberghe, Convex Optimization: Convex optimization problems$$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=151'),
    (8, $$Wikipedia: Smoothness, Multivariate differentiability classes$$, 'https://en.wikipedia.org/wiki/Smoothness#Multivariate_differentiability_classes')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('gradient-at-local-minimum', $card$A function is differentiable at a local minimum, with room to move in every direction. What is its gradient there?$card$, $card$Zero.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-7-maxima-minima-problems#fs-id1167794055256'),
    ('hessian-entries', $card$What does the Hessian matrix of a function contain?$card$, $card$All its second partial derivatives.$card$, 'https://www.deeplearningbook.org/contents/numerical.html#pf8'),
    ('hessian-all-positive', $card$The gradient of a smooth function is zero at a point, and all eigenvalues of the Hessian there are positive. What is the point?$card$, $card$A local minimum.$card$, 'https://www.deeplearningbook.org/contents/numerical.html#pfa'),
    ('convex-second-derivative', $card$$f$ has a second derivative everywhere on an interval. Which condition on $f''$ means the same as $f$ being convex?$card$, $card$$f''$ is never negative on the interval.$card$, 'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=85')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('convex-chord', 'convex-local-is-global', 'strictly-convex-at-most-one', 'saddle-point-hessian');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'constrained-minima', 5, $$Minima under constraints$$, $note$Often you may not go everywhere: a budget is limited, or a length must be exact. The best allowed point may then be one where the function would still fall if you could go on. The derivative there need not be zero.

### At the end of an interval

The derivative is zero at a minimum because you can step both ways: any slope would lead down on one side. At the end of an interval you can step only one way.

Let $f$ be differentiable on the **closed interval** from $a$ to $b$: the unbroken stretch with both ends included. At an end, the derivative is **one-sided**: its limit uses only steps into the interval.

- If the lowest value is at the left end $a$, stepping right must not lead down. So $f'(a)$ is positive or zero, never negative. [1] [7]
- If it is at the right end $b$, stepping left must not lead down. So $f'(b)$ is negative or zero. [1] [7]

To find the lowest value of a continuous function on such an interval, compare its values at both ends with those at the points inside where the derivative is zero or does not exist. [2]

### Level curves

A **level curve** of $f(x, y)$ is the set of points where $f$ has one particular value, like a contour line on a map. [3] Along it $f$ does not change, so the slope in the direction of the curve is zero.

For a differentiable function, the slope in a direction is the dot product of the gradient with a vector $u$ of length 1 in that direction. If the gradient is not zero, this product is zero only when the two are at right angles. So wherever a smooth function has a gradient that is not zero, the gradient is at right angles to the level curve. This holds for a level curve of any shape. [4]

### Lagrange multipliers

Let $f$ and $g$ be smooth, and suppose that you may only use points with $g(x, y) = 0$. This is a **constraint**. The allowed points form a level curve of $g$, so $\nabla g$ is at right angles to it, wherever $\nabla g$ is not zero.

Split $\nabla f$ into a part along the curve and a part at right angles to it. If the part along the curve is not zero, a small step along the curve, against that part, makes $f$ smaller. So at the lowest allowed point that part must be zero. What is left of $\nabla f$ is at right angles to the curve, as $\nabla g$ is. So, if $\nabla g$ is not zero there, for some number $\lambda$ (say "lambda") [5]

$$
\nabla f = \lambda \nabla g
$$

The number $\lambda$ is the **Lagrange multiplier**. Together with the constraint, this equation gives the candidates. Look separately at any point of the curve where $\nabla g$ is zero.

### What the multiplier means

Write the constraint as $g(x, y) = c$. Then the lowest allowed value of $f$ depends on $c$. If everything is smooth, and the best point moves smoothly as $c$ changes, the rate of change of that lowest value with respect to $c$ is $\lambda$. [6] [8]

To see why, move $c$ a little. The best point shifts by a small vector $d$, and $f$ changes by about $\nabla f \cdot d = \lambda \nabla g \cdot d$. But $\nabla g \cdot d$ is about the change in $g$, which is the change in $c$.

Some books write one formula, $L = f + \lambda (c - g)$, and set its partial derivatives to zero. That gives the same $\lambda$. [6] With $L = f - \lambda (c - g)$, its sign is reversed. [8]

### Worked example

Minimise $f = x^2 + 2y^2$ subject to $x + y = 3$.

1. $\nabla f = (2x, 4y)$ and $\nabla g = (1, 1)$, so $2x = \lambda$ and $4y = \lambda$. [5]
2. Then $x = \frac{\lambda}{2}$ and $y = \frac{\lambda}{4}$. Their sum is $\frac{3\lambda}{4} = 3$, so $\lambda = 4$.
3. The point is $(2, 1)$, with $f = 4 + 2 = 6$. It is the lowest: going along the line in either direction, $f$ grows.
4. For $x + y = 3.1$, expect about $6 + 4 \cdot 0.1 = 6.4$. The exact value is 6.407, rounded. [6]

### The usual mistake

Setting $\nabla f = 0$ here gives $(0, 0)$, which breaks the constraint. At $(2, 1)$ the gradient is $(4, 4)$, not zero. And $\nabla f = \lambda \nabla g$ only finds candidates: it also holds at the highest point on a curve. [5]$note$
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Wikipedia: Variational inequality, Minimum on a closed interval$$, 'https://en.wikipedia.org/wiki/Variational_inequality#The_problem_of_finding_the_minimal_value_of_a_real-valued_function_of_real_variable'),
    (2, $$OpenStax Calculus Volume 1: Locating Absolute Extrema$$, 'https://openstax.org/books/calculus-volume-1/pages/4-3-maxima-and-minima#fs-id1165040757660'),
    (3, $$OpenStax Calculus Volume 3: Level Curves$$, 'https://openstax.org/books/calculus-volume-3/pages/4-1-functions-of-several-variables#fs-id1167793274042'),
    (4, $$OpenStax Calculus Volume 3: Gradients and Level Curves$$, 'https://openstax.org/books/calculus-volume-3/pages/4-6-directional-derivatives-and-the-gradient#fs-id1167793421166'),
    (5, $$OpenStax Calculus Volume 3: Lagrange Multipliers$$, 'https://openstax.org/books/calculus-volume-3/pages/4-8-lagrange-multipliers#fs-id1167794098992'),
    (6, $$Wikipedia: Lagrange multiplier, Interpretation$$, 'https://en.wikipedia.org/wiki/Lagrange_multiplier#Interpretation_of_the_Lagrange_multipliers'),
    (7, $$MIT OpenCourseWare 6.252J Nonlinear Programming: Optimality condition over a convex set$$, 'https://ocw.mit.edu/courses/6-252j-nonlinear-programming-spring-2003/6252_slides08.pdf#page=2'),
    (8, $$MIT OpenCourseWare 6.252J Nonlinear Programming: Sensitivity theorem$$, 'https://ocw.mit.edu/courses/6-252j-nonlinear-programming-spring-2003/6252_slides12.pdf#page=6')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('where-to-look-on-interval', $card$At which points can a continuous function on a closed interval have its lowest value?$card$, $card$At the two ends, and at points inside where the derivative is zero or does not exist.$card$, 'https://openstax.org/books/calculus-volume-1/pages/4-3-maxima-and-minima#fs-id1165040757660'),
    ('level-curve', $card$What is a level curve of $f(x, y)$?$card$, $card$The set of points where $f$ has one particular value.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-1-functions-of-several-variables#fs-id1167793274042'),
    ('lagrange-equations', $card$Which two equations give the candidates for a minimum of $f$ under the constraint $g = 0$, where $\nabla g$ is not zero?$card$, $card$$\nabla f = \lambda \nabla g$ and $g = 0$.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-8-lagrange-multipliers#fs-id1167794098992'),
    ('lagrange-only-candidates', $card$You minimise $f$ under the constraint $g = 0$. A point satisfies $g = 0$ and $\nabla f = \lambda \nabla g$. Is $f$ certain to be lowest there?$card$, $card$No, the point is only a candidate. The equations also hold at a highest point, if $\nabla g$ is not zero there.$card$, 'https://openstax.org/books/calculus-volume-3/pages/4-8-lagrange-multipliers#fs-id1167794098992')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('gradient-and-level-curve', 'lagrange-parallel-gradients', 'multiplier-as-sensitivity', 'minimum-at-an-endpoint');
