INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'bayesian-causal-reasoning';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'updating-beliefs', 0, $$Updating beliefs$$, $note$You often know how probable some data would be if a claim were true. What you want is the reverse: how probable the claim is, now that you have seen the data. The two can be far apart. Bayes' rule leads from one to the other. [1]

### Bayes' rule

A **hypothesis** $H$ is a claim that may be true or false. $D$ stands for the data, and $P(A \mid B)$ is the probability of $A$ given that $B$ is known. Three quantities have names: [1]

- The **prior** $P(H)$: how probable $H$ is before you take the data into account.
- The **likelihood** $P(D \mid H)$: how probable the data are if $H$ is true.
- The **posterior** $P(H \mid D)$: how probable $H$ is once you have taken the data into account.

If $P(D)$ is above 0, **Bayes' rule** says: [1]

$$
P(H \mid D) = \frac{P(H) \, P(D \mid H)}{P(D)}
$$

$P(D)$ is the same whichever hypothesis you look at. So the posterior is **proportional** to the prior times the likelihood: it equals this product up to a factor that all hypotheses share. [2]

### Odds

The **odds** of $H$ are $P(H)$ divided by $P(\text{not } H)$. Odds of 3, also written "3 to 1", mean a probability of $\frac{3}{4}$. Odds of 1 mean that $H$ and "not $H$" are equally probable. In general, odds of $o$ mean a probability of $\frac{o}{1 + o}$. [3]

Write down Bayes' rule for $H$ and for "not $H$", and divide. $P(D)$ cancels, and if no denominator is 0, this leaves: [4]

$$
\frac{P(H \mid D)}{P(\text{not } H \mid D)} = \frac{P(H)}{P(\text{not } H)} \cdot \frac{P(D \mid H)}{P(D \mid \text{not } H)}
$$

The last factor is the **likelihood ratio**: how many times as probable the data are if $H$ is true as if it is false. So the posterior odds are the prior odds times the likelihood ratio. A ratio above 1 speaks for $H$, and one below 1 against it. A ratio of exactly 1 changes nothing. [4] [5]

The ratio measures the evidence, not the conclusion. If $H$ was very improbable before, it may still be improbable after strong evidence. [4]

### One piece of data after another

A posterior contains all that you have learned so far. When more data arrive, it becomes the prior for the next step. The order of the steps makes no difference, and using all the data at once gives the same result. [6]

Two pieces of data are **conditionally independent** given the hypotheses if, once you know whether $H$ is true, one piece tells you nothing about the other. Then you may multiply by each piece's own likelihood ratio. [7] If they are not, this can count the same evidence twice. [8] The second ratio must instead be worked out with the first piece already known. Suppose the first piece makes the second one certain, whether or not $H$ is true. Then the second has a likelihood ratio of 1. [8]

### Worked example

A box holds unsigned letters, and one in five is by Ada. You pick one. $H$ is "Ada wrote it".

1. The prior odds are $\frac{1}{5}$ divided by $\frac{4}{5}$, which is $\frac{1}{4}$.
2. The ink is green. Ada uses green ink in 60% of her letters, the others in 10%. The likelihood ratio is 6, and the odds become $\frac{1}{4} \cdot 6 = \frac{3}{2}$.
3. The letter has a date. Ada dates 20% of her letters, the others 40%. Among Ada's letters, and also among the others, the date has nothing to do with the ink. The ratio is $\frac{1}{2}$, and the odds become $\frac{3}{2} \cdot \frac{1}{2} = \frac{3}{4}$.
4. This is a probability of $\frac{3}{4}$ divided by $\frac{7}{4}$, which is $\frac{3}{7}$, or about 43%.

Now you find a colour photo of the same letter. It had to show green ink, whoever the writer was. Its ratio is 1, and the odds stay at $\frac{3}{4}$.

### The usual mistake

Some people give a claim a prior of 0 because they think it absurd. But 0 times any likelihood is 0, so no data can ever change their mind, however much there is. [9] A very small prior says "improbable" and can still grow.$note$
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Bayes Rules!: Posterior probability model via Bayes' Rule$$, 'https://www.bayesrulesbook.com/chapter-2#posterior-probability-model-via-bayes-rule'),
    (2, $$Bayes Rules!: Posterior shortcut$$, 'https://www.bayesrulesbook.com/chapter-2#shortcut-2'),
    (3, $$MIT 18.05: Bayesian Updating: Odds, page 1$$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=1'),
    (4, $$MIT 18.05: Bayesian Updating: Odds, page 4$$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=4'),
    (5, $$MIT 18.05: Bayesian Updating: Odds, page 5$$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=5'),
    (6, $$Bayes Rules!: Sequential analysis$$, 'https://www.bayesrulesbook.com/chapter-4#ch4-sequential'),
    (7, $$MIT 18.05: Bayesian Updating: Odds, page 7$$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=7'),
    (8, $$Stanford Encyclopedia of Philosophy: Legal Probabilism, idioms$$, 'https://plato.stanford.edu/entries/legal-probabilism/#Idio'),
    (9, $$Bayes Rules!: Don't be stubborn$$, 'https://www.bayesrulesbook.com/chapter-4#dont-be-stubborn')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('likelihood-of-hypothesis', $card$In Bayes' rule, what is the likelihood of a hypothesis?$card$, $card$The probability of the observed data if the hypothesis is true.$card$, 'https://www.bayesrulesbook.com/chapter-2#posterior-probability-model-via-bayes-rule'),
    ('posterior-proportional-to', $card$In Bayes' rule, what is the posterior proportional to?$card$, $card$The prior times the likelihood.$card$, 'https://www.bayesrulesbook.com/chapter-2#shortcut-2'),
    ('odds-to-probability', $card$The odds of an event are $o$. What is its probability?$card$, $card$$\frac{o}{1 + o}$$card$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=1'),
    ('likelihood-ratio-meaning', $card$What does the likelihood ratio of some data compare?$card$, $card$How probable the data are if the hypothesis is true, with how probable they are if it is false.$card$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=4'),
    ('multiplying-own-ratios', $card$When may you multiply the odds by each piece of evidence's own likelihood ratio?$card$, $card$When the pieces are independent of each other once you know whether the hypothesis is true.$card$, 'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=7')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('posterior-becomes-prior', 'zero-prior-never-moves', 'odds-times-likelihood-ratio', 'copied-evidence-counts-once');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'working-with-a-posterior', 1, $$Working with a posterior$$, $note$Often the unknown is not a yes-or-no claim but a number, such as the share of seeds that sprout. Then your belief has to be spread over many possible values, and in the end you have to report it in a few words.

### A distribution for an unknown number

The unknown number is called a **parameter**. A **distribution** says how probability is spread over its possible values. On a continuous scale it is drawn as a curve, the **density**. The area under the curve between two values is the probability that the parameter lies between them, and the whole area is 1. [8]

The **prior distribution** describes your belief before the data. To update it, multiply its height at every value by the likelihood of that value, and then rescale the curve so that its area is 1 again. The result is the **posterior distribution**. [2]

### A convenient prior

For an unknown share, a common prior is the **beta distribution**, written $\text{Beta}(a, b)$, with $a$ and $b$ above 0. It covers the values from 0 to 1. $\text{Beta}(1, 1)$ is flat: it treats all values alike. The mean of $\text{Beta}(a, b)$ is $\frac{a}{a + b}$. [1]

Now observe independent trials, each of which succeeds with the unknown probability. After $s$ successes and $f$ failures, the posterior is $\text{Beta}(a + s, b + f)$. A beta prior has become a beta posterior. A prior is **conjugate** to a likelihood if prior and posterior always belong to the same family of distributions like this. [2] That makes the calculation easy. It does not show that the prior describes your belief well. [3]

### When the data take over

Two people disagree about the share of seeds that sprout. One starts with $\text{Beta}(2, 8)$, the other with $\text{Beta}(6, 4)$. In the last two rows, 40% of the seeds sprout.

| Seeds sown | Sprouted | First person's mean | Second person's mean |
| --- | --- | --- | --- |
| 0 | 0 | 0.2 | 0.6 |
| 10 | 4 | $6/20 = 0.3$ | $10/20 = 0.5$ |
| 1,000 | 400 | $402/1010 \approx 0.398$ | $406/1010 \approx 0.402$ |

With few data, the prior matters. As the data grow, they outweigh it, and the posteriors come close together. This holds if neither prior rules out any possible value. [4] [5] The posteriors do not become identical, as the numbers from the priors stay in the sums.

### Reporting a range

A **95% credible interval** is a range that holds 95% of the posterior probability. So, given the model, the prior and the data, the parameter has a 95% probability of lying in it. [6]

### Reporting one number

The best single number depends on what an error costs. This cost is the **loss**. Choose the number with the smallest expected loss, which is the average loss weighted by the posterior probabilities. [7]

- If the loss is the size of the error, choose the **median**, the value with at most half of the probability on either side. From there, a step in either direction moves you closer to at most half of the probability and away from the rest. [7]
- If the loss is the square of the error, choose the **mean**, the average of the values weighted by their probabilities. [7]
- If every wrong answer costs the same, choose the **mode**, the most probable value. [7]

Suppose a repair takes 2, 3 or 10 days, with probabilities 0.4, 0.3 and 0.3. The mode is 2 and the median is 3. The mean is $0.8 + 0.9 + 3 = 4.7$. Reporting the median gives an average error of $0.4 \cdot 1 + 0.3 \cdot 0 + 0.3 \cdot 7 = 2.5$ days. For the mean it is 3.18 days, and for the mode 2.7.

### The usual mistake

A **confidence interval** looks similar but means something else. Its 95% describes the method: if you repeated the study many times, about 95% of the intervals built in this way would contain the true value. The 95% of a credible interval describes this one interval and the parameter. [6] Neither of them says that 95% of the data, old or new, lie in the range.$note$
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Bayes Rules!: Beta foundations$$, 'https://www.bayesrulesbook.com/chapter-3#beta-foundations'),
    (2, $$Bayes Rules!: The Beta-Binomial model$$, 'https://www.bayesrulesbook.com/chapter-3#ch3-bbmodel'),
    (3, $$Bayes Rules!: Critiques of conjugate family models$$, 'https://www.bayesrulesbook.com/chapter-5#critiques-of-conjugate-family-models'),
    (4, $$Bayes Rules!: Connecting observations to concepts$$, 'https://www.bayesrulesbook.com/chapter-4#connecting-observations-to-concepts'),
    (5, $$Bayes Rules!: Don't be stubborn$$, 'https://www.bayesrulesbook.com/chapter-4#dont-be-stubborn'),
    (6, $$An Introduction to Bayesian Thinking: Credible intervals$$, 'https://statswithr.github.io/book/bayesian-inference.html#credible-intervals'),
    (7, $$An Introduction to Bayesian Thinking: Loss functions$$, 'https://statswithr.github.io/book/losses-and-decision-making.html#loss-functions'),
    (8, $$Bayes Rules!: The Beta prior model$$, 'https://www.bayesrulesbook.com/chapter-3#ch3-prior')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('beta-posterior-rule', $card$Your prior for a success rate is $\text{Beta}(a, b)$. What is the posterior after $s$ successes and $f$ failures in independent trials?$card$, $card$$\text{Beta}(a + s, b + f)$$card$, 'https://www.bayesrulesbook.com/chapter-3#ch3-bbmodel'),
    ('flat-beta-prior', $card$Which beta distribution treats all values from 0 to 1 alike?$card$, $card$$\text{Beta}(1, 1)$$card$, 'https://www.bayesrulesbook.com/chapter-3#beta-foundations'),
    ('loss-before-estimate', $card$What must you decide before you can choose the best single number to report from a posterior?$card$, $card$The loss: how much an error of each size costs.$card$, 'https://statswithr.github.io/book/losses-and-decision-making.html#loss-functions'),
    ('squared-error-estimate', $card$Which single number from a posterior has the smallest expected squared error?$card$, $card$The posterior mean.$card$, 'https://statswithr.github.io/book/losses-and-decision-making.html#loss-functions')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('conjugate-prior-same-family', 'data-swamp-mild-priors', 'credible-interval-meaning', 'median-minimises-absolute-loss');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'averaging-over-uncertainty', 2, $$Averaging over uncertainty$$, $note$A posterior is a whole spread of values. If you keep only its centre, you will be too sure of yourself. The remedy is to average over the spread.

### Predicting new data

The **posterior predictive distribution** gives the probability of each new result. Work it out for every value of the parameter, then average, weighting each value by its posterior probability. [1]

New data are uncertain for two reasons. Results vary by chance, and the parameter itself is not known exactly. A prediction that uses only the posterior mean leaves out the second. Averaging over the parameter keeps both. So if you predict a count over several trials, the range of results to expect gets wider: low and high counts become more probable. [1]

For example, the share of green beads in a large jar is either 0.2 or 0.8, each with posterior probability $\frac{1}{2}$. The mean is 0.5. You draw 2 beads. With the share fixed at 0.5, both are green with probability 0.25. Averaged, it is $(0.04 + 0.64)/2 = 0.34$, and the same for no green bead at all. Both extremes have become more probable.

### Comparing models

Here a **model** gives the probability of every possible data set for each setting of its parameters, and a prior for these settings. Its **marginal likelihood** is the probability of the observed data, averaged over the settings with the prior as weights. For two models, the posterior odds are the prior odds times the ratio of their marginal likelihoods. [2] [3]

A model's probabilities for all possible data sets add up to 1. A flexible model can fit many data sets, so it spreads its probability thinly. If a simpler model fits the data just as well, it has usually given them more probability. With equal priors it then wins, without any extra penalty for parameters. [2]

Toss a coin twice. The simple model says that it is fair. The flexible one gives heads a probability of 0.1, 0.5 or 0.9, each equally likely.

- Heads, then tails: the simple model gives 0.25. So does the flexible one at its best setting, 0.5, but on average it gives only $(0.09 + 0.25 + 0.09)/3 \approx 0.14$. The simple model gains.
- Heads twice: 0.25 against $(0.01 + 0.25 + 0.81)/3 \approx 0.36$. The flexible model gains.

### Many groups at once

Suppose you estimate the average of each of many groups, such as schools. A **hierarchical model** neither treats every group alone nor lumps all the data together. It assumes that the groups' averages come from one shared distribution, which it learns from all the groups. This is **partial pooling**. [4] [8]

Each estimate then moves from the group's own average towards the overall average, which is called **shrinkage**. The fewer data a group has, the larger the part of the way it moves, because its own average could easily be far off by chance. [5]

### Drawing from a posterior

To average over a posterior, you can draw many values from it. But often you know it only up to a constant factor: prior times likelihood is easy to compute, but not the factor that makes the total 1. **Markov chain Monte Carlo (MCMC)** builds a chain of values, each drawn with the help of the one before. In the long run, the chain visits each region in proportion to its posterior probability. [6] A simple form is **Metropolis sampling**: [7]

1. From the current value, propose a random step, by the same rule everywhere, and as likely in one direction as in the opposite one.
2. Divide the posterior density at the proposed value by the density at the current value. Both contain the same unknown factor, so it cancels.
3. If the ratio is 1 or more, move. Otherwise move with a probability equal to the ratio, or else stay.
4. Record where you are, and repeat.

If steps to less probable values were never accepted, the chain would get stuck at a peak. [6]

### The usual mistake

The values in a chain are not independent draws. Neighbours are usually alike, so 1,000 of them tell you less than 1,000 independent ones. [7]$note$
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Bayes Rules!: Posterior prediction$$, 'https://www.bayesrulesbook.com/chapter-8#ch8-post-pred'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: page 344$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=356'),
    (3, $$MacKay, Information Theory, Inference, and Learning Algorithms: page 348$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=360'),
    (4, $$Bayes Rules!: The hierarchical model$$, 'https://www.bayesrulesbook.com/chapter-16#the-hierarchy'),
    (5, $$Bayes Rules!: Shrinkage and the bias-variance trade-off$$, 'https://www.bayesrulesbook.com/chapter-16#shrinkage-the-bias-variance-trade-off'),
    (6, $$Bayes Rules!: The big idea of MCMC$$, 'https://www.bayesrulesbook.com/chapter-7#the-big-idea'),
    (7, $$MacKay, Information Theory, Inference, and Learning Algorithms: page 366$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=378'),
    (8, $$Bayes Rules!: (Normal) hierarchical models without predictors$$, 'https://www.bayesrulesbook.com/chapter-16#chapter-16')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('posterior-predictive-meaning', $card$How do you get the posterior predictive probability of a new result?$card$, $card$Average its probability over all values of the parameter, weighted by their posterior probabilities.$card$, 'https://www.bayesrulesbook.com/chapter-8#ch8-post-pred'),
    ('marginal-likelihood-meaning', $card$What is the marginal likelihood of a model?$card$, $card$The probability of the observed data, averaged over the model's settings with their prior as weights.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=360'),
    ('hierarchical-model-assumption', $card$What does a hierarchical model assume about the averages of the groups?$card$, $card$That they come from one shared distribution, which is learned from all the groups.$card$, 'https://www.bayesrulesbook.com/chapter-16#the-hierarchy'),
    ('metropolis-downhill-steps', $card$Why does Metropolis sampling sometimes accept a step to a less probable value?$card$, $card$Otherwise it would get stuck at a peak and never show the rest of the distribution.$card$, 'https://www.bayesrulesbook.com/chapter-7#the-big-idea'),
    ('mcmc-draws-alike', $card$Why do 1,000 draws from an MCMC chain usually tell you less than 1,000 independent draws?$card$, $card$Each draw depends on the one before, so neighbouring draws are alike.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=378')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('prediction-includes-parameter-doubt', 'partial-pooling-small-groups', 'flexible-model-spreads-its-bets', 'mcmc-needs-only-ratios');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'causal-diagrams', 3, $$Causal diagrams$$, $note$Two variables are **associated** if knowing one of them changes the probabilities of the other. That is enough to make predictions. To decide what to do, you need more: what would happen if you changed something.

### Seeing and doing

Suppose you merely see that a variable has some value. This is evidence about its causes, and so also about the other effects of those causes. Now suppose you step in and set the variable yourself, which is called an **intervention**. Its usual causes no longer decide its value, so the value says nothing about them any more. Only things that the variable itself affects can change. [1]

On hot days a café sells more iced coffee, and more people swim in the lake. High sales are therefore a sign of many swimmers. But give away iced coffee on a day picked at random, and the lake will be no fuller for it.

### Arrows

A **causal diagram** shows variables as points. An arrow from $A$ to $B$ says that $A$ has a **direct effect** on $B$, one that does not pass through the other variables shown. Following the arrows never leads back to where you started. A common cause of two variables in the diagram must be in it too, even if nobody has measured it. [2] [3]

A missing arrow is a claim as well: there is no direct effect. It does not rule out an effect that passes through other variables. Nor does it say that the two are independent, as they may share a cause. [2] [4]

### Three patterns

Let $A$ and $B$ be linked only through a third variable $M$. "Given $M$" means that you look only at cases with the same value of $M$. [4] [5] [6]

| Pattern | $A$ and $B$ overall | $A$ and $B$ given $M$ |
| --- | --- | --- |
| Chain: $A \to M \to B$ | associated | independent |
| Common cause: $A \leftarrow M \to B$ | associated | independent |
| Common effect: $A \to M \leftarrow B$ | independent | associated |

- In a **chain**, $A$ matters for $B$ only by way of $M$. Once you know $M$, learning $A$ adds nothing about $B$.
- With a **common cause**, $A$ tells you about $M$, and $M$ about $B$. Once $M$ is known, that link is gone too.
- A common effect is called a **collider**, because two arrows meet there. By itself it links nothing. But if you know that the effect happened and one cause is missing, the other cause usually becomes more likely.

The entries "associated" are what you should normally expect. In rare cases, effects cancel exactly and leave no association. [7]

### Worked example

An alarm rings if there is smoke or if someone tests it, and for no other reason. In 100 days there is smoke on 10 days and a test on 10 days, and both on 1 day. So smoke is equally common on days with a test (1 in 10) and without (9 in 90): the two are independent.

Now keep only the days on which the alarm rang: $10 + 10 - 1 = 19$ days.

- On the 10 days with a test, there was smoke on 1.
- On the 9 days without a test, there was smoke on all 9.

Among these days, smoke is far rarer when there is a test, although neither affects the other.

### What data can tell

Watching without intervening shows which variables are associated, overall and given others. The chain, the same chain in the opposite direction and the common cause all have the same pattern. So these associations cannot tell the three apart. The collider has a pattern of its own, so its arrows can be recognised. This assumes that there are no hidden common causes, and that the data show no independence beyond what the diagram requires. [8]

### The usual mistake

Studying only cases in which $M$ has a certain value looks harmless, but it is the same as looking "given $M$". In a group selected by a common effect, two unrelated causes of it will generally be associated. The same goes for a group selected by something that the common effect causes. [6]$note$
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Stanford Encyclopedia of Philosophy: Causal Models, Interventions$$, 'https://plato.stanford.edu/entries/causal-models/#Inte'),
    (2, $$Hernán and Robins, Causal Inference: What If, page 75$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=84'),
    (3, $$Hernán and Robins, Causal Inference: What If, page 76$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=85'),
    (4, $$Hernán and Robins, Causal Inference: What If, page 79$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=88'),
    (5, $$Hernán and Robins, Causal Inference: What If, page 80$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=89'),
    (6, $$Hernán and Robins, Causal Inference: What If, page 81$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=90'),
    (7, $$Hernán and Robins, Causal Inference: What If, page 83$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=92'),
    (8, $$Stanford Encyclopedia of Philosophy: Causal Models, Identifiability$$, 'https://plato.stanford.edu/entries/causal-models/#IdenCausStru')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('causal-diagram-arrow', $card$What does an arrow from $A$ to $B$ say in a causal diagram?$card$, $card$$A$ has a direct effect on $B$, one that does not pass through the other variables shown.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=84'),
    ('intervention-and-causes', $card$In causal reasoning, what does an intervention on a variable do to the influence of its usual causes?$card$, $card$It cuts it off: they no longer decide the variable's value.$card$, 'https://plato.stanford.edu/entries/causal-models/#Inte'),
    ('collider-definition', $card$What is a collider in a causal diagram?$card$, $card$A variable where two arrows meet, so a common effect of two others.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=88'),
    ('holding-common-cause', $card$Two variables are linked only by a common cause. What happens to their association if you look only at cases with the same value of that cause?$card$, $card$It disappears.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=89')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('seeing-is-not-doing', 'missing-arrow-claims-no-direct-effect', 'holding-the-middle-of-a-chain', 'collider-selection-bias', 'only-the-collider-shows-itself');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'fair-comparisons', 4, $$Fair comparisons$$, $note$You feed a plant, and it grows tall. Did the feed do it? The plant might have grown just as tall without it. Every question about an effect compares what happened with something that did not happen.

### Two possible outcomes

Call the thing whose effect you want the **treatment**. For each person or object, there is an outcome with the treatment and an outcome without it. The effect on that one case is the difference between the two. But only one of them ever happens, and the other stays unseen. So in general, the effect on a single case cannot be read from data. [1]

The **average effect** over a group is easier. If chance decides who is treated, then treated and untreated cases are alike on average. Each group shows what would have happened to the other. [2]

### Comparing like with like

Without random treatment, the groups may differ from the start. A **confounder** is a common cause of the treatment $X$ and the outcome $Y$. It opens a **back-door path**: a path in the causal diagram between $X$ and $Y$ that begins with an arrow into $X$. The other arrows may point either way. Such a path can carry an association that is not an effect of $X$. [3]

**Adjusting** for a variable means comparing treated and untreated cases only where that variable has the same value. This **blocks** every path through the variable, unless it is a **collider**, where two arrows meet. A collider blocks its path by itself, as long as you adjust neither for it nor for anything that it affects. [11]

To get the total effect of $X$, by whatever route, adjust for variables that together block every back-door path, and that $X$ does not affect. [4] Then average the differences, weighting each value of the variable by its share of the population. [5]

### Worked example

A region has 40 sandy and 60 clay fields. The table shows average yields with and without a fertiliser.

| Soil | With it | Without it | Difference |
| --- | --- | --- | --- |
| Sandy | 5 (30 fields) | 3 (10 fields) | 2 |
| Clay | 9 (20 fields) | 8 (40 fields) | 1 |

1. Ignoring the soil, the average with fertiliser is $(30 \cdot 5 + 20 \cdot 9)/50 = 6.6$. Without it, the average is $(10 \cdot 3 + 40 \cdot 8)/50 = 7$. The fertiliser seems to do harm, but only because most of the fertilised fields have the poorer, sandy soil.
2. Adjusted for the soil, the average effect is $0.4 \cdot 2 + 0.6 \cdot 1 = 1.4$. This is right if the soil was the only confounder.

### What the data must contain

Adjusting needs treated **and** untreated cases at every value of the adjusted variables that occurs in the population. This is called **positivity**. [6] Had all sandy fields been fertilised, nothing in the records would show how sandy fields do without fertiliser. Even a million such records would not help.

### Another population

An average effect belongs to the population in which it was found, with its own mix of cases. Random treatment makes the comparison fair, but it does not make the mix the same elsewhere. Suppose the effect depends on one variable that the treatment does not change, and the populations differ in nothing else that matters for the effect. Then the effect at each value of that variable carries over. Average these effects again, this time with the shares of the new population. [7] [8] In a region where 90% of the fields are sandy, the fertiliser would add $0.9 \cdot 2 + 0.1 \cdot 1 = 1.9$.

### The usual mistake

Adjusting for more variables is not always better. Adjusting for a confounder removes the bias that it causes, but adjusting for two other kinds of variable can create bias: [9] [10]

- A **mediator** is a step on the way from $X$ to $Y$. Adjusting for it hides the part of the total effect that passes through it.
- A **collider** is a common effect of two variables. Adjusting for it generally creates an association between its causes, even if they are otherwise unrelated.

Adjusting for something that a mediator or a collider affects can do the same. [10] [11]

If $X$ may also affect $Y$, the data alone cannot show whether a variable associated with both is a confounder or a collider. You need to know something about the causes. [10]$note$
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Hernán and Robins, Causal Inference: What If, page 4$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=13'),
    (2, $$Hernán and Robins, Causal Inference: What If, page 14$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=23'),
    (3, $$Hernán and Robins, Causal Inference: What If, page 91$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=100'),
    (4, $$Hernán and Robins, Causal Inference: What If, page 93$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=102'),
    (5, $$Hernán and Robins, Causal Inference: What If, page 19$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=28'),
    (6, $$Hernán and Robins, Causal Inference: What If, page 32$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=41'),
    (7, $$Hernán and Robins, Causal Inference: What If, page 52$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=61'),
    (8, $$Pearl and Bareinboim, External Validity, page 10$$, 'https://ftp.cs.ucla.edu/pub/stat_ser/r400.pdf#page=10'),
    (9, $$Hernán and Robins, Causal Inference: What If, page 243$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=252'),
    (10, $$Hernán and Robins, Causal Inference: What If, page 245$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=254'),
    (11, $$Hernán and Robins, Causal Inference: What If, page 82$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=91')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('effect-on-one-case', $card$What is the causal effect of a treatment on one person?$card$, $card$The difference between that person's outcome with the treatment and without it.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=13'),
    ('why-random-treatment', $card$Why does choosing at random who is treated make the comparison fair?$card$, $card$Treated and untreated people are then alike on average, apart from the treatment.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=23'),
    ('back-door-path-definition', $card$In a causal diagram, what is a back-door path from a treatment to an outcome?$card$, $card$A path between them that begins with an arrow into the treatment.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=100'),
    ('mediator-definition', $card$In causal reasoning, what is a mediator?$card$, $card$A step on the way: the treatment affects it, and it affects the outcome.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=254'),
    ('confounder-or-collider-data', $card$A treatment may affect an outcome, and a third variable is associated with both. Can data alone show whether it is a confounder or a collider?$card$, $card$No. You need knowledge of what causes what.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=254')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('unseen-other-outcome', 'positivity-needs-both-treatments', 'adjusting-for-everything-misleads', 'transporting-an-effect');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'hidden-confounders', 5, $$When a confounder is hidden$$, $note$You can adjust only for what you have measured. If a common cause of the treatment and the outcome stays hidden, comparing treated with untreated cases can mislead, however many there are. Four designs get round this. Each replaces the missing measurement with assumptions.

### Difference in differences

One group is treated from some date on, and another is not. Subtract the change in the untreated group's average outcome from the change in the treated group's. Any fixed difference in level between the groups drops out, as only changes are compared. [1]

The assumption is called **parallel trends**: without the treatment, the average of the treated group would have changed by the same amount as the average of the other group. The treatment must also have no effect before it starts, and none on the untreated group. [11] [13] The result is then the average effect on the treated group. [2]

A cinema cuts its prices, and its daily visitors rise from 200 to 260. At a cinema in a distant town, with unchanged prices, they rise from 500 to 530. The estimated effect is $60 - 30 = 30$ visitors a day.

Parallel trends cannot be tested, because they concern what would have happened without the treatment. Similar changes in earlier years make them more believable, but do not prove them. [3]

### Regression discontinuity

Sometimes a rule gives the treatment to every case on one side of a line, such as all farms of 50 hectares or more. Farms just above and just below the line should be much alike, except that only one side is treated. A sudden jump in the outcome at the line can then be put down to the treatment. [4]

This needs two things. Nothing else that affects the outcome may change suddenly at the line. And the cases must not be able to place themselves on the side they want. [5] The result is the effect for cases at the line. Far from it, the effect may be different. [6]

### Instruments

An **instrument** is a variable $Z$ that pushes some cases into the treatment. It needs three properties: [7]

1. $Z$ goes together with the treatment.
2. $Z$ affects the outcome only through the treatment. This is the **exclusion restriction**.
3. $Z$ and the outcome share no cause.

Divide the effect of $Z$ on the outcome by the effect of $Z$ on the treatment. This gives the effect of the treatment. If that effect differs between people, it is the average for those whose treatment $Z$ changes, as long as $Z$ pushes nobody the opposite way. [8]

For example, half of a firm's staff, picked at random, get a letter that invites them to a course. Of those with a letter, 50% attend, and of the others 20%. Later they score 76 and 73 points in a test, on average. The letter raises the score by 3 points and attendance by 0.3. If the letter puts nobody off, the course is worth $3/0.3 = 10$ points, on average, to those who attend because of it.

### The front door

Suppose the treatment $X$ and the outcome $Y$ share a hidden cause $U$, and that $X$ affects $Y$ only through a measured variable $M$. Suppose also that $M$ shares no hidden cause with $X$ or $Y$. Comparing $X$ with $Y$ directly is misleading because of $U$. Adjusting for $M$ would block the very effect you want. But each of the two links can be found: [9]

1. From $X$ to $M$: nothing confounds this link, so a plain comparison gives the effect.
2. From $M$ to $Y$: there is one back-door path, $M \leftarrow X \leftarrow U \to Y$. Adjusting for $X$ blocks it. As in any adjustment, the data must contain each value of $M$ both with and without the treatment. [12]

Putting the two links together gives the whole effect of $X$ on $Y$, although $U$ was never measured. This is **front-door adjustment**. [9]

### The usual mistake

A random instrument is not automatically a valid one. Chance secures the third property, not the second. [10] Suppose the letter also contained tips for the test. Then it would raise scores by a second route, and the calculation would wrongly credit this gain to the course.$note$
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Causal Inference: The Mixtape, Difference in differences: with a table$$, 'https://mixtape.scunning.com/09-difference_in_differences#illustrating-diff-in-diff-with-a-table'),
    (2, $$Causal Inference: The Mixtape, Parallel trends assumption$$, 'https://mixtape.scunning.com/09-difference_in_differences#parallel-trends-assumption'),
    (3, $$Causal Inference: The Mixtape, Event studies$$, 'https://mixtape.scunning.com/09-difference_in_differences#event-studies'),
    (4, $$Causal Inference: The Mixtape, Regression discontinuity: smoothness assumption$$, 'https://mixtape.scunning.com/06-regression_discontinuity#smoothness-assumption'),
    (5, $$Causal Inference: The Mixtape, Regression discontinuity: challenges to identification$$, 'https://mixtape.scunning.com/06-regression_discontinuity#challenges-to-identification'),
    (6, $$Causal Inference: The Mixtape, Regression discontinuity: target parameter$$, 'https://mixtape.scunning.com/06-regression_discontinuity#target-parameter'),
    (7, $$Hernán and Robins, Causal Inference: What If, page 209$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=218'),
    (8, $$Causal Inference: The Mixtape, Instrumental variables: LATE theorem$$, 'https://mixtape.scunning.com/07-instrumental_variables#late-theorem'),
    (9, $$Hernán and Robins, Causal Inference: What If, page 107$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=116'),
    (10, $$Causal Inference: The Mixtape, Instrumental variables: exclusion$$, 'https://mixtape.scunning.com/07-instrumental_variables#late-theorem-exclusion'),
    (11, $$Causal Inference: The Mixtape, Difference in differences: concluding remarks$$, 'https://mixtape.scunning.com/09-difference_in_differences#concluding-remarks'),
    (12, $$Hernán and Robins, Causal Inference: What If, page 32$$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=41'),
    (13, $$Causal Inference: The Mixtape, Instrumental variables: no spillovers$$, 'https://mixtape.scunning.com/07-instrumental_variables#late-theorem-sutva')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('did-calculation', $card$How is a difference in differences calculated?$card$, $card$Subtract the change in the untreated group from the change in the treated group.$card$, 'https://mixtape.scunning.com/09-difference_in_differences#illustrating-diff-in-diff-with-a-table'),
    ('discontinuity-whose-effect', $card$For which cases does a regression discontinuity design give the effect of a treatment?$card$, $card$For those at the cutoff. Further away the effect may differ.$card$, 'https://mixtape.scunning.com/06-regression_discontinuity#target-parameter'),
    ('instrument-calculation', $card$How do you get the effect of a treatment from a valid instrument?$card$, $card$Divide the instrument's effect on the outcome by its effect on the treatment.$card$, 'https://mixtape.scunning.com/07-instrumental_variables#late-theorem'),
    ('instrument-whose-effect', $card$If effects differ between people, whose average effect does an instrument give?$card$, $card$That of the people whose treatment the instrument changes, as long as it pushes nobody the opposite way.$card$, 'https://mixtape.scunning.com/07-instrumental_variables#late-theorem'),
    ('front-door-middle-variable', $card$What must hold for the middle variable in front-door adjustment?$card$, $card$It carries the whole effect of the treatment, and shares no hidden cause with the treatment or the outcome.$card$, 'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=116')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('parallel-trends-assumption', 'regression-discontinuity-cutoff', 'instrument-with-a-second-route', 'front-door-two-links');
