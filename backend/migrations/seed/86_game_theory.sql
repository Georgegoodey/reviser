INSERT INTO topics (slug, title, path, description) VALUES ('game-theory', $$Game theory$$, ARRAY['Economics', 'Microeconomics'], $$How to reason about choices whose results depend on what others choose: dominant strategies, Nash equilibrium, mixed strategies, moves in turn and credible threats, repeated games, shared information, auctions, mechanism design, signalling, evolutionary stability, fair shares and stable matching.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'payoffs-cover-all-goals', 'easy',
         $$Ann passes up some money in a game, because this helps a friend she cares about. What should her payoffs in a correct model of the game measure?$$,
         $$Payoffs sum up everything the player cares about, which may include other people. Game theory does not assume that players want only money for themselves.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch06.pdf#page=5',
         ARRAY['payoffs', 'assumptions']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The money that she receives in each outcome$$, false),
  (1, $$The money that she and her friend receive in total$$, false),
  (2, $$How much she values each outcome as a whole$$, true),
  (3, $$How likely she thinks each outcome is$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dominant-strategy-meaning', 'easy',
         $$What makes one of a player's strategies strictly dominant?$$,
         $$A strictly dominant strategy wins against each alternative in every case, so she can choose it without guessing what the others will do.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch06.pdf#page=6',
         ARRAY['dominance', 'strategies']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is better for her than any other, if the others play their best$$, false),
  (1, $$It always gives her a higher payoff than the other players get$$, false),
  (2, $$It can lead to the highest payoff that she could get in the game$$, false),
  (3, $$It is better for her than any other, whatever the others do$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nash-equilibrium-meaning', 'easy',
         $$Each player in a game has chosen a strategy. What does it mean to say that these choices form a Nash equilibrium?$$,
         $$In a Nash equilibrium each strategy is a best response to all the others. It promises neither a fair result nor the best one for the group.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch06.pdf#page=14',
         ARRAY['nash-equilibrium', 'definitions']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No other set of choices gives the players more in total$$, false),
  (1, $$No player can gain by changing only their own strategy$$, true),
  (2, $$No group of players can gain by changing together$$, false),
  (3, $$Every player gets the same payoff as the others$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prisoners-dilemma-outcome', 'easy',
         $$In a prisoner's dilemma played once, each of two players gets more by defecting, whatever the other does. What happens if both care only about their own payoff?$$,
         $$Defecting is strictly dominant, so each player defects. Yet each would prefer the outcome in which both cooperate, so sensible choices by each can add up to a bad result for all.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch06.pdf#page=8',
         ARRAY['prisoners-dilemma', 'dominance']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both defect, and both do worse than if both had cooperated$$, true),
  (1, $$Both cooperate, as each does better when both cooperate$$, false),
  (2, $$One defects and one cooperates, as that pays the defector most$$, false),
  (3, $$Both defect, and this is the best result they could reach together$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'coordination-two-equilibria', 'easy',
         $$Two friends want to meet at one of two cafés, but cannot talk first. They care only about meeting, and like both cafés equally. What does Nash equilibrium tell them?$$,
         $$If one friend goes to a café, the other does best to go there too, and this holds for each café. A game with several equilibria needs something more, such as a habit or an obvious meeting place, to settle on one.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch06.pdf#page=15',
         ARRAY['coordination', 'multiple-equilibria']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is no equilibrium, as neither knows what the other will do$$, false),
  (1, $$Tossing a coin to pick a café is the only equilibrium$$, false),
  (2, $$Both cafés are equilibria, so it does not say which one to pick$$, true),
  (3, $$Any pair of choices is an equilibrium, as they like both equally$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-offer-backward-induction', 'easy',
         $$Ann proposes once how to split 100 coins. Ben accepts, or refuses so that both get nothing. Both care only about getting more coins, and both know this. What does backward induction predict?$$,
         $$Start with the last move: for Ben, even one coin beats nothing, so he accepts it. Ann foresees this and keeps the rest.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch12.pdf#page=15',
         ARRAY['bargaining', 'backward-induction']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Ann offers Ben half, as he would refuse any less$$, false),
  (1, $$Ann offers Ben most, as he has the last word$$, false),
  (2, $$Ben refuses a low offer, so that Ann must raise it$$, false),
  (3, $$Ann offers Ben one coin or none, and he accepts$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contribution-game', 'easy',
         $$Four farmers each decide once, in secret, whether to pay £10 for a shared project. Each payment raises the income of all four farms by £8 each. A farmer cares only about her own income. What should she do?$$,
         $$Her own £10 brings her back only £8, however many others pay, so not paying is dominant. If all four paid, each would get £32 for £10. This is the free rider problem.$$,
         'https://books.core-econ.org/the-economy/microeconomics/04-strategic-interactions-06-public-good-games.html#46-public-good-games-and-cooperation',
         ARRAY['public-goods', 'free-riding']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Pay, because her £10 brings the group £32$$, false),
  (1, $$Pay nothing, whatever she expects the others to do$$, true),
  (2, $$Pay only if she expects all the others to pay$$, false),
  (3, $$Pay only if she expects none of the others to pay$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stable-matching-meaning', 'easy',
         $$Students are matched one to one with supervisors, and everyone ranks the people on the other side. What does it mean for the matching to be stable?$$,
         $$A pair who both prefer each other would leave their partners, which would break the matching. Stability rules out such pairs, but it does not promise anyone a first choice.$$,
         'https://www.cs.cmu.edu/~sandholm/cs15-892F13/algorithmic-game-theory.pdf#page=276',
         ARRAY['matching', 'stability']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No student and supervisor both prefer each other to their own partners$$, true),
  (1, $$No two students would both be happier if they swapped their supervisors$$, false),
  (2, $$Every student is matched with one of their top choices$$, false),
  (3, $$No other matching would give more people their first choice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dominated-never-in-equilibrium', 'medium',
         $$A player's strategy is strictly dominated if some other strategy of hers does better against everything the others might do. Can she use a strictly dominated strategy in a Nash equilibrium?$$,
         $$In an equilibrium each strategy is a best response to the others. A strictly dominated strategy is never a best response, so it can be crossed out before looking for equilibria.$$,
         'https://www.masfoundations.org/mas.pdf#page=98',
         ARRAY['dominance', 'nash-equilibrium']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, if the others use dominated strategies too$$, false),
  (1, $$Yes, if the outcome is better for everyone$$, false),
  (2, $$No, unless the game has just one equilibrium$$, false),
  (3, $$No, because she could always gain by switching$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mixing-needs-indifference', 'medium',
         $$In a Nash equilibrium, a player chooses at random between two actions. What must be true of these two actions, given how the others play?$$,
         $$If one action paid more on average, she would do better to choose it every time. She is willing to mix only because the others' play makes her indifferent between the two.$$,
         'https://www.masfoundations.org/mas.pdf#page=82',
         ARRAY['mixed-strategies', 'indifference']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both give her the same expected payoff$$, true),
  (1, $$Both are chosen with the same probability$$, false),
  (2, $$One gives her more, but would be easy to predict$$, false),
  (3, $$Both give the other players the same payoff$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'second-price-truthful-bid', 'medium',
         $$In a sealed-bid second-price auction, the highest bidder wins and pays the second highest bid. You know what the item is worth to you. Why is it best to bid exactly that, whatever the others bid?$$,
         $$The price is set by the others' bids. Bidding higher only adds wins that cost more than the item is worth to you, and bidding lower only loses wins that would have been worth having.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch09.pdf#page=8',
         ARRAY['auctions', 'truthful-bidding']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Your bid shows the others your value, so they stop bidding$$, false),
  (1, $$Your bid decides whether you win, not what you pay if you do$$, true),
  (2, $$You are sure to win if you bid what the item is worth to you$$, false),
  (3, $$You would pay less by bidding lower, but the item might go to a rival$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'winners-curse', 'medium',
         $$An oil field is worth the same to every firm, but nobody knows how much. Many firms each make their own estimate, right on average, and bid that amount. The highest bid wins. What should the winner conclude?$$,
         $$The highest of many estimates tends to lie above the true worth. A careful bidder allows for this in advance and bids less than the estimate. The trap is known as the winner's curse.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch09.pdf#page=11',
         ARRAY['auctions', 'winners-curse']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its estimate is probably about right, as estimates are right on average$$, false),
  (1, $$Its estimate is probably too low, as the others know what they are doing$$, false),
  (2, $$Its estimate is probably too high, as it was the highest of them all$$, true),
  (3, $$Its estimate says nothing about the worth, as nobody knows the true figure$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signal-must-cost-the-bad-more', 'medium',
         $$Buyers cannot tell good cars from bad ones, but each seller knows. When can the offer of a free repair warranty show buyers that a car is good?$$,
         $$A signal separates the two kinds of seller only if it does not pay the bad ones to copy it. Bad cars need more repairs, so the promise costs their sellers more.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch22.pdf#page=29',
         ARRAY['signalling', 'asymmetric-information']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the offer costs all sellers about the same$$, false),
  (1, $$When the offer costs nothing to any of the sellers$$, false),
  (2, $$When buyers like cars with a warranty better than cars without$$, false),
  (3, $$When sellers of bad cars would find the offer too costly$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'commitment-by-losing-options', 'medium',
         $$In a game, can a player gain by openly removing one of her own options, in a way that cannot be undone?$$,
         $$Someone who chooses alone never gains from having fewer options. In a game, the others react to what they expect of her, and a real commitment can make a threat or promise believable.$$,
         'https://plato.stanford.edu/entries/game-theory/#Com',
         ARRAY['commitment', 'credibility']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because fewer options can never make anyone better off$$, false),
  (1, $$No, because rational opponents take no notice of it$$, false),
  (2, $$Yes, because it can change what the others choose to do$$, true),
  (3, $$Yes, but only if the option was one she would never have used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'known-last-round', 'medium',
         $$Two players repeat a prisoner's dilemma 100 times and add up their payoffs. It is common knowledge that both are rational and that there are exactly 100 rounds. Why does backward induction predict that they never cooperate?$$,
         $$Nothing follows the last round, so both defect there. Then nothing in round 99 can affect round 100, so both defect there as well, and so on back to the start.$$,
         'https://plato.stanford.edu/entries/prisoner-dilemma/#FiniIter',
         ARRAY['repeated-games', 'end-effects']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They will add up the payoffs and find that defecting pays more in total for both$$, false),
  (1, $$They will defect in the last round, so no earlier round can earn future goodwill$$, true),
  (2, $$They need far more than 100 rounds to learn that the other can be trusted$$, false),
  (3, $$They treat each round as new, since they cannot tell what the other did before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shapley-value-average', 'medium',
         $$Three partners who work together earn a joint profit. The Shapley value gives each of them a share. What is a partner's share?$$,
         $$What a partner adds often depends on who is already there, so every order counts equally. It is the only way to share out the whole profit that satisfies three simple conditions of fairness.$$,
         'https://www.masfoundations.org/mas.pdf#page=408',
         ARRAY['shapley-value', 'cooperative-games']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$What they add when they join, averaged over all orders of joining$$, true),
  (1, $$What they add when they join last, after the other two$$, false),
  (2, $$What they could earn by working alone, scaled up to use all the profit$$, false),
  (3, $$What is left when the other two have taken what they could earn as a pair$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'proposers-do-best', 'medium',
         $$Equal numbers of students and supervisors rank each other, with no ties. In deferred acceptance, students propose in order of preference, and supervisors hold on to the best proposal so far. What does each student get?$$,
         $$There can be several stable matchings, and the side that proposes gets the one that suits all its members best. If the supervisors proposed, the result would suit them best instead.$$,
         'https://www.masfoundations.org/mas.pdf#page=337',
         ARRAY['matching', 'deferred-acceptance']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first choice on their list, unless it is also another student's$$, false),
  (1, $$The worst partner that they have in any stable matching$$, false),
  (2, $$The same partner as if the supervisors had proposed instead$$, false),
  (3, $$The best partner that they have in any stable matching$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'empty-threat-equilibrium', 'hard',
         $$A shop says that if a rival opens nearby, it will cut prices so far that both lose money. Believing this, the rival stays away, which suits the shop best. If the rival did open, cutting prices would hurt the shop. Why is this a Nash equilibrium, but not a subgame perfect one?$$,
         $$A Nash equilibrium checks only that nobody gains by changing plan, given the other's plan. Subgame perfection also asks each plan to be a best response from every point of the game, even points that are never reached.$$,
         'https://www.masfoundations.org/mas.pdf#page=143',
         ARRAY['subgame-perfection', 'credibility']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The threat is never tested, but carrying it out would not be a best response$$, true),
  (1, $$The rival stays away, but opening would be its best response to the threat$$, false),
  (2, $$The threat works, but the shop would gain by taking it back at the start$$, false),
  (3, $$The two choices are best responses, but both would gain if the rival opened$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'defecting-still-an-equilibrium', 'hard',
         $$A prisoner's dilemma is repeated with no known last round, and both players care a lot about the future. Cooperation can now last in a Nash equilibrium. Is it still an equilibrium for both always to defect?$$,
         $$Repetition makes cooperation possible, not certain. Threats to punish defection can support many equilibria, but defecting for ever is still the best response to someone who does the same.$$,
         'https://saylordotorg.github.io/text_introduction-to-economic-analysis/s17-06-supergames.html#mcafee-ch16_s06_p11',
         ARRAY['repeated-games', 'multiple-equilibria']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, but only if the players cannot see what was done in earlier rounds$$, false),
  (1, $$No, as players who care about the future gain more by cooperating$$, false),
  (2, $$Yes, as nobody gains by cooperating with someone who always defects$$, true),
  (3, $$No, as a game that is repeated without end has only one equilibrium$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'own-payoff-moves-the-opponent', 'hard',
         $$Eve wins a coin if two hidden pennies match, and Odd wins one if they differ. Both play heads half the time. Now Eve is paid more for matching on heads, and nothing else changes. What happens in the new equilibrium?$$,
         $$Each player's mix must keep the other indifferent. Odd's payoffs are the same, so Eve's mix is too. Eve would now always choose heads, unless Odd played heads less often.$$,
         'https://saylordotorg.github.io/text_introduction-to-economic-analysis/s17-03-mixed-strategies.html#mcafee-ch16_s03_p06',
         ARRAY['mixed-strategies', 'indifference']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Eve plays heads more often, and Odd still plays it half the time$$, false),
  (1, $$Odd plays heads less often, and Eve still plays it half the time$$, true),
  (2, $$Eve plays heads more often, and Odd plays it less often$$, false),
  (3, $$Both still play heads half the time, but Eve wins more on average$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'announcement-of-a-known-fact', 'hard',
         $$Each student in a class has found out privately that the teacher will be late. Then one of them says so aloud to the whole class. What does this add?$$,
         $$The fact was already known to all, but nobody could be sure that the others knew it. An open announcement makes it common knowledge, which can change what people do when they must act together.$$,
         'https://plato.stanford.edu/entries/common-knowledge/#preamble',
         ARRAY['common-knowledge', 'information']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, because everyone in the class already knew the fact$$, false),
  (1, $$Everyone now knows the fact, which some may only have guessed$$, false),
  (2, $$Everyone now knows that it is safe to act as if the fact were true$$, false),
  (3, $$Everyone now knows that everyone knows it, and so on without end$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'revelation-principle', 'hard',
         $$A designer wants rules, such as those of an auction, that lead to a chosen result when people act on their private information in equilibrium. What does the revelation principle let her do?$$,
         $$If any rules reach the result, she can build the players' own strategies into new rules that do the scheming for them, so that nobody gains by lying. The principle does not say that every result can be reached.$$,
         'https://www.masfoundations.org/mas.pdf#page=298',
         ARRAY['mechanism-design', 'revelation-principle']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reach any result she likes, as long as people are asked for their information$$, false),
  (1, $$Look only at rules that ask for the information and make honesty an equilibrium$$, true),
  (2, $$Assume that people will be honest, whatever rules she chooses for them$$, false),
  (3, $$Ignore private information, as it comes out in the end under any rules$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'revenue-equivalence-reason', 'hard',
         $$Risk-neutral bidders have independent private values from the same distribution, and in each auction all follow the same equilibrium strategy. A second-price auction charges the winner only the second highest bid. Why does the seller expect as much as when the winner pays her own bid?$$,
         $$With the winner's own bid as the price, bidders bid below their values to leave themselves a gain. Under these assumptions, the two effects cancel exactly on average.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch09.pdf#page=17',
         ARRAY['auctions', 'revenue-equivalence']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Bidders who pay the second bid make up for it by bidding too much$$, false),
  (1, $$The two highest bids are nearly equal once there are several bidders$$, false),
  (2, $$Bidders who must pay their own bid make up for it by bidding less$$, true),
  (3, $$The bidder with the highest value wins only in a second-price auction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'evolutionary-stability', 'hard',
         $$Almost everyone in a population plays strategy `S`. A few newcomers play `T`, which does exactly as well against `S` as `S` does. What must hold for `S` to be evolutionarily stable against `T`?$$,
         $$Almost all meetings are with `S`, and there the two strategies tie. The rare meetings with `T` decide which does better on average, so compare how each strategy fares against `T`.$$,
         'https://www.masfoundations.org/mas.pdf#page=248',
         ARRAY['evolutionary-stability', 'nash-equilibrium']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`S` does better against `T` than `T` does against itself$$, true),
  (1, $$`S` does better against itself than it does against `T`$$, false),
  (2, $$`T` does better against itself than `S` does against `T`$$, false),
  (3, $$`T` does worse against itself than it does against `S`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'minimax-announced-mix', 'hard',
         $$In a finite two-player zero-sum game, one player must announce the probabilities of her mixed strategy before the other chooses. Her actual move stays hidden. What does the minimax theorem say about this?$$,
         $$The most she can guarantee when her mix is known equals her payoff in equilibrium. A bad mix could still be exploited, and so could revealing the move itself.$$,
         'https://www.cs.cmu.edu/~sandholm/cs15-892F13/algorithmic-game-theory.pdf#page=38',
         ARRAY['zero-sum', 'minimax-theorem']
  FROM topics WHERE slug = 'game-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It always costs her something, as the rival can adapt$$, false),
  (1, $$It costs her nothing, whichever mix she announces$$, false),
  (2, $$It is an advantage, as the rival must react to her$$, false),
  (3, $$It costs her nothing, if she announces her best mix$$, true)
) AS v(position, text, is_correct);
