INSERT INTO topics (slug, title, path, description) VALUES ('neural-networks', $$Neural networks and training$$, ARRAY['Artificial Intelligence', 'Deep learning'], $$Activation functions, softmax and cross-entropy, backpropagation, gradient descent and its optimisers, vanishing and exploding gradients, initialisation, normalisation, residual connections, dropout, early stopping, weight decay, data augmentation, transfer learning, and convolutional and recurrent networks.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nonlinearity-needed', 'easy',
         $$What happens if a deep network of fully connected layers has no activation functions?$$,
         $$Without non-linear activations, the layers multiply out into one weight matrix and one bias. Extra layers then add no new kinds of function.$$,
         'https://d2l.ai/chapter_multilayer-perceptrons/mlp.html#the-role-of-the-nonlinearity',
         ARRAY['activation-functions', 'layers']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can still represent curved functions, but it needs more training$$, false),
  (1, $$It can only represent what a single linear layer can$$, true),
  (2, $$It cannot be trained at all, because every gradient is zero$$, false),
  (3, $$It can represent any function, because depth is itself non-linear$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'softmax-probabilities', 'easy',
         $$What does softmax do to a classifier's raw scores, one for each class?$$,
         $$Softmax takes the exponential of each score and divides by the total. The results can be read as probabilities, and the class with the highest score keeps the highest probability.$$,
         'https://d2l.ai/chapter_linear-classification/softmax-regression.html#sec-softmax-operation',
         ARRAY['softmax', 'classification']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Squashes each score between 0 and 1, without looking at the others$$, false),
  (1, $$Subtracts the average score, so that the results add up to 0$$, false),
  (2, $$Turns them into positive numbers that sum to 1, in the same order$$, true),
  (3, $$Sets the highest score to 1 and all the other scores to 0$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backpropagation-chain-rule', 'easy',
         $$What does backpropagation compute?$$,
         $$It works backwards from the loss and multiplies local derivatives with the chain rule. An optimiser then uses these gradients to change the weights.$$,
         'https://d2l.ai/chapter_multilayer-perceptrons/backprop.html#backpropagation-through-an-mlp',
         ARRAY['backpropagation', 'gradients']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The input that produced an output, by running the layers in reverse$$, false),
  (1, $$The best value of each weight, by solving for a loss of zero$$, false),
  (2, $$The effect of each weight on the loss, by changing one weight at a time$$, false),
  (3, $$The gradient of the loss for each weight, using the chain rule$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dropout-random-units', 'easy',
         $$How does dropout treat the units of a layer during training?$$,
         $$A new random selection is switched off at each training step, so units cannot rely too much on particular other units. Dropout is normally turned off when the trained network makes predictions.$$,
         'https://d2l.ai/chapter_multilayer-perceptrons/dropout.html#masking-and-rescaling-inverted-dropout',
         ARRAY['dropout', 'regularisation']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It sets a random selection of their outputs to zero at each step$$, true),
  (1, $$It permanently removes the units that have the smallest weights$$, false),
  (2, $$It turns off the same fixed selection of units until training ends$$, false),
  (3, $$It stops updating the units whose outputs no longer change much$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'early-stopping-validation', 'easy',
         $$What does early stopping watch in order to decide when to end training?$$,
         $$Training error usually keeps falling even when the network has started to overfit. Error on held-out validation data shows when further training no longer helps on new examples.$$,
         'https://d2l.ai/chapter_multilayer-perceptrons/generalization-deep.html#sec-early-stopping',
         ARRAY['early-stopping', 'validation']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Performance on the final test data, checked after every pass$$, false),
  (1, $$The size of the weights, stopping when they pass a set limit$$, false),
  (2, $$Loss on the training data, stopping only when it reaches zero$$, false),
  (3, $$Performance on validation data not used to update the weights$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'augmentation-keeps-label', 'easy',
         $$You train a network to read handwritten letters. Why is flipping the images left to right a poor form of data augmentation here?$$,
         $$Data augmentation adds changed copies of the training examples. A change must not alter the correct answer, and a mirrored `b` looks like a `d`.$$,
         'https://www.deeplearningbook.org/contents/regularization.html#pfe',
         ARRAY['data-augmentation', 'regularisation']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes the training set larger, which increases overfitting$$, false),
  (1, $$It can turn one letter into another, such as `b` into `d`$$, true),
  (2, $$It may be used on test images, but never on training images$$, false),
  (3, $$It has no effect, because a network treats mirror images as equal$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transfer-learning-reuse', 'easy',
         $$You have only a few hundred labelled images for a new task. Why start from a network already trained on a large image dataset?$$,
         $$A network trained on many images learns to detect things such as edges, textures and shapes, which appear in other images too. The output layer is replaced and trained on the new classes.$$,
         'https://d2l.ai/chapter_computer-vision/fine-tuning.html',
         ARRAY['transfer-learning', 'fine-tuning']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is too large to overfit a dataset of only a few hundred images$$, false),
  (1, $$It has learned general features that are useful here too$$, true),
  (2, $$Its weights are final, so no training on the new images is needed$$, false),
  (3, $$Its output layer already predicts the classes of the new task$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rnn-hidden-state', 'easy',
         $$What lets a recurrent neural network use earlier items when it processes a sequence?$$,
         $$At each step the network combines the current input with the hidden state from the step before. The same weights are used at every step.$$,
         'https://d2l.ai/chapter_recurrent-neural-networks/rnn.html#sec-rnn-w-hidden-states',
         ARRAY['recurrent-networks', 'hidden-state']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A hidden state that is passed from each step to the next$$, true),
  (1, $$A separate set of weights for each position in the sequence$$, false),
  (2, $$A stored copy of the training sequences that it can search$$, false),
  (3, $$A single input layer that receives the whole sequence at once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cross-entropy-confident-mistakes', 'medium',
         $$A classifier is trained with cross-entropy loss. For one example, the probability it gives to the correct class falls towards 0. What happens to the loss for that example?$$,
         $$The loss is minus the logarithm of the probability given to the correct class. It is near 0 when that probability is near 1, and has no upper limit as the probability nears 0.$$,
         'https://d2l.ai/chapter_linear-classification/softmax-regression.html#maximum-likelihood',
         ARRAY['cross-entropy', 'loss']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps growing, with no upper limit$$, true),
  (1, $$It stays the same until the predicted class changes$$, false),
  (2, $$It approaches 0, like the probability$$, false),
  (3, $$It approaches 1, its highest value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'layer-norm-per-example', 'medium',
         $$Batch normalisation works differently in training and in prediction, but layer normalisation does not. What makes the difference?$$,
         $$Batch normalisation uses statistics of the current batch in training and stored averages in prediction. Layer normalisation needs only the example itself, so other examples never affect the result.$$,
         'https://d2l.ai/chapter_convolutional-modern/batch-norm.html#sec-layer-normalization-in-bn',
         ARRAY['normalisation', 'batch-size']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Layer normalisation computes its mean and variance within one example$$, true),
  (1, $$Layer normalisation has no learned scale or shift$$, false),
  (2, $$Layer normalisation computes its mean and variance once, before training$$, false),
  (3, $$Layer normalisation rescales the weights instead of the activations$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'momentum-narrow-valley', 'medium',
         $$Gradient descent zigzags across a narrow valley in the loss surface and moves slowly along it. How does momentum help?$$,
         $$Momentum steps along a decaying sum of past gradients. Across the valley the gradients alternate in sign and largely cancel, while along the valley they agree and add up.$$,
         'https://d2l.ai/chapter_optimization/momentum.html#velocity-and-effective-step-size',
         ARRAY['momentum', 'optimisers']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It raises the learning rate after every step that lowers the loss$$, false),
  (1, $$It keeps the size of each gradient but ignores its direction$$, false),
  (2, $$Gradients that keep changing sign cancel, while steady ones add up$$, true),
  (3, $$It measures the curvature and jumps straight to the lowest point$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adaptive-step-sizes', 'medium',
         $$What do adaptive optimisers such as RMSprop and Adam adjust during training?$$,
         $$They keep a running average of the squared gradient of each weight and divide by its square root. Weights with large gradients take relatively smaller steps, and weights with small gradients take relatively larger ones.$$,
         'https://cs231n.github.io/neural-networks-3/#ada',
         ARRAY['optimisers', 'learning-rate']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of units in each layer, based on the validation error$$, false),
  (1, $$One learning rate shared by all weights, based on the training loss$$, false),
  (2, $$The number of examples in a batch, based on the noise in the gradient$$, false),
  (3, $$The step size of each weight, based on the size of its past gradients$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equal-initial-weights', 'medium',
         $$Why should the weights of a fully connected network not all start at the same value?$$,
         $$Units in a layer with equal weights compute the same output and receive the same gradient, so they stay equal. Small random starting values break this symmetry.$$,
         'https://cs231n.github.io/neural-networks-2/#init',
         ARRAY['initialisation', 'symmetry']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The gradients would explode, even if the shared value were small$$, false),
  (1, $$The outputs would all be zero, whatever the shared value was$$, false),
  (2, $$The units in a layer would stay identical and learn the same feature$$, true),
  (3, $$The network would already be at a minimum and could not improve$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'convolution-shared-weights', 'medium',
         $$A convolutional layer applies the same small filter at every position of an image. What assumption about images does this express?$$,
         $$Sharing one filter means that a pattern is detected in the same way wherever it appears. It also needs far fewer weights than separate detectors for each position.$$,
         'https://cs231n.github.io/convolutional-networks/#conv',
         ARRAY['convolution', 'weight-sharing']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Pixels far apart are related as strongly as neighbouring pixels$$, false),
  (1, $$A pattern worth detecting in one place is worth detecting elsewhere$$, true),
  (2, $$The position of a pattern matters more than what it looks like$$, false),
  (3, $$The most important object is always near the centre of the image$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'receptive-field-depth', 'medium',
         $$The receptive field of a unit is the part of the input that can affect it. How does it change as you stack more convolutional layers with 3x3 filters?$$,
         $$A unit reads a small window of the layer below, and each unit in that window reads its own window further down. Deep units can therefore respond to large patterns.$$,
         'https://d2l.ai/chapter_convolutional-neural-networks/conv-layer.html#stacked-layers',
         ARRAY['convolution', 'receptive-field']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It covers the whole image from the first layer onwards$$, false),
  (1, $$It stays 3x3, because the filter size does not change$$, false),
  (2, $$It shrinks, because deeper layers detect finer details$$, false),
  (3, $$It grows, because each layer reaches a little further$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'max-pooling-small-shifts', 'medium',
         $$A max pooling layer splits a feature map into 2x2 blocks and keeps the largest value in each. What is one effect of this?$$,
         $$The output does not change if a strong response moves within its block, so the network tolerates some small shifts. A move across a block boundary does change the output.$$,
         'https://d2l.ai/chapter_convolutional-neural-networks/pooling.html#tolerance-to-small-shifts',
         ARRAY['pooling', 'convolution']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The output keeps the same height and width as the input$$, false),
  (1, $$Some small shifts of a feature do not change the output$$, true),
  (2, $$The exact position of each feature is kept for later layers$$, false),
  (3, $$The layer learns four extra weights for each block$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sigmoid-vanishing-gradients', 'medium',
         $$In a deep network with sigmoid activations, the layers near the input often learn very slowly. Why?$$,
         $$The slope of a sigmoid is at most 0.25, and close to 0 when its output is near 0 or 1. Backpropagation multiplies such slopes layer after layer, so little gradient may reach the first layers.$$,
         'https://d2l.ai/chapter_multilayer-perceptrons/numerical-stability-and-init.html#a-product-over-layers',
         ARRAY['vanishing-gradients', 'activation-functions']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The loss depends only on the last layer, so they get no gradient$$, false),
  (1, $$Many small slopes are multiplied together, so their gradient shrinks$$, true),
  (2, $$Sigmoid outputs can be negative, which reverses some of the updates$$, false),
  (3, $$Their gradients are computed first, before the loss is known$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'residual-easy-identity', 'hard',
         $$Making a plain deep network deeper can raise even its training error. Why do residual connections, which add a block's input to its output, help with this?$$,
         $$Higher training error points to an optimisation problem, not to overfitting. With a residual connection, a block passes its input on unchanged when its own layers output zero, so extra layers are easier to train.$$,
         'https://d2l.ai/chapter_convolutional-modern/resnet.html#function-classes-and-depth',
         ARRAY['residual-connections', 'optimisation']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Extra blocks can easily learn to leave their input unchanged$$, true),
  (1, $$Extra blocks no longer overfit, because they hold fewer weights$$, false),
  (2, $$The network gains the capacity that it lacked without them$$, false),
  (3, $$The network no longer needs non-linear activation functions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dead-relu-no-gradient', 'hard',
         $$A unit outputs zero, or almost zero, for every training example. With a sigmoid it can still slowly recover. With a ReLU, `max(0, x)`, it may stay stuck for good. Why?$$,
         $$The sigmoid is never quite flat, so a tiny gradient still reaches the unit's weights. For negative inputs the ReLU is completely flat, so the loss gives the weights no update. This is called a dead ReLU.$$,
         'https://cs231n.github.io/neural-networks-1/#actfun',
         ARRAY['activation-functions', 'gradients']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The ReLU has no upper limit, so its weights grow until they overflow$$, false),
  (1, $$The ReLU cannot return negative numbers, so its weights stay positive$$, false),
  (2, $$The ReLU has a slope of exactly zero there, so it passes no gradient$$, true),
  (3, $$The ReLU ignores the bias, so only larger inputs could restart it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'weight-decay-with-adam', 'hard',
         $$With plain gradient descent, adding a squared-weight (L2) penalty to the loss has the same effect as shrinking all weights by a small factor at each step. Why is this not true with Adam?$$,
         $$Adam divides each weight's gradient by a measure of its recent size, and this includes the gradient of the penalty. Decoupled weight decay avoids this by shrinking the weights in a separate step.$$,
         'https://d2l.ai/chapter_optimization/adam.html#coupled-ell_2-regularization-vs.-decoupled-weight-decay',
         ARRAY['weight-decay', 'optimisers']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Adam already keeps all weights small, so the penalty does nothing$$, false),
  (1, $$Adam uses momentum, which cancels the penalty after a few steps$$, false),
  (2, $$Adam rescales the penalty's gradient too, so weights shrink unevenly$$, true),
  (3, $$Adam ignores any part of the loss that does not depend on the data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clipping-not-for-vanishing', 'hard',
         $$Gradient clipping scales a gradient down when its overall length passes a limit. Why does it not cure vanishing gradients in recurrent networks?$$,
         $$Clipping multiplies the whole gradient by one number, which guards against huge updates. The share that comes from distant steps stays as tiny as before, so the recurrence itself has to change.$$,
         'https://d2l.ai/chapter_recurrent-neural-networks/bptt.html#sec-bptt-gradient-pathologies',
         ARRAY['gradient-clipping', 'recurrent-networks']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It removes the gradient from distant steps and keeps the recent ones$$, false),
  (1, $$Distant steps still make up the same tiny share of the gradient$$, true),
  (2, $$It can be used only once the hidden states have stopped changing$$, false),
  (3, $$It turns the gradient in a new direction, away from distant steps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inverted-dropout-scaling', 'hard',
         $$In the usual form of dropout, the outputs kept in training are divided by the probability of being kept. Why?$$,
         $$Dropping outputs would lower the average signal passed to the next layer. Scaling up the kept ones cancels this on average, so the full network needs no adjustment when it makes predictions.$$,
         'https://d2l.ai/chapter_multilayer-perceptrons/dropout.html#masking-and-rescaling-inverted-dropout',
         ARRAY['dropout', 'expectation']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The dropped units then learn as much as the units that were kept$$, false),
  (1, $$The kept outputs then add up to 1, like a set of probabilities$$, false),
  (2, $$The average output then stays the same as with no units dropped$$, true),
  (3, $$The dropped outputs can then be recovered in the backward pass$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'universal-approximation-limits', 'hard',
         $$With a suitable activation function, one large enough hidden layer can approximate any continuous function on a closed and bounded region. What does this theorem not promise?$$,
         $$The theorem says that good weights exist. The optimiser may still fail to find them, or training may settle on a function that overfits the data.$$,
         'https://www.deeplearningbook.org/contents/mlp.html#pf20',
         ARRAY['universal-approximation', 'training']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That it holds for functions of more than one variable$$, false),
  (1, $$That suitable weights exist for functions that are not linear$$, false),
  (2, $$That a network with a single hidden layer can be enough$$, false),
  (3, $$That training will succeed in finding suitable weights$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transfer-small-different-data', 'hard',
         $$Your labelled dataset is small and very different from the images a network was pretrained on. Which approach best follows from how features change with depth?$$,
         $$Early layers hold general features, while late layers are more specific to the original data. A simple classifier has few weights to fit, which limits overfitting on a small dataset.$$,
         'https://cs231n.github.io/transfer-learning/#tf',
         ARRAY['transfer-learning', 'overfitting']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Train a simple classifier on the outputs of the last hidden layer$$, false),
  (1, $$Keep the late layers and train the early layers from random weights$$, false),
  (2, $$Fine-tune every layer, using a high learning rate throughout$$, false),
  (3, $$Train a simple classifier on the outputs of an earlier layer$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lstm-additive-memory', 'hard',
         $$How does the memory cell of a long short-term memory (LSTM) network help gradients to survive over many steps?$$,
         $$The cell is updated by scaling the old content with a forget gate and adding new content. While the gate stays near 1, the gradient along this path hardly shrinks. A plain recurrent network multiplies by a weight matrix and applies a squashing function at every step.$$,
         'https://d2l.ai/chapter_recurrent-modern/lstm.html#gates-as-learned-decay',
         ARRAY['lstm', 'vanishing-gradients']
  FROM topics WHERE slug = 'neural-networks'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its old content is carried forward by a gate and new content is added$$, true),
  (1, $$Its content is multiplied by the same weight matrix at every step$$, false),
  (2, $$It stores the gradients of all earlier steps and adds them at the end$$, false),
  (3, $$It skips the steps that carry little information, so the sequence is shorter$$, false)
) AS v(position, text, is_correct);
