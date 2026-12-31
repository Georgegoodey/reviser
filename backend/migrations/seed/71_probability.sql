INSERT INTO topics (slug, title, path, description) VALUES ('probability', $$Probability$$, ARRAY['Mathematics', 'Probability and statistics'], $$How to reason about chance: events and independence, conditional probability, random variables, expectation, variance and covariance, the common distributions and when each arises, densities, the law of large numbers and the central limit theorem.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adding-probabilities', 'easy',
         $$For which events `A` and `B` can you simply add, so that `P(A or B) = P(A) + P(B)`?$$,
         $$If both can happen together, adding counts the overlap twice. In general you must subtract `P(A and B)`, which is 0 when the events exclude each other.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/3-3-two-basic-rules-of-probability#element-56',
         ARRAY['events', 'addition-rule']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Events that cannot both happen$$, true),
  (1, $$Events that are independent$$, false),
  (2, $$Events that are equally likely$$, false),
  (3, $$Events of which one must happen$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'independence-meaning', 'easy',
         $$`A` and `B` are independent events, and `B` has a probability above 0. You learn that `B` has happened. What does this tell you about `A`?$$,
         $$Independence means `P(A | B) = P(A)`: knowing about one event says nothing about the other. It is the same as saying that `P(A and B) = P(A) × P(B)`.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/3-2-independent-and-mutually-exclusive-events#element-990',
         ARRAY['independence', 'events']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cannot happen any more$$, false),
  (1, $$It has become more likely$$, false),
  (2, $$Its probability is unchanged$$, true),
  (3, $$It must have happened as well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'at-least-one-complement', 'easy',
         $$You roll a fair die ten times. What is the simplest way to find the probability of getting at least one six?$$,
         $$"At least one" and "none" are opposites, so their probabilities add up to 1. Multiplying by 10 cannot be right, since it would give more than 1.$$,
         'https://en.wikipedia.org/wiki/Complementary_event#Example_of_the_utility_of_this_concept',
         ARRAY['complement', 'events']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Multiply the probability of one six by 10$$, false),
  (1, $$Subtract the probability of no sixes from 1$$, true),
  (2, $$Subtract the probability of ten sixes from 1$$, false),
  (3, $$Raise the probability of one six to the power 10$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'random-variable-definition', 'easy',
         $$In probability theory, what is a real-valued random variable?$$,
         $$For example, it may give each sequence of coin tosses its number of heads. The randomness lies in which outcome occurs, not in the rule.$$,
         'https://en.wikipedia.org/wiki/Random_variable#Definition',
         ARRAY['random-variables', 'definitions']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A rule that gives a probability to each event$$, false),
  (1, $$A number whose values are all equally likely$$, false),
  (2, $$A fixed number that is not yet known$$, false),
  (3, $$A rule that gives a number to each outcome$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'expected-value-meaning', 'easy',
         $$The expected value of one roll of a fair die is 3.5, a number that no face shows. What does the expected value mean?$$,
         $$Each value counts in proportion to its probability. It need not be a possible value, but averages over many rolls tend to come close to it.$$,
         'https://en.wikipedia.org/wiki/Expected_value#Random_variables_with_finitely_many_outcomes',
         ARRAY['expectation', 'definitions']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value that is most likely to come up on the next roll$$, false),
  (1, $$The largest value minus the smallest one, divided by two$$, false),
  (2, $$The average of the values, weighted by their probabilities$$, true),
  (3, $$The number of rolls it takes, on average, to get a six$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'variance-definition', 'easy',
         $$What does the variance of a random variable measure?$$,
         $$A small variance means that the values stay near the mean. Its square root, the standard deviation, is in the same units as the values themselves.$$,
         'https://en.wikipedia.org/wiki/Variance#Definition',
         ARRAY['variance', 'definitions']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its average squared distance from its mean$$, true),
  (1, $$Its average distance from the number zero$$, false),
  (2, $$The gap between its largest and smallest value$$, false),
  (3, $$The probability that it differs from its mean$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'binomial-when', 'easy',
         $$Which of these numbers follows a binomial distribution?$$,
         $$A binomial counts successes in a fixed number of independent trials, all with the same chance of success. Cards dealt without putting them back are not independent.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/4-3-binomial-distribution#element-999',
         ARRAY['binomial', 'distributions']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of rolls of a fair die until the first six$$, false),
  (1, $$The number of aces among 5 cards dealt from a pack$$, false),
  (2, $$The total score of 20 rolls of a fair die$$, false),
  (3, $$The number of sixes in 20 rolls of a fair die$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'density-area-is-probability', 'easy',
         $$A continuous random variable is described by a density curve. What gives the probability that its value lies between `a` and `b`?$$,
         $$A density shows how probability is spread along the line. Probability itself is area, and the total area under the curve is 1.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/5-1-continuous-probability-functions#element-6522',
         ARRAY['density', 'continuous-variables']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The height of the curve halfway between `a` and `b`$$, false),
  (1, $$The area under the curve between `a` and `b`$$, true),
  (2, $$The slope of the curve between `a` and `b`$$, false),
  (3, $$The difference in height of the curve at `a` and `b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exclusive-means-dependent', 'medium',
         $$Events `A` and `B` can never both happen, and each has a probability above 0. Are they independent?$$,
         $$Learning that `A` happened drops the probability of `B` to 0, which is a strong kind of dependence. "Exclusive" and "independent" are often confused.$$,
         'https://en.wikipedia.org/wiki/Independence_(probability_theory)#Two_events',
         ARRAY['independence', 'events']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, unless their probabilities add up to 1$$, false),
  (1, $$Yes, because they have no outcome in common$$, false),
  (2, $$No, because if one happens, the other cannot$$, true),
  (3, $$It depends on how large their probabilities are$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linearity-of-expectation', 'medium',
         $$`X` and `Y` have finite expected values. When is `E(X + Y)` equal to `E(X) + E(Y)`?$$,
         $$This is called linearity of expectation. It needs no independence, which makes it a powerful way to find the mean of a complicated total.$$,
         'https://en.wikipedia.org/wiki/Expected_value#Linearity',
         ARRAY['expectation', 'independence']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only if `X` and `Y` are independent of each other$$, false),
  (1, $$Always, even if `X` and `Y` depend on each other$$, true),
  (2, $$Only if `X` and `Y` have the same distribution$$, false),
  (3, $$Only if `X` and `Y` have a covariance of zero$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'variance-of-a-sum', 'medium',
         $$`X` and `Y` have finite variances. When is `Var(X + Y)` equal to `Var(X) + Var(Y)`?$$,
         $$In general there is an extra term, twice the covariance. Variables that move together make the sum vary more, and opposite ones make it vary less. Independence is enough but not necessary.$$,
         'https://en.wikipedia.org/wiki/Variance#Sum_of_uncorrelated_variables',
         ARRAY['variance', 'covariance']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Always, just as with expected values$$, false),
  (1, $$Exactly when their means are equal$$, false),
  (2, $$Only when they are independent$$, false),
  (3, $$Exactly when their covariance is zero$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'poisson-when', 'medium',
         $$Customers arrive one at a time, independently of each other and at a constant average rate. Which distribution describes how many arrive in one hour?$$,
         $$The Poisson distribution counts such events in a fixed time. The exponential distribution describes the waiting time between them.$$,
         'https://en.wikipedia.org/wiki/Poisson_distribution#Assumptions_and_validity',
         ARRAY['poisson', 'distributions']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Poisson$$, true),
  (1, $$Exponential$$, false),
  (2, $$Geometric$$, false),
  (3, $$Uniform$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exponential-has-no-memory', 'medium',
         $$The time until the next bus follows an exponential distribution. You have already waited 10 minutes. How does your remaining wait compare with that of someone who has just arrived?$$,
         $$The exponential distribution is memoryless: the time already waited does not change what is left. Buses that keep to a timetable do not behave like this.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/5-3-the-exponential-distribution#fs-idm4878944',
         ARRAY['exponential', 'distributions']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has exactly the same distribution$$, true),
  (1, $$It is shorter on average, as a bus is due$$, false),
  (2, $$It is longer on average, as buses are rare$$, false),
  (3, $$It is always 10 minutes shorter than theirs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'density-above-one', 'medium',
         $$Can a probability density take a value greater than 1?$$,
         $$A density is not a probability but probability per unit of length. If all values lie between 0 and 0.5 and are equally likely, the density is 2 there.$$,
         'https://en.wikipedia.org/wiki/Probability_density_function#Further_details',
         ARRAY['density', 'continuous-variables']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, if the average height of it is still 1$$, false),
  (1, $$No, because no probability is greater than 1$$, false),
  (2, $$Yes, if the total area under it is still 1$$, true),
  (3, $$No, unless the variable can be negative$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'single-point-probability', 'medium',
         $$`X` is a continuous random variable with a density. What is the probability that `X` is exactly 2?$$,
         $$Probability is area, and a single point has no width. Yet some exact value always occurs, so for such variables probability 0 does not mean impossible.$$,
         'https://en.wikipedia.org/wiki/Probability_density_function#Example',
         ARRAY['density', 'continuous-variables']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value of the density at 2$$, false),
  (1, $$0, even if the density at 2 is high$$, true),
  (2, $$Above 0, but too small to measure$$, false),
  (3, $$0, so `X` cannot come close to 2 either$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gamblers-fallacy-swamping', 'medium',
         $$A fair coin lands heads ten times in a row. In the long run the share of heads still tends to one half. How does this come about?$$,
         $$The coin has no memory, so nothing makes up for the early run. It is diluted: ten heads are half of 20 tosses but a tiny share of 20,000.$$,
         'https://en.wikipedia.org/wiki/Gambler%27s_fallacy#Coin_toss',
         ARRAY['law-of-large-numbers', 'independence']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tails become slightly more likely until the balance is restored$$, false),
  (1, $$A long run of tails must come later to cancel the ten heads$$, false),
  (2, $$Heads become less likely, but only for the next ten tosses$$, false),
  (3, $$Many later tosses make the run of ten heads matter less and less$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'total-probability-weights', 'medium',
         $$Two machines make all the parts in a factory. You know which share of the parts each machine makes, and the fault rate of each machine. How do you find the overall fault rate?$$,
         $$This is the law of total probability: the overall probability is the average of the conditional ones, each weighted by how often its case occurs.$$,
         'https://en.wikipedia.org/wiki/Law_of_total_probability#Statement',
         ARRAY['total-probability', 'conditional-probability']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Average the two rates, giving each machine equal weight$$, false),
  (1, $$Average the two rates, weighted by each machine's share$$, true),
  (2, $$Add the two rates, as each part comes from one machine$$, false),
  (3, $$Multiply the two rates, as the machines are independent$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'uncorrelated-not-independent', 'hard',
         $$`X` is equally likely to be -1, 0 or 1, and `Y = X^2`. How are `X` and `Y` related?$$,
         $$`X` fixes `Y`, so they are clearly dependent. But `Y` is large on both sides of 0, so there is no upward or downward trend, and correlation measures only such a linear trend.$$,
         'https://en.wikipedia.org/wiki/Covariance#Uncorrelatedness_and_independence',
         ARRAY['correlation', 'independence']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are independent and so uncorrelated$$, false),
  (1, $$They are correlated and so not independent$$, false),
  (2, $$They are independent and yet correlated$$, false),
  (3, $$They are uncorrelated but not independent$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clt-applies-to-means', 'hard',
         $$You draw larger and larger samples of independent values from one skewed distribution that has a finite, non-zero variance. What does the central limit theorem say comes closer to a normal distribution?$$,
         $$The values in a large sample still look as skewed as their source. It is the sample mean whose distribution approaches the normal, once it is standardised: shifted to have mean 0 and scaled to have variance 1.$$,
         'https://en.wikipedia.org/wiki/Central_limit_theorem#Common_misconceptions',
         ARRAY['central-limit-theorem']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The distribution of the sample mean, once standardised$$, true),
  (1, $$The distribution of the values inside each sample$$, false),
  (2, $$The distribution that the values are drawn from$$, false),
  (3, $$The distribution of the largest value in a sample$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pairwise-not-mutual', 'hard',
         $$You toss two fair coins. `A`: the first shows heads. `B`: the second shows heads. `C`: both show the same side. Which statement is true?$$,
         $$Knowing one coin says nothing about whether the coins match. But knowing any two of the events settles the third. Independence in pairs is weaker than independence of all three.$$,
         'https://en.wikipedia.org/wiki/Pairwise_independence#Example',
         ARRAY['independence', 'events']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any two are independent, and so are the three together$$, false),
  (1, $$`A` and `B` are independent, but `C` depends on each$$, false),
  (2, $$Any two are independent, but the three together are not$$, true),
  (3, $$No two of them are independent, as they share coins$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gap-in-heads-grows', 'hard',
         $$A fair coin is tossed more and more often. What tends to happen to the size of the gap between the number of heads and half the number of tosses?$$,
         $$The law of large numbers is about the share, not the count. The typical gap grows like the square root of the number of tosses, so as a fraction of all tosses it still tends to zero.$$,
         'https://en.wikipedia.org/wiki/Law_of_large_numbers#Examples',
         ARRAY['law-of-large-numbers']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It shrinks to zero, as the share of heads tends to one half$$, false),
  (1, $$It grows, but more slowly than the number of tosses$$, true),
  (2, $$It stays about the same size, however many tosses are made$$, false),
  (3, $$It grows at the same rate as the number of tosses$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-mean-no-settling', 'hard',
         $$The Cauchy distribution is a symmetric bell-shaped curve with very heavy tails. Averages of independent values from it never settle down, however many you take. Why does this not contradict the law of large numbers?$$,
         $$Extreme values are so common that single ones keep dragging the average away. The integral that would define the mean does not converge, so there is nothing for the average to settle on.$$,
         'https://en.wikipedia.org/wiki/Law_of_large_numbers#Limitation',
         ARRAY['law-of-large-numbers', 'heavy-tails']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The law needs a normal distribution, and this is not one$$, false),
  (1, $$The law needs positive values, and these can be negative$$, false),
  (2, $$The law needs far more values than anyone can ever take$$, false),
  (3, $$The law needs a mean, and this distribution has none$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mean-of-the-square', 'hard',
         $$`X` has a finite variance. How does the mean of `X^2` compare with the square of the mean of `X`?$$,
         $$The difference between the two is exactly the variance, which cannot be negative. More generally, averaging and then applying a curved function differs from doing it the other way round.$$,
         'https://en.wikipedia.org/wiki/Variance#Definition',
         ARRAY['expectation', 'variance']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is never larger, and it is smaller if `X` varies at all$$, false),
  (1, $$It is always equal, because averages can be moved inside$$, false),
  (2, $$It is never smaller, and it is larger if `X` varies at all$$, true),
  (3, $$It is larger only if `X` can take negative values$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unknown-coin-tosses', 'hard',
         $$A box holds a fair coin and a coin with two heads. You pick one at random without looking and toss it twice. Are the results of the two tosses independent?$$,
         $$Once you know which coin it is, the tosses are independent. While you do not, the first result is evidence about the coin, and so about the second toss.$$,
         'https://courses.cs.washington.edu/courses/cse312/25wi/lecture/07-independence.pdf#page=18',
         ARRAY['conditional-independence', 'independence']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, a first head makes the two-headed coin more likely$$, true),
  (1, $$No, the first toss changes how the coin lands next$$, false),
  (2, $$Yes, one toss of a coin never affects another$$, false),
  (3, $$Yes, because the coin itself was picked at random$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unseen-earlier-draws', 'hard',
         $$A well-shuffled pack of cards is dealt face down. How does the probability that the tenth card is an ace compare with that for the first card?$$,
         $$An ace is equally likely to be in any position of a shuffled pack. The probability changes only when you learn what the earlier cards are, not because they were dealt.$$,
         'https://en.wikipedia.org/wiki/Hypergeometric_distribution#Order_of_draws',
         ARRAY['symmetry', 'sampling']
  FROM topics WHERE slug = 'probability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is lower, as some aces may have gone already$$, false),
  (1, $$It is higher, as fewer cards are left by then$$, false),
  (2, $$It is the same, as nothing has been seen yet$$, true),
  (3, $$It cannot be found without seeing the first nine$$, false)
) AS v(position, text, is_correct);
