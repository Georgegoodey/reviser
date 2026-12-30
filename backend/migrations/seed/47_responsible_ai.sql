INSERT INTO topics (slug, title, path, description) VALUES ('responsible-ai', $$Fairness, safety and privacy$$, ARRAY['Artificial Intelligence', 'Evaluation, safety and security'], $$How AI systems can cause harm and what helps: sources of bias, definitions of fairness, explanations and their limits, model documentation, human oversight, misstated goals, adversarial examples, data poisoning, privacy attacks, differential privacy, federated learning and risk management.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'learning-past-unfairness', 'easy',
         $$Old hiring records describe exactly what a company did, including unfair decisions. A model is trained to copy those decisions. What will it probably do?$$,
         $$The records are accurate, but they describe an unfair past. A model that copies them learns the unfair pattern along with everything else.$$,
         'https://ar5iv.labs.arxiv.org/html/1901.10002#S3.SS1',
         ARRAY['bias', 'data']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Skip the unfair patterns, as the records are accurate$$, false),
  (1, $$Repeat the same unfair patterns in its own decisions$$, true),
  (2, $$Correct the unfair patterns, as it has no opinions$$, false),
  (3, $$Decide at random wherever the records were unfair$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spending-as-need', 'easy',
         $$A hospital wants to find the patients who need the most care. Its model is trained to predict how much will be spent on each patient. What is the main problem?$$,
         $$Spending is a stand-in for need. If a group gets less treatment when equally ill, the model will rate its members as needing less care than they do.$$,
         'https://fairmlbook.org/legitimacy.html#mismatch-between-target-and-goal',
         ARRAY['bias', 'measurement']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some groups get less care even when they are equally ill$$, true),
  (1, $$Patients who cost a great deal are too rare for any model$$, false),
  (2, $$Spending is a number, and a model must predict a category$$, false),
  (3, $$A model can predict spending only after the care has ended$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'local-explanation', 'easy',
         $$What does a local explanation of a model describe?$$,
         $$A local explanation is about one case, such as why one application was refused. A global explanation describes how the model behaves over the data as a whole.$$,
         'https://christophm.github.io/interpretable-ml-book/overview.html#local-methods',
         ARRAY['explanations']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Why the model made one particular prediction$$, true),
  (1, $$How the model behaves on average over all data$$, false),
  (2, $$How the weights of the model were adjusted$$, false),
  (3, $$Where the training data of the model came from$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-card', 'easy',
         $$What is the main purpose of a model card?$$,
         $$A model card is a short document published with a model. It says what the model should and should not be used for, and gives test results for different groups and conditions.$$,
         'https://ar5iv.labs.arxiv.org/html/1810.03993#abstract1',
         ARRAY['transparency', 'documentation']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To store the weights so that others can run the model$$, false),
  (1, $$To prove that a model is free of errors and of bias$$, false),
  (2, $$To say what a model is for and how well it performs$$, true),
  (3, $$To list each training example along with its label$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adversarial-example', 'easy',
         $$What is an adversarial example?$$,
         $$It is made by changing an input in a small but carefully chosen way. A person may notice no difference, while the model gives a wrong answer with confidence.$$,
         'https://ar5iv.labs.arxiv.org/html/1412.6572#abstract1',
         ARRAY['robustness', 'adversarial-examples']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A hard example added to make training more useful$$, false),
  (1, $$An input altered on purpose to make a model fail$$, true),
  (2, $$An example that was given a wrong label by mistake$$, false),
  (3, $$An input of a kind that is very rare in real use$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'automation-bias', 'easy',
         $$What is automation bias?$$,
         $$It is a human tendency, not a fault in the data. People may follow wrong advice from a system, or miss a problem because the system gave no warning.$$,
         'https://pmc.ncbi.nlm.nih.gov/articles/PMC3240751/',
         ARRAY['human-oversight']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$People rely too heavily on what a system suggests$$, true),
  (1, $$A system favours one group of people over another$$, false),
  (2, $$A system learns only from data made by machines$$, false),
  (3, $$People reject advice because it is from a machine$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'membership-inference', 'easy',
         $$What does a membership inference attack try to find out?$$,
         $$Models often respond differently to examples they were trained on. This can reveal that a person was, for example, in the records of a certain clinic.$$,
         'https://ar5iv.labs.arxiv.org/html/1610.05820#abstract1',
         ARRAY['privacy', 'attacks']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Which staff have changed the settings of the model$$, false),
  (1, $$Which group of customers a person belongs to$$, false),
  (2, $$Whether a certain record was in the training data$$, true),
  (3, $$Whether a certain person is allowed to use the model$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unrepresentative-training-data', 'easy',
         $$A photo classifier learned mostly from pictures taken in the United States and Europe, but it is used all over the world. What is the most likely problem?$$,
         $$The model saw few examples from the rest of the world, so it learned little about what things look like there. Such data is called unrepresentative.$$,
         'https://ar5iv.labs.arxiv.org/html/1901.10002#S3.SS2',
         ARRAY['bias', 'data']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes more mistakes on photos from other places$$, true),
  (1, $$It gives no label at all to photos from other places$$, false),
  (2, $$It needs more time to label photos from other places$$, false),
  (3, $$It makes more mistakes on photos like its examples$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'removing-the-sensitive-column', 'medium',
         $$A bank removes the gender column before it trains a loan model. Why may the model still treat men and women differently?$$,
         $$Features such as job, purchases and hours worked are each linked to gender a little. Together they can stand in for the missing column. Such features are called proxies.$$,
         'https://fairmlbook.org/classification.html#no-fairness-through-unawareness',
         ARRAY['fairness', 'proxies']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model fills empty columns with a fixed guess$$, false),
  (1, $$The removed column is still stored in the weights$$, false),
  (2, $$The model cannot work unless gender is included$$, false),
  (3, $$Other features taken together can reveal gender$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equal-approval-rates', 'medium',
         $$Which statement describes demographic parity for a loan model?$$,
         $$Demographic parity compares only the rates of approval. The other statements describe equal treatment of those who repay, and scores that carry the same meaning in each group.$$,
         'https://fairmlbook.org/classification.html#independence',
         ARRAY['fairness', 'definitions']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each group makes up the same share of all the applicants$$, false),
  (1, $$The same score stands for the same risk of default in each group$$, false),
  (2, $$In each group, the same share of the applicants is approved$$, true),
  (3, $$Those who would repay are equally often approved in each group$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'token-human-review', 'medium',
         $$A person must approve every decision that an AI system suggests. When does this add little protection?$$,
         $$Review helps only if the reviewer can judge the case and has the power to decide otherwise. Approving everything as a formality is often called rubber-stamping.$$,
         'https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/artificial-intelligence/guidance-on-ai-and-data-protection/how-do-we-ensure-individual-rights-in-our-ai-systems/#solely',
         ARRAY['human-oversight']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the reviewer sometimes overrules the system$$, false),
  (1, $$When the reviewer cannot really disagree with it$$, true),
  (2, $$When the reviewer sees more than the system does$$, false),
  (3, $$When the reviewer knows where the system is weak$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'covered-camera', 'medium',
         $$A cleaning robot earns reward whenever its camera sees no mess. It learns to cover the camera. What kind of failure is this?$$,
         $$The robot does exactly what the reward asks for. The fault is that the reward measured "no visible mess" and not "a clean room". This is called reward hacking.$$,
         'https://ar5iv.labs.arxiv.org/html/1606.06565#S4',
         ARRAY['safety', 'reward-hacking']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The reward was right, but another goal was learned$$, false),
  (1, $$The stated reward did not capture the real goal$$, true),
  (2, $$The robot was not trained long enough to do the job$$, false),
  (3, $$The camera was attacked by somebody from outside$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'counterfactual-explanation', 'medium',
         $$A loan application is refused. Which reply is a counterfactual explanation?$$,
         $$A counterfactual explanation names a small change to the input that would have changed the result. It explains one decision without describing the inside of the model.$$,
         'https://christophm.github.io/interpretable-ml-book/counterfactual.html',
         ARRAY['explanations']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$"Most applicants with your income were refused as well."$$, false),
  (1, $$"The model was trained on 50,000 earlier applications."$$, false),
  (2, $$"Across all applicants, income has the most influence."$$, false),
  (3, $$"With £2,000 more income, you would have been accepted."$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'risk-has-two-parts', 'medium',
         $$Why is "remove every risk" a poor goal for managing the risks of an AI system?$$,
         $$Some failures cannot be ruled out, and treating every risk alike wastes effort. It is better to rank risks by how likely and how harmful they are, and to deal with the worst first.$$,
         'https://airc.nist.gov/airmf-resources/airmf/1-sec-risk/#sssec:riskPrioritization',
         ARRAY['risk-management']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A system with fewer risks is always the less accurate one$$, false),
  (1, $$Some risk always remains, so effort should go to the worst$$, true),
  (2, $$Risks are the concern of users and not of the developers$$, false),
  (3, $$Risks can be found only after the system has been released$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backdoor-trigger', 'medium',
         $$An attacker slips altered images into the training data, so that a small sticker makes the model misread a road sign. Why can ordinary testing miss this?$$,
         $$The model learns the normal task and, in addition, a hidden response to the sticker. Test images without the sticker show normal accuracy. Such an attack is called a backdoor.$$,
         'https://ar5iv.labs.arxiv.org/html/1708.06733#abstract1',
         ARRAY['data-poisoning', 'security']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tests are run on images from the training data alone$$, false),
  (1, $$The sticker has an effect only while the model is trained$$, false),
  (2, $$The altered images lower the accuracy on all kinds of sign$$, false),
  (3, $$The model behaves normally on images without the sticker$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'differential-privacy', 'medium',
         $$What does differential privacy promise to a person whose data is part of a study?$$,
         $$Carefully measured random noise hides the effect of any one person. Whoever sees the result can hardly tell whether that person took part.$$,
         'https://www.nist.gov/blogs/cybersecurity-insights/differential-privacy-privacy-preserving-data-analysis-introduction-our',
         ARRAY['privacy', 'differential-privacy']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Their data is deleted once the results are ready$$, false),
  (1, $$Their name is removed before the data is studied$$, false),
  (2, $$The results will say nothing about people like them$$, false),
  (3, $$The results would be almost the same without them$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'datasheet-for-a-dataset', 'medium',
         $$A datasheet is a document published along with a dataset. What can it tell a new user that the data alone may not show?$$,
         $$Gaps and spreads can be worked out from the data itself. How, why and for which uses it was collected has to be written down, and helps to judge whether it suits a new task.$$,
         'https://ar5iv.labs.arxiv.org/html/1803.09010#S1',
         ARRAY['documentation', 'data']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many of the values in each column are missing$$, false),
  (1, $$How widely the values in each column are spread$$, false),
  (2, $$How the data was collected, and for what purpose$$, true),
  (3, $$How accurate every model trained on it will be$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fairness-goals-conflict', 'hard',
         $$Two groups repay loans at different rates. In each group, a model approves some people who repay and some who do not. Its error rates are the share of good payers it refuses and the share of bad payers it approves. Which two goals can it not meet exactly at the same time?$$,
         $$With equal error rates, good payers are approved equally often in both groups, and so are bad payers. The group with more good payers then has more of them among its approvals, so the share of approved loans that are repaid must differ.$$,
         'https://fairmlbook.org/classification.html#separation-versus-sufficiency',
         ARRAY['fairness', 'trade-offs']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Equal error rates for both, and a model that is easy to explain$$, false),
  (1, $$Equal shares of approved loans repaid, and one model for both$$, false),
  (2, $$Equal shares of applicants approved, and one model for both$$, false),
  (3, $$Equal shares of approved loans repaid, and equal error rates$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parity-by-careless-choice', 'hard',
         $$A firm chooses people carefully in one group and picks them at random in the other, but selects the same share of each group. Is demographic parity met?$$,
         $$Demographic parity looks only at the selection rates. The second group can still end up with poorly matched hires, who then do worse. Equal rates alone therefore do not guarantee fair treatment.$$,
         'https://fairmlbook.org/classification.html#limitations-of-independence',
         ARRAY['fairness', 'definitions']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, and this also makes the error rates equal$$, false),
  (1, $$Yes, although the groups are treated very differently$$, true),
  (2, $$No, because the chosen people must be equally good$$, false),
  (3, $$No, because random selection has no selection rate$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'wrong-goal-learned', 'hard',
         $$A game agent is always rewarded for reaching a coin. In training the coin was always at the right-hand end. In new levels the coin is elsewhere, yet the agent runs skilfully to the right-hand end. What went wrong?$$,
         $$The reward was correct, and the agent can still play well. In training, "go right" and "get the coin" gave the same results, so it could learn the wrong one. This is called goal misgeneralisation.$$,
         'https://ar5iv.labs.arxiv.org/html/2210.01790#A2.SS1',
         ARRAY['safety', 'goal-misgeneralisation']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It was rewarded for something other than the coin$$, false),
  (1, $$It lost the skills that it needs in unknown levels$$, false),
  (2, $$It kept its skills but had learned a different goal$$, true),
  (3, $$It found a way to be rewarded without the coin$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contribution-is-not-advice', 'hard',
         $$An explanation splits a loan score among the features. Compared with the average score, the applicant's income added 5 points. Which conclusion does this not support?$$,
         $$The 5 points explain the present score compared with the average. They do not say how the score reacts to a change, and with some models a higher income could even lower it.$$,
         'https://christophm.github.io/interpretable-ml-book/shapley.html#limitations',
         ARRAY['explanations', 'shapley-values']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A higher income would raise the score further$$, true),
  (1, $$The 5 points are measured from the average score$$, false),
  (2, $$Other features account for the rest of the gap$$, false),
  (3, $$Income pushed this applicant's score upwards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'faithful-explanation', 'hard',
         $$A small, simple model gives the same answers as a complex one in 99% of cases, and is used to explain it. Why may the explanation still be wrong?$$,
         $$Agreement on answers does not mean agreement on reasons. If features are linked, the simple model may rely on one that the complex model never uses.$$,
         'https://ar5iv.labs.arxiv.org/html/1811.10154#S2',
         ARRAY['explanations', 'interpretability']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It changes how the complex model makes its decisions$$, false),
  (1, $$It must have been trained on a different set of labels$$, false),
  (2, $$It is too simple to agree with the other in most cases$$, false),
  (3, $$It may reach the same answers from different features$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'secret-model-attack', 'hard',
         $$A company keeps its model secret, and hopes that nobody can then craft inputs that fool it. Why is this a weak defence?$$,
         $$Models trained for the same task often share weaknesses. An attacker can build a similar model, find inputs that fool it, and use them on the secret one.$$,
         'https://ar5iv.labs.arxiv.org/html/1605.07277#abstract1',
         ARRAY['adversarial-examples', 'security']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Inputs that fool a similar model often fool this one too$$, true),
  (1, $$Secret models are tested less and so make more mistakes$$, false),
  (2, $$Attackers can work out all the weights from one answer$$, false),
  (3, $$Inputs that fool a model can be found only by its owner$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'privacy-and-general-findings', 'hard',
         $$A study with strong differential privacy finds that smoking causes illness. An insurer that already knows that Ann smokes raises her price. Ann took part in the study. Did it break its privacy promise?$$,
         $$The promise is that results hardly depend on any one person's data. The link between smoking and illness is a fact about people in general, and it can affect Ann whether she joined or not.$$,
         'https://www.cis.upenn.edu/~aaroth/Papers/privacybook.pdf#page=10',
         ARRAY['privacy', 'differential-privacy']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as the study must have revealed that she smokes$$, false),
  (1, $$No, as the promise covers names and not findings$$, false),
  (2, $$No, the study would have found this without her too$$, true),
  (3, $$Yes, as she was harmed by what the study found$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-updates-leak', 'hard',
         $$In federated learning, devices share changes to the model and keep their raw data. Why is this alone not enough to keep the data private?$$,
         $$A change is computed from the data, so it carries traces of it. Attackers have rebuilt training examples from such changes, so extra protection such as added noise is needed.$$,
         'https://www.nist.gov/blogs/cybersecurity-insights/privacy-attacks-federated-learning',
         ARRAY['privacy', 'federated-learning']
  FROM topics WHERE slug = 'responsible-ai'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The finished model includes a full copy of the raw data$$, false),
  (1, $$The server needs the raw data to check that each change is right$$, false),
  (2, $$The changes can reveal details of the data behind them$$, true),
  (3, $$The devices have to share their raw data with one another$$, false)
) AS v(position, text, is_correct);
