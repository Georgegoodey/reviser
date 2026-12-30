INSERT INTO topics (slug, title, path, description) VALUES ('ml-data-evaluation', $$Machine learning: data and evaluation$$, ARRAY['Artificial Intelligence', 'Machine learning'], $$How to prepare data and judge a model: training, validation and test sets, cross-validation, data leakage, class imbalance, accuracy, precision, recall and F1, ROC and precision-recall curves, thresholds, calibration, baselines, sampling bias, distribution shift, missing values, scaling and encoding, time-ordered data, monitoring and training-serving skew.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'held-out-test-reason', 'easy',
         $$Why is a model tested on examples that it was not trained on?$$,
         $$A model that simply memorised its training examples would score perfectly on them and still fail on anything new. Only unseen examples show how well it generalises.$$,
         'https://scikit-learn.org/stable/modules/cross_validation.html#cross-validation-evaluating-estimator-performance',
         ARRAY['test-set', 'generalisation']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To estimate how well it will do on new data$$, true),
  (1, $$To give it some extra examples to learn from$$, false),
  (2, $$To find the training examples with wrong labels$$, false),
  (3, $$To check that the training loss has stopped falling$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'accuracy-with-rare-class', 'easy',
         $$Only 1% of payments are fraud. A model answers "not fraud" every time. How good is it?$$,
         $$It is right on the 99% of payments that are honest, so its accuracy is 99%. Yet it never catches a fraud, which was its only job. Accuracy says little when one class is rare.$$,
         'https://developers.google.com/machine-learning/crash-course/classification/accuracy-precision-recall#accuracy',
         ARRAY['accuracy', 'class-imbalance']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is 99% accurate but useless, as it finds no fraud$$, true),
  (1, $$It is 99% accurate, so it catches nearly all the fraud$$, false),
  (2, $$It is 50% accurate, as it knows only one of the two classes$$, false),
  (3, $$It is 1% accurate, as only the fraud cases count$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recall-definition', 'easy',
         $$Which measure is the share of all actual positives that the model finds?$$,
         $$Recall is the number of true positives divided by all actual positives. Precision divides the same number by everything the model called positive.$$,
         'https://developers.google.com/machine-learning/crash-course/classification/accuracy-precision-recall#recall_or_true_positive_rate',
         ARRAY['recall', 'metrics']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Precision$$, false),
  (1, $$Recall$$, true),
  (2, $$Accuracy$$, false),
  (3, $$False positive rate$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'precision-for-spam', 'easy',
         $$A filter deletes every email that it calls spam. Losing a real email is far worse than letting some spam through. Which measure matters most here?$$,
         $$Precision falls when real emails are called spam, which is the costly mistake here. Recall tells you how much spam is caught, and accuracy treats both mistakes alike.$$,
         'https://developers.google.com/machine-learning/crash-course/classification/accuracy-precision-recall#choice_of_metric_and_tradeoffs',
         ARRAY['precision', 'metrics']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Recall: how many of all the spam emails it manages to catch$$, false),
  (1, $$Accuracy: how many of all the emails it sorts correctly$$, false),
  (2, $$Speed: how many emails it can sort in one second$$, false),
  (3, $$Precision: how many of the emails it calls spam are spam$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'baseline-purpose', 'easy',
         $$What is a baseline, such as always predicting the most common class, used for?$$,
         $$A score means little by itself. Comparing it with a simple rule shows whether the model has learned anything useful from the inputs.$$,
         'https://scikit-learn.org/stable/modules/model_evaluation.html#dummy-estimators',
         ARRAY['baseline', 'evaluation']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To fill in labels that are missing from the data$$, false),
  (1, $$To set the weights that training will start from$$, false),
  (2, $$To see whether a model does better than a simple rule$$, true),
  (3, $$To show the highest score that any model can reach$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-hot-reason', 'easy',
         $$A colour feature is red, green or blue. Why not simply give a linear model the numbers 1, 2 and 3?$$,
         $$A linear model would treat blue as three times red and green as halfway between them, which means nothing. One yes-or-no column for each colour (one-hot encoding) avoids this.$$,
         'https://developers.google.com/machine-learning/crash-course/categorical-data/one-hot-encoding#index_numbers',
         ARRAY['encoding', 'categorical-features']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The numbers would tell the model the label before it is trained$$, false),
  (1, $$The numbers take up more memory than one column for each colour$$, false),
  (2, $$The numbers imply an order and distances that colours do not have$$, true),
  (3, $$The numbers must lie between 0 and 1 for a linear model to work$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dropping-incomplete-rows', 'easy',
         $$In a survey, people with high incomes often leave the income question blank. What goes wrong if every row with a blank is deleted?$$,
         $$The rows that remain are not a fair sample, because the blanks were not random. Deleting them also throws away the other answers in those rows.$$,
         'https://scikit-learn.org/stable/modules/impute.html#imputation-of-missing-values',
         ARRAY['missing-values', 'bias']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$People with high incomes are counted more than once$$, false),
  (1, $$People with high incomes become too rare in the data$$, true),
  (2, $$The incomes that remain are changed to wrong values$$, false),
  (3, $$Nothing goes wrong, as each row that is left is complete$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'k-fold-procedure', 'easy',
         $$What happens in 5-fold cross-validation?$$,
         $$The data is cut into five parts. Five models are trained, each on four parts and scored on the fifth, and the scores are averaged. So every example is used for both training and validation, but never by the same model.$$,
         'https://d2l.ai/chapter_linear-regression/generalization.html#cross-validation',
         ARRAY['cross-validation']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One fifth of the data is held out, and the same fifth is used all five times$$, false),
  (1, $$The model trains five times on all the data, and its scores are averaged$$, false),
  (2, $$Each fifth of the data is held out once while the rest trains a model$$, true),
  (3, $$Five different kinds of model are trained, and the best of them is kept$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'best-validation-score-optimistic', 'medium',
         $$You try 50 settings and keep the one with the best score on the validation set. Why is that score not a fair estimate for new data?$$,
         $$With many tries, some settings score well partly by luck on that particular set, and you picked the luckiest. A test set that played no part in the choice gives a fair estimate.$$,
         'https://scikit-learn.org/stable/modules/learning_curve.html#validation-curve',
         ARRAY['validation-set', 'model-selection']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The weights were fitted to the validation set during training$$, false),
  (1, $$The score is too low, as the model never saw that set$$, false),
  (2, $$The validation set can only be used to score one setting$$, false),
  (3, $$The setting was picked because it did well on that very set$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fit-scaler-on-train', 'medium',
         $$Features are rescaled with an average and a spread worked out from data. Which data should they come from, so that no information leaks from the test set?$$,
         $$Anything learned from data belongs to training, even a simple average. The same numbers are then used on the validation and test sets, just as they will be on future data.$$,
         'https://scikit-learn.org/stable/common_pitfalls.html#data-leakage',
         ARRAY['data-leakage', 'scaling']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All of the data, so that every set gets the same scale$$, false),
  (1, $$The training set only, and then reused for every other set$$, true),
  (2, $$Each set by itself, so that every set has an average of zero$$, false),
  (3, $$The test set only, as it is the closest to real use$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'grouped-split', 'medium',
         $$A dataset has several scans of each patient, and the model will be used on new patients. Why should all scans of one patient go into the same split?$$,
         $$Scans of one patient resemble each other. If some are in the training set and others in the test set, the model can score well by recognising the patient, which will not help with new patients.$$,
         'https://scikit-learn.org/stable/modules/cross_validation.html#cross-validation-iterators-for-grouped-data',
         ARRAY['data-leakage', 'grouped-data']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Splitting up a patient would make the test score too low$$, false),
  (1, $$Each patient would add twice to the loss in training$$, false),
  (2, $$Each split must hold the same number of scans$$, false),
  (3, $$Recognising a patient would make the test score too good$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raise-threshold', 'medium',
         $$A classifier raises an alarm when its score passes a threshold. What usually happens when the threshold is raised?$$,
         $$Fewer cases pass a higher threshold. That removes some false alarms, but some real cases no longer pass either. So the best threshold depends on what each kind of mistake costs.$$,
         'https://developers.google.com/machine-learning/crash-course/classification/accuracy-precision-recall#precision',
         ARRAY['threshold', 'precision', 'recall']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Fewer false alarms, and fewer real cases missed$$, false),
  (1, $$Fewer false alarms, but more real cases missed$$, true),
  (2, $$More false alarms, but fewer real cases missed$$, false),
  (3, $$No change in mistakes, as the scores stay the same$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'f1-near-the-worse', 'medium',
         $$A model has perfect precision but a recall of only 2%. What can you say about its F1 score, which combines the two?$$,
         $$F1 is the harmonic mean of precision and recall, which stays close to the smaller value. A model cannot get a good F1 score by doing well on only one of them.$$,
         'https://developers.google.com/machine-learning/crash-course/classification/accuracy-precision-recall#optional,-advanced-f1-score',
         ARRAY['f1', 'metrics']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is about 50%, as F1 lies halfway between the two$$, false),
  (1, $$It is very low, as F1 stays near the worse of the two$$, true),
  (2, $$It is very high, as F1 stays near the better of the two$$, false),
  (3, $$It is not defined, as the two values are too far apart$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'target-leakage', 'medium',
         $$A model predicts which patients have pneumonia. One feature is "was given medicine for pneumonia". It does superbly in tests and badly in the clinic. Why?$$,
         $$The medicine is given after the diagnosis, so in old records the feature almost gives away the answer. For a new patient it is not yet known. This is called label leakage or target leakage.$$,
         'https://developers.google.com/machine-learning/glossary#label-leakage',
         ARRAY['data-leakage', 'features']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The feature is a yes or no, and models need numbers with a scale$$, false),
  (1, $$The feature is too weak, so the model learned to ignore it$$, false),
  (2, $$The feature is only known after the diagnosis has been made$$, true),
  (3, $$The feature is missing for the patients who are not ill$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'random-split-over-time', 'medium',
         $$A model will predict next month's sales. Why is a random split of past days into training and test data misleading?$$,
         $$Days close together tend to be alike. With a random split, the model is tested on days whose neighbours, before and after, it has already seen. A fair test uses only days that come later than all the training data.$$,
         'https://scikit-learn.org/stable/modules/cross_validation.html#cross-validation-of-time-series-data',
         ARRAY['time-series', 'data-leakage']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model gets fewer training days than it would with a split by date$$, false),
  (1, $$The test days no longer have the same average as the training days$$, false),
  (2, $$The model learns from days that come after the ones it is tested on$$, true),
  (3, $$The test days are unlike the training days, so the score is too low$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'training-serving-skew', 'medium',
         $$One program works out a feature for training, and another works it out in the live system, with slightly different rounding. What is this problem called?$$,
         $$Training-serving skew means that a model gets different inputs in use than it did in training. Sharing the code, or logging the features used live and training on those, helps to avoid it.$$,
         'https://developers.google.com/machine-learning/crash-course/production-ml-systems/monitoring#check_for_training-serving_skew',
         ARRAY['training-serving-skew', 'deployment']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Label leakage$$, false),
  (1, $$Training-serving skew$$, true),
  (2, $$Class imbalance$$, false),
  (3, $$Underfitting$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monitor-by-group', 'medium',
         $$The overall score of a live model is high. Why should you also track its score for separate groups, such as each region?$$,
         $$An average is ruled by the largest groups. A model can fail badly for a small group while the overall figure hardly moves.$$,
         'https://developers.google.com/machine-learning/crash-course/production-ml-systems/monitoring#check_metrics_for_important_data_slices',
         ARRAY['monitoring', 'evaluation']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An overall score is valid only if all groups are equal in size$$, false),
  (1, $$The group scores show which training examples have wrong labels$$, false),
  (2, $$A good overall score can hide poor results in one group$$, true),
  (3, $$The group scores are always lower, so they are the safer choice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rank-metric-vs-calibration', 'hard',
         $$A classifier's scores, spread between 0 and 1, are well calibrated: they match how often each outcome really occurs. Now each score is replaced by its square. What changes?$$,
         $$The area under the ROC curve (AUC) depends only on whether positives are ranked above negatives, and squaring keeps the order. But a score of 0.8 becomes 0.64, although such cases are still positive about 80% of the time.$$,
         'https://scikit-learn.org/stable/modules/calibration.html#isotonic',
         ARRAY['calibration', 'roc', 'auc']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The area under the ROC curve goes down, but calibration is kept$$, false),
  (1, $$Both stay the same, as squaring keeps the order of the scores$$, false),
  (2, $$Both get worse, as every score is now further from the truth$$, false),
  (3, $$The area under the ROC curve stays the same, but calibration is lost$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'roc-hides-false-alarms', 'hard',
         $$Only 1 case in 10,000 is positive. How can a model have an excellent ROC curve, and yet most of its alarms are false?$$,
         $$The ROC curve plots recall against the false positive rate, which divides false alarms by all the negatives. With so many negatives, even a rate of 1% means about 100 false alarms for each real case. A precision-recall curve shows this directly.$$,
         'https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0118432#sec020',
         ARRAY['roc', 'precision-recall-curve', 'class-imbalance']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Many false alarms are still a tiny share of so many negatives$$, true),
  (1, $$Many false alarms are left out, as the curve shows only positives$$, false),
  (2, $$The curve is drawn for one threshold, and the alarms use another$$, false),
  (3, $$The curve shows precision, which is not affected by false alarms$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'concept-shift-example', 'hard',
         $$A spam filter was trained last year. Which change is a concept shift, meaning that the link between a message and its correct label has changed?$$,
         $$In a concept shift, the same input should now get a different label, so old labels mislead. In the other cases the rule for what is spam stays the same, and only the mix of messages changes.$$,
         'https://d2l.ai/chapter_linear-classification/environment-and-distribution-shift.html#covariate-shift-label-shift-and-concept-shift',
         ARRAY['distribution-shift', 'concept-shift']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Messages are now longer, but the same rules decide what is spam$$, false),
  (1, $$Messages in a new language arrive, judged by the same rules$$, false),
  (2, $$Messages of a kind that users used to welcome now count as spam$$, true),
  (3, $$Spam is now twice as common, but the rules for it have not changed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rebalancing-shifts-probabilities', 'hard',
         $$To help training, most honest payments are dropped until half of the training set is fraud. Nothing else is adjusted. What happens to the fraud probabilities that the model gives for payments in live use?$$,
         $$The model has learned from a world in which fraud is common, so it expects too much of it. One correction is to give the remaining honest payments more weight in the loss, to make up for those that were dropped.$$,
         'https://developers.google.com/machine-learning/crash-course/overfitting/imbalanced-datasets#step_2_upweight_the_downsampled_class',
         ARRAY['class-imbalance', 'calibration', 'resampling']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are too low, as the model has seen fewer payments in all$$, false),
  (1, $$They are still right, as the features of each payment are the same$$, false),
  (2, $$They are all close to 50%, as the two classes are now equal$$, false),
  (3, $$They are too high, as fraud was far more common in training$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'more-data-same-bias', 'hard',
         $$A survey reaches only people who already bought a product. What does collecting ten times as many replies in the same way do for a model of all shoppers?$$,
         $$More data reduces random error, but not an error built into how the data was collected. The people who did not buy the product are still missing, however many replies come in.$$,
         'https://d2l.ai/chapter_introduction/index.html#data',
         ARRAY['sampling-bias', 'dataset-size']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It reduces random error, but the same people are still left out$$, true),
  (1, $$It removes the bias, as large samples are always representative$$, false),
  (2, $$It makes the bias ten times smaller, but the random error grows$$, false),
  (3, $$It changes nothing at all, as the replies come from the same source$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'learning-curve-plateau', 'hard',
         $$As training data was added, training error and validation error levelled off close together, both far too high. What is most likely to help?$$,
         $$When both errors meet at a high level, the model is too simple for the pattern (high bias), so more examples change little. A large gap between the two errors would point to overfitting, where more data or a stronger penalty helps.$$,
         'https://d2l.ai/chapter_linear-regression/generalization.html#underfitting-and-overfitting',
         ARRAY['learning-curve', 'bias-variance']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A more flexible model or more informative features$$, true),
  (1, $$A much larger amount of the same kind of data$$, false),
  (2, $$A stronger penalty on the size of the weights$$, false),
  (3, $$A larger validation set taken from the training data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'click-feedback-loop', 'hard',
         $$A shop's model decides which product is shown first, and it is retrained on what people click. Why can its mistakes reinforce themselves?$$,
         $$Whatever is shown first gets more clicks because of its place. The model reads those clicks as proof of quality and shows the product first again. Taking the position into account, or showing some items at random, helps to break the loop.$$,
         'https://developers.google.com/machine-learning/guides/rules-of-ml#rule_36_avoid_feedback_loops_with_positional_features',
         ARRAY['feedback-loop', 'monitoring']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Products shown first get too few clicks for the model to learn from$$, false),
  (1, $$Retraining makes the model forget the products that it showed first$$, false),
  (2, $$Retraining on clicks makes the model give every product the same rank$$, false),
  (3, $$Products get clicks for being shown first, which looks like quality$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'missing-indicator', 'hard',
         $$Missing incomes are filled in with the median income. Why can it help to add a column that says which values were filled in?$$,
         $$A filled-in value looks just like a measured one. The extra column lets the model treat the two differently, and the fact that a value is missing can itself say something about the example.$$,
         'https://scikit-learn.org/stable/modules/impute.html#marking-imputed-values',
         ARRAY['missing-values', 'features']
  FROM topics WHERE slug = 'ml-data-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A value being missing can itself help to predict the label$$, true),
  (1, $$A model can then look up what the missing income really was$$, false),
  (2, $$A median is only allowed when the gaps are listed next to it$$, false),
  (3, $$A model may only be trained on columns that have no gaps$$, false)
) AS v(position, text, is_correct);
