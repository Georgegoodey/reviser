INSERT INTO topics (slug, title, path, description) VALUES ('statistics', $$Statistics$$, ARRAY['Mathematics', 'Probability and statistics'], $$Drawing conclusions from data: samples and estimators, standard errors, confidence intervals, hypothesis tests, p-values and power, multiple testing, regression and correlation, confounding and cause, Simpson's paradox, regression to the mean, the bootstrap and maximum likelihood.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'statistic-estimates-parameter', 'easy',
         $$You want to know the average height of all adults in a country, so you measure 200 of them. What is the average height of those 200?$$,
         $$A parameter is a fixed but usually unknown number that describes the whole population. A statistic is worked out from a sample, and it differs from sample to sample.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/1-1-definitions-of-statistics-probability-and-key-terms#eip-159',
         ARRAY['samples', 'populations']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A population parameter that estimates a sample statistic$$, false),
  (1, $$A standard error that describes the whole population$$, false),
  (2, $$A null hypothesis that the sample is meant to test$$, false),
  (3, $$A sample statistic that estimates a population parameter$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'median-resists-outliers', 'easy',
         $$In a long list of ordinary salaries, one is typed by mistake with three extra zeros. Which summary of the list hardly changes?$$,
         $$The median depends on the middle of the ordered list, not on how extreme the largest value is. The other three all use the size of that value.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/2-5-measures-of-the-center-of-the-data#element-848',
         ARRAY['median', 'outliers']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The mean$$, false),
  (1, $$The median$$, true),
  (2, $$The range$$, false),
  (3, $$The standard deviation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'usual-null-hypothesis', 'easy',
         $$A trial tests whether a new drug works better than a placebo. What is the usual null hypothesis?$$,
         $$The null hypothesis is the "nothing going on" claim. The test asks whether the data are surprising enough, if that claim were true, to reject it.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/9-1-null-and-alternative-hypotheses#element-6192',
         ARRAY['hypothesis-tests']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The drug works better than the placebo$$, false),
  (1, $$The trial has too few patients to tell$$, false),
  (2, $$The drug works no better than the placebo$$, true),
  (3, $$The placebo has no effect on anyone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'type-one-error', 'easy',
         $$In a hypothesis test, what is a type I error?$$,
         $$It is a false alarm: you report an effect that is not there. Missing a real effect, by keeping a false null hypothesis, is a type II error.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/9-2-outcomes-and-the-type-i-and-type-ii-errors#element-689',
         ARRAY['hypothesis-tests', 'errors']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rejecting a null hypothesis that is true$$, true),
  (1, $$Keeping a null hypothesis that is false$$, false),
  (2, $$Rejecting a null hypothesis that is false$$, false),
  (3, $$Keeping a null hypothesis that is true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'standard-error-of-mean', 'easy',
         $$What does the standard error of a sample mean describe?$$,
         $$It is the standard deviation of the sample mean over repeated samples. The spread of single values is described by the ordinary standard deviation.$$,
         'https://en.wikipedia.org/wiki/Standard_error#Standard_error_of_mean_versus_standard_deviation',
         ARRAY['standard-error', 'sampling']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How much single values vary around the mean of the sample$$, false),
  (1, $$How far the mean of the sample is from its median$$, false),
  (2, $$How many mistakes were made when the sample was measured$$, false),
  (3, $$How much the mean would vary from one sample to another$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strong-negative-correlation', 'easy',
         $$Two measured variables have a (Pearson) correlation of -0.9. What does this tell you?$$,
         $$The sign gives the direction of the trend, and the size shows how closely the points follow a line. It does not give the steepness of the line.$$,
         'https://en.wikipedia.org/wiki/Pearson_correlation_coefficient#Interpretation',
         ARRAY['correlation']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Their points lie close to a line that slopes upwards$$, false),
  (1, $$Their points lie close to a line that slopes downwards$$, true),
  (2, $$They have almost no linear relationship with each other$$, false),
  (3, $$One falls by 0.9 units whenever the other rises by one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'confounder-hot-weather', 'easy',
         $$On days with high ice cream sales, more people drown. Hot weather makes people buy ice cream and also makes them swim. What is hot weather here?$$,
         $$A common cause can create a correlation between two things that do not affect each other. Among days of equal temperature, this link should mostly disappear.$$,
         'https://en.wikipedia.org/wiki/Correlation_does_not_imply_causation#Third_factor_C_(the_common-causal_variable)_causes_both_A_and_B',
         ARRAY['confounding', 'causation']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A confounder: it drives both numbers$$, true),
  (1, $$A mediator: ice cream sales act through it$$, false),
  (2, $$An outcome: both numbers drive it$$, false),
  (3, $$A coincidence: it affects neither number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regression-residual', 'easy',
         $$A straight line is fitted to predict `y` from `x`. What is the residual of a data point?$$,
         $$The residual is the vertical gap between the point and the line. Ordinary least squares picks the line that makes the sum of squared residuals as small as possible.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/12-3-the-regression-equation#element-621',
         ARRAY['regression', 'residuals']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its observed `y` minus the average of all observed `y`$$, false),
  (1, $$Its observed `y` minus the `y` of the nearest point$$, false),
  (2, $$Its observed `y` minus the `y` that the line predicts$$, true),
  (3, $$The slope of the line multiplied by its `x`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unbiased-estimator', 'medium',
         $$What does it mean that an estimator is unbiased?$$,
         $$Unbiased means no systematic error in one direction. Any one estimate may still be far off, and a slightly biased estimator can even be closer on average.$$,
         'https://en.wikipedia.org/wiki/Bias_of_an_estimator#Definition',
         ARRAY['estimators', 'bias']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On average over all samples, it equals the true value$$, true),
  (1, $$For every single sample, it is equal to the true value$$, false),
  (2, $$Of all possible estimators, it has the smallest error$$, false),
  (3, $$It gives the same value whichever sample is drawn$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'p-value-meaning', 'medium',
         $$A test gives a p-value of 0.03. What does this number mean?$$,
         $$A p-value is worked out by assuming that the null hypothesis is true, so it cannot also be the probability that it is true. It is a statement about data, not about hypotheses.$$,
         'https://en.wikipedia.org/wiki/Misuse_of_p-values#Clarifications_about_p-values',
         ARRAY['p-values', 'hypothesis-tests']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Given this result, there is a 3% chance that the null hypothesis is true$$, false),
  (1, $$Given this result, there is a 97% chance that the alternative hypothesis is true$$, false),
  (2, $$If the null hypothesis were true, a result at least this extreme would have a 3% chance$$, true),
  (3, $$If the study were repeated, there would be a 3% chance of a different result$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'confidence-level-meaning', 'medium',
         $$In classical (frequentist) statistics, what does "95%" mean in a 95% confidence interval for a population mean?$$,
         $$The true mean is fixed, and the interval changes from sample to sample. The 95% describes how often the method succeeds, not one finished interval.$$,
         'https://www.itl.nist.gov/div898/handbook/prc/section1/prc14.htm',
         ARRAY['confidence-intervals']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 95% of the values in the population lie inside this interval$$, false),
  (1, $$About 95% of intervals built in this way would contain the true mean$$, true),
  (2, $$About 95% of the means of new samples would lie inside this interval$$, false),
  (3, $$The true mean moves around and spends 95% of its time in this interval$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raising-power', 'medium',
         $$The power of a test is its probability of detecting an effect of a given size. The significance level stays at 5%. Which change raises the power?$$,
         $$A larger sample makes the estimate more precise, so a real effect stands out more clearly from chance variation. More precise measurements help in the same way.$$,
         'https://en.wikipedia.org/wiki/Power_of_a_test#Factors_influencing_power',
         ARRAY['power', 'sample-size']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Measuring each value less precisely$$, false),
  (1, $$Reporting a confidence interval as well$$, false),
  (2, $$Reporting the p-value to more decimals$$, false),
  (3, $$Collecting a larger sample$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'divide-by-n-minus-one', 'medium',
         $$To estimate a population variance from `n` independent values, you add up the squared distances from the sample mean. Why is the sum usually divided by `n - 1` and not by `n`?$$,
         $$The sample mean is the point that makes the sum of squared distances smallest, so the sum is too small on average. Dividing by `n - 1` corrects this exactly, on average.$$,
         'https://en.wikipedia.org/wiki/Bessel%27s_correction#Source_of_bias',
         ARRAY['variance', 'estimators', 'bias']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Values lie further from their own mean than from the true one, so dividing by `n` gives too much$$, false),
  (1, $$One of the values is used up as a reference, so it has to be taken out of the sample first$$, false),
  (2, $$Values lie closer to their own mean than to the true one, so dividing by `n` gives too little$$, true),
  (3, $$Dividing by `n - 1` makes the estimate equal to the true variance in every sample$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'twenty-tests', 'medium',
         $$You run 20 tests, each at the 5% significance level. In all of them the null hypothesis is true. How many significant results should you expect on average?$$,
         $$Each true null hypothesis has a 5% chance of being rejected by accident, and 5% of 20 is 1. So one "discovery" among many tests is weak evidence.$$,
         'https://en.wikipedia.org/wiki/Multiple_comparisons_problem#Definition',
         ARRAY['multiple-testing']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$None$$, false),
  (1, $$About 5$$, false),
  (2, $$About 19$$, false),
  (3, $$About 1$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'halving-standard-error', 'medium',
         $$You estimate a mean from independent observations. How much more data do you need to halve the standard error?$$,
         $$The standard error of a mean is the standard deviation divided by the square root of the sample size. Precision therefore improves ever more slowly as data is added.$$,
         'https://en.wikipedia.org/wiki/Standard_error#Exact_value',
         ARRAY['standard-error', 'sample-size']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Four times as much$$, true),
  (1, $$Twice as much$$, false),
  (2, $$Eight times as much$$, false),
  (3, $$Half as much again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bootstrap-resampling', 'medium',
         $$How does the ordinary bootstrap estimate how much a statistic would vary from sample to sample?$$,
         $$The sample stands in for the population, so new "samples" of the same size can be drawn from it for free. It cannot repair a sample that represents the population badly.$$,
         'https://en.wikipedia.org/wiki/Bootstrapping_(statistics)#Approach',
         ARRAY['bootstrap', 'sampling']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It recomputes the statistic on many new samples, collected afresh from the population$$, false),
  (1, $$It recomputes the statistic on random draws, with replacement, from the sample itself$$, true),
  (2, $$It recomputes the statistic after sorting the sample in many different random orders$$, false),
  (3, $$It assumes a normal population and looks up the variation of the statistic in a table$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-randomise', 'medium',
         $$Why does assigning people to treatment or control at random support a conclusion about cause and effect?$$,
         $$With random assignment, nothing about a person can influence which group they join. Remaining differences are due to chance, which a test takes into account. Picking people at random from the population is a separate matter.$$,
         'https://openstax.org/books/introductory-statistics-2e/pages/1-4-experimental-design-and-ethics#fs-idm26816896',
         ARRAY['causation', 'randomisation', 'confounding']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two groups are then sure to be exactly alike$$, false),
  (1, $$The people studied then represent the whole population$$, false),
  (2, $$The errors made in measuring people then cancel out$$, false),
  (3, $$Other causes, known and unknown, are balanced on average$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'not-significant-is-not-no-effect', 'hard',
         $$A small study compares two treatments and finds no significant difference (`p = 0.4`). What is the best conclusion?$$,
         $$Failing to reject the null hypothesis is not proof of it. A small study has little power, so it often misses real effects. A confidence interval shows which differences are still plausible.$$,
         'https://www.statisticsdonewrong.com/power.html#the-power-of-being-underpowered',
         ARRAY['power', 'hypothesis-tests']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two treatments have been shown to work equally well$$, false),
  (1, $$There may be a difference that the study was too small to detect$$, true),
  (2, $$There is a 40% chance that the two treatments work equally well$$, false),
  (3, $$There is a real difference, but it is too small to matter in practice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'significant-is-not-large', 'hard',
         $$A study of a million people finds a difference between two groups with `p = 0.0001`. What does this p-value alone tell you about the size of the difference?$$,
         $$A p-value mixes the size of the effect with the amount of data. To judge importance, look at the estimated difference and its confidence interval.$$,
         'https://en.wikipedia.org/wiki/Misuse_of_p-values#Clarifications_about_p-values',
         ARRAY['p-values', 'effect-size']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It must be large, as a tiny p-value needs a large difference$$, false),
  (1, $$It must be large enough to be important in practice$$, false),
  (2, $$Very little, as a huge sample can reveal a tiny difference$$, true),
  (3, $$It must be tiny, as p-values and differences go together$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'simpsons-paradox-case-mix', 'hard',
         $$Treatment A has a higher success rate than B among mild cases, and also among severe cases. Yet over all cases B has the higher rate. How can this be?$$,
         $$This is Simpson's paradox. The overall rates mix the effect of the treatment with the mix of cases, so the comparison within each group is the fairer one here.$$,
         'https://en.wikipedia.org/wiki/Simpson%27s_paradox#Kidney_stone_treatment',
         ARRAY['simpsons-paradox', 'confounding']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A was given mostly to severe cases, which succeed less often$$, true),
  (1, $$B was given mostly to severe cases, which succeed less often$$, false),
  (2, $$A was given to far fewer patients than B, so its rate is unreliable$$, false),
  (3, $$At least one of the rates must have been worked out wrongly$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regression-to-the-mean', 'hard',
         $$The pupils with the lowest marks in one test get extra lessons, and their average is higher in the next, equally hard test. Why is this weak evidence that the lessons helped?$$,
         $$This is regression to the mean: a group picked for extreme results tends to be less extreme next time. A fair test needs a similar group of low scorers without extra lessons.$$,
         'https://en.wikipedia.org/wiki/Regression_toward_the_mean#Misunderstandings',
         ARRAY['regression-to-the-mean', 'causation']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Low marks are caused by bad teaching, so lessons cannot help$$, false),
  (1, $$An average of several marks cannot be compared between two tests$$, false),
  (2, $$The other pupils will have improved by more in the same time$$, false),
  (3, $$Some low marks were bad luck, so a rise was likely anyway$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'likelihood-is-about-data', 'hard',
         $$A model has one unknown parameter. Which value does maximum likelihood estimation choose?$$,
         $$Likelihood treats the data as given and compares parameter values by how well they predict that data. "Most probable value" would need a prior probability for the parameter as well. For continuous data, probability density takes the place of probability.$$,
         'https://en.wikipedia.org/wiki/Maximum_likelihood_estimation#Principles',
         ARRAY['maximum-likelihood', 'estimators']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value that is most probable given the observed data$$, false),
  (1, $$The value under which the observed data are most probable$$, true),
  (2, $$The value that equals the average of the observed data$$, false),
  (3, $$The value that makes the estimate free of any bias$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'controlling-for-a-mediator', 'hard',
         $$You want to estimate the total effect of education on pay. Education also changes which jobs people get, and the job affects pay. What happens if you compare only people in the same type of job?$$,
         $$Here the job lies on the path from education to pay, so holding it fixed blocks that path. Adjust for common causes, not for consequences of the thing you study.$$,
         'https://en.wikipedia.org/wiki/Bad_control#Simple_bad_control',
         ARRAY['causation', 'confounding']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$You remove part of the effect that you want to measure$$, true),
  (1, $$You remove a confounder, so the estimate gets better$$, false),
  (2, $$You change nothing, as the job comes after education$$, false),
  (3, $$You make sure that the difference in pay is caused by education$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'overlapping-intervals', 'hard',
         $$Two independent groups each have a 95% confidence interval for their mean, and the two intervals overlap slightly. Is the difference between the means significant at the 5% level?$$,
         $$The standard error of a difference is smaller than the two standard errors added together. Checking for overlap is therefore stricter than the proper test, and it misses some real differences.$$,
         'https://www.statisticsdonewrong.com/significant-differences.html#when-significant-differences-are-missed',
         ARRAY['confidence-intervals', 'hypothesis-tests']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cannot be, as the intervals share values$$, false),
  (1, $$It must be, as the overlap is only slight$$, false),
  (2, $$It may be, so test the difference itself$$, true),
  (3, $$It cannot be, unless the groups are of equal size$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'peeking-at-results', 'hard',
         $$A team runs an ordinary test at the 5% level after every ten new results, and stops as soon as `p < 0.05`. The null hypothesis is true. How likely is a false positive in the end?$$,
         $$The 5% holds for one test at a sample size fixed in advance. The p-value drifts up and down as data arrives, so with enough looks it is likely to dip below 0.05 at some point.$$,
         'https://www.statisticsdonewrong.com/regression.html#stopping-rules-and-regression-to-the-mean',
         ARRAY['p-values', 'optional-stopping']
  FROM topics WHERE slug = 'statistics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly 5%, as that is the level used for each of the tests$$, false),
  (1, $$Less than 5%, as the sample gets larger with every look$$, false),
  (2, $$Less than 5%, as the team stops as soon as it can$$, false),
  (3, $$More than 5%, as every look is another chance of a false alarm$$, true)
) AS v(position, text, is_correct);
