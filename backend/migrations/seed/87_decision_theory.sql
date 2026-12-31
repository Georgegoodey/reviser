INSERT INTO topics (slug, title, path, description) VALUES ('decision-theory', $$Decision theory: choice under uncertainty$$, ARRAY['Economics', 'Microeconomics'], $$How to choose well when you cannot be sure what will happen: expected utility and its axioms, attitudes to risk, insurance, sunk and opportunity costs, the value of waiting and of information, rules for unknown probabilities, choices over time, group choice, and rewards for honest forecasts.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'expected-utility-comparison', 'easy',
         $$Someone who follows expected utility theory must choose between gambles for money. Which number does she work out for each gamble?$$,
         $$She first asks how much each outcome is worth to her, and only then takes the average. This lets the theory describe people who dislike risk, which average money cannot do.$$,
         'https://faculty.econ.ucdavis.edu/faculty/bonanno/PDF/DM_book.pdf#page=77',
         ARRAY['expected-utility', 'definitions']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The utility that she would get from the average amount of money$$, false),
  (1, $$The average of the utilities, weighted by their probabilities$$, true),
  (2, $$The average amount of money, weighted by the probabilities$$, false),
  (3, $$The utility of the outcome that is most likely$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sunk-cost-ignored', 'easy',
         $$You paid £8 for a film and cannot get it back. After 30 minutes, you find the film dreadful. What should decide whether you stay?$$,
         $$The £8 is a sunk cost: it is gone whether you stay or leave, so it cannot favour either choice. Only what still depends on your choice matters.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/2-1-how-individuals-make-choices-based-on-their-budget-constraint#fs-idm151708912',
         ARRAY['sunk-cost', 'choice']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether leaving now would waste the £8$$, false),
  (1, $$Whether you have seen enough of the film to be worth £8$$, false),
  (2, $$Whether you would enjoy the next hour more elsewhere$$, true),
  (3, $$Whether £8 is a large part of what you can spend this week$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'opportunity-cost-best-alternative', 'easy',
         $$You can do only one thing on Saturday: work, which is worth £100 to you, garden, worth £70, or hike. What is the opportunity cost of the hike?$$,
         $$Opportunity cost is the value of the next best alternative. You could not have both worked and gardened, so the two values are not added together.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/2-1-how-individuals-make-choices-based-on-their-budget-constraint#fs-idm94573472',
         ARRAY['opportunity-cost', 'choice']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$£100, the value of the best thing that you give up$$, true),
  (1, $$£170, the value of all the things that you give up$$, false),
  (2, $$£70, the value of the thing you would miss least$$, false),
  (3, $$£30, the gap between the two things that you give up$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'risk-premium-meaning', 'easy',
         $$Mia is just as happy with £40 for sure as with a coin toss that pays £100 or nothing. What is her risk premium for the toss?$$,
         $$The toss pays £50 on average, and its certainty equivalent for Mia is £40. The gap between the two is the risk premium, which is above zero for anyone who is averse to risk.$$,
         'https://saylordotorg.github.io/text_introduction-to-economic-analysis/s14-04-risk-aversion.html#mcafee-ch13_s04_p11',
         ARRAY['risk-aversion', 'certainty-equivalent']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$£40, the sure amount that she values as highly as the toss$$, false),
  (1, $$£50, the average amount that the toss would pay her$$, false),
  (2, $$£60, the extra amount that she would get by winning the toss$$, false),
  (3, $$£10, the average gain she would give up to avoid the risk$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'completeness-axiom', 'easy',
         $$Expected utility theory assumes that a person's preferences are complete. What does this mean?$$,
         $$For any two options, she prefers the first, prefers the second, or is indifferent. Being indifferent is a comparison; being unable to compare them is not.$$,
         'https://plato.stanford.edu/entries/decision-theory/#axiom1',
         ARRAY['axioms', 'preferences']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$She can compare any two options, though she may rank them as equal$$, true),
  (1, $$She can compare any two options, and never ranks them as equal$$, false),
  (2, $$She has thought of every option that is open to her before she chooses$$, false),
  (3, $$She must prefer A to C if she prefers A to B and B to C$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'risk-versus-uncertainty', 'easy',
         $$Decision theorists set choice under risk apart from choice under uncertainty. What is the difference?$$,
         $$A bet on a fair die is a choice under risk. If you do not know how the die is weighted, the same bet is a choice under uncertainty.$$,
         'https://plato.stanford.edu/entries/risk/#Epis',
         ARRAY['risk', 'ambiguity']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Under risk, at least one of the outcomes is a loss$$, false),
  (1, $$Under risk, you know the probabilities of the outcomes$$, true),
  (2, $$Under risk, you know which outcome will happen$$, false),
  (3, $$Under risk, the outcomes depend on what other people choose$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'maximin-rule', 'easy',
         $$You choose between several actions by the maximin rule. Which action do you take?$$,
         $$Maximin looks only at the worst case of each action and needs no probabilities. That makes it very cautious: it can turn down a likely large gain to avoid a slightly worse worst case.$$,
         'https://faculty.econ.ucdavis.edu/faculty/bonanno/PDF/DM_book.pdf#page=36',
         ARRAY['maximin', 'uncertainty']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The one whose best possible outcome is better than the best of the others$$, false),
  (1, $$The one whose average outcome is the best if all outcomes are equally likely$$, false),
  (2, $$The one whose worst possible outcome is better than the worst of the others$$, true),
  (3, $$The one that has the smallest chance of leading to a bad outcome$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dominance-needs-no-probabilities', 'easy',
         $$Whatever happens, action A gives you a better result than action B. Your choice does not affect what happens, and you have no idea how likely each event is. What follows?$$,
         $$A strictly dominates B, since it wins in every case. Any weighting of the cases by probabilities then also favours A, so you do not need to know them.$$,
         'https://faculty.econ.ucdavis.edu/faculty/bonanno/PDF/DM_book.pdf#page=35',
         ARRAY['dominance', 'uncertainty']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A is the better choice only if the events are equally likely$$, false),
  (1, $$A is the better choice only if you do not mind taking risks$$, false),
  (2, $$Nothing, as you cannot compare them without probabilities$$, false),
  (3, $$A is the better choice, whatever the probabilities are$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fair-insurance-full-cover', 'medium',
         $$A risk-averse person who maximises expected utility can insure any part of a possible loss. The price of cover is exactly what the insurer expects to pay out. How much of the loss does she insure?$$,
         $$At this price her average wealth is the same with or without cover, so she simply takes the choice with no risk. If the price were higher, she would have to weigh cost against safety.$$,
         'https://web.stanford.edu/~jdlevin/Econ%20202/Uncertainty.pdf#page=22',
         ARRAY['insurance', 'risk-aversion']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$None of it, as cover brings no gain on average$$, false),
  (1, $$Part of it, as keeping some of the risk is always worthwhile$$, false),
  (2, $$All of it, as this removes the risk at no average cost$$, true),
  (3, $$All or part of it, as this depends on how risk averse she is$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'money-pump', 'medium',
         $$Sam prefers A to B, B to C and C to A. He will always pay a little to swap what he holds for something that he prefers. What can go wrong for him?$$,
         $$Each swap looks like a gain to him, yet a full circle leaves him with the same thing and less money. This money pump is a well-known argument for transitive preferences.$$,
         'https://plato.stanford.edu/entries/decision-theory/#axiom2',
         ARRAY['transitivity', 'money-pump']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$He can pay for one swap, and then finds nothing else that he prefers$$, false),
  (1, $$He can never say which of two options he prefers, so he never swaps$$, false),
  (2, $$He can end up with his least preferred option of the three$$, false),
  (3, $$He can pay for a round of swaps and end up with what he had at first$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'diversification-independent', 'medium',
         $$Two investments have the same average return and the same variance, and their returns are independent. You put half your money in each, instead of all of it in one. What changes?$$,
         $$Good and bad luck partly cancel out. The average of two independent returns has the same mean as each of them, but only half the variance.$$,
         'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=939',
         ARRAY['diversification', 'variance']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The variance and the average of your return both fall$$, false),
  (1, $$The variance of your return falls, and its average is the same$$, true),
  (2, $$The variance of your return stays the same, and its average rises$$, false),
  (3, $$Nothing changes, as the two investments are equally good$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'option-to-wait', 'medium',
         $$A project cannot be undone once it starts, and today it promises a small gain on average. Waiting a year costs little and will show how large demand is. Why might it be better to wait?$$,
         $$Starting now uses up the option to learn first, and that option has value. So a small average gain may not be enough to justify a step that cannot be undone.$$,
         'https://web.mit.edu/rpindyck/www/Courses/RO_P1_Handout%20Slides.pdf#page=12',
         ARRAY['option-value', 'irreversibility']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$You could still start then, but only if the news is good$$, true),
  (1, $$You could be sure of making a gain if you started a year later$$, false),
  (2, $$You should never do what cannot be undone while anything is unknown$$, false),
  (3, $$You would find that demand is higher than you now expect it to be$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'preference-reversal', 'medium',
         $$Tom would rather have £110 in 31 days than £100 in 30 days. Thirty days later, though nothing else has changed, he takes £100 at once rather than £110 the next day. What does this show?$$,
         $$The two rewards and the gap between them are the same, so only their nearness has changed. Giving extra weight to what is immediate, as in hyperbolic discounting, produces such reversals.$$,
         'https://plato.stanford.edu/entries/dynamic-choice/#TimeBiasPref',
         ARRAY['discounting', 'time-consistency']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$His ranking comes from discounting each day of delay by the same share$$, false),
  (1, $$His ranking of the same two rewards depends on how near they are$$, true),
  (2, $$His ranking shows that he prefers less money to more money$$, false),
  (3, $$His ranking comes from a fear that the later sum may not be paid$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'majority-cycle', 'medium',
         $$Three voters each rank options A, B and C from best to worst, without ties. The group then votes on two options at a time, and the majority wins. What can happen?$$,
         $$If the rankings are ABC, BCA and CAB, each option loses one vote by two to one. Every voter is consistent, but the majority as a group goes round in a circle.$$,
         'https://plato.stanford.edu/entries/voting-methods/#CondPara',
         ARRAY['voting', 'condorcet']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two options get the same number of votes, so that neither of them wins$$, false),
  (1, $$A beats B and B beats C, and A must then beat C as well$$, false),
  (2, $$The option with the fewest first places can never win either of its votes$$, false),
  (3, $$A beats B, B beats C and C beats A, so that every option loses a vote$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hint-worth-at-most-certainty', 'medium',
         $$For a decision that you face, you would pay at most £400 to know for certain what will happen. A survey would give you only a hint, and costs £500. Should you buy it to help you decide?$$,
         $$If you knew for certain what will happen, you could do at least as well as with any hint. The value of perfect information is therefore a quick upper limit on what any research is worth.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch12.S4.html#p6',
         ARRAY['value-of-information', 'limits']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, since a hint cannot be worth more to you than certainty$$, true),
  (1, $$Yes, if there is a good chance that it changes your decision$$, false),
  (2, $$Yes, if you are so averse to risk that any hint would help$$, false),
  (3, $$No, since only certain knowledge can be worth paying for$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'st-petersburg-log-utility', 'medium',
         $$A prize starts at £2 and doubles for each tail that a fair coin shows before its first head. The average prize is infinite, yet few people would pay even £50 to play. How can expected utility theory explain this?$$,
         $$If utility grows like the logarithm of money, the huge but unlikely prizes add very little. The game is then worth only a modest sum to the player.$$,
         'https://plato.stanford.edu/entries/paradox-stpetersburg/#HistStPetePara',
         ARRAY['expected-utility', 'st-petersburg']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each extra toss is less likely, so the average prize is finite after all$$, false),
  (1, $$Very unlikely prizes count as impossible, so they add no utility at all$$, false),
  (2, $$If each extra pound adds less and less utility, the average utility can be finite$$, true),
  (3, $$People cannot work out an infinite average, so the theory does not apply$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'look-before-you-leap', 'medium',
         $$You see 100 offers one by one, in random order, and must take or refuse each at once. You can compare an offer only with those before it, and want the best chance of getting the very best one. Why refuse the first few, however good they look?$$,
         $$At the start you cannot tell a good offer from a poor one. Looking for too long has a cost as well, as the best one may go by, so the best rule stops looking after about 37 offers and takes the next one that beats them all.$$,
         'https://www.math.ucla.edu/~tom/Stopping/sr2.pdf#page=3',
         ARRAY['optimal-stopping', 'learning']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They show you what counts as a good offer among the rest$$, true),
  (1, $$They are likely to be worse than the offers that come at the end$$, false),
  (2, $$They cannot include the best offer of them all$$, false),
  (3, $$They must be refused, since each refusal raises your chance of success$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'utility-has-no-zero', 'hard',
         $$Lea maximises expected utility. On one scale that describes all her choices, tea has utility 10 and coffee has 20. Does she like coffee twice as much as tea?$$,
         $$Both the zero and the unit of such a scale are free choices, as with temperature. Comparing gaps does make sense: one gap in utility can be twice another on every valid scale.$$,
         'https://plato.stanford.edu/entries/decision-theory/#CarUti',
         ARRAY['utility', 'scales']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$We cannot say, as her utilities show only which of two things she prefers$$, false),
  (1, $$We cannot say, as adding 100 to every utility would describe the same choices$$, true),
  (2, $$Yes, as the scale also has to describe how she chooses between gambles$$, false),
  (3, $$Yes, as long as no outcome has a utility below zero on the same scale$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'continuity-axiom', 'hard',
         $$What does the continuity axiom of expected utility theory rule out?$$,
         $$The axiom says that a bad enough outcome can always be offset by making it unlikely enough. People accept tiny risks of death for small gains, such as when they cross a road.$$,
         'https://plato.stanford.edu/entries/decision-theory/#axiom3',
         ARRAY['axioms', 'continuity']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An outcome so bad that its utility is less than zero$$, false),
  (1, $$A sure gain being preferred to a gamble that pays more on average$$, false),
  (2, $$An outcome so bad that no gain is worth even a tiny chance of it$$, true),
  (3, $$A small rise in a prize leading a person to switch between two gambles$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'allais-common-part', 'hard',
         $$Two gambles give the same prize in 89% of cases and differ only in the other 11%. Many people's choice between them changes when the shared prize changes from £1m to nothing (the Allais paradox). Why does this break expected utility theory?$$,
         $$Whatever the shared prize is, it adds the same expected utility to both gambles, so it cancels out when you compare them. This is the independence axiom at work.$$,
         'https://plato.stanford.edu/entries/rationality-normative-utility/#CouInvInd',
         ARRAY['allais', 'independence-axiom']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The shared prize is the likeliest one, so it should decide the choice$$, false),
  (1, $$The choice should always go to the gamble with the higher average prize$$, false),
  (2, $$The change shows an aversion to risk, which the theory does not allow$$, false),
  (3, $$The shared prize adds the same to both, so it should not affect the choice$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ellsberg-no-single-probability', 'hard',
         $$An urn holds red, black and yellow balls. For the same prize, Kay would rather bet on "red" than on "black", but rather on "black or yellow" than on "red or yellow". Why can no set of probabilities explain both choices?$$,
         $$With equal prizes, the better bet is the likelier one, and yellow is in both options of the second choice. Many people choose like this when they know the number of red balls but not of black ones (the Ellsberg paradox).$$,
         'https://plato.stanford.edu/entries/imprecise-probabilities/#EllDec',
         ARRAY['ellsberg', 'ambiguity']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first choice needs black to be less likely than red, but the second more likely$$, true),
  (1, $$The chance of black is not known, so she cannot have a probability in mind for it$$, false),
  (2, $$The first choice avoids risk and the second seeks it, though the prize is the same$$, false),
  (3, $$The three colours must be equally likely, so she should not mind which one she picks$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regret-depends-on-the-menu', 'hard',
         $$An action's regret is how much worse it does than the best action available in the same event. Dan picks the action whose largest regret is smallest: A, and not B or C. Then C is ruled out. What can happen?$$,
         $$C may have been the best action in some event. Without it, regret in that event is measured from a lower mark, which can change whose largest regret is the smallest.$$,
         'https://brian.weatherson.org/DTBook-15.pdf#page=17',
         ARRAY['regret', 'irrelevant-alternatives']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$He must still pick A, as its results are the same$$, false),
  (1, $$He must still pick A, as C was not his choice anyway$$, false),
  (2, $$He may now pick B, as the regrets of A and B can change$$, true),
  (3, $$He may now pick B, but only if his probabilities change$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exponential-discounting-consistent', 'hard',
         $$With exponential discounting, each day of delay cuts the value of a reward by the same percentage. Why does this keep a person's plans from changing merely because time passes?$$,
         $$Multiplying every value by the same factor never changes which plan is best. With other kinds of discounting, near rewards can gain faster than distant ones, and plans may be dropped.$$,
         'https://faculty.econ.ucdavis.edu/faculty/bonanno/PDF/DM_book.pdf#page=233',
         ARRAY['discounting', 'time-consistency']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each day that passes leaves the value of all future rewards as it was$$, false),
  (1, $$Each day that passes raises the value of the nearest reward by the most$$, false),
  (2, $$Each day that passes makes the later rewards matter as much as the earlier ones$$, false),
  (3, $$Each day that passes raises the value of all future rewards by the same factor$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'arrow-what-it-shows', 'hard',
         $$A rule turns any set of voters' rankings of three or more options into a group ranking. It follows unanimous wishes, compares two options only by how voters rank those two, and gives no single voter the power to dictate. What does Arrow's theorem say about it?$$,
         $$With three or more options, no rule meets all these conditions and always gives a complete ranking without cycles. The theorem does not say that every vote goes wrong, or which condition to give up.$$,
         'https://plato.stanford.edu/entries/arrows-theorem/#HarInc',
         ARRAY['arrow', 'voting']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gives a cycle whenever voters disagree$$, false),
  (1, $$It fails to give a consistent ranking for some votes$$, true),
  (2, $$It gives a consistent ranking only if there are enough voters$$, false),
  (3, $$It gives a consistent ranking, but the voters gain by lying$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'improper-score-exaggeration', 'hard',
         $$A forecaster gets as many points as the percentage that she gave to what then happens: rain or no rain. She believes that rain has a 70% chance. Which forecast of rain gives her the most points on average?$$,
         $$Forecasting 100% earns 70 points on average, while the honest 70% earns only 58. A proper scoring rule is built so that honesty gives the best average; this one is not proper.$$,
         'https://sites.stat.washington.edu/raftery/Research/PDF/Gneiting2007jasa.pdf#page=8',
         ARRAY['scoring-rules', 'honesty']
  FROM topics WHERE slug = 'decision-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$100%, because rain is the more likely outcome$$, true),
  (1, $$70%, because her honest belief must score best$$, false),
  (2, $$50%, because it is sure to score some$$, false),
  (3, $$85%, because it balances honesty against boldness$$, false)
) AS v(position, text, is_correct);
