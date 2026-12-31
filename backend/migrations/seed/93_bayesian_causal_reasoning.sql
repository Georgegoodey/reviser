INSERT INTO topics (slug, title, path, description) VALUES ('bayesian-causal-reasoning', $$Bayesian and causal reasoning$$, ARRAY['Mathematics', 'Probability and statistics'], $$How to update beliefs with evidence and how to reason about cause and effect: priors and posteriors, odds, credible intervals, prediction, partial pooling and model comparison, then causal diagrams, adjustment, colliders, potential outcomes, natural experiments and the limits of what data can show.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'posterior-becomes-prior', 'easy',
         $$You update a belief with Bayes' rule on Monday's data. On Tuesday new data arrive that are independent of Monday's, given the hypothesis. What is your prior for this second update?$$,
         $$A posterior is simply what you believe before the next data arrive. Updating in steps, in either order, gives the same result as using all the data at once.$$,
         'https://www.bayesrulesbook.com/chapter-4#ch4-sequential',
         ARRAY['bayes-rule', 'prior', 'posterior']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The prior you held before Monday$$, false),
  (1, $$Monday's posterior$$, true),
  (2, $$The average of Monday's prior and posterior$$, false),
  (3, $$A flat prior, so as to stay neutral$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-prior-never-moves', 'easy',
         $$Someone gives a hypothesis a prior probability of exactly 0. How much evidence for it does Bayes' rule need to raise this above 0?$$,
         $$The posterior is proportional to the prior times the likelihood, and 0 times anything is 0. So give 0 only to what is truly impossible, and a tiny probability to what is merely unlikely.$$,
         'https://www.bayesrulesbook.com/chapter-4#dont-be-stubborn',
         ARRAY['prior', 'bayes-rule']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any evidence at all in its favour$$, false),
  (1, $$Evidence that a rival hypothesis makes unlikely$$, false),
  (2, $$Enough evidence to outweigh all other hypotheses$$, false),
  (3, $$No amount of evidence will do it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'data-swamp-mild-priors', 'easy',
         $$Two people hold different but fairly weak beliefs about how often a coin lands heads, and neither rules out any value. Both see the same 10,000 tosses and use Bayes' rule. What happens to their beliefs?$$,
         $$As data build up, the likelihood outweighs the prior, so the posteriors come close together. With only a few tosses, the priors would still matter.$$,
         'https://www.bayesrulesbook.com/chapter-4#connecting-observations-to-concepts',
         ARRAY['prior', 'likelihood']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They end up almost the same$$, true),
  (1, $$They end up exactly the same$$, false),
  (2, $$They stay as far apart as before$$, false),
  (3, $$They move further and further apart$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'credible-interval-meaning', 'easy',
         $$From her model, prior and data, a statistician reports a 95% credible interval of 0.3 to 0.4 for an unknown share. What does this say?$$,
         $$The interval holds 95% of the posterior probability, so it is a direct statement about the unknown share. A 95% confidence interval instead describes how often the method succeeds over many repeated samples.$$,
         'https://www.bayesrulesbook.com/chapter-8#chapter-8-estimation',
         ARRAY['credible-intervals', 'posterior']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In repeated studies, 95% of such intervals hold the share$$, false),
  (1, $$A new sample has a 95% chance of a share in this range$$, false),
  (2, $$Given these, the share has a 95% chance of lying in it$$, true),
  (3, $$95% of the observed data lie in this range$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'seeing-is-not-doing', 'easy',
         $$Low air pressure causes storms and also makes a barometer fall, so a low reading goes with storms. You push the needle down by hand. What happens to the chance of a storm?$$,
         $$Seeing a low reading tells you about the air pressure. Setting the reading yourself cuts its link with the pressure, so it tells you nothing about the weather. Causal questions are about doing, not only about seeing.$$,
         'https://plato.stanford.edu/entries/causation-mani/#AgenTheo',
         ARRAY['intervention', 'common-cause']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It rises, as low readings go with storms$$, false),
  (1, $$It rises, but less than after a natural fall$$, false),
  (2, $$It falls, as the reading is now wrong$$, false),
  (3, $$It stays the same, whatever the needle says$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'missing-arrow-claims-no-direct-effect', 'easy',
         $$A causal diagram shows variables as points, with an arrow for each direct effect. It has no arrow from `A` to `B`. What does the diagram claim?$$,
         $$A missing arrow is a real assumption, not a gap. `A` may still affect `B` through other variables in the diagram, and the two may still be associated, for example through a common cause.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=84',
         ARRAY['causal-diagrams']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`A` has no direct effect on `B`$$, true),
  (1, $$`A` has no effect of any kind on `B`$$, false),
  (2, $$`A` and `B` are independent of each other$$, false),
  (3, $$The link from `A` to `B` has not been studied$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unseen-other-outcome', 'easy',
         $$You take a pill and your headache goes. Why can this alone not prove that the pill cured it?$$,
         $$A causal effect compares two outcomes for the same person, with and without the pill, and only one of them ever happens. Randomised groups get round this on average, as each group shows what would have happened to the other.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=13',
         ARRAY['potential-outcomes', 'counterfactuals']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The pill may have worked more slowly than it usually does$$, false),
  (1, $$How strong a headache feels cannot be measured exactly$$, false),
  (2, $$You cannot see what would have happened without the pill$$, true),
  (3, $$The same pill might not work for anybody else$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'holding-the-middle-of-a-chain', 'easy',
         $$A drug affects heart disease only by thinning the blood: drug → thinner blood → less heart disease. Nothing else links the three. Among people whose blood is equally thin, what more does knowing who took the drug tell you about their risk?$$,
         $$In a chain, fixing the middle variable blocks the flow of information from one end to the other. This is also why adjusting for a step on the way hides the effect you want to measure.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=89',
         ARRAY['causal-diagrams', 'chains', 'mediators']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That the risk is lower for those who took it$$, false),
  (1, $$Nothing more$$, true),
  (2, $$That the risk is higher for those who took it$$, false),
  (3, $$How large the total effect of the drug is$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'odds-times-likelihood-ratio', 'medium',
         $$The odds that a machine is faulty are 1 to 50. An alarm goes off that is 50 times as likely with a fault as without one. How likely is a fault now?$$,
         $$Posterior odds are the prior odds times the likelihood ratio: 1/50 times 50 gives odds of 1 to 1. Strong evidence for something rare may only make it an even bet.$$,
         'https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/mit18_05_s22_class12-prep-b.pdf#page=4',
         ARRAY['odds', 'likelihood-ratio']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As likely as not$$, true),
  (1, $$Almost certain$$, false),
  (2, $$Still very unlikely$$, false),
  (3, $$About 50 times as likely as not$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prediction-includes-parameter-doubt', 'medium',
         $$From a small sample you get a posterior for a machine's fault rate. To predict the faults in the next 100 items, you average over all plausible rates instead of using only the posterior mean. How does this change the range of fault counts that you expect?$$,
         $$The next batch varies by chance, and the rate itself is uncertain. This average, the posterior predictive distribution, includes both kinds of doubt. Using one fixed rate would make you too sure of yourself.$$,
         'https://www.bayesrulesbook.com/chapter-8#ch8-post-pred',
         ARRAY['posterior-predictive', 'uncertainty']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It becomes narrower, as averaging removes noise$$, false),
  (1, $$It is the same, as the mean rate is unchanged$$, false),
  (2, $$It becomes wider, as the rate is uncertain too$$, true),
  (3, $$It moves back to what the prior predicts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-pooling-small-groups', 'medium',
         $$Two hospitals have the same recorded death rate, well above the average. One has 10 patients and the other 10,000. A hierarchical model estimates every hospital's rate while learning from all of them. What happens to these two estimates?$$,
         $$This is shrinkage through partial pooling. A rate from 10 patients could easily be bad luck, so the model leans on the other hospitals. A rate from 10,000 patients can speak for itself.$$,
         'https://www.bayesrulesbook.com/chapter-16#shrinkage-the-bias-variance-trade-off',
         ARRAY['shrinkage', 'partial-pooling', 'hierarchical-models']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both move towards the average, the large one far more$$, false),
  (1, $$Both move towards the average, the small one far more$$, true),
  (2, $$Both move by the same amount, as their rates are equal$$, false),
  (3, $$Neither moves, as each has its own data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conjugate-prior-same-family', 'medium',
         $$What makes a prior conjugate to a likelihood?$$,
         $$With a beta prior for a coin's chance of heads, for example, the posterior after any tosses is again a beta distribution. Updating then only changes a few numbers. It is a convenience, not a sign that the prior is right.$$,
         'https://www.bayesrulesbook.com/chapter-3#ch3-bbmodel',
         ARRAY['conjugate-priors', 'posterior']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The posterior has the same mean as the prior$$, false),
  (1, $$The prior gives every possible value equal weight$$, false),
  (2, $$The prior was estimated from the same data$$, false),
  (3, $$The posterior is in the same family as the prior$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'median-minimises-absolute-loss', 'medium',
         $$Your posterior for an unknown amount is lopsided. You must report a single number, and your loss is the size of your error, whether too high or too low. Which number has the smallest expected loss?$$,
         $$At the median, moving either way brings you closer to half of the probability and further from the other half. If the loss were the squared error, the mean would be best. The best point estimate depends on the loss.$$,
         'https://en.wikipedia.org/wiki/Bayes_estimator#Posterior_median_and_other_quantiles',
         ARRAY['point-estimates', 'loss-functions']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The posterior median$$, true),
  (1, $$The posterior mean$$, false),
  (2, $$The posterior mode$$, false),
  (3, $$The middle of the 95% interval$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'collider-selection-bias', 'medium',
         $$A college admits exactly those applicants who are good at sport or good at exams. Among all applicants, the two talents are unrelated. What do you find among the students it admits?$$,
         $$Admission is a common effect of both talents, called a collider. Selecting on it creates a link: a student who is poor at sport must have got in through exams. The same thing can bias any study of a selected group.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=90',
         ARRAY['colliders', 'selection-bias']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Those strong in one talent tend to be strong in both$$, false),
  (1, $$Those weak in one talent are strong in the other$$, true),
  (2, $$The talents are still unrelated, as nobody's talent changed$$, false),
  (3, $$One talent has become a cause of the other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'positivity-needs-both-treatments', 'medium',
         $$In a set of records, every severely ill patient got a drug, and some of the mildly ill did. Which question can these data alone not answer, however many patients there are?$$,
         $$To compare, you need treated and untreated people at each level of illness, a condition called positivity. More records of the same kind do not help, because an untreated severe case never appears.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=41',
         ARRAY['positivity', 'identification']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How the severely ill did with the drug on average$$, false),
  (1, $$How the mildly ill did without the drug on average$$, false),
  (2, $$How often the mildly ill were given the drug$$, false),
  (3, $$How the severely ill would have done without the drug$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-trends-assumption', 'medium',
         $$One town raises its minimum wage and another does not. You subtract the change in jobs in the second town from the change in the first. What must be true for this to give the effect on the first town?$$,
         $$This is difference in differences, and the condition is called parallel trends. The towns may start at different levels, since only the changes are compared. It can never be checked fully, as it is about what did not happen.$$,
         'https://mixtape.scunning.com/09-difference_in_differences#parallel-trends-assumption',
         ARRAY['difference-in-differences', 'parallel-trends']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Without the rise, neither town would have changed at all$$, false),
  (1, $$Before the rise, both towns had the same number of jobs$$, false),
  (2, $$Without the rise, both would have changed by the same amount$$, true),
  (3, $$After the rise, both towns changed in the same direction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regression-discontinuity-cutoff', 'medium',
         $$Pupils who score 60 or more in a test get a free tutor. They cannot control their exact score. You compare the later results of pupils just above 60 and just below it. Why is this close to a fair comparison?$$,
         $$This is a regression discontinuity design. If nothing else jumps at 60, a jump in later results is due to the tutor. It gives the effect for pupils near the line, which may differ from the effect for others.$$,
         'https://mixtape.scunning.com/06-regression_discontinuity#smoothness-assumption',
         ARRAY['regression-discontinuity', 'natural-experiments']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Near the line, little but the tutor sets them apart$$, true),
  (1, $$The tutor helps every pupil by the same amount$$, false),
  (2, $$The pupils above 60 were chosen by lottery$$, false),
  (3, $$The test has the same questions for all pupils$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'flexible-model-spreads-its-bets', 'hard',
         $$Model A allows few kinds of data. Model B is more flexible and can fit almost anything. You give them equal prior probability, and both can fit your data equally well. Why does Bayes' rule usually favour A?$$,
         $$A model is judged by its marginal likelihood: the probability it gave to these data, averaged over its prior settings. B had to share its probability among far more possible results, so less was left for this one.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=356',
         ARRAY['marginal-likelihood', 'model-comparison', 'occams-razor']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Bayes' rule takes off a fixed penalty for each parameter$$, false),
  (1, $$B's best fit has a lower likelihood than A's best fit$$, false),
  (2, $$B spread its probability over many data sets that never came$$, true),
  (3, $$Simple models are true more often than complex ones$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcmc-needs-only-ratios', 'hard',
         $$Often you can compute a posterior only up to a constant factor that you do not know. Why can Metropolis sampling, a form of Markov chain Monte Carlo (MCMC), still draw from it?$$,
         $$The method proposes a move and accepts it by comparing the posterior at the new point with that at the current one. The constant cancels in that ratio. The draws form a chain, so nearby ones are usually alike and count for less than independent draws.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=378',
         ARRAY['mcmc', 'posterior']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The chain works out the constant as it runs$$, false),
  (1, $$The constant is 1 for every proper posterior$$, false),
  (2, $$Each step moves only to points of higher density$$, false),
  (3, $$Each step uses only a ratio of two densities$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'copied-evidence-counts-once', 'hard',
         $$A witness report multiplies the odds of guilt by 10. A second person then says the same, but only because he repeats whatever the first one said. By what factor should his report multiply the odds?$$,
         $$Given the first report, the second was certain, whether or not the suspect is guilty, so its likelihood ratio is 1. Multiplying by 10 twice would need two reports that are independent given each hypothesis.$$,
         'https://plato.stanford.edu/entries/legal-probabilism/#Idio',
         ARRAY['likelihood-ratio', 'conditional-independence']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By 10, as every report counts alike$$, false),
  (1, $$By 1, as it adds nothing new$$, true),
  (2, $$By 100, as the two reports agree$$, false),
  (3, $$By 1/10, as it was only copied$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adjusting-for-everything-misleads', 'hard',
         $$To estimate the total effect of `X` on `Y`, someone adjusts for every variable they have measured, to be safe. Why can this add bias that was not there before?$$,
         $$Adjust for enough variables to block the back-door paths, which reach `X` through an arrow into it. Adjusting for a step between `X` and `Y` hides part of the effect, and adjusting for a common effect creates a false link.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=254',
         ARRAY['adjustment', 'back-door-paths', 'colliders']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some may be results of `X` or common effects of two causes$$, true),
  (1, $$Some may have no link at all with either `X` or `Y`$$, false),
  (2, $$Some may be common causes of both `X` and `Y`$$, false),
  (3, $$Some may affect `Y` without having any link to `X`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'instrument-with-a-second-route', 'hard',
         $$A random lottery decides who is called up to the army. To estimate the effect of service on later pay, you use the lottery as an instrument. But some people with bad numbers stay on at college to avoid service. Why is this a problem?$$,
         $$An instrument must change the treatment and affect the outcome only through it, which is called the exclusion restriction. Being random is not enough: college can raise pay on its own, and that would be credited to service.$$,
         'https://mixtape.scunning.com/07-instrumental_variables#late-theorem-exclusion',
         ARRAY['instrumental-variables', 'exclusion-restriction']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The lottery numbers are no longer random$$, false),
  (1, $$The lottery no longer changes who serves$$, false),
  (2, $$The lottery can now affect pay by another route$$, true),
  (3, $$The pay of those at college cannot be measured$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'front-door-two-links', 'hard',
         $$Smoking `S` and an illness `C` share a cause that nobody measured. `S` affects `C` only through tar `T`, and `T` shares no unmeasured cause with `S` or `C`. How can data still give the effect of `S` on `C`?$$,
         $$This is front-door adjustment. The effect of `S` on `T` is not confounded, and the effect of `T` on `C` can be found by adjusting for `S`. Joining the two gives the whole effect without measuring the hidden cause.$$,
         'https://miguelhernan.org/s/hernanrobins_WhatIf_19aug26.pdf#page=116',
         ARRAY['front-door', 'unmeasured-confounding']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Compare the illness of smokers and non-smokers directly$$, false),
  (1, $$Compare smokers and non-smokers who have equal tar$$, false),
  (2, $$Use `T` as a measure of the hidden common cause$$, false),
  (3, $$Combine the effect of `S` on `T` with that of `T` on `C`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'only-the-collider-shows-itself', 'hard',
         $$Data from watching alone, without experiments, often cannot tell which way an arrow points. Assume no hidden causes, and that the only independences in the data are those the diagram requires. Which of these diagrams can the data then single out?$$,
         $$Only here are `X` and `Z` independent at first and dependent once `Y` is known. In the other three, `X` and `Z` are dependent and become independent given `Y`, so no amount of data of this kind can tell them apart.$$,
         'https://plato.stanford.edu/entries/causal-models/#IdenCausStru',
         ARRAY['causal-discovery', 'colliders', 'markov-equivalence']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`X → Y ← Z`$$, true),
  (1, $$`X → Y → Z`$$, false),
  (2, $$`X ← Y ← Z`$$, false),
  (3, $$`X ← Y → Z`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transporting-an-effect', 'hard',
         $$A sound randomised trial in a young town finds the average effect of a drug. The effect depends on age and on nothing else that differs between towns. How do you work out the average effect in a much older town?$$,
         $$Randomisation makes the result right for the town studied, not for every town. The effect at each age carries over, but the average must use the new town's ages, which can be found without a new trial.$$,
         'https://ftp.cs.ucla.edu/pub/stat_ser/r400.pdf#page=10',
         ARRAY['transportability', 'external-validity', 'effect-modification']
  FROM topics WHERE slug = 'bayesian-causal-reasoning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use the average from the trial, as randomisation removed any bias$$, false),
  (1, $$Average the effects at each age, using the older town's age mix$$, true),
  (2, $$Scale the trial's average by the ratio of the two average ages$$, false),
  (3, $$Compare users and non-users of the drug in the older town$$, false)
) AS v(position, text, is_correct);
