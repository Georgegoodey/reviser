INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'probability';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'events-independence', 0, $$Events and independence$$, $note$Often you know how likely two events are on their own, and need the probability that at least one of them happens, or that both do. Simple adding and simple multiplying each answer one of these questions, but only under a condition, and the two conditions are different.

### Outcomes and events

An **experiment** is anything with an uncertain result, such as drawing a ball from a box. Each possible result is an **outcome**. An **event** is a set of outcomes, for example "the number is even". Its **probability** is a number from 0 to 1. Repeat the experiment many times, and the event happens in about that share of the repetitions. [1] If all outcomes are equally likely, the probability of an event is the number of its outcomes divided by the number of all outcomes. [2] A coin or a die is **fair** if all its outcomes are equally likely. [7]

### Or

"$A$ or $B$" means that at least one of the two events happens, so it includes the case that both do. For any two events: [3]

$$
P(A \text{ or } B) = P(A) + P(B) - P(A \text{ and } B)
$$

Adding $P(A)$ and $P(B)$ counts the outcomes in both events twice, so their probability is subtracted once. Two events are **mutually exclusive** if they cannot both happen. Then there is nothing to subtract, and you can simply add. If the probability that both happen is above 0, simply adding gives too much. [3]

### Not

$A$ and "not $A$" exclude each other, and one of them must happen. So $P(\text{not } A) = 1 - P(A)$. [1] This helps with "at least one". Its opposite is "none", which is usually easier to work out. Find the probability of "none" and subtract it from 1. [4]

### Given

$P(A \mid B)$ is the **conditional probability** of $A$ given $B$: how likely $A$ is once you know that $B$ has happened. Only outcomes in $B$ are still possible. If $P(B)$ is above 0, then [5] [8]

$$
P(A \mid B) = \frac{P(A \text{ and } B)}{P(B)}
$$

Two events are **independent** if $P(A \text{ and } B) = P(A) \, P(B)$. When $P(B)$ is above 0, this says the same as $P(A \mid B) = P(A)$. In words: learning that $B$ has happened leaves the probability of $A$ as it was. [6] If more than two events are independent, their probabilities can be multiplied in the same way. [4]

### Worked example

A box holds 20 balls, numbered 1 to 20. You draw one without looking. Let $A$ be "even" (10 balls), $B$ "a multiple of 5" (5, 10, 15 and 20) and $C$ "a multiple of 7" (7 and 14).

1. $A$ and $B$ share the balls 10 and 20. So $P(A \text{ or } B) = \frac{10}{20} + \frac{4}{20} - \frac{2}{20} = \frac{12}{20}$.
2. Two of the four balls in $B$ are even, so $P(A \mid B) = \frac{2}{4} = \frac{1}{2}$. This equals $P(A)$, so $A$ and $B$ are independent. Even so, simply adding their probabilities would give too much.
3. $B$ and $C$ share no ball. So $P(B \text{ or } C) = \frac{4}{20} + \frac{2}{20} = \frac{6}{20}$.

Now sow 3 seeds that sprout independently, each with probability 0.7. A seed fails with probability $1 - 0.7 = 0.3$. All three fail with probability $0.3 \cdot 0.3 \cdot 0.3 = 0.027$. So at least one sprouts with probability $1 - 0.027 = 0.973$.

### The usual mistake

"Mutually exclusive" and "independent" sound alike, but they are far apart. In the example, $P(C)$ is $\frac{2}{20}$. Once you know that $B$ has happened, $C$ is impossible, so $P(C \mid B) = 0$. Knowing about $B$ changed the probability of $C$, so the two events are not independent: they are **dependent**. The same holds for all mutually exclusive events whose probabilities are above 0: they are never independent. [6]$note$
  FROM topics WHERE slug = 'probability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Probability for Computer Scientists, Stanford: Definition of Probability$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/probability/'),
    (2, $$Probability for Computer Scientists, Stanford: Equally Likely Outcomes$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/equally_likely/'),
    (3, $$Probability for Computer Scientists, Stanford: Probability of or$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/prob_or/'),
    (4, $$Probability for Computer Scientists, Stanford: Independence$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/independence/'),
    (5, $$Probability for Computer Scientists, Stanford: Conditional Probability$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/cond_prob/'),
    (6, $$Random (K. Siegrist): Independence of Two Events$$, 'https://www.randomservices.org/random/prob/Independence.html#two'),
    (7, $$OpenStax, Introductory Statistics 2e: Terminology$$, 'https://openstax.org/books/introductory-statistics-2e/pages/3-1-terminology'),
    (8, $$Random (K. Siegrist): Conditional Probability, Definition$$, 'https://www.randomservices.org/random/prob/Conditional.html#dfn')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('or-includes-both', $card$In probability, does "$A$ or $B$" include the case that both events happen?$card$, $card$Yes. It means that at least one of them happens.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/prob_or/'),
    ('conditional-probability', $card$How is the conditional probability $P(A \mid B)$ defined?$card$, $card$As $P(A \text{ and } B)$ divided by $P(B)$, if $P(B)$ is above 0.$card$, 'https://www.randomservices.org/random/prob/Conditional.html#dfn'),
    ('product-rule', $card$For which two events is $P(A \text{ and } B)$ equal to $P(A) \, P(B)$?$card$, $card$For independent events, and only for them.$card$, 'https://www.randomservices.org/random/prob/Independence.html#two'),
    ('complement-rule', $card$Why do $P(A)$ and $P(\text{not } A)$ add up to 1?$card$, $card$The two events cannot both happen, and one of them must.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/probability/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('adding-probabilities', 'at-least-one-complement', 'independence-meaning', 'exclusive-means-dependent');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'cases-and-information', 1, $$Cases and information$$, $note$A probability depends on what you know. New information can change it, even when nothing in the experiment itself has changed. [1] This decides how to treat a hidden cause, and how to treat results that nobody has looked at yet.

### Splitting into cases

Suppose that one of several cases $B_1, B_2, \dots$ must hold, that no two can hold together, and that each has a probability above 0. If you know how likely $A$ is in each case, the **law of total probability** gives the overall value: [2]

$$
P(A) = P(A \mid B_1) \, P(B_1) + P(A \mid B_2) \, P(B_2) + \dots
$$

This is a **weighted average** of the conditional probabilities. The weight of each case is the probability of that case, so a common case counts for more than a rare one. [3]

### Hidden cases

Two events may be independent once you know which case holds. They are then called **conditionally independent** given the case. Without that knowledge, they need not be independent. [4] The first event is evidence about the case, and the case matters for the second event. Say there are two cases, and both events are more likely in the same one. Then seeing the first event makes that case more likely, and so the second event too. Neither event has to influence the other. The link is what you learn about the case. [7]

### Worked example

A shop has a tray of unlabelled seed packets: $\frac{1}{3}$ of them are fresh and $\frac{2}{3}$ are old. Each seed sprouts with probability 0.9 if its packet is fresh, and 0.3 if it is old. Within a packet, the seeds are independent. You pick a packet at random and sow two of its seeds.

1. The first seed sprouts with probability $\frac{1}{3} \cdot 0.9 + \frac{2}{3} \cdot 0.3 = 0.3 + 0.2 = 0.5$. The same goes for the second.
2. Both sprout with probability $\frac{1}{3} \cdot 0.9 \cdot 0.9 + \frac{2}{3} \cdot 0.3 \cdot 0.3 = 0.27 + 0.06 = 0.33$. Independence would need $0.5 \cdot 0.5 = 0.25$.
3. If the first sprouts, the second does so with probability $0.33 / 0.5 = 0.66$, up from 0.5. A first success suggests a fresh packet.

### Results that nobody has seen

Mix 10 tickets, 3 of which win, and draw them one by one without putting any back. In a random order, each ticket is equally likely to be in any position. So, as long as you know no result, every draw has the same probability of winning, early or late: $\frac{3}{10}$. [5]

The cases confirm it for the second draw. If the first ticket won, 2 of the other 9 win. If it lost, 3 of them do. Together: $\frac{3}{10} \cdot \frac{2}{9} + \frac{7}{10} \cdot \frac{3}{9} = \frac{27}{90} = \frac{3}{10}$.

What changes the probability is learning a result, not the fact that tickets have been drawn. Look at the first ticket, and the second draw has probability $\frac{2}{9}$ or $\frac{3}{9}$. So the draws are not independent. [5]

### The usual mistake

It is tempting to check independence only in pairs. Three events are independent together, or **mutually independent**, if every pair is independent and also [6]

$$
P(A \text{ and } B \text{ and } C) = P(A) \, P(B) \, P(C)
$$

Independence of every pair is not enough. [6] An event can be independent of each of two others, and still depend on the two taken together. An event that compares the other two can be like this: one of them alone says nothing about it, but the two together decide it.

Choose one of four boxes at random. The first holds a pen, the second a ruler, the third a key, and the fourth all three. Let $A$ be "the box has a pen", $B$ "it has a ruler" and $C$ "it has a key". Each event has probability $\frac{2}{4} = \frac{1}{2}$. Any two of them happen together only with the fourth box, so with probability $\frac{1}{4} = \frac{1}{2} \cdot \frac{1}{2}$. So every pair is independent. But all three together also have probability $\frac{1}{4}$, and not $\frac{1}{2} \cdot \frac{1}{2} \cdot \frac{1}{2} = \frac{1}{8}$. If $A$ and $B$ have both happened, $C$ is certain.$note$
  FROM topics WHERE slug = 'probability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Probability for Computer Scientists, Stanford: Conditional Probability$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/cond_prob/'),
    (2, $$Probability for Computer Scientists, Stanford: Law of Total Probability$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/law_total/'),
    (3, $$Random (K. Siegrist): Conditional Probability, Bayes' Theorem$$, 'https://www.randomservices.org/random/prob/Conditional.html#bay'),
    (4, $$Probability for Computer Scientists, Stanford: Independence$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/independence/'),
    (5, $$Random (K. Siegrist): Sampling, The Exchangeable Property$$, 'https://www.randomservices.org/random/urn/Introduction.html#exc'),
    (6, $$Random (K. Siegrist): Independence$$, 'https://www.randomservices.org/random/prob/Independence.html'),
    (7, $$University of Washington, CSE 312: Independence (slides), slide 18$$, 'https://courses.cs.washington.edu/courses/cse312/25wi/lecture/07-independence.pdf#page=18')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('total-probability-cases', $card$Which two conditions must the cases meet in the law of total probability?$card$, $card$No two can hold together, and one of them must hold.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/law_total/'),
    ('conditional-independence', $card$What does it mean that two events are conditionally independent given a case?$card$, $card$Once you know that the case holds, learning about one event does not change the probability of the other.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/independence/'),
    ('mutual-independence', $card$Every two of three events are independent. What else is needed for mutual independence?$card$, $card$The probability that all three happen must be the product of their three probabilities.$card$, 'https://www.randomservices.org/random/prob/Independence.html'),
    ('draws-without-replacement', $card$You draw items at random without putting them back. Are the draws independent?$card$, $card$No. Learning the result of one draw changes the probabilities for the others.$card$, 'https://www.randomservices.org/random/urn/Introduction.html#exc')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('total-probability-weights', 'unknown-coin-tosses', 'unseen-earlier-draws', 'pairwise-not-mutual');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'random-variables-expected-value', 2, $$Random variables and expected value$$, $note$Many questions about chance ask for a number: how much a game pays, how many parts fail. The aim is to describe such an uncertain number, and to sum it up in one value.

### Random variables

A **random variable** is a rule that assigns a number to every outcome of an experiment. The rule itself is fixed. What is uncertain is the outcome, and with it the number you get. [1] In a draw of three tickets, for example, the rule may be "count the winning tickets". It is **real-valued** if the numbers are ordinary numbers of the number line, as they are here. Random variables are written as capital letters such as $X$. The **distribution** of $X$ says how probability is shared out among its values. [2]

### Expected value

The **expected value** $E(X)$, also called the **mean** of $X$, is an average of the values in which each value counts according to its probability. If $X$ has finitely many values, multiply each by its probability and add the results. [3] With infinitely many values, the result can be infinite, or there may be no expected value at all. So the rules below ask for finite expected values. [4]

Suppose a game pays 0 with probability 0.5, 2 with probability 0.3, and 10 with probability 0.2. Then

$$
E(X) = 0 \cdot 0.5 + 2 \cdot 0.3 + 10 \cdot 0.2 = 2.6
$$

The game never pays 2.6, and the most likely payment is 0. So the expected value is not a forecast of the next result. It is the value that the average payment settles near when the game is played very many times. [4]

### Adding expected values

For any numbers $a$ and $b$, $E(aX + b) = a \, E(X) + b$ if $E(X)$ is finite. [3] For two random variables with finite expected values, [3] [4]

$$
E(X + Y) = E(X) + E(Y)
$$

This is **linearity of expectation**. It holds whatever the relationship between $X$ and $Y$ is. They may depend on each other completely. [3] The reason is that the sum is formed outcome by outcome. Each outcome adds its value of $X$ and its value of $Y$ to the average, with the same weight, however the two are linked. [8]

It works especially well with an **indicator variable**, which is 1 if an event happens and 0 if not. Its expected value is the probability of the event. [4]

### Counting successes

Repeat something $n$ times. Call each repetition a **trial**, and call one of its two possible results a success. The number of successes has a **binomial distribution** if all of these hold: [5]

- The number of trials is fixed in advance.
- The trials are independent of each other.
- The probability $p$ of success is the same in every trial.

The number of successes is the sum of $n$ indicators, one for each trial. Each has expected value $p$, so the expected number of successes is $np$. [6]

### Worked example

Put 3 letters into 3 addressed envelopes at random, one in each. How many letters end up in the right envelope, on average?

1. Use one indicator for each letter. A letter is in the right envelope with probability $\frac{1}{3}$, so its indicator has expected value $\frac{1}{3}$.
2. Add them: $\frac{1}{3} + \frac{1}{3} + \frac{1}{3} = 1$.
3. Check with the 6 possible orders. The numbers of right letters are 3, 1, 1, 1, 0 and 0. Their average is $\frac{6}{6} = 1$.

The indicators depend on each other: if two letters are right, so is the third. The rule holds all the same.

### The usual mistake

The number of right letters is a count, but it is not binomial, because the trials are not independent. These are not binomial either: [5] [7]

- **Successes among items drawn without putting them back.** Each draw changes the chances of the next.
- **The number of trials until the first success.** The number of trials is not fixed. If the trials are independent, with the same probability of success, this number has a **geometric distribution**.
- **A total of points.** It adds up scores and does not count successes.$note$
  FROM topics WHERE slug = 'probability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Random (K. Siegrist): Events and Random Variables$$, 'https://www.randomservices.org/random/prob/Events.html'),
    (2, $$Probability for Computer Scientists, Stanford: Random Variables$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/rvs/'),
    (3, $$Probability for Computer Scientists, Stanford: Expectation$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/expectation/'),
    (4, $$Random (K. Siegrist): Expected Value, Definitions and Basic Properties$$, 'https://www.randomservices.org/random/expect/Properties.html'),
    (5, $$OpenStax, Introductory Statistics 2e: Binomial Distribution$$, 'https://openstax.org/books/introductory-statistics-2e/pages/4-3-binomial-distribution'),
    (6, $$Probability for Computer Scientists, Stanford: Binomial Distribution$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/binomial/#binomialExpectation'),
    (7, $$Probability for Computer Scientists, Stanford: More Discrete Distributions$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/more_discrete/'),
    (8, $$Probability for Computer Scientists, Stanford: Proof of Expectation of Sum$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/examples/expectation_of_sums/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('indicator-expected-value', $card$A random variable is 1 if an event happens and 0 if not. What is its expected value?$card$, $card$The probability of the event.$card$, 'https://www.randomservices.org/random/expect/Properties.html'),
    ('binomial-mean', $card$What is the expected number of successes in $n$ trials, each with probability $p$ of success?$card$, $card$$np$.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/binomial/#binomialExpectation'),
    ('expected-value-scale-shift', $card$How do you get the expected value of $aX + b$ from $E(X)$, for numbers $a$ and $b$?$card$, $card$Multiply $E(X)$ by $a$ and add $b$.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/expectation/'),
    ('geometric-distribution', $card$You repeat independent trials with the same chance of success. What does the geometric distribution describe?$card$, $card$The number of trials until the first success.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/more_discrete/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('random-variable-definition', 'expected-value-meaning', 'linearity-of-expectation', 'binomial-when');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'variance-covariance', 3, $$Variance and covariance$$, $note$The expected value says where the centre of a distribution is. It does not say how far the values spread around that centre. A second number does this, and it behaves differently when random variables are added.

### Variance

Write $\mu$ for the mean $E(X)$. The **variance** of $X$ is the expected value of the squared distance between $X$ and its mean: [1]

$$
\text{Var}(X) = E\big((X - \mu)^2\big)
$$

The square makes every contribution positive or 0. Without it, values above the mean would cancel values below it. The variance has squared units, such as square metres for a length. Its square root, the **standard deviation**, is in the same units as $X$. [1]

There is a shorter way to work out a finite variance: [1]

$$
\text{Var}(X) = E(X^2) - \big(E(X)\big)^2
$$

So the variance is the gap between "square first, then average" and "average first, then square". A variance is never negative. It is 0 only if $X$ takes one single value with probability 1. [2] So squaring first gives the larger result whenever $X$ varies, and the same result when it does not. This holds for positive and negative values alike.

### Covariance

The **covariance** of $X$ and $Y$ measures whether, on balance, they are on the same side of their means at the same time: [3]

$$
\text{Cov}(X, Y) = E\big((X - E(X))(Y - E(Y))\big) = E(XY) - E(X) \, E(Y)
$$

The product inside is positive if both are above their means or both below, and negative if one is above and the other below. Large distances from the means count for more. The covariance is positive if the first kind outweighs the second on average, and negative if the second outweighs the first. [3] If it is 0, the two are called **uncorrelated**. [4]

The covariance decides what happens to a sum. If both variances are finite, [5]

$$
\text{Var}(X + Y) = \text{Var}(X) + \text{Var}(Y) + 2 \, \text{Cov}(X, Y)
$$

So the variances simply add up when the covariance is 0, and in no other case. Two random variables are **independent** if knowing the value of one says nothing about the value of the other. [6] Independent random variables with finite variances have covariance 0, so their variances add. [5] Independence is enough for this, but not necessary.

### Worked example

Let $X$ be 1 or 5, each with probability $\frac{1}{2}$.

1. The mean is $\frac{1 + 5}{2} = 3$. Both values are 2 away from it, so the variance is 4 and the standard deviation is 2.
2. Check with the shorter way: $E(X^2) = \frac{1 + 25}{2} = 13$, and $13 - 3^2 = 4$.
3. Take $Y = X$. Then $\text{Cov}(X, Y) = \text{Var}(X) = 4$, and $\text{Var}(X + Y) = 4 + 4 + 8 = 16$. The sum is 2 or 10, both 4 away from its mean 6, which agrees.
4. Take $Y = 6 - X$. It has the same variance as $X$, but the covariance is $-4$. So $\text{Var}(X + Y) = 4 + 4 - 8 = 0$. The sum is always 6.

### The usual mistake

A covariance of 0 does not prove independence. [3] Covariance, and the **correlation** that you get by dividing it by both standard deviations (if neither is 0), measure only a **linear** trend: whether one variable tends to rise or fall along a straight line as the other grows. [3] A link of another shape can go unnoticed. Even if $Y$ can be worked out exactly from $X$, the covariance may be 0. [4] This can happen when $Y$ falls over one part of the range of $X$ and rises over another, so that the two parts cancel.

For example, pick one of the points $(1, 0)$, $(-1, 0)$, $(0, 1)$ and $(0, -1)$ at random, and let $X$ be its first number and $Y$ its second. Both means are 0, and $XY$ is 0 at every point. So the covariance is $0 - 0 \cdot 0 = 0$. But if $X$ is 1, then $Y$ must be 0, although $Y$ is otherwise sometimes 1 or $-1$. The two are uncorrelated, yet dependent.$note$
  FROM topics WHERE slug = 'probability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Probability for Computer Scientists, Stanford: Variance$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/variance/'),
    (2, $$Random (K. Siegrist): Variance$$, 'https://www.randomservices.org/random/expect/Variance.html#cmp'),
    (3, $$Probability for Computer Scientists, Stanford: Correlation$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part3/correlation/'),
    (4, $$Random (K. Siegrist): Covariance and Correlation$$, 'https://www.randomservices.org/random/expect/Covariance.html#cov'),
    (5, $$Random (K. Siegrist): The Variance of a Sum$$, 'https://www.randomservices.org/random/expect/Covariance.html#sum'),
    (6, $$Probability for Computer Scientists, Stanford: Independence in Variables$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part3/independent_vars/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('standard-deviation', $card$What is the standard deviation of a random variable, and what makes it easier to interpret than the variance?$card$, $card$The square root of the variance. It is in the same units as the values.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/variance/'),
    ('positive-covariance', $card$What does a positive covariance say about two random variables?$card$, $card$On balance, they are on the same side of their means: both above, or both below.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part3/correlation/'),
    ('correlation-from-covariance', $card$How do you get the correlation of two random variables from their covariance?$card$, $card$Divide it by both standard deviations, if neither is 0.$card$, 'https://www.randomservices.org/random/expect/Covariance.html#cov'),
    ('zero-variance', $card$When is the variance of a random variable 0?$card$, $card$Only when it takes one single value with probability 1.$card$, 'https://www.randomservices.org/random/expect/Variance.html#cmp')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('variance-definition', 'mean-of-the-square', 'variance-of-a-sum', 'uncorrelated-not-independent');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'densities-waiting-times', 4, $$Densities and waiting times$$, $note$A count has separate values, and each can have its own probability. A length or a waiting time can be any number in a range. Listing a probability for every value no longer works, so probability is spread along the number line instead.

### Density

A random variable $X$ is **continuous** if a **density** describes it. A density is a curve that is never below 0. [3] The probability that $X$ lies between two numbers is the area under the curve between them. The total area is 1. [1] [2]

A density is not a probability. It is probability per unit of $X$, for example per metre. [1] So nothing limits its height to 1. Only the area is limited: a curve over a narrow range has to be high to enclose an area of 1. [3]

A single value has no width, so there is no area above it. The probability that $X$ is exactly that value is 0, however high the curve is there. [1] This does not make the value impossible. [9] $X$ always takes some value, and that value had probability 0 beforehand. The height still means something: of two equally narrow ranges, the one where the density is higher is more likely. [1]

### Worked example

A saw cuts rods to a length between 3 and 3.2 metres, and every length in this range is equally likely. This is a **uniform distribution**: the density has the same height over the whole range. [4]

1. The width is 0.2 and the area must be 1, so the height is $1 / 0.2 = 5$ per metre.
2. A rod is between 3.05 and 3.1 metres long with probability $0.05 \cdot 5 = 0.25$.
3. In centimetres, the width is 20 and the height is only $1 / 20 = 0.05$. The same range is now 5 wide, and $5 \cdot 0.05$ is again 0.25.

The height changes with the units. The areas do not.

### Counts and waiting times

Suppose that events happen one at a time, independently of each other, and at a constant average rate. Two questions have different answers:

- **How many** events happen in a fixed length of time? This count has a **Poisson distribution**. [5] [6] Its mean is the rate times the length of time. [5]
- **How long** is it until the next event? This time has an **exponential distribution**. [7] If the rate is $r$, its mean is $1/r$. With the fixed number $e \approx 2.718$, the probability of waiting longer than a time $t$ is $e^{-rt}$. [7]

Say that meteors appear in this way at a rate of 4 an hour. In half an hour you see $4 \cdot \frac{1}{2} = 2$ on average. The mean wait is $\frac{1}{4}$ of an hour. The probability of waiting longer than half an hour is $e^{-4 \cdot 1/2} = e^{-2} \approx 0.135$.

### No memory

Suppose you have watched for $\frac{3}{4}$ of an hour and seen nothing. How likely is it that you wait more than another half hour? This is a conditional probability. Divide the probability of waiting longer than both times together by that of waiting longer than $\frac{3}{4}$ of an hour:

$$
\frac{e^{-4 \cdot (3/4 + 1/2)}}{e^{-4 \cdot 3/4}} = \frac{e^{-5}}{e^{-3}} = e^{-2}
$$

This is the same as at the start. The exponential distribution is **memoryless**: however long you have already waited, the time still to come has the same distribution as for someone who starts now. [7] The mean of the remaining wait stays the same too.

### The usual mistake

Being memoryless is a strong assumption. If a lifetime is exponential, an old part that still works is no more likely to fail in the next hour than a new one. [8] So the exponential distribution does not suit parts that wear out, or events that follow a timetable. [10] There, the time already passed does tell you something about the time left.$note$
  FROM topics WHERE slug = 'probability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Probability for Computer Scientists, Stanford: Continuous Distribution$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/continuous/'),
    (2, $$OpenStax, Introductory Statistics 2e: Continuous Probability Functions$$, 'https://openstax.org/books/introductory-statistics-2e/pages/5-1-continuous-probability-functions'),
    (3, $$Random (K. Siegrist): Continuous Distributions$$, 'https://www.randomservices.org/random/dist/Continuous.html#pdf'),
    (4, $$Probability for Computer Scientists, Stanford: Uniform Distribution$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/uniform/'),
    (5, $$Probability for Computer Scientists, Stanford: Poisson Distribution$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/poisson/'),
    (6, $$Discrete Stochastic Processes (R. Gallager), MIT: Definitions of Poisson processes, p. 79$$, 'https://ocw.mit.edu/courses/6-262-discrete-stochastic-processes-spring-2011/3a19ce0e02d0008877351bfa24f3716a_MIT6_262S11_chap02.pdf#page=11'),
    (7, $$Probability for Computer Scientists, Stanford: Exponential Distribution$$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/exponential/'),
    (8, $$OpenStax, Introductory Statistics 2e: The Exponential Distribution$$, 'https://openstax.org/books/introductory-statistics-2e/pages/5-3-the-exponential-distribution#fs-idm4878944'),
    (9, $$Introduction to Probability and Statistics (J. Orloff, J. Bloom), MIT: Continuous Random Variables, p. 5$$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class05-prep-b.pdf#page=5'),
    (10, $$Discrete Stochastic Processes (R. Gallager), MIT: Memoryless property, p. 72$$, 'https://ocw.mit.edu/courses/6-262-discrete-stochastic-processes-spring-2011/3a19ce0e02d0008877351bfa24f3716a_MIT6_262S11_chap02.pdf#page=4')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('density-total-area', $card$How large is the total area under a probability density?$card$, $card$1, because the random variable always takes some value.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/5-1-continuous-probability-functions'),
    ('uniform-density-height', $card$A random variable is equally likely to be anywhere in a range of width $w$. How high is its density there?$card$, $card$$1/w$, so that the area is 1.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/uniform/'),
    ('exponential-mean', $card$Events happen independently at a constant average rate $r$. How long is the mean wait for the next one?$card$, $card$$1/r$.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/exponential/'),
    ('exponential-tail', $card$A waiting time is exponential with rate $r$. What is the probability that it is longer than $t$?$card$, $card$$e^{-rt}$.$card$, 'https://chrispiech.github.io/probabilityForComputerScientists/en/part2/exponential/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('density-area-is-probability', 'density-above-one', 'single-point-probability', 'poisson-when', 'exponential-has-no-memory');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'long-run-averages', 5, $$Averages in the long run$$, $note$A single result is hard to predict, but the average of many is not. Two theorems say how such averages behave.

### The law of large numbers

Take independent values from one distribution with a finite mean $\mu$. The **law of large numbers** says that, with probability 1, their average gets as close to $\mu$ as you like and stays there, if you take enough of them. [1]

A special case is counting. Repeat independent trials with the same probability $p$ of success. The share of successes is an average of ones and zeros, so it tends to $p$. [2]

### Shares settle, counts do not

The law is about the share, not about the count. [2] Let the **gap** be the distance between the number of successes and the expected number $np$. For independent values the variances add, so the variance of a sum of $n$ values is $n$ times the variance of one value. The standard deviation of the sum is then $\sqrt{n}$ times that of one value. [3] This is also the typical size of the gap. So if $p$ is neither 0 nor 1, the gap tends to grow with more trials, like $\sqrt{n}$. [2] [3] That is slower than $n$ itself, so the gap divided by $n$ still shrinks to 0.

### Worked example

A wheel stops on red with probability 0.2. The first 5 spins are all red. Spins are independent, so the wheel does not make up for this, and red stays at 0.2. [4]

1. After 100 more spins, you expect $5 + 20 = 25$ reds in 105 spins, a share of about 0.238.
2. After 10,000 more spins, you expect $5 + 2{,}000 = 2{,}005$ reds in 10,005 spins, a share of about 0.2004.

The early run has not been cancelled. The expected count is still 4 above the usual $0.2 \cdot 10{,}005 = 2{,}001$. The surplus is only **diluted**: among so many spins, it hardly affects the share. [4]

Now start afresh. One spin counts $X = 1$ or 0 reds. As $1^2 = 1$ and $0^2 = 0$, $E(X^2) = E(X) = 0.2$. So the variance is $0.2 - 0.2^2 = 0.16$ and the standard deviation 0.4. The typical gap is about $0.4 \cdot \sqrt{100} = 4$ reds after 100 spins, and $0.4 \cdot \sqrt{10{,}000} = 40$ after 10,000. As a share of the spins, it has gone down from 4% to 0.4%.

### The central limit theorem

The **normal distribution** has a symmetric, bell-shaped density. Its mean and its standard deviation determine it completely. [5] To **standardise** a random variable, subtract its mean and divide by its standard deviation, which must be finite and not 0. The result has mean 0 and variance 1. [3]

Take independent values from one distribution with a finite variance that is not 0. The **central limit theorem** says that the distribution of their average, once standardised, tends to the normal distribution with mean 0 and variance 1 as the number of values grows. The same is true of their sum. [3] The original distribution can have any shape. It may be **skewed**, which means stretched out further on one side than on the other.

The theorem is about the average of a whole sample. It does not make the single values normal. A large sample from a skewed distribution most likely looks about as skewed as the distribution it came from. [6]

### The usual mistake

Do not use these theorems without their conditions. The law of large numbers needs neither positive values nor a normal distribution, but it does need a mean. A distribution has **heavy tails** if values far from the centre are fairly common. They can be so common that the calculation of the mean does not settle on a number. Then there is no mean, even if the density is symmetric. [7] The law makes no promise in this case, because there is nothing for the average to tend to. For one such distribution, the average of many independent values is spread just as widely as a single value. [7]$note$
  FROM topics WHERE slug = 'probability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Random (K. Siegrist): The Law of Large Numbers$$, 'https://www.randomservices.org/random/sample/LLN.html#lln'),
    (2, $$SticiGui (P. B. Stark), Berkeley: The Law of Large Numbers$$, 'https://www.stat.berkeley.edu/~stark/SticiGui/Text/expectation.htm#law_of_large_numbers'),
    (3, $$Random (K. Siegrist): The Central Limit Theorem$$, 'https://www.randomservices.org/random/sample/CLT.html'),
    (4, $$SticiGui (P. B. Stark), Berkeley: Implications of the Law of Large Numbers$$, 'https://www.stat.berkeley.edu/~stark/SticiGui/Text/expectation.htm#lln_implications'),
    (5, $$OpenStax, Introductory Statistics 2e: The Normal Distribution$$, 'https://openstax.org/books/introductory-statistics-2e/pages/6-introduction'),
    (6, $$Introduction to Probability and Statistics (J. Orloff, J. Bloom), MIT: The law of large numbers and histograms, p. 6$$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class06-prep-b.pdf#page=6'),
    (7, $$Random (K. Siegrist): The Cauchy Distribution$$, 'https://www.randomservices.org/random/special/Cauchy.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('share-tends-to-probability', $card$You repeat independent trials with the same probability $p$ of success. What does the law of large numbers say tends to $p$?$card$, $card$The share of successes among all trials.$card$, 'https://www.stat.berkeley.edu/~stark/SticiGui/Text/expectation.htm#law_of_large_numbers'),
    ('standardise', $card$How do you standardise a random variable, and what does that achieve?$card$, $card$Subtract its mean and divide by its standard deviation. The result has mean 0 and variance 1.$card$, 'https://www.randomservices.org/random/sample/CLT.html'),
    ('central-limit-variance', $card$Which condition must the variance of the original distribution meet for the central limit theorem?$card$, $card$It must be finite and not 0.$card$, 'https://www.randomservices.org/random/sample/CLT.html'),
    ('normal-parameters', $card$Which two numbers determine a normal distribution completely?$card$, $card$Its mean and its standard deviation.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/6-introduction')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('gamblers-fallacy-swamping', 'gap-in-heads-grows', 'clt-applies-to-means', 'no-mean-no-settling');
