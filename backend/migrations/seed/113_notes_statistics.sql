INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'statistics';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'samples-and-estimates', 0, $$Samples and estimates$$, $note$Often you can measure only part of a large group. Statistics is about what the part tells you, and how far to trust it.

### Population and sample

The **population** is the whole group you want to know about. The **sample** is the part you measure. A **parameter** is a number that describes the population, and is usually unknown. A **statistic** is a number worked out from the sample, and serves as an **estimate** of the matching parameter. [1] The parameter is fixed. The statistic depends on which sample you happened to get. [2]

The sample has to represent the population. A **simple random sample** helps, drawn like names from a hat: every member has the same chance of being picked, and one pick says nothing useful about who else was picked. Its values should also be **independent**: one says nothing about the others. [3]

### Centre and spread

- The **mean** is the sum of the values divided by how many there are. [4]
- The **median** is the middle value once they are in order. If their number is even, it is halfway between the two middle ones. [4]
- The **range** is the largest value minus the smallest. [5]
- The **variance** is the average squared distance from the mean. The **standard deviation** is its square root. Roughly, it says how far a typical value is from the mean. [6]

An **outlier** is a value far away from the rest. For the waiting times 2, 3, 4, 5 and 6 minutes, the mean and the median are both 4. Now let the last person wait 46 minutes. The mean becomes 12, but the median is still 4.

The median depends only on the middle of the ordered list, so one extreme value usually hardly moves it. The mean, the range and the standard deviation all use its size, so it can change them a lot. [5] [7]

### What makes an estimator good

An **estimator** is a rule that turns a sample into an estimate, such as "take the mean". Imagine using it on every sample that could be drawn. The estimator is **unbiased** if the average of all the results is the true parameter. [8] A single estimate can still be too high or too low. Nor does unbiased mean the smallest error: a slightly biased estimator whose results vary less can be closer to the truth on average. [9]

The mean of a random sample is an unbiased estimator of the population mean. [8] For the variance, take more care.

### Worked example: estimating a variance

A tiny population has the values 1, 4 and 7. Its mean is 4 and its variance is $(9 + 0 + 9)/3 = 6$. Draw two values at random, putting the first back before you draw the second. All 9 ordered pairs are equally likely. For each, add up the squared distances from the pair's own mean.

| The pair | Number of pairs | Sum of squares | Sum divided by 2 | Sum divided by 1 |
| --- | --- | --- | --- | --- |
| Two equal values | 3 | 0 | 0 | 0 |
| 1 and 4, or 4 and 7 | 4 | 4.5 | 2.25 | 4.5 |
| 1 and 7 | 2 | 18 | 9 | 18 |
| Average over the 9 pairs | | 6 | 3 | 6 |

Dividing by the sample size, 2, gives 3 on average, which is too small. Dividing by one less gives 6, the true variance.

The reason: a sum of squared distances is smallest when it is measured from the values' own mean. So the values of a sample, taken together, lie closer to their own mean than to the population mean, unless the two means happen to be equal. The sum therefore comes out too small on average. [10] For a sample of $n$ independent values, dividing by $n - 1$ instead of $n$ makes up for exactly this, on average. [8]

### The usual mistake

"Unbiased" does not mean "correct". Dividing by 1 gives the single estimates 0, 4.5 and 18, and none of them is 6. The correction is also only for samples: if you have measured the whole population, divide by the number of values. [6]$note$
  FROM topics WHERE slug = 'statistics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Introductory Statistics 2e: Key Terms$$, 'https://openstax.org/books/introductory-statistics-2e/pages/1-1-definitions-of-statistics-probability-and-key-terms#eip-159'),
    (2, $$Introductory Statistics 2e: Confidence Intervals, Introduction$$, 'https://openstax.org/books/introductory-statistics-2e/pages/8-introduction'),
    (3, $$Introduction to Modern Statistics: Sampling Principles and Strategies$$, 'https://openintro-ims.netlify.app/data-design#sec-sampling-principles-strategies'),
    (4, $$Introductory Statistics 2e: Measures of the Center of the Data$$, 'https://openstax.org/books/introductory-statistics-2e/pages/2-5-measures-of-the-center-of-the-data#element-848'),
    (5, $$NIST/SEMATECH e-Handbook of Statistical Methods: Measures of Scale$$, 'https://www.itl.nist.gov/div898/handbook/eda/section3/eda356.htm'),
    (6, $$Introductory Statistics 2e: Measures of the Spread of the Data$$, 'https://openstax.org/books/introductory-statistics-2e/pages/2-7-measures-of-the-spread-of-the-data'),
    (7, $$Introduction to Modern Statistics: Robust Statistics$$, 'https://openintro-ims.netlify.app/explore-numerical#robust-statistics'),
    (8, $$Penn State STAT 415: Properties of Estimators$$, 'https://online.stat.psu.edu/stat415/Lesson02.html#properties-of-estimators'),
    (9, $$Wikipedia: Bias of an Estimator$$, 'https://en.wikipedia.org/wiki/Bias_of_an_estimator#Bias,_variance_and_mean_squared_error'),
    (10, $$Wikipedia: Bessel's Correction, Source of Bias$$, 'https://en.wikipedia.org/wiki/Bessel%27s_correction#Source_of_bias')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('parameter-fixed-statistic-varies', $card$In statistics, which one changes from sample to sample: a parameter or a statistic?$card$, $card$The statistic. The parameter describes the population and is fixed.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/8-introduction'),
    ('random-sample', $card$What makes a sample of a population a simple random sample?$card$, $card$Every member has the same chance of being picked, and one pick says nothing useful about who else was picked.$card$, 'https://openintro-ims.netlify.app/data-design#sec-sampling-principles-strategies'),
    ('variance-and-standard-deviation', $card$How are the variance and the standard deviation of some values related?$card$, $card$The variance is the average squared distance from the mean. The standard deviation is its square root.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/2-7-measures-of-the-spread-of-the-data'),
    ('variance-of-whole-population', $card$You have measured every member of a population. By what do you divide the sum of squared distances from the mean to get the variance?$card$, $card$By the number of values. Dividing by one less is only for samples.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/2-7-measures-of-the-spread-of-the-data')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('statistic-estimates-parameter', 'median-resists-outliers', 'unbiased-estimator', 'divide-by-n-minus-one');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'standard-errors-and-intervals', 1, $$Standard errors and intervals$$, $note$Measure another sample from the same population and you get another mean. An estimate is worth little until you know how much it would move.

### The standard error

Two kinds of spread are easily confused. [1]

- The **standard deviation** of a sample says how far single values typically are from their mean.
- The **standard error** of a statistic, such as the sample mean, says how much that statistic would vary from one sample to another. It is the standard deviation of the statistic over many samples of the same size.

For the mean of $n$ independent values, where one value says nothing about the others:

$$
\text{standard error} = \frac{\sigma}{\sqrt{n}}
$$

Here $\sigma$ is the standard deviation of the population. It is rarely known, so the standard deviation of the sample takes its place. [2]

The square root makes precision expensive. To divide the standard error by some number, you need that number **squared** times as many values: for a third of the error, 9 times the data. [3] More data makes the mean more certain. It does not make the single values any less spread out. [1]

### Confidence intervals

A **confidence interval** is a range of plausible values for a parameter. Suppose the sample is large, its values are independent, and it has no extreme outliers. Then the means of many such samples would form a bell-shaped pile around the population mean, and about 95% of them would lie within 1.96 standard errors of it. Whenever that happens, going 1.96 standard errors to each side of the sample mean takes in the population mean. This gives the 95% confidence interval, where $\pm$ means "to each side": [4]

$$
\text{sample mean} \pm 1.96 \cdot \text{standard error}
$$

What does the 95% describe? The population mean is a fixed number. The interval is what changes, because each sample gives another one. Build an interval from each of many samples, and about 95% of these intervals would contain the population mean. [5] So 95% is how often the **method** succeeds. One finished interval either contains the population mean or does not.

### Worked example

You test 100 batteries, picked at random. They last 50 hours on average, with a standard deviation of 10 hours.

1. The standard error is $10/\sqrt{100} = 1$ hour.
2. The interval is $50 \pm 1.96$, so it runs from about 48 to 52 hours.
3. With 900 batteries and the same mean and standard deviation, the standard error is $10/\sqrt{900} = 1/3$ hour. The interval is a third as wide: from about 49.3 to 50.7 hours.

### The bootstrap

For some statistics there is no simple formula for the standard error. The **bootstrap** gets it by computing, with the sample standing in for the population: [6]

1. Draw a value from your sample at random, note it, and put it back.
2. Repeat until you have as many values as the sample has. Some values will usually appear more than once, and others not at all.
3. Work out the statistic for these values.
4. Do all of this thousands of times. The standard deviation of the results estimates the standard error.

Drawing in this way is called drawing **with replacement**. If nothing were put back, every round would only return the original sample. No new data is collected, and no formula for the population is assumed. The price is that everything rests on the one sample you have. The bootstrap works best when that is a large random sample, and it does not make up for a small one. [7]

### The usual mistake

People often take the interval from 48 to 52 hours to hold 95% of the batteries. It does not. Single batteries vary with a standard deviation of 10 hours, so usually many of them last less than 48 hours or more than 52. Nor does the interval promise to hold 95% of the means of later samples. A confidence interval is only about the parameter, here the mean of all batteries. [8]$note$
  FROM topics WHERE slug = 'statistics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Wikipedia: Standard Error of Mean Versus Standard Deviation$$, 'https://en.wikipedia.org/wiki/Standard_error#Standard_error_of_mean_versus_standard_deviation'),
    (2, $$Introduction to Modern Statistics: Mathematical Model for a Mean$$, 'https://openintro-ims.netlify.app/inference-one-mean#sec-one-mean-math'),
    (3, $$Wikipedia: Standard Error of the Sample Mean$$, 'https://en.wikipedia.org/wiki/Standard_error#Exact_value'),
    (4, $$Introduction to Modern Statistics: Constructing a Confidence Interval$$, 'https://openintro-ims.netlify.app/foundations-mathematical#sec-casestent'),
    (5, $$NIST/SEMATECH e-Handbook of Statistical Methods: What Are Confidence Intervals?$$, 'https://www.itl.nist.gov/div898/handbook/prc/section1/prc14.htm'),
    (6, $$Introduction to Modern Statistics: Confidence Intervals with Bootstrapping$$, 'https://openintro-ims.netlify.app/foundations-bootstrapping#variability-of-the-statistic'),
    (7, $$Introduction to Modern Statistics: Bootstrapping and Small Samples$$, 'https://openintro-ims.netlify.app/inference-one-mean#bootstrapping-is-not-a-solution-to-small-sample-sizes'),
    (8, $$Introduction to Modern Statistics: Interpreting Confidence Intervals$$, 'https://openintro-ims.netlify.app/foundations-mathematical#interpreting-confidence-intervals')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('standard-error-formula', $card$What is the standard error of the mean of $n$ independent values?$card$, $card$The standard deviation divided by $\sqrt{n}$.$card$, 'https://openintro-ims.netlify.app/inference-one-mean#sec-one-mean-math'),
    ('interval-from-standard-error', $card$How do you build a 95% confidence interval for a population mean from a large random sample?$card$, $card$Take the sample mean, and go 1.96 standard errors to each side.$card$, 'https://openintro-ims.netlify.app/foundations-mathematical#sec-casestent'),
    ('interval-not-for-single-values', $card$Does a confidence interval for a mean say where single values lie?$card$, $card$No. It is only about the population mean.$card$, 'https://openintro-ims.netlify.app/foundations-mathematical#interpreting-confidence-intervals'),
    ('bootstrap-needs', $card$In statistics, when does the bootstrap work best?$card$, $card$With a large random sample. It does not make up for a small one.$card$, 'https://openintro-ims.netlify.app/inference-one-mean#bootstrapping-is-not-a-solution-to-small-sample-sizes')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('standard-error-of-mean', 'halving-standard-error', 'confidence-level-meaning', 'bootstrap-resampling');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'hypothesis-tests', 2, $$Hypothesis tests$$, $note$Chance alone makes groups differ and guesses come true. A hypothesis test asks whether chance is a believable explanation for what you saw.

### Two hypotheses

The **null hypothesis** is the sceptical claim: there is no effect, no difference, no improvement. The **alternative hypothesis** is the claim that there is one, and is usually what the study hopes to show. [1] So if the question is whether something is an improvement, the null hypothesis says that it is not.

### The p-value

A test starts by supposing that the null hypothesis is true. The **p-value** is the probability, under this assumption, of a result at least as extreme as the one observed, meaning one that favours the alternative at least as much. [2] A small p-value says that such results would be rare if the null hypothesis were true, so it counts as evidence against it.

How small is small enough? That limit is the **significance level**, chosen in advance and often 5%. If the p-value is below it, you **reject** the null hypothesis and call the result **statistically significant**. If not, you do not reject it. [2]

### Worked example

A friend says that she can taste whether the milk went into a cup before or after the tea. She tries 10 cups, each prepared in one of the two ways by the toss of a coin. Under the null hypothesis she only guesses, so each answer is right with probability 1/2. All $2^{10} = 1024$ patterns of right and wrong are then equally likely.

1. She gets 9 right. At least as extreme are 9 or 10 right.
2. There are 10 patterns with 9 right, and 1 with 10 right.
3. The p-value is $11/1024$, about 0.011. At the 5% level, the null hypothesis is rejected.

With 8 right, the 45 patterns with exactly 8 right count too. The p-value is $56/1024$, about 0.055, so the null hypothesis is not rejected. She needs at least 9.

### Two ways to be wrong

| | Null hypothesis is true | Null hypothesis is false |
| --- | --- | --- |
| You reject it | **Type I error**, a false alarm | Correct |
| You do not reject it | Correct | **Type II error**, a missed effect |

When the null hypothesis is true, the significance level is the highest chance of a type I error that you accept. [3] With the same data, a lower level gives fewer false alarms, but more missed effects. [4]

### Power

The **power** of a test is the probability of detecting an effect of a given size that is really there. In other words, it is the probability of rejecting a null hypothesis that is false in that way. [5]

Suppose that your friend is right about 80% of the cups in the long run. The probability that she gets 9 or 10 out of 10 is only about 0.38, so this test will probably miss her skill. With 20 cups, she needs 15 right to get below 5%, and the power is about 0.80.

At a fixed significance level, the power generally rises with: [5]

- more data
- a larger effect
- less variation between the values, for example because each one is measured more precisely.

Each of these makes a real effect stand out more clearly from chance.

### The usual mistake

A p-value is not the probability that the null hypothesis is true. Subtracting it from 1 does not give the probability of the alternative either. The calculation takes the null hypothesis as true from the start, so it cannot also say how likely that is. A p-value tells you how surprising the data would be under a hypothesis, not how believable the hypothesis is given the data. [6] [7]$note$
  FROM topics WHERE slug = 'statistics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Introduction to Modern Statistics: Hypothesis Testing$$, 'https://openintro-ims.netlify.app/foundations-randomization#sec-HypothesisTesting'),
    (2, $$Introduction to Modern Statistics: p-value and Statistical Discernibility$$, 'https://openintro-ims.netlify.app/foundations-randomization#p-value-and-statistical-discernibility'),
    (3, $$Introductory Statistics 2e: Outcomes and the Type I and Type II Errors$$, 'https://openstax.org/books/introductory-statistics-2e/pages/9-2-outcomes-and-the-type-i-and-type-ii-errors'),
    (4, $$Introduction to Modern Statistics: Decision Errors$$, 'https://openintro-ims.netlify.app/foundations-errors'),
    (5, $$Wikipedia: Power of a Test$$, 'https://en.wikipedia.org/wiki/Power_of_a_test#Factors_influencing_power'),
    (6, $$Wikipedia: Clarifications About p-values$$, 'https://en.wikipedia.org/wiki/Misuse_of_p-values#Clarifications_about_p-values'),
    (7, $$American Statistical Association: Principles for p-values$$, 'https://www.amstat.org/asa/files/pdfs/p-valuestatement.pdf#page=2')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('significance-level', $card$What does the significance level of a hypothesis test do?$card$, $card$It is a limit set in advance. If the p-value is below it, you reject the null hypothesis.$card$, 'https://openintro-ims.netlify.app/foundations-randomization#p-value-and-statistical-discernibility'),
    ('type-two-error', $card$What is a type II error in a hypothesis test?$card$, $card$Not rejecting a null hypothesis that is false: a missed effect.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/9-2-outcomes-and-the-type-i-and-type-ii-errors'),
    ('level-trade-off', $card$You lower the significance level of a test and change nothing else. What do you gain and lose?$card$, $card$Fewer false alarms, but more missed effects.$card$, 'https://openintro-ims.netlify.app/foundations-errors'),
    ('alternative-hypothesis', $card$What does the alternative hypothesis of a test claim?$card$, $card$That there is an effect or a difference. It is usually what the study hopes to show.$card$, 'https://openintro-ims.netlify.app/foundations-randomization#sec-HypothesisTesting')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('usual-null-hypothesis', 'type-one-error', 'p-value-meaning', 'raising-power');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'reading-test-results', 3, $$Reading test results$$, $note$A test ends in one word: significant or not. It is easy to read too much into it.

Three terms first. The **null hypothesis** claims that there is no effect. The **p-value** is the probability of a result at least as extreme as yours if that claim is true. A result is **significant** at the 5% level if its p-value is below 0.05.

### Not significant is not "no effect"

Not rejecting the null hypothesis does not show that it is true. [1] The effect may be real while the study had too little data to detect it. Small studies often have low **power**, which means a low chance of detecting an effect that is there. The fair conclusion is that the question is still open. [2]

### Significant is not large

A p-value mixes two things: the size of the effect and the amount of data. The more data there is, the smaller the effect that can give a tiny p-value. So significance does not tell you that an effect is large or important. [3] For that, look at the estimate and its confidence interval, the range of plausible values.

### Worked example

Two studies compare how long two makes of battery last. The **standard error** says how much the estimated difference would vary from one study to another. The 95% interval is the estimate plus or minus 1.96 standard errors. [4]

| Study | Difference | Standard error | 95% interval | p-value |
| --- | --- | --- | --- | --- |
| Small | 10 hours | 8 hours | $-5.7$ to $25.7$ | 0.21 |
| Huge | 0.5 hours | 0.1 hours | $0.3$ to $0.7$ | below 0.00001 |

The small study is not significant, yet a gain of 25 hours is still plausible. The huge one is significant, but a gain of much more than 0.7 hours is not plausible. The p-values count differences in either direction. For such a test, a difference is significant at the 5% level when its 95% interval leaves out 0. [4]

### Many tests, many looks

If the null hypothesis is true, a test at the 5% level still gives a false alarm about 5% of the time. This rate is for one test. Do 40 tests of true null hypotheses, and you should expect $40 \cdot 0.05 = 2$ false alarms on average. If the tests are independent, so that one result says nothing about the others, the chance of at least one is $1 - 0.95^{40}$, about 87%. A simple remedy is to divide the level by the number of tests, at the price of lower power. [5]

Testing again and again while the data comes in is the same trap. The p-value wanders up and down as data is added, and every look is another chance for it to dip below the limit by accident. If you stop at the first dip, the chance of a false alarm in the whole study is higher than the 5% of a single test. Fix the amount of data in advance, or plan a few looks and use a stricter level for them. [6]

### The usual mistake: comparing intervals by eye

Suppose that two independent groups each have a confidence interval for their mean, and the intervals overlap. It is tempting to conclude that the difference is not significant. But the difference has its own standard error: [7]

$$
\sqrt{(\text{first standard error})^2 + (\text{second standard error})^2}
$$

This is less than the two standard errors added together. Take means of 50 and 53, each with a standard error of 1.

1. The two intervals are 48.04 to 51.96 and 51.04 to 54.96. They overlap.
2. The standard error of the difference is $\sqrt{1 + 1}$, about 1.41.
3. The interval for the difference is $3 \pm 2.77$, or 0.23 to 5.77. It leaves out 0, so the difference is significant.

With means of 50 and 52, the intervals overlap more, and $2 \pm 2.77$ contains 0. So an overlap does not settle the matter either way. Test the difference itself. [8]$note$
  FROM topics WHERE slug = 'statistics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Introduction to Modern Statistics: Hypothesis Testing$$, 'https://openintro-ims.netlify.app/foundations-randomization#sec-HypothesisTesting'),
    (2, $$Statistics Done Wrong: The Power of Being Underpowered$$, 'https://www.statisticsdonewrong.com/power.html#the-power-of-being-underpowered'),
    (3, $$Wikipedia: Clarifications About p-values$$, 'https://en.wikipedia.org/wiki/Misuse_of_p-values#Clarifications_about_p-values'),
    (4, $$Introduction to Modern Statistics: Constructing a Confidence Interval$$, 'https://openintro-ims.netlify.app/foundations-mathematical#sec-casestent'),
    (5, $$Statistics Done Wrong: If at First You Don't Succeed, Try, Try Again$$, 'https://www.statisticsdonewrong.com/p-value.html#if-at-first-you-don-t-succeed-try-try-again'),
    (6, $$Statistics Done Wrong: Stopping Rules$$, 'https://www.statisticsdonewrong.com/regression.html#stopping-rules-and-regression-to-the-mean'),
    (7, $$Introduction to Modern Statistics: Estimating the Difference in Means$$, 'https://openintro-ims.netlify.app/inference-two-means#mathematical-model-for-estimating-the-difference-in-means'),
    (8, $$Statistics Done Wrong: When Significant Differences Are Missed$$, 'https://www.statisticsdonewrong.com/significant-differences.html#when-significant-differences-are-missed')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('significance-from-interval', $card$How can you tell from the 95% confidence interval of a difference whether it is significant at the 5% level, counting differences in either direction?$card$, $card$It is significant when the interval leaves out 0.$card$, 'https://openintro-ims.netlify.app/foundations-mathematical#sec-casestent'),
    ('standard-error-of-difference', $card$How do you get the standard error of the difference between two independent means?$card$, $card$Square the two standard errors, add them, and take the square root.$card$, 'https://openintro-ims.netlify.app/inference-two-means#mathematical-model-for-estimating-the-difference-in-means'),
    ('correcting-many-tests', $card$What is a simple way to limit false alarms when you do many hypothesis tests, and what does it cost?$card$, $card$Divide the significance level by the number of tests. It lowers the power.$card$, 'https://www.statisticsdonewrong.com/p-value.html#if-at-first-you-don-t-succeed-try-try-again'),
    ('planning-sample-size', $card$When should you decide how much data to collect for an ordinary hypothesis test?$card$, $card$Before you start, not after seeing the p-value.$card$, 'https://www.statisticsdonewrong.com/regression.html#stopping-rules-and-regression-to-the-mean')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('not-significant-is-not-no-effect', 'significant-is-not-large', 'twenty-tests', 'overlapping-intervals', 'peeking-at-results');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'correlation-and-fitting', 4, $$Correlation and fitting$$, $note$Many questions are about two measurements at once, such as the size of a flat and its rent. You want to know how closely they go together, and to predict one from the other.

### Correlation

Draw each case as a point, with one measurement as $x$ and the other as $y$. The **correlation** $r$, in full the Pearson correlation, is a number from $-1$ to 1. It has two parts: [1]

- The **sign** gives the direction. With a plus, $y$ tends to rise as $x$ rises. With a minus, $y$ tends to fall as $x$ rises.
- The **distance from 0** says how closely the points follow a straight line. At 1 or $-1$, they all lie exactly on one. Near 0, there is hardly any straight-line relationship, though there may still be a curved one.

The correlation does not say how steep the line is. That is the **slope**: how much $y$ changes, on average, when $x$ rises by one unit. [2] The points $(1, 2), (2, 4), (3, 6)$ are on a line with slope 2. The points $(1, 5), (2, 5.1), (3, 5.2)$ are on a line with slope 0.1. Both sets have $r = 1$.

### Residuals and least squares

A fitted line predicts a $y$ for every $x$. The **residual** of a point is its observed $y$ minus the $y$ that the line predicts for its $x$. It is positive when the point is above the line. **Least squares** picks the line for which the squared residuals add up to the least. [2]

For the points $(1, 2), (2, 3), (3, 7)$, compare two lines:

| Line | Predicted $y$ | Residuals | Sum of squares |
| --- | --- | --- | --- |
| $y = 2x$ | 2, 4, 6 | 0, $-1$, 1 | 2 |
| $y = 2.5x - 1$ | 1.5, 4, 6.5 | 0.5, $-1$, 0.5 | 1.5 |

The second is the least squares line. No other line gets below 1.5, even though the first one passes exactly through a point.

### Maximum likelihood

A **model** says how probable each possible set of data is. It usually contains a parameter, a number that you do not know. **Maximum likelihood** is a general way to choose it. For each value of the parameter, ask how probable the data you observed would be if that value were the true one. This probability is the **likelihood** of the value. (For measurements on a continuous scale, a probability density takes its place.) Choose the value for which it is highest. [3]

A bent coin shows heads with an unknown probability $p$. Four independent tosses give heads, heads, heads, tails. The likelihood of $p$ is $p \cdot p \cdot p \cdot (1 - p)$:

| $p$ | Likelihood |
| --- | --- |
| 0.5 | 0.063 |
| 0.75 | 0.105 |
| 0.9 | 0.073 |

No value of $p$ has a higher likelihood than 0.75. [3]

This does not make 0.75 the most probable value of $p$. The table holds probabilities of the **data**, one for each $p$, and not probabilities of $p$. For those you would also need to say how probable each $p$ was before the tosses. [4] Nor does the method promise an unbiased estimate, one that is right on average over many samples: some maximum likelihood estimates are far off on average. [5]

### The usual mistake: trusting a rebound

Most measurements are partly lasting and partly luck. If you pick the cases with the most extreme results, you pick many that had unusual luck, and luck does not usually repeat. So their next results tend to be closer to the average of all cases, even if nobody does anything. This is **regression to the mean**. [6] [8]

Suppose that a town puts speed cameras at the ten junctions with the most crashes last year, and there are fewer crashes there this year. Some of those junctions simply had a bad year, so a drop was to be expected without cameras. To see what the cameras did, split the worst junctions at random into some with a camera and some without, and compare the two groups. [7]$note$
  FROM topics WHERE slug = 'statistics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Introduction to Modern Statistics: Describing Linear Relationships with Correlation$$, 'https://openintro-ims.netlify.app/model-slr#describing-linear-relationships-with-correlation'),
    (2, $$Introductory Statistics 2e: The Regression Equation$$, 'https://openstax.org/books/introductory-statistics-2e/pages/12-3-the-regression-equation#element-621'),
    (3, $$Penn State STAT 415: Maximum Likelihood, the Basic Idea$$, 'https://online.stat.psu.edu/stat415/Lesson04.html#the-basic-idea'),
    (4, $$Wikipedia: Maximum Likelihood and Bayesian Inference$$, 'https://en.wikipedia.org/wiki/Maximum_likelihood_estimation#Relation_to_Bayesian_inference'),
    (5, $$Wikipedia: Bias of an Estimator, Maximum of a Discrete Uniform Distribution$$, 'https://en.wikipedia.org/wiki/Bias_of_an_estimator#Maximum_of_a_discrete_uniform_distribution'),
    (6, $$BMJ: What Is Regression to the Mean?$$, 'https://pmc.ncbi.nlm.nih.gov/articles/PMC1125994/#sec1'),
    (7, $$BMJ: Regression to the Mean, What Are the Solutions?$$, 'https://pmc.ncbi.nlm.nih.gov/articles/PMC1125994/#sec8'),
    (8, $$Research Methods Knowledge Base: Regression to the Mean$$, 'https://conjointly.com/kb/regression-to-the-mean/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('zero-correlation', $card$Two measurements have a (Pearson) correlation near 0. Can they still be closely related?$card$, $card$Yes, along a curve. The correlation only measures straight-line relationships.$card$, 'https://openintro-ims.netlify.app/model-slr#describing-linear-relationships-with-correlation'),
    ('slope-meaning', $card$What does the slope of a line fitted to data tell you?$card$, $card$How much $y$ changes, on average, when $x$ rises by one unit.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/12-3-the-regression-equation#element-39'),
    ('least-squares', $card$Which line does the method of least squares pick?$card$, $card$The one for which the sum of the squared residuals is smallest.$card$, 'https://openstax.org/books/introductory-statistics-2e/pages/12-3-the-regression-equation#eip-996'),
    ('guarding-against-rebound', $card$You treat only the most extreme cases. How do you tell a real effect from regression to the mean?$card$, $card$Choose at random which of the extreme cases get the treatment, and compare them with the other extreme cases.$card$, 'https://pmc.ncbi.nlm.nih.gov/articles/PMC1125994/#sec8')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('strong-negative-correlation', 'regression-residual', 'likelihood-is-about-data', 'regression-to-the-mean');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'cause-and-effect', 5, $$Cause and effect$$, $note$Two things are **associated** when they tend to go together. That alone does not mean that one causes the other. [1] To judge whether it does, ask what else could link them.

### Confounders

At fires with more fire engines, there is more damage. The engines do not cause it: a big fire brings more engines and also does more damage. A **confounder** is a third thing like the size of the fire, which influences both of the things you compare. It can make them go together although neither affects the other. [2] [3]

The remedy is to compare like with like, here only fires of the same size. This is called **controlling for** the confounder. If the confounder was the only link, the association then disappears. But you can only control for what you have thought of and measured. [3]

### Random assignment

An experiment can avoid this problem. Let chance decide who gets the treatment and who goes into the **control group**, which does not get it. Then nothing about a person can influence which group they join. All other causes, including those that nobody has thought of, are balanced between the groups **on average**. [4] [5]

The two groups need not be exactly alike. Any differences at the start are due to chance, and a statistical test allows for chance.

Assigning at random is not the same as picking at random. Picking people at random from a population lets you apply the result to that population. Assigning them at random lets you draw conclusions about cause. [5] [8]

### Mediators

Sometimes the third thing lies on the way from cause to effect. Suppose that regular exercise lowers weight, and that a lower weight lowers blood pressure. Then weight is a **mediator**: exercise acts through it. The **total effect** of exercise is everything it does to blood pressure, by all routes.

Now compare only people of the same weight. The route through weight is blocked, so whatever exercise achieves by that route drops out of the comparison. You no longer measure the total effect. [6]

| The third thing | How it acts | Control for it to find the total effect? |
| --- | --- | --- |
| Confounder | It influences both cause and effect | Yes |
| Mediator | The cause influences it, and it influences the effect | No |

### Worked example: a comparison that turns round

Two couriers deliver parcels. How many arrive on time?

| | Short trips | Long trips | All trips |
| --- | --- | --- | --- |
| Ada | 19 of 20, 95% | 56 of 80, 70% | 75 of 100, 75% |
| Ben | 72 of 80, 90% | 12 of 20, 60% | 84 of 100, 84% |

1. On short trips Ada is better, and on long trips too.
2. Over all trips Ben is better. No figure is wrong.
3. Long trips are late more often, whoever makes them. Ada made 80 of them and Ben only 20.

So the totals mix two things: how good the couriers are, and which trips they were given. When a comparison turns round like this once the groups are put together, it is called **Simpson's paradox**. It can happen when the groups differ in difficulty and are shared out unevenly. [7] [9]

Which comparison is fairer? Suppose that the length of a trip helped to decide which courier got it. The length also affects lateness, so it is a confounder: compare within each length. If the third thing were a mediator instead, and there were no confounders, the totals would be the right comparison for the total effect. [9]

### The usual mistake

It seems careful to control for everything you have measured. But controlling for a consequence of the cause can remove part of what you are looking for. [6] Before you control for something, ask what influences it. Control for common causes, not for consequences.$note$
  FROM topics WHERE slug = 'statistics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Introduction to Modern Statistics: Observational Studies and Experiments$$, 'https://openintro-ims.netlify.app/data-hello#observational-studies-and-experiments'),
    (2, $$Wikipedia: Confounding$$, 'https://en.wikipedia.org/wiki/Confounding'),
    (3, $$Introduction to Modern Statistics: Observational Studies$$, 'https://openintro-ims.netlify.app/data-design#sec-observational-studies'),
    (4, $$Introductory Statistics 2e: Experimental Design and Ethics$$, 'https://openstax.org/books/introductory-statistics-2e/pages/1-4-experimental-design-and-ethics#fs-idm26816896'),
    (5, $$Introduction to Modern Statistics: Experiments$$, 'https://openintro-ims.netlify.app/data-design#sec-experiments'),
    (6, $$Schisterman, Cole and Platt: Overadjustment Bias in Epidemiologic Studies$$, 'https://pmc.ncbi.nlm.nih.gov/articles/PMC2744485/#S2'),
    (7, $$Introduction to Modern Statistics: Simpson's Paradox$$, 'https://openintro-ims.netlify.app/data-applications#simpsons-paradox'),
    (8, $$Introduction to Modern Statistics: Study Design$$, 'https://openintro-ims.netlify.app/data-design'),
    (9, $$Stanford Encyclopedia of Philosophy: Simpson's Paradox, Average Effects and Mediators$$, 'https://plato.stanford.edu/entries/paradox-simpson/#SpecDebaCausInteAverEffeMedi')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('controlling-for', $card$In a study, what does it mean to control for something, such as age?$card$, $card$To compare only cases that are alike in it, such as people of the same age.$card$, 'https://en.wikipedia.org/wiki/Confounding'),
    ('limit-of-controlling', $card$Why can a study without random assignment not rule out every confounder?$card$, $card$You can only control for those that you have thought of and measured.$card$, 'https://openintro-ims.netlify.app/data-design#sec-observational-studies'),
    ('mediator-definition', $card$In a study of cause and effect, what is a mediator?$card$, $card$Something on the way from the cause to the effect: the cause acts through it.$card$, 'https://plato.stanford.edu/entries/paradox-simpson/#SpecDebaCausInteAverEffeMedi'),
    ('assign-or-pick-at-random', $card$What does picking people at random allow, and what does assigning them to groups at random allow?$card$, $card$Picking: applying the result to the whole population. Assigning: conclusions about cause.$card$, 'https://openintro-ims.netlify.app/data-design')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('confounder-hot-weather', 'why-randomise', 'controlling-for-a-mediator', 'simpsons-paradox-case-mix');
