INSERT INTO topics (slug, title, path, description) VALUES ('interpretability', $$Interpretability of neural networks$$, ARRAY['Artificial Intelligence', 'Deep learning'], $$How to find out why a model behaves as it does, and what each method can and cannot show: feature importance, saliency maps, probes, experiments on activations, directions, superposition and circuits, and whether an explanation is faithful.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-interpret-beyond-accuracy', 'easy',
         $$A model scores very well on test data. What can interpretability methods add to this result?$$,
         $$A photo classifier may spot wolves by the snow behind them. If the test photos have snow too, the score hides the shortcut, but looking at what the model relies on can reveal it.$$,
         'https://christophm.github.io/interpretable-ml-book/goals.html#improving-the-model',
         ARRAY['goals', 'shortcuts']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They can take the place of test data in later checks$$, false),
  (1, $$They can raise the score without any new training$$, false),
  (2, $$They can prove that it will never make a mistake$$, false),
  (3, $$They can show that it is right for the wrong reasons$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inherently-interpretable-model', 'easy',
         $$A short decision tree is called inherently interpretable. A large neural network with explanations added later is not. What is the difference?$$,
         $$Following the tree's few rules is exactly how it decides. An explanation added afterwards is a separate account of the model, and it may be wrong.$$,
         'https://ar5iv.labs.arxiv.org/html/1811.10154#S1',
         ARRAY['interpretable-models', 'post-hoc-explanation']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tree is trained on examples that people have explained$$, false),
  (1, $$The tree always makes more accurate predictions than the network$$, false),
  (2, $$The tree has a second model that describes its decisions in words$$, false),
  (3, $$The rules that people read in the tree are the model itself$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'permutation-importance', 'easy',
         $$How does permutation importance measure how much a trained model relies on a feature?$$,
         $$Shuffling breaks the link between the feature and the outcome while the model stays as it is. If the error hardly rises, the model's accuracy did not depend much on that feature.$$,
         'https://christophm.github.io/interpretable-ml-book/feature-importance.html#theory',
         ARRAY['feature-importance', 'permutation']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It trains the model again without the feature and compares the errors$$, false),
  (1, $$It shuffles the feature's values and sees how much the error rises$$, true),
  (2, $$It raises the feature by one unit and sees how the output changes$$, false),
  (3, $$It looks up the size of the weights that are attached to the feature$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gradient-saliency-map', 'easy',
         $$A simple saliency map colours each pixel by the size of the gradient of a class score with respect to that pixel. What does a strong colour mean?$$,
         $$A gradient says how fast the output changes as the input changes. It describes the model's sensitivity at this image, not where the object is.$$,
         'https://christophm.github.io/interpretable-ml-book/pixel-attribution.html#vanilla-gradient',
         ARRAY['saliency', 'gradients']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$This pixel belongs to the object that the image shows$$, false),
  (1, $$A small change to this pixel would change the score a lot$$, true),
  (2, $$This pixel had the same colour in most of the training images$$, false),
  (3, $$This pixel is much brighter than the pixels around it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'probing-classifier-purpose', 'easy',
         $$What does a probing classifier test?$$,
         $$A probe is a small model trained on the network's activations. For example, it may try to predict from them whether a word is a noun or a verb.$$,
         'https://ar5iv.labs.arxiv.org/html/2102.12452#chapter0.section2',
         ARRAY['probing', 'activations']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether a network keeps its answer when the input changes slightly$$, false),
  (1, $$Whether the labels in the training data contain mistakes$$, false),
  (2, $$Whether a smaller network could replace the original one$$, false),
  (3, $$Whether a property can be predicted from a network's activations$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'faithful-versus-plausible', 'easy',
         $$When is an explanation of a model's decision faithful?$$,
         $$An explanation that merely sounds convincing is called plausible. The two can come apart. A convincing but unfaithful explanation can be the worst kind, because people trust it.$$,
         'https://ar5iv.labs.arxiv.org/html/2004.03685#S2',
         ARRAY['faithfulness', 'plausibility']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the people who read it find it easy to believe$$, false),
  (1, $$When it matches the reasons that an expert would give$$, false),
  (2, $$When it reflects how the model really reached the decision$$, true),
  (3, $$When it is written by the same model that made the decision$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ablation-purpose', 'easy',
         $$What does an ablation experiment do to one component of a trained network?$$,
         $$A component's output is replaced by zero or by an average value. If a behaviour then breaks, the component probably matters for it.$$,
         'https://ar5iv.labs.arxiv.org/html/2404.15255#S1.SS2',
         ARRAY['ablation', 'causal-interventions']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It switches the component off and checks what changes$$, true),
  (1, $$It copies the component into another network and compares them$$, false),
  (2, $$It draws the inputs that make the component respond most$$, false),
  (3, $$It trains the component further and checks what improves$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'polysemantic-neuron', 'easy',
         $$What is a polysemantic neuron?$$,
         $$For example, one neuron may respond both to cats and to cars. This makes it hard to explain a network neuron by neuron.$$,
         'https://ar5iv.labs.arxiv.org/html/2404.14082#S3.SS2.SSS0.Px2',
         ARRAY['polysemantic-neurons', 'features']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One that responds to several unrelated things$$, true),
  (1, $$One that passes its output to several layers$$, false),
  (2, $$One that works together with several others$$, false),
  (3, $$One that responds to nearly every input$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shapley-average-over-groups', 'medium',
         $$To explain one prediction, the Shapley method looks at how the prediction changes when a feature joins a group of other features. It averages this over all possible groups. Why is one group not enough?$$,
         $$If two features only matter together, the first to join seems to add nothing and the second gets all the credit. Averaging over every group shares the credit fairly.$$,
         'https://christophm.github.io/interpretable-ml-book/shapley.html#general-idea',
         ARRAY['shapley-values', 'feature-attribution']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One group would give a different result after every training run$$, false),
  (1, $$What a feature adds can depend on which others are present$$, true),
  (2, $$The features have to be put on the same scale first$$, false),
  (3, $$A single group would give the same share to every feature$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'permutation-unrealistic-inputs', 'medium',
         $$A model uses height and weight, which are closely linked. To measure the importance of height, you shuffle height alone. What is the problem with the result?$$,
         $$Shuffling pairs one person's height with another's weight. The model has never learned how to treat such cases, so its errors on them say little about real use.$$,
         'https://christophm.github.io/interpretable-ml-book/feature-importance.html#limitations',
         ARRAY['permutation', 'correlated-features']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It rests on people who could hardly exist, such as very tall ones of tiny weight$$, true),
  (1, $$It leaves out everyone whose height and weight do not fit together$$, false),
  (2, $$It rests on a new model, which may treat height in a different way$$, false),
  (3, $$It counts height twice, because weight has been shuffled along with it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'activation-patching', 'medium',
         $$A model is run on prompt A, but one internal activation is replaced by the value it had on prompt B. The output switches to the answer for B. What does this show?$$,
         $$This is activation patching. Unlike a correlation, it is an experiment: only that activation was changed, so the change must have caused the switch.$$,
         'https://ar5iv.labs.arxiv.org/html/2404.15255#S1.SS1',
         ARRAY['activation-patching', 'causal-interventions']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That activation is the only place that affects the answer$$, false),
  (1, $$That activation is what a person would call the reason$$, false),
  (2, $$Changing that activation is enough to change the answer here$$, true),
  (3, $$The model would now give B's answer to any prompt at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'circuit-definition', 'medium',
         $$In research on the inside of neural networks, what is a circuit?$$,
         $$The idea is to explain a behaviour through the few parts that carry it out and the connections between them, instead of through the whole network at once.$$,
         'https://ar5iv.labs.arxiv.org/html/2404.14082#S3.SS3',
         ARRAY['circuits', 'features']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A subset of connected parts that together carry out some computation$$, true),
  (1, $$A loop in which the network's output is fed back in as its input$$, false),
  (2, $$A group of layers that all have the same size and structure$$, false),
  (3, $$A chip that has been designed to run a particular network quickly$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sparse-autoencoder-sparsity', 'medium',
         $$A sparse autoencoder is trained to rebuild a layer's activations from a much longer list of learned features. What does "sparse" demand?$$,
         $$If only a few features are needed to describe each input, each one is more likely to stand for a single understandable idea. Without this demand, all of them could be mixed together again.$$,
         'https://ar5iv.labs.arxiv.org/html/2503.05613#S3.SS1',
         ARRAY['sparse-autoencoders', 'features']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That only a few features are active for each input$$, true),
  (1, $$That only a few inputs are used for the training$$, false),
  (2, $$That only a few layers of the network are studied$$, false),
  (3, $$That only a few features are learned altogether$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'steering-with-a-direction', 'medium',
         $$A direction in a language model's activations seems to stand for a cheerful tone. How does steering use it?$$,
         $$The weights and the prompt stay the same, and only the activations are shifted as the text is produced. A direction can be found by comparing activations on cheerful and gloomy text.$$,
         'https://ar5iv.labs.arxiv.org/html/2308.10248#S3',
         ARRAY['steering', 'directions']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It writes several answers and keeps the most cheerful one$$, false),
  (1, $$It trains the weights further on examples of cheerful text$$, false),
  (2, $$It adds the direction to the activations while the model runs$$, true),
  (3, $$It adds a request for a cheerful tone to the start of the prompt$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'saliency-randomisation-check', 'medium',
         $$You replace all the weights of a trained image classifier with random numbers. A saliency method still draws almost the same map as before. What does this say about the method?$$,
         $$A map that explained the trained model should change when the model's knowledge is wiped out. A stable map may only be tracing the edges in the image.$$,
         'https://ar5iv.labs.arxiv.org/html/1810.03292#S1',
         ARRAY['saliency', 'sanity-checks']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its maps are correct only for networks without training$$, false),
  (1, $$Its maps do not depend on what the model has learned$$, true),
  (2, $$Its maps show that the model never learned anything$$, false),
  (3, $$Its maps can be trusted, because they are so stable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'testing-stated-reasoning', 'medium',
         $$A prompt contains a hint that points to one answer. A model gives that answer and explains it step by step, without mentioning the hint. What is the best test of whether the hint drove the answer?$$,
         $$If changing only the hint reliably changes the answer, the hint was a cause that the explanation left out. Sound logic or a convincing text cannot show this.$$,
         'https://ar5iv.labs.arxiv.org/html/2305.04388#S2.SS0.SSS0.Px1',
         ARRAY['stated-reasoning', 'faithfulness']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Check each step of the explanation for logical mistakes$$, false),
  (1, $$Ask the model whether it paid any attention to the hint$$, false),
  (2, $$Ask several people whether the explanation convinces them$$, false),
  (3, $$Change only the hint and see whether the answer changes$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'counterfactual-not-the-only-way', 'medium',
         $$A method explains a refusal: "The loan would have been approved if your income had been £3,000 higher." The statement is true of the model. What does it not tell the applicant?$$,
         $$There are usually many small changes that would flip a decision, such as a smaller loan or fewer debts. A counterfactual explanation reports one of them.$$,
         'https://christophm.github.io/interpretable-ml-book/counterfactual.html#limitations',
         ARRAY['counterfactual-explanations', 'local-explanation']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether the model would approve the same case with that income$$, false),
  (1, $$Whether some other change would also have led to approval$$, true),
  (2, $$Whether the model refuses the application as it stands$$, false),
  (3, $$Whether the model takes any account of the applicant's income$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'probe-finds-but-model-may-not-use', 'hard',
         $$A probe reads the tense of a verb from a network's activations almost perfectly, on new sentences too. What does this leave open?$$,
         $$A probe shows that information is present, not that it has any effect. To test that, you must change the activations and see whether the network's output changes.$$,
         'https://ar5iv.labs.arxiv.org/html/2102.12452#chapter0.section4.subsection3',
         ARRAY['probing', 'correlation-and-causation']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether the probe can deal with sentences it has not seen$$, false),
  (1, $$Whether the activations contain any trace of the tense$$, false),
  (2, $$Whether the network itself makes use of this information$$, true),
  (3, $$Whether the tense can be worked out from the sentences$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'probe-control-with-random-labels', 'hard',
         $$A large, flexible probe predicts a property of words from activations with 95% accuracy. Then each word is given a fixed random label instead, and the same kind of probe reaches 92%. What does this suggest about the first result?$$,
         $$The network was never given the random labels, so the probe must have learned them by heart, word by word. It may have done the same with the real labels. Simpler probes are less able to memorise.$$,
         'https://ar5iv.labs.arxiv.org/html/2102.12452#chapter0.section4.subsection1',
         ARRAY['probing', 'controls']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It shows that the network stores random labels for words$$, false),
  (1, $$It may reflect the probe's own ability to memorise words$$, true),
  (2, $$It shows that the network has learned the property very well$$, false),
  (3, $$It may be too low, since the probe is not flexible enough$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gradient-flat-region', 'hard',
         $$A feature took a class score from 0 almost to 1, but raising it any further makes no difference. A gradient-based explanation gives this feature an importance near zero. Why?$$,
         $$The score has levelled off, so its slope is almost zero even though the feature made the prediction. Comparing the input with a baseline, not just looking at the slope, avoids this.$$,
         'https://ar5iv.labs.arxiv.org/html/1703.01365#S2.SS1',
         ARRAY['gradients', 'feature-attribution']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The gradient is always near zero for the most important features$$, false),
  (1, $$The gradient measures how rare a value is in the training data$$, false),
  (2, $$The gradient compares the feature with all possible groups of others$$, false),
  (3, $$The gradient reflects only tiny changes from the current input$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'attention-weights-mixed-tokens', 'hard',
         $$In a late transformer layer, one token gives a high attention weight to the position of another word. Why is this weak evidence that this word itself mattered for the output?$$,
         $$Each layer blends information across positions, so a late vector carries parts of many words. The word may still have mattered, but this weight alone cannot show it.$$,
         'https://ar5iv.labs.arxiv.org/html/2005.00928#abstract1',
         ARRAY['attention', 'explanation']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The weights are chosen at random when the model is run$$, false),
  (1, $$The late layers can attend only to words next to each other$$, false),
  (2, $$The weights in a late layer no longer add up to one$$, false),
  (3, $$The vector at that position already mixes in other words$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ablation-hidden-by-backup', 'hard',
         $$You switch off one component of a network and the output hardly changes. Why does this not prove that the component does no work in the intact network?$$,
         $$Networks can contain backup parts that step in when another part is disrupted. The component may do the work normally, and its removal is hidden by the replacement.$$,
         'https://ar5iv.labs.arxiv.org/html/2404.15255#S3.SS2.SSS0.Px4',
         ARRAY['ablation', 'backup-components']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Other components may take over the job once it is gone$$, true),
  (1, $$Switching a component off also changes all of the weights$$, false),
  (2, $$A component can only affect the output during training$$, false),
  (3, $$The output may depend on the input more than on the network$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'superposition-needs-sparsity', 'hard',
         $$The superposition hypothesis says that a network can store more features than it has neurons, by using directions that overlap slightly. When does this cost the network least?$$,
         $$Overlapping directions disturb each other only when their features are present together. If most features are absent for any given input, such clashes are rare.$$,
         'https://ar5iv.labs.arxiv.org/html/2404.14082#S3.SS2.SSS0.Px4',
         ARRAY['superposition', 'sparsity']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the features all point in nearly the same direction$$, false),
  (1, $$When all of the features are equally important to the task$$, false),
  (2, $$When few of the features are present at the same time$$, true),
  (3, $$When most of the features are present at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'duplicate-features-look-unimportant', 'hard',
         $$You retrain a model without feature A and it does just as well. You put A back, retrain without B, and again nothing is lost. Why might leaving out both still ruin the model?$$,
         $$Each test asks what a feature adds when the other is still there. Two features that say the same thing both look useless this way, even if what they say is vital.$$,
         'https://christophm.github.io/interpretable-ml-book/lofo.html#examples',
         ARRAY['feature-importance', 'correlated-features']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A and B may both be unrelated to the outcome$$, false),
  (1, $$A and B may each make the predictions slightly worse$$, false),
  (2, $$A and B may have been measured on different scales$$, false),
  (3, $$A and B may carry the same information$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'average-effect-hides-opposites', 'hard',
         $$A plot shows a model's average prediction as one feature is varied, with the other features left as they are in the data. The line is flat. Why may the feature still matter for single predictions?$$,
         $$A global average can hide local effects. If the feature helps half of the cases and harms the other half, the two cancel. Drawing one line for each case would reveal this.$$,
         'https://christophm.github.io/interpretable-ml-book/pdp.html#limitations',
         ARRAY['global-explanation', 'partial-dependence']
  FROM topics WHERE slug = 'interpretability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It may raise all the predictions by the same amount$$, false),
  (1, $$It may have been left out when the model was trained$$, false),
  (2, $$It may raise some predictions and lower others by as much$$, true),
  (3, $$It may change the predictions only at the end of training$$, false)
) AS v(position, text, is_correct);
