INSERT INTO topics (slug, title, path, description) VALUES ('markets-incentives', $$Markets and incentives$$, ARRAY['Economics', 'Microeconomics'], $$How prices and incentives shape what people do: supply and demand, elasticity, taxes, gains from trade, costs and entry, monopoly and price discrimination, side effects on others, public goods and shared resources, hidden information, pay for performance, and what economists mean by efficiency.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'movement-or-shift', 'easy',
         $$Which of these moves buyers along their demand curve for tea, instead of shifting the whole curve?$$,
         $$A demand curve shows how much people would buy at each price of tea, with everything else held fixed. Only a change in the price of tea moves them along it; the other changes give a new curve.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/3-2-shifts-in-demand-and-supply-for-goods-and-services#fs-idm99811792',
         ARRAY['demand', 'substitutes']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A fall in the price of coffee, which many drink instead of tea$$, false),
  (1, $$A rise in the incomes of people who drink tea$$, false),
  (2, $$A fall in the price of tea after a good harvest$$, true),
  (3, $$A rise in the number of people who drink tea$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'revenue-shows-elasticity', 'easy',
         $$A firm raises its price by 10%. Fewer units are sold, but its total revenue goes up. What does this show about demand over this price range, other things equal?$$,
         $$Revenue is price times quantity. It rises with the price only when the percentage fall in quantity is smaller than the percentage rise in price, which is what inelastic means.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/5-3-elasticity-and-pricing#fs-idm63219632',
         ARRAY['elasticity', 'revenue']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is elastic: sales fell by more than 10%$$, false),
  (1, $$It is perfectly elastic: sales fell to nothing$$, false),
  (2, $$It is of unit elasticity: sales fell by about 10%$$, false),
  (3, $$It is inelastic: sales fell by less than 10%$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'consumer-surplus-meaning', 'easy',
         $$Rosa would pay up to £30 for a ticket, and buys it for £20. It cost the seller £5 to provide. How large is Rosa's consumer surplus?$$,
         $$Consumer surplus is what the buyer gains from the deal. The seller gains the other £15, and the two together make up the full £25 that the trade creates.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/3-5-demand-supply-and-efficiency#fs-idp97392880',
         ARRAY['consumer-surplus', 'definitions']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$£15, the price less the cost to the seller$$, false),
  (1, $$£10, the most she would pay less the price$$, true),
  (2, $$£25, the most she would pay less the cost$$, false),
  (3, $$£30, the most that she would have paid$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'negative-externality-example', 'easy',
         $$Which of these is an example of a negative externality?$$,
         $$An externality falls on people who are not part of the deal and are not paid for it. The other costs fall on the factory itself, so it takes them into account.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/12-1-the-economics-of-pollution#fs-idm158889968',
         ARRAY['externalities', 'definitions']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Smoke from a factory makes its neighbours ill$$, true),
  (1, $$A factory has to pay its workers more than before$$, false),
  (2, $$A factory loses money on a product nobody wants$$, false),
  (3, $$A factory buys a machine that soon breaks down$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'public-good-meaning', 'easy',
         $$Economists call street lighting a public good. Which two features make it one?$$,
         $$Public goods are non-excludable and non-rival. The term is about the good itself and not about who supplies it, so a state may also supply goods that are not public in this sense.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/13-3-public-goods#fs-idp78309232',
         ARRAY['public-goods', 'definitions']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is paid for by the state, and everyone who lives nearby pays towards its cost$$, false),
  (1, $$It is hard to keep anyone from using it, and one person's use leaves no less for others$$, true),
  (2, $$It is something that everyone needs, and nobody could afford to buy it alone$$, false),
  (3, $$It is free for anyone to use, but it gets worse as more people come to use it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ceiling-below-equilibrium', 'easy',
         $$In a competitive market, the law sets a highest price that is below the equilibrium price. What follows, other things equal?$$,
         $$The low price draws in buyers but makes selling less attractive, so there is a shortage. A ceiling above the equilibrium price would change nothing.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/3-4-price-ceilings-and-price-floors#fs-idm61612032',
         ARRAY['price-ceilings', 'shortage']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$More is offered for sale than people want to buy$$, false),
  (1, $$More is bought and sold than before the law$$, false),
  (2, $$People want to buy more than is offered for sale$$, true),
  (3, $$Nothing, as a price limit works only above equilibrium$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'network-effect-meaning', 'easy',
         $$What does it mean to say that a messaging service has a network effect?$$,
         $$The number of other users is part of what you get. This differs from economies of scale, in which a larger output lowers the cost for each unit.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch17.pdf#page=1',
         ARRAY['network-effects', 'definitions']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It costs less to run for each user when more people use it$$, false),
  (1, $$It spreads quickly because its users tell their friends about it$$, false),
  (2, $$It becomes slower for each user when more people use it$$, false),
  (3, $$It is worth more to each user when more other people use it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'moral-hazard-example', 'easy',
         $$Which of these is an example of moral hazard?$$,
         $$Moral hazard is a change in behaviour once someone else bears part of the cost. When people who already face a higher risk are keener to buy, that is adverse selection.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/16-2-insurance-and-imperfect-information#fs-idm44251424',
         ARRAY['moral-hazard', 'insurance']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A driver takes less care because the insurer would pay for a crash$$, true),
  (1, $$A driver who expects to crash is the keenest to buy insurance$$, false),
  (2, $$A driver pays more for insurance after having two crashes$$, false),
  (3, $$A driver lies about past crashes in order to pay less$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'comparative-advantage-when-worse-at-both', 'medium',
         $$In a day, Ana can make 6 chairs or 6 tables, and Ben can make 2 chairs or 1 table. Ana is better at both. How can they still make more in total by sharing out the work?$$,
         $$What counts is what each gives up. A chair costs Ana a whole table but Ben only half a table, so he has the comparative advantage in chairs, although he is slower at making them.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/19-2-what-happens-when-a-country-has-an-absolute-advantage-in-all-goods#fs-idm95724912',
         ARRAY['comparative-advantage', 'trade']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Ben makes tables, as each one costs him two chairs$$, false),
  (1, $$Ana makes both, as she is quicker at each of them$$, false),
  (2, $$They cannot, as Ben is slower at each of them$$, false),
  (3, $$Ben makes chairs, as each one costs him only half a table$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tax-falls-on-the-inelastic-side', 'medium',
         $$Sellers in a competitive market must pay a new tax on each unit that they sell. Buyers hardly change how much they buy when the price changes, but sellers respond strongly. Who bears most of the tax?$$,
         $$The burden falls mainly on the side that is less able or willing to change its behaviour. Handing over the money and bearing the cost are two different things.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/5-3-elasticity-and-pricing#eip-id1232013',
         ARRAY['tax-incidence', 'elasticity']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Buyers, as the price they pay rises by most of the tax$$, true),
  (1, $$Sellers, as they are the ones who must pay the tax over$$, false),
  (2, $$Sellers, as they respond the most when the price changes$$, false),
  (3, $$Neither, as a tax on trade is always shared out equally$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monopoly-marginal-revenue', 'medium',
         $$A monopolist charges every buyer the same price, and must lower it to sell one more unit. Why does this unit add less to revenue than the price it sells for?$$,
         $$Revenue gains the price of the extra unit but loses the price cut on all the others. So the monopolist stops at a smaller output than the one at which price equals marginal cost.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/9-2-how-a-profit-maximizing-monopoly-chooses-output-and-price#fs-idm175969536',
         ARRAY['monopoly', 'marginal-revenue']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The extra unit costs more to make than the units before it$$, false),
  (1, $$The people who buy the extra unit will buy less later on$$, false),
  (2, $$All the units it would have sold anyway now sell for less$$, true),
  (3, $$The price of the extra unit has to cover some fixed costs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deadweight-loss-meaning', 'medium',
         $$A tax on a good in a competitive market leads to fewer sales. The good has no side effects on others. What is the deadweight loss of the tax?$$,
         $$Tax money is not lost: it passes from traders to the state. What is lost to everyone is the benefit of deals that both sides would have liked to make, had there been no tax.$$,
         'https://saylordotorg.github.io/text_introduction-to-economic-analysis/s06-01-effects-of-taxes.html#mcafee-ch05_s01_p08',
         ARRAY['deadweight-loss', 'efficiency']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The money that buyers and sellers pay in tax$$, false),
  (1, $$The gains from the trades that no longer take place$$, true),
  (2, $$The gains that pass from the sellers to the buyers$$, false),
  (3, $$The rise in price on the units that are still sold$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adverse-selection-drives-out-quality', 'medium',
         $$Buyers cannot tell good used cars from bad ones, so they offer one price, based on the average quality they expect. Each owner knows how good their own car is. Why may the good cars disappear from the market?$$,
         $$When owners of good cars hold back, the average quality falls, and buyers then offer still less. In the worst case, only the poorest cars are left for sale.$$,
         'https://www.cs.cornell.edu/home/kleinber/networks-book/networks-book-ch22.pdf#page=22',
         ARRAY['adverse-selection', 'asymmetric-information']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Their owners will not sell at a price that the bad cars hold down$$, true),
  (1, $$Their owners take less care of them, as buyers cannot see the difference$$, false),
  (2, $$Buyers prefer the bad cars, as these are sold at a lower price$$, false),
  (3, $$Buyers soon learn which cars are good, and buy those first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shared-resource-overused', 'medium',
         $$Anyone may fish in a lake, and each fish caught leaves fewer for the others. Each person thinks only of their own gain. Why is too much fish caught?$$,
         $$The fall in the stock is a cost that is spread over everyone who fishes. People may understand this fully and still overfish, unless they can agree on limits and keep to them.$$,
         'https://books.core-econ.org/the-economy/microeconomics/10-market-successes-failures-07-open-access-shared-resources.html#open-access-environmental-resources',
         ARRAY['common-resources', 'externalities']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each hopes that a large catch will drive the others away$$, false),
  (1, $$Each fails to see that the number of fish in the lake is falling$$, false),
  (2, $$Each would lose nothing by agreeing to catch no fish at all$$, false),
  (3, $$Each gets all of the extra catch, but bears only part of its cost$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'marginal-not-average-cost', 'medium',
         $$A firm makes cups at an average cost of £8, and could make one more for an extra £5. A new customer offers £6 for one cup. The order would not affect other sales. Does it raise the firm's profit?$$,
         $$The average includes costs that the firm has to pay with or without this order. The decision turns on marginal cost: £6 comes in and £5 goes out, so profit is £1 higher.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/8-2-how-perfectly-competitive-firms-make-output-decisions#ch08mod02_p13',
         ARRAY['marginal-cost', 'average-cost']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, as £6 is less than what a cup costs on average$$, false),
  (1, $$No, as the other cups must now be sold at a loss$$, false),
  (2, $$Yes, as £6 is more than what the extra cup costs to make$$, true),
  (3, $$Yes, but only if the average cost falls below £6$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-economic-profit', 'medium',
         $$In a competitive market that firms are free to enter and leave, economic profit is zero in the long run. Why do firms stay in such a market?$$,
         $$Economic profit also subtracts the best alternative use of the owners' time and money. At zero they do just as well as they could elsewhere, and their accounts can still show a profit.$$,
         'https://saylordotorg.github.io/text_principles-of-microeconomics-v2.0/s12-03-perfect-competition-in-the-lon.html#rittenberg-ch09_s04_s01',
         ARRAY['entry', 'economic-profit']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Their income covers only the wage bill, but they would lose more by leaving$$, false),
  (1, $$Their income covers all costs, including what owners could earn elsewhere$$, true),
  (2, $$They expect to make a real profit once enough of their rivals have left$$, false),
  (3, $$They make no profit in their accounts, but they can still pay their debts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'price-carries-information', 'medium',
         $$Frost ruins part of the world's coffee crop. Most coffee drinkers never hear about it, yet they drink less coffee. How does a competitive market bring this about?$$,
         $$A price sums up what is known about scarcity, wherever that knowledge sits. Each person only has to react to the price, and need not know what caused it.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/4-3-the-market-system-as-an-efficient-mechanism-for-information#fs-idp42258080',
         ARRAY['prices', 'information']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The price rises, and this tells people to use less without saying why$$, true),
  (1, $$The price stays the same until the news of the frost reaches the drinkers$$, false),
  (2, $$The price rises, because people want more coffee than before the frost$$, false),
  (3, $$The price rises only if sellers agree among themselves to share the loss$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'coase-bargaining', 'hard',
         $$A factory's noise is worth £500 to its owner and does £300 of harm to its only neighbour. Both know this, can bargain at no cost and make any deal that helps both. The legal right to decide passes from the factory to the neighbour, and the sums stay the same. What happens?$$,
         $$Any payment between £300 and £500 leaves both better off, so they make a deal. The right decides who pays, not whether the noise goes on. With many people or costly bargaining, this may fail.$$,
         'https://books.core-econ.org/the-economy/microeconomics/10-market-successes-failures-03-bargaining-property-rights.html#the-allocation-of-property-rights-efficiency-and-equity',
         ARRAY['coase', 'bargaining']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The noise stops, as the neighbour now has the right to forbid it$$, false),
  (1, $$The noise goes on, but the factory now has to pay the neighbour$$, true),
  (2, $$The noise goes on, but the neighbour now has to pay the factory$$, false),
  (3, $$The noise goes on, and no money passes between the two of them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bonus-on-one-of-two-tasks', 'hard',
         $$A teacher's time is split between two aims that matter equally. One is easy to measure and the other is not. Why might it be best to pay no bonus even for the one that can be measured?$$,
         $$People move their effort to what is rewarded. The stronger the reward for one task, the more the other is neglected, so a fixed salary can give a better balance.$$,
         'https://www.nobelprize.org/uploads/2018/06/popular-economicsciences2016.pdf#page=3',
         ARRAY['incentive-pay', 'multitasking']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A bonus works only when every part of a job can be measured exactly$$, false),
  (1, $$A bonus would always cost more than the extra results are worth$$, false),
  (2, $$A bonus would draw effort away from the aim that is not measured$$, true),
  (3, $$A bonus would make no difference to the aim that can be measured$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monopoly-avoids-inelastic-demand', 'hard',
         $$A monopolist charges one price to all, and each extra unit costs something to make. At its current price, demand is inelastic. How do you know that this price does not give the most profit?$$,
         $$When demand is inelastic, a price rise loses proportionally fewer sales, so revenue goes up. Making fewer units also cuts costs, so profit must rise.$$,
         'https://saylordotorg.github.io/text_principles-of-microeconomics-v2.0/s13-02-the-monopoly-model.html#rittenberg-ch10_s03_s02_p07',
         ARRAY['monopoly', 'elasticity']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A lower price would sell enough extra units to raise its revenue$$, false),
  (1, $$A higher price would lower revenue, but it would cut costs by even more$$, false),
  (2, $$A price equal to the cost of the last unit would earn it the most$$, false),
  (3, $$A higher price would raise revenue, and fewer units would cost less$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'perfect-price-discrimination', 'hard',
         $$A monopolist knows the most that each buyer would pay, and charges each exactly that. Buyers cannot resell. How does this compare with charging one price to all?$$,
         $$The seller can serve anyone who would pay at least the cost without cutting the price for others. The outcome is efficient, yet the seller takes all of the gain, so efficiency says nothing about who benefits.$$,
         'https://open.oregonstate.education/intermediatemicroeconomics/chapter/module-16/#section16-2',
         ARRAY['price-discrimination', 'monopoly']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$More is sold and no worthwhile sale is lost, but buyers gain nothing$$, true),
  (1, $$More is sold and buyers gain more, as many of them pay a lower price$$, false),
  (2, $$Less is sold, as many buyers have to pay more than they did before$$, false),
  (3, $$The same amount is sold, but the seller takes all of the gain from it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'corrective-tax-leaves-some-harm', 'hard',
         $$Each unit that firms make causes harm of £10 to other people. A tax of £10 a unit is set, and the competitive market adjusts. Output falls, but not to zero, so some harm remains. What does this show?$$,
         $$The tax makes firms count the harm as if it were their own cost. Units worth less than cost plus harm are dropped, and the rest are worth making even so. So removing all of the harm would lose more than it gains.$$,
         'https://saylordotorg.github.io/text_principles-of-microeconomics-v2.0/s21-01-maximizing-the-net-benefits-of.html#rittenberg-ch18_s02_s02_p09',
         ARRAY['corrective-taxes', 'externalities']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tax is too low, as the right tax would bring the harm down to zero$$, false),
  (1, $$The firms are ignoring the tax, as it is cheaper for them to pay it$$, false),
  (2, $$The harm that remains is so small that nobody is made worse off by it$$, false),
  (3, $$The units still made are worth at least their full cost, harm included$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'risk-against-incentives', 'hard',
         $$A salesperson dislikes risk, and her employer does not mind it. Her sales depend on effort, which the employer cannot see, and on luck. Why is it usually not best for her pay to depend on sales alone?$$,
         $$Tying pay to results gives a reason to work, but it also passes on risk to the person who minds it more. A good contract balances the two, with weaker incentives when luck plays a larger part.$$,
         'https://saylordotorg.github.io/text_introduction-to-economic-analysis/s20-02-cost-of-providing-incentives.html#mcafee-ch19_s02_p02',
         ARRAY['principal-agent', 'risk-sharing']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$She would work less hard, as her pay would no longer depend on her effort$$, false),
  (1, $$She would work so hard that her sales would cost the firm more than they earn$$, false),
  (2, $$She would bear all the luck, and would need higher pay on average to accept it$$, true),
  (3, $$She would be paid the same for good luck as for bad, so effort would not count$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pareto-efficient-but-unequal', 'hard',
         $$On an island, one person owns all the food and another owns none. Each cares only about having more food, and none goes to waste. Is this Pareto efficient?$$,
         $$Pareto efficiency asks only whether someone could gain at nobody's expense. It does not ask whether the outcome is fair, and very different outcomes can all be efficient.$$,
         'https://books.core-econ.org/the-economy/microeconomics/04-strategic-interactions-05-pareto-criterion.html#pareto-efficiency',
         ARRAY['pareto-efficiency', 'fairness']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as the owner values the food more than the other$$, false),
  (1, $$Yes, as nobody can gain without someone else losing$$, true),
  (2, $$No, as the food would do more good if it were shared$$, false),
  (3, $$No, as an equal split would be better for both of them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'natural-monopoly-marginal-cost-price', 'hard',
         $$A water company's average cost keeps falling as it supplies more, up to all that people want. A regulator makes it set its price equal to marginal cost. What problem does this cause?$$,
         $$While the average falls, each extra unit must cost less than the average. A price equal to marginal cost is efficient for buyers, but it does not pay back large fixed costs such as pipes.$$,
         'https://openstax.org/books/principles-microeconomics-3e/pages/11-3-regulating-natural-monopolies#fs-idp62300432',
         ARRAY['natural-monopoly', 'average-cost']
  FROM topics WHERE slug = 'markets-incentives'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The price is above average cost, so the company earns too much$$, false),
  (1, $$The price is so high that some buyers who value the water go without$$, false),
  (2, $$The price is so attractive that several rivals enter the market$$, false),
  (3, $$The price is below average cost, so the company makes a loss$$, true)
) AS v(position, text, is_correct);
