INSERT INTO topics (slug, title, path, description) VALUES ('ml-core-ideas', $$Machine learning: core ideas$$, ARRAY['Artificial Intelligence', 'Machine learning'], $$What learning from data means: supervised, unsupervised and self-supervised learning, regression and classification, features and labels, loss functions, gradient descent, overfitting, bias and variance, regularisation, linear and logistic regression, trees, forests and boosting, nearest neighbours, clustering, dimensionality reduction and the curse of dimensionality.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'learning-from-examples', 'easy',
         $$What sets machine learning apart from ordinary programming?$$,
         $$In ordinary programming a person writes the rule. In machine learning a person supplies examples and a flexible model, and training adjusts the model until its outputs match the examples.$$,
         'https://d2l.ai/chapter_introduction/index.html#a-motivating-example',
         ARRAY['basics', 'training']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The rule comes from examples instead of being written by hand$$, true),
  (1, $$The rule is written by an expert and then made to run faster$$, false),
  (2, $$The program needs no code at all, only a very large computer$$, false),
  (3, $$The program always gives the right answer once it has been trained$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'features-and-label', 'easy',
         $$A model should predict the sale price of a house from its size, age and location. What is the label?$$,
         $$The label is the value to be predicted. The measured inputs used to predict it, here size, age and location, are the features.$$,
         'https://d2l.ai/chapter_linear-regression/linear-regression.html#features-and-labels',
         ARRAY['basics', 'features', 'labels']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The sale price$$, true),
  (1, $$The size, age and location$$, false),
  (2, $$The address that identifies the house$$, false),
  (3, $$The model's error on that house$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'supervised-needs-answers', 'easy',
         $$What does the training data hold in supervised learning that it lacks in unsupervised learning?$$,
         $$Supervised learning needs examples paired with the known correct answer. Unsupervised learning looks for patterns in the inputs alone.$$,
         'https://developers.google.com/machine-learning/intro-to-ml/what-is-ml#supervised_learning',
         ARRAY['basics', 'supervised-learning']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Features that are numbers and not words$$, false),
  (1, $$More than one feature for each example$$, false),
  (2, $$The correct answer for each example$$, true),
  (3, $$A written rule for working out each answer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regression-task', 'easy',
         $$Which of these tasks is regression and not classification?$$,
         $$Regression predicts a number, such as a time or a price. The other tasks each pick one category from a list, which is classification, even when the inputs are numbers.$$,
         'https://developers.google.com/machine-learning/intro-to-ml/what-is-ml#regression',
         ARRAY['regression', 'classification']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Predicting whether an email is spam or not$$, false),
  (1, $$Predicting how many minutes a trip will take$$, true),
  (2, $$Predicting which digit from 0 to 9 an image shows$$, false),
  (3, $$Predicting the species of a flower from its measurements$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'loss-function-role', 'easy',
         $$What does a loss function measure during training?$$,
         $$The loss is a number that says how far the predictions are from the actual values. Training tries to make it small.$$,
         'https://developers.google.com/machine-learning/crash-course/linear-regression/loss#distance_of_loss',
         ARRAY['loss', 'training']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How much of the training data has missing values$$, false),
  (1, $$How many weights the model has left to learn$$, false),
  (2, $$How far the predictions are from the correct answers$$, true),
  (3, $$How long the model takes to make a prediction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'overfitting-sign', 'easy',
         $$Which result is the typical sign of overfitting?$$,
         $$An overfitted model has learned the noise in its training examples as well as the real pattern. It does very well on those examples and much worse on new ones.$$,
         'https://d2l.ai/chapter_linear-regression/generalization.html#underfitting-and-overfitting',
         ARRAY['overfitting', 'generalisation']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$High error on the training data and high error on new data$$, false),
  (1, $$Low error on the training data and low error on new data$$, false),
  (2, $$Low error on the training data and high error on new data$$, true),
  (3, $$High error on the training data and low error on new data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clustering-goal', 'easy',
         $$What does clustering do?$$,
         $$Clustering is unsupervised: it finds groups in the data, and nobody defines the groups beforehand. Sorting examples into categories that were defined and labelled first is classification.$$,
         'https://developers.google.com/machine-learning/intro-to-ml/what-is-ml#unsupervised_learning',
         ARRAY['clustering', 'unsupervised-learning']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It sorts examples into categories that people have labelled$$, false),
  (1, $$It groups similar examples without being told the groups$$, true),
  (2, $$It removes examples that are too similar to one another$$, false),
  (3, $$It ranks the examples from the most to the least useful$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'knn-vote', 'easy',
         $$How does a k-nearest-neighbours classifier choose the class of a new point?$$,
         $$It stores the training points, finds the `k` closest to the new point and takes a majority vote of their classes. Assigning a point to the closest cluster centre is a step of k-means, a different method.$$,
         'https://scikit-learn.org/stable/modules/neighbors.html#nearest-neighbors-classification',
         ARRAY['nearest-neighbours', 'classification']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By which of `k` cluster centres is closest to it$$, false),
  (1, $$By the answers to `k` yes-or-no questions about its features$$, false),
  (2, $$By a vote among the `k` training points closest to it$$, true),
  (3, $$By which side of `k` fitted straight lines it falls on$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'self-supervised-targets', 'medium',
         $$Self-supervised learning trains on data that nobody has labelled. Where can its training targets come from?$$,
         $$Part of the data is hidden and the model learns to predict it from the rest, for example the next word of a text or a masked patch of an image. The data supplies its own targets.$$,
         'https://d2l.ai/chapter_introduction/index.html#unsupervised-and-self-supervised-learning',
         ARRAY['self-supervised-learning', 'labels']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$From people who label each example just before it is used$$, false),
  (1, $$From rewards that an environment gives after each action$$, false),
  (2, $$From nowhere, as it only groups examples and has no targets$$, false),
  (3, $$From parts of the data itself, such as the next word of a text$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'learning-rate-too-high', 'medium',
         $$During gradient descent the training loss swings up and down and then keeps growing. What is the most likely cause?$$,
         $$The learning rate sets the size of each step. If it is too large, a step jumps past the minimum and can land where the loss is higher. A rate that is too small gives a slow but steady fall instead.$$,
         'https://developers.google.com/machine-learning/crash-course/linear-regression/hyperparameters#learning_rate',
         ARRAY['gradient-descent', 'learning-rate']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The learning rate is too low, so steps are too small to matter$$, false),
  (1, $$The model is too simple, so it cannot fit the training data$$, false),
  (2, $$The model has converged, so only random noise is left$$, false),
  (3, $$The learning rate is too high, so steps jump past the minimum$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'minibatch-reason', 'medium',
         $$Why does gradient descent usually use a small random batch of examples for each step, and not the whole training set?$$,
         $$The average gradient over a small random sample is already a usable estimate of the average over all examples. Many cheap, slightly noisy steps make faster progress than a few exact, costly ones.$$,
         'https://d2l.ai/chapter_linear-regression/linear-regression.html#sec-linear-regression-minibatch-sgd',
         ARRAY['gradient-descent', 'mini-batch']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A batch gives a good enough gradient at a much lower cost$$, true),
  (1, $$A batch gives the exact gradient, while the full set only estimates it$$, false),
  (2, $$A batch keeps the model from seeing any example more than once$$, false),
  (3, $$A batch makes sure that the loss goes down at every single step$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'absolute-vs-squared-error', 'medium',
         $$A few labels in the training data are wildly wrong. Why might you train with absolute error and not squared error?$$,
         $$Squaring makes a large miss count far more than a small one, so squared error pulls the model towards outliers. Absolute error grows only in proportion to the miss.$$,
         'https://developers.google.com/machine-learning/crash-course/linear-regression/loss#choosing_a_loss',
         ARRAY['loss', 'outliers']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Absolute error leaves the few huge misses out completely$$, false),
  (1, $$Squared error cannot be worked out when a miss is huge$$, false),
  (2, $$Squared error counts only the misses that are too high$$, false),
  (3, $$Absolute error gives the few huge misses less influence$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kmeans-restarts', 'medium',
         $$Why is k-means clustering usually run several times, each from different random starting centres?$$,
         $$K-means improves its starting centres step by step and stops at a local optimum, which may not be the best grouping overall. So you run it several times and keep the best result.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=403',
         ARRAY['clustering', 'k-means']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each run finds one cluster, so `k` clusters need `k` runs$$, false),
  (1, $$The average of the centres over all runs is the true answer$$, false),
  (2, $$The number of clusters is unknown until all the runs agree$$, false),
  (3, $$Each run can settle on a different and possibly poor grouping$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'penalty-too-strong', 'medium',
         $$A model is trained with a penalty on large weights. What happens if the penalty is made far too strong?$$,
         $$The penalty limits how closely the model can follow the data, which reduces overfitting. Taken too far, it forces the weights almost to zero, and the model can no longer follow the real pattern either.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=233',
         ARRAY['regularisation', 'underfitting']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The weights grow to make up for it and the model overfits$$, false),
  (1, $$The training error falls while the error on new data rises$$, false),
  (2, $$The training slows down but ends with the same weights$$, false),
  (3, $$The weights shrink towards zero and the model underfits$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sigmoid-purpose', 'medium',
         $$Logistic regression passes its weighted sum of the features through the sigmoid, an S-shaped function. What is this for?$$,
         $$The weighted sum can be any number, but a probability must lie between 0 and 1. The sigmoid maps the one to the other. With a fixed cut-off, the boundary between the classes is still a straight line or flat plane in the features.$$,
         'https://developers.google.com/machine-learning/crash-course/logistic-regression/sigmoid-function#transforming_linear_output_using_the_sigmoid_function',
         ARRAY['logistic-regression', 'probability']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To let the boundary between the classes be curved$$, false),
  (1, $$To turn any number into a probability between 0 and 1$$, true),
  (2, $$To set the weights of unhelpful features to zero$$, false),
  (3, $$To bring all the features to the same scale$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'boosting-sequence', 'medium',
         $$How does gradient boosting build its trees differently from a random forest?$$,
         $$Boosting works in sequence: each new small tree is trained on the errors of the model so far and then added to it. A random forest trains its trees independently and combines their predictions.$$,
         'https://developers.google.com/machine-learning/decision-forests/intro-to-gbdt',
         ARRAY['boosting', 'random-forest', 'ensembles']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each new tree is trained to correct the errors made so far$$, true),
  (1, $$Each tree is trained independently on its own random sample$$, false),
  (2, $$Each tree is grown separately and only the best one is kept$$, false),
  (3, $$Each tree handles one class and never sees the other classes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'curse-of-dimensionality-neighbours', 'medium',
         $$A nearest-neighbour method has a fixed number of training points. What goes wrong as many more unhelpful features are added?$$,
         $$In a space with many dimensions, a fixed number of points is spread very thinly. The nearest neighbours are then far away and say little about the new point. This is one form of the curse of dimensionality.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=123',
         ARRAY['nearest-neighbours', 'curse-of-dimensionality']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Even the nearest points are far away and tell it little$$, true),
  (1, $$The points crowd into a small space and start to overlap$$, false),
  (2, $$The method has too many weights to learn from the data$$, false),
  (3, $$The distance between two points can no longer be worked out$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'variance-meaning', 'hard',
         $$The expected error of a model is often split into bias, variance and noise. What does the variance describe?$$,
         $$Variance is about sensitivity to the training sample: a very flexible model can change a lot when trained on other examples from the same source. How far the average fitted model is from the truth is bias, and the scatter of the labels is noise.$$,
         'https://d2l.ai/chapter_linear-regression/generalization.html#bias-and-variance',
         ARRAY['bias-variance', 'overfitting']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How far the fitted model is from the truth, averaged over training samples$$, false),
  (1, $$How much the fitted model changes from one training sample to another$$, true),
  (2, $$How widely the labels scatter around the true pattern in the data$$, false),
  (3, $$How widely one fitted model's predictions differ from example to example$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'irreducible-error', 'hard',
         $$A model has found the exact true relationship between its features and the average label. Why can it still make errors on new data?$$,
         $$The label can also depend on things that were never measured, or on pure chance. This part is called the irreducible error, because no model that uses the same features can remove it.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=33',
         ARRAY['irreducible-error', 'noise']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model must have overfitted, as a true relationship gives no errors$$, false),
  (1, $$The label also depends on things that the features do not capture$$, true),
  (2, $$The model has no bias, so its variance has to be high to balance it$$, false),
  (3, $$The new data was not used in training, so its pattern is a different one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linear-in-weights', 'hard',
         $$Can linear regression fit a curve such as `y = a + b·x + c·x²`?$$,
         $$"Linear" refers to the weights `a`, `b` and `c`. The value `x²` can be worked out beforehand and used as one more feature, so the usual method applies unchanged.$$,
         'https://scikit-learn.org/stable/modules/linear_model.html#polynomial-regression-extending-linear-models-with-basis-functions',
         ARRAY['linear-regression', 'features']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, because least squares bends a straight line wherever the data bends$$, false),
  (1, $$No, because a linear model can only ever give a straight line in `x`$$, false),
  (2, $$Yes, because it is linear in the weights and `x²` is just another feature$$, true),
  (3, $$No, because the weight `c` cannot be found by least squares$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'l1-exact-zeros', 'hard',
         $$Two penalties can shrink the weights of a linear model: L1 adds up their absolute values, L2 adds up their squares. Why does L1 often make some weights exactly zero, while L2 rarely does?$$,
         $$The slope of the absolute value is the same however small the weight is, so L1 can push a weak weight all the way to zero. The slope of the square shrinks along with the weight, so L2 makes weights small but seldom exactly zero.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=240',
         ARRAY['regularisation', 'lasso', 'ridge']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$L1 is always the larger penalty, so it shrinks every weight further$$, false),
  (1, $$L1 pulls just as hard on small weights, while the pull of L2 fades$$, true),
  (2, $$L1 removes features before training, while L2 is applied afterwards$$, false),
  (3, $$L1 ignores the training error, while L2 weighs it against the penalty$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'forest-random-features', 'hard',
         $$A random forest trains each tree on a random sample. It also lets each split choose from only a random subset of the features. How does the second step help?$$,
         $$If one feature is very strong, nearly every tree would split on it first, and the trees would make similar errors. Averaging removes more variance when the errors of the trees are less correlated.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=335',
         ARRAY['random-forest', 'ensembles', 'variance']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes each tree more accurate, so that the average improves too$$, false),
  (1, $$It makes the trees less alike, so that averaging cancels more errors$$, true),
  (2, $$It gives every feature an equal influence on the final prediction$$, false),
  (3, $$It finds the features that do not help and leaves them out for good$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'greedy-tree-splits', 'hard',
         $$A standard decision tree learner picks the split that looks best at each node, one node at a time. What follows for the finished tree?$$,
         $$The learner is greedy: it does not look ahead. A split that looks weaker now might allow much better splits below it, so the best choice at every step need not give the best tree.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=321',
         ARRAY['decision-trees', 'greedy']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the best tree of its size, as every step was the best one$$, false),
  (1, $$It cannot overfit, as each split was chosen for a good reason$$, false),
  (2, $$It hardly changes when the training data changes a little$$, false),
  (3, $$It may not be the best tree, as a weaker split can pay off later$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tree-extrapolation', 'hard',
         $$A regression tree learned house prices from houses of 50 to 200 m². All other features stay fixed. What does it predict as the size grows from 300 to 400 m²?$$,
         $$Every size above the highest split falls into the same leaf, and an ordinary leaf predicts one constant value. So a regression tree cannot continue a trend beyond the range of its training data.$$,
         'https://scikit-learn.org/stable/modules/tree.html#decision-trees',
         ARRAY['decision-trees', 'extrapolation']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A price that keeps rising along the learned trend$$, false),
  (1, $$The average price of all the training houses$$, false),
  (2, $$The same price for every size in that range$$, true),
  (3, $$No price, as no leaf covers sizes above 200 m²$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pca-unscaled-features', 'hard',
         $$Principal component analysis (PCA) finds the directions along which data varies most. What happens if one feature has far larger numbers and spread than the rest, and nothing is rescaled?$$,
         $$PCA looks only at variance, and variance depends on the units: metres written as millimetres vary far more. The first direction then mostly follows that one feature, whether or not it matters. Rescaling the features first avoids this.$$,
         'https://www.statlearning.com/s/ISLR-Seventh-Printing.pdf#page=396',
         ARRAY['pca', 'dimensionality-reduction', 'scaling']
  FROM topics WHERE slug = 'ml-core-ideas'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first direction mostly follows that feature, useful or not$$, true),
  (1, $$The feature is treated as noise and is left out of all directions$$, false),
  (2, $$The result is the same, as PCA takes no notice of the units$$, false),
  (3, $$The features share the first direction equally, as PCA balances them$$, false)
) AS v(position, text, is_correct);
