INSERT INTO topics (slug, title, path, description) VALUES ('information-theory', $$Information theory$$, ARRAY['Mathematics', 'Probability and statistics'], $$How to measure information and what that allows: surprise and entropy, joint and conditional entropy, mutual information and KL divergence, lossless and lossy compression, prefix codes, noisy channels and error correction, Kolmogorov complexity and the principle of maximum entropy.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'surprise-of-half-the-chance', 'easy',
         $$The information content, or surprise, of an outcome with probability `p` is `log2(1/p)` bits. Whatever `p` was, how does this number change when the outcome becomes half as likely?$$,
         $$Halving `p` doubles `1/p`, and each doubling adds 1 to a logarithm in base 2. A chance of 1/2 is worth 1 bit, 1/4 is worth 2 bits and 1/8 is worth 3 bits.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=79',
         ARRAY['surprise', 'bits']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It rises by one bit$$, true),
  (1, $$It falls by one bit$$, false),
  (2, $$It becomes twice as large$$, false),
  (3, $$It becomes half as large$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'entropy-is-average-surprise', 'easy',
         $$What does the entropy of a discrete random variable measure?$$,
         $$Each outcome has a surprise of `log2(1/p)`. Entropy is the mean of these surprises, each weighted by how often its outcome occurs. It depends only on the probabilities, not on the values themselves.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=44',
         ARRAY['entropy', 'definitions']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The surprise of its likeliest outcome$$, false),
  (1, $$The number of outcomes it can have$$, false),
  (2, $$The spread of its values around the mean$$, false),
  (3, $$The average surprise of its outcomes$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'entropy-zero-means-certain', 'easy',
         $$When is the entropy of a discrete random variable exactly 0?$$,
         $$A certain outcome has a surprise of `log2(1) = 0`, so there is nothing to learn. As soon as two outcomes are possible, the entropy is above 0.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=45',
         ARRAY['entropy']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When its average value is 0$$, false),
  (1, $$When all outcomes are equally likely$$, false),
  (2, $$When one outcome is certain$$, true),
  (3, $$When it has exactly two outcomes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'entropy-largest-when-uniform', 'easy',
         $$A die may be weighted in any way. Which weighting gives one roll the largest entropy?$$,
         $$Over a fixed, finite set of outcomes, entropy is largest when all of them are equally likely. Any leaning towards some faces makes the roll easier to predict.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=45',
         ARRAY['entropy', 'uniform-distribution']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One face comes up every time$$, false),
  (1, $$All six faces are equally likely$$, true),
  (2, $$Two faces share all the probability$$, false),
  (3, $$One face is much likelier than the rest$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'yes-no-questions-halve', 'easy',
         $$A friend picks a whole number from 1 to 16. What is the smallest number of yes/no questions that is always enough to find it?$$,
         $$The best question splits the remaining candidates into equal halves: 16, 8, 4, 2, 1. Three answers can tell apart only 8 cases. If every number is equally likely, 4 bits is also the entropy.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=82',
         ARRAY['bits', 'questions']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Three$$, false),
  (1, $$Four$$, true),
  (2, $$Eight$$, false),
  (3, $$Fifteen$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prefix-code-needs-no-gaps', 'easy',
         $$In a prefix code, no codeword is the beginning of another codeword. What does this make possible when the bits arrive in one long string?$$,
         $$Once the bits received form a codeword, they cannot also be the start of a longer one. So the receiver knows at once that the codeword has ended, without separators or looking ahead.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=104',
         ARRAY['prefix-codes', 'compression']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading each symbol as soon as its codeword ends$$, true),
  (1, $$Repairing any single bit that arrives wrong$$, false),
  (2, $$Reading the string correctly from any starting bit$$, false),
  (3, $$Giving every symbol a codeword of the same length$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'redundancy-lets-you-guess', 'easy',
         $$You can often read an English sentence even when a few of its letters are missing. Which property of the language makes this possible?$$,
         $$This is redundancy: the text uses more letters than its information needs, because each letter can partly be guessed from the others. Compression removes redundancy, and error correction relies on it.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=122',
         ARRAY['redundancy', 'prediction']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each letter is independent of its neighbours$$, false),
  (1, $$All letters are used about equally often$$, false),
  (2, $$The missing letters are the most surprising ones$$, false),
  (3, $$The other letters partly predict the missing ones$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parity-detects-not-corrects', 'easy',
         $$A sender adds one parity bit, so that the total number of 1s is even. The message arrives with an odd number of 1s. What can the receiver conclude?$$,
         $$Any single flip, or any odd number of flips, makes the count odd, wherever it happens. So one parity bit can detect such an error, but it cannot say which bit to correct.$$,
         'https://en.wikipedia.org/wiki/Parity_bit#Error_detection',
         ARRAY['error-detection', 'parity']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The parity bit is the one that is wrong$$, false),
  (1, $$Exactly one bit is wrong, in a known place$$, false),
  (2, $$There is an error, but its place is unknown$$, true),
  (3, $$Exactly two bits of the message are wrong$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chain-rule-for-entropy', 'medium',
         $$`X` and `Y` each take finitely many values and may depend on each other. What must you always add to the entropy of `X` to get the joint entropy of the pair?$$,
         $$This is the chain rule: `H(X, Y) = H(X) + H(Y | X)`. First you learn `X`, and then whatever is still uncertain about `Y`. Adding the full entropy of `Y` would count anything they share twice.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=151',
         ARRAY['joint-entropy', 'conditional-entropy', 'chain-rule']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The entropy that `X` still has once `Y` is known$$, false),
  (1, $$The entropy that `Y` has on its own$$, false),
  (2, $$The entropy that `Y` still has once `X` is known$$, true),
  (3, $$The mutual information of `X` and `Y`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutual-information-is-symmetric', 'medium',
         $$On average, knowing the weather tells you 0.3 bits about whether your neighbour carries an umbrella. How much does the umbrella tell you about the weather, on average?$$,
         $$This is the mutual information of the two, `I(X; Y) = H(X) - H(X | Y)`, and it is symmetric: `I(X; Y) = I(Y; X)`. It measures what they share, not which causes which.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=151',
         ARRAY['mutual-information']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Less than 0.3 bits, as the weather is the cause$$, false),
  (1, $$Exactly 0.3 bits$$, true),
  (2, $$More than 0.3 bits, as the umbrella is the effect$$, false),
  (3, $$It cannot be known from this number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-compressor-shrinks-everything', 'medium',
         $$A program claims to make every file of 1,000 bits shorter, and to restore each one exactly. Why is this impossible?$$,
         $$There are `2^1000` files of 1,000 bits, but only `2^1000 - 1` shorter ones. So two files would get the same compressed form, and one of them could not be restored. A real compressor shortens likely files and lengthens others.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=86',
         ARRAY['compression', 'counting']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There are too few shorter files to go round$$, true),
  (1, $$The program itself also takes up space$$, false),
  (2, $$Every file of 1,000 bits has 1,000 bits of entropy$$, false),
  (3, $$Finding the shortest form would take too long$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kraft-budget-for-codewords', 'medium',
         $$The Kraft inequality gives a binary prefix code a total budget of 1, and a codeword of `n` bits costs `1/2^n` of it. What follows for the design of a good code?$$,
         $$One 1-bit codeword uses half the budget, so the rest must share the other half and grow longer. That price is worth paying only for symbols that come up often.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=109',
         ARRAY['kraft-inequality', 'prefix-codes']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Long codewords are costly, so make all lengths equal$$, false),
  (1, $$A well-ordered code can give every symbol a short codeword$$, false),
  (2, $$A code that leaves budget unspent cannot be decoded$$, false),
  (3, $$Short codewords are costly, so save them for likely symbols$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'coding-blocks-nears-entropy', 'medium',
         $$A bent coin lands heads 99% of the time, and its tosses are independent. One toss has far less than 1 bit of entropy, but giving each toss its own codeword costs at least 1 bit. How can a lossless code get close to the entropy?$$,
         $$The best prefix code, such as a Huffman code, wastes less than 1 bit per codeword. If a codeword covers a block of `n` tosses, that waste is shared, so it is below `1/n` bits per toss.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=113',
         ARRAY['source-coding', 'huffman-codes']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give heads a codeword shorter than one bit$$, false),
  (1, $$Leave out the tails, as they are so rare$$, false),
  (2, $$Compress the finished output again and again$$, false),
  (3, $$Give each codeword a long block of tosses$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kl-divergence-is-wasted-bits', 'medium',
         $$A code has the ideal codeword lengths for letter frequencies `Q`, but the text really has frequencies `P`. Ignore rounding to whole bits. What does the KL divergence from `P` to `Q`, written `D(P || Q)`, tell you?$$,
         $$The average cost is the entropy of `P` plus `D(P || Q)`, a sum known as the cross-entropy. The divergence is never negative, and it is 0 only if `P = Q`. So compressing well means predicting well.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=110',
         ARRAY['kl-divergence', 'cross-entropy']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The average number of bits spent per letter$$, false),
  (1, $$The share of letters that are decoded wrongly$$, false),
  (2, $$The average number of extra bits spent per letter$$, true),
  (3, $$The share of letters with the wrong codeword length$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'channel-that-carries-nothing', 'medium',
         $$A channel flips each bit independently with a fixed probability that both ends know. For which probability does the channel carry no information at all?$$,
         $$With one half, what arrives is a fair coin toss whatever was sent. With probability 1 the receiver can simply flip every bit back, so that channel is as good as a perfect one.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=158',
         ARRAY['channel-capacity', 'noise']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Zero$$, false),
  (1, $$One half$$, true),
  (2, $$One quarter$$, false),
  (3, $$One$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'distance-three-corrects-one', 'medium',
         $$Any two codewords of a code differ in at least three places. One bit of a codeword is flipped on the way. Why can the receiver repair it?$$,
         $$The number of places where two words differ is their Hamming distance. The received word is at distance 1 from the codeword sent and at least 2 from every other one, so choosing the nearest codeword undoes the flip.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=218',
         ARRAY['hamming-distance', 'error-correction']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The result is closer to the codeword sent than to any other$$, true),
  (1, $$The result is itself a different valid codeword$$, false),
  (2, $$The result differs from every codeword in three places$$, false),
  (3, $$The flipped bit always differs from the bits next to it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'processing-adds-no-information', 'medium',
         $$You compute a summary `R` from noisy data `D` alone. How does the mutual information between `R` and an unknown quantity `W` compare with that between `D` and `W`?$$,
         $$This is the data processing inequality. `R` depends on `W` only through `D`, so it cannot know more about `W` than `D` does. A good summary makes the information easier to use, and a perfect one keeps all of it.$$,
         'https://en.wikipedia.org/wiki/Data_processing_inequality#Statement',
         ARRAY['data-processing-inequality', 'mutual-information']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It may be equal or smaller, but never larger$$, true),
  (1, $$It is larger if the summary removes some noise$$, false),
  (2, $$It is equal, as `R` comes only from `D`$$, false),
  (3, $$It is smaller, as every summary loses something$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-observation-can-raise-entropy', 'hard',
         $$`X` and `Y` are discrete with finite entropy. Conditioning on `Y` never raises the entropy of `X` on average. Can seeing one particular value of `Y` leave you less certain about `X` than before?$$,
         $$The rule is about `H(X | Y)`, the average over all values of `Y`. If a machine nearly always works, a rare warning light can make its state much harder to predict, while the usual lack of a light makes it easier.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=152',
         ARRAY['conditional-entropy', 'misconceptions']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, but only if `X` and `Y` are independent$$, false),
  (1, $$No, any value of `Y` lowers it or leaves it the same$$, false),
  (2, $$No, unless `Y` was measured with an error$$, false),
  (3, $$Yes, since only the average over `Y` is limited$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kl-divergence-infinite', 'hard',
         $$The KL divergence `D(P || Q)` is the average of `log2(P/Q)` when outcomes are drawn from `P`. `Q` gives probability 0 to one outcome that `P` can produce. How large is the divergence?$$,
         $$The model `Q` calls something impossible that does happen, and no finite number of bits covers that. Swapping the roles, `D(Q || P)` may well be finite, so KL divergence is not a true distance.$$,
         'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=15',
         ARRAY['kl-divergence']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Finite, if the outcome is rare enough$$, false),
  (1, $$Zero, as `Q` leaves the outcome out$$, false),
  (2, $$Infinite, however rare the outcome is$$, true),
  (3, $$Negative, as `Q` is below `P` there$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reliable-below-capacity', 'hard',
         $$A noisy channel, whose uses are independent of each other, has a capacity of 0.5 bits per use. You want to send 0.4 bits per use. How small an error probability does Shannon's theorem say is possible?$$,
         $$At any fixed rate below capacity, long enough codes make the chance of an error as small as you like. The rate need not shrink towards 0. The noise limits how fast you can send reliably, not how reliably.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=174',
         ARRAY['noisy-channel-theorem', 'channel-capacity']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As small as you like, but only if the rate falls to 0$$, false),
  (1, $$As small as you like, with long enough blocks$$, true),
  (2, $$No smaller than the channel's own error rate$$, false),
  (3, $$Exactly zero, once the blocks are long enough$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'likeliest-sequence-not-typical', 'hard',
         $$A coin lands heads 90% of the time. You toss it 1,000 times, independently. The single most likely sequence is all heads. Why would it still amaze you to see it?$$,
         $$Each sequence with about 100 tails is less likely than all heads, but there are so many of them that they hold almost all the probability. They are the typical sequences, and good compressors are built around them.$$,
         'https://www.inference.org.uk/itprnn/book.pdf#page=92',
         ARRAY['typical-sequences']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any one sequence with 100 tails is more likely$$, false),
  (1, $$Sequences with about 100 tails are vastly more numerous$$, true),
  (2, $$A long run of heads makes tails more likely$$, false),
  (3, $$All sequences of 1,000 tosses are equally likely$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kolmogorov-complexity-uncomputable', 'hard',
         $$The Kolmogorov complexity of a string is the length of the shortest program, in a fixed language, that prints it. Suppose a program could compute it for every string. Which contradiction follows?$$,
         $$The short program would try strings in order and print the first one whose complexity is at least, say, a billion bits. It would then be a short program for a string that has none. So no program can compute this measure.$$,
         'https://en.wikipedia.org/wiki/Kolmogorov_complexity#Formal_proof_of_uncomputability_of_K',
         ARRAY['kolmogorov-complexity', 'computability']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A short program could print a string that no short program prints$$, true),
  (1, $$Two different strings would have the same complexity$$, false),
  (2, $$Every string would have a program shorter than itself$$, false),
  (3, $$The shortest program for some string would never stop running$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'differential-entropy-depends-on-units', 'hard',
         $$A random length has a smooth density. Its differential entropy is the average of `log2(1/density)`. You switch from metres to millimetres. What happens to this entropy?$$,
         $$The numbers spread over a range 1,000 times as wide, so the density falls and the entropy rises by `log2(1000)`. Its value depends on the units and can even be negative, unlike the entropy of a discrete variable.$$,
         'https://en.wikipedia.org/wiki/Differential_entropy#Definition',
         ARRAY['differential-entropy', 'misconceptions']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays the same, as units carry no information$$, false),
  (1, $$It falls, as millimetres are a finer unit$$, false),
  (2, $$It becomes infinite, as lengths are continuous$$, false),
  (3, $$It rises, though you know no more than before$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lossy-coding-of-coin-tosses', 'hard',
         $$You see 100 fair, independent coin tosses and may store only 50 bits. Later you must guess all 100. Storing 50 tosses exactly and guessing the others gets about 25 wrong. Can any scheme do better on average?$$,
         $$Storing only the majority result of each group of three tosses takes 33 bits and already gets just about 25 wrong, with 17 bits to spare. Rate-distortion theory gives the limit: for long sequences, about 11% wrong at this rate.$$,
         'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=242',
         ARRAY['rate-distortion', 'lossy-compression']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, if the 50 stored tosses are compressed without loss$$, false),
  (1, $$No, as the tosses are independent of each other$$, false),
  (2, $$Yes, if the stored bits describe all the tosses jointly$$, true),
  (3, $$No, as each stored bit can help with only one toss$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'maximum-entropy-die', 'hard',
         $$All you know about a six-sided die is that its average roll is exactly 3.5. Which probabilities does the principle of maximum entropy choose for its faces?$$,
         $$The principle picks the distribution with the largest entropy among those that fit what you know, so that it assumes nothing more. Equal chances already average 3.5, and no distribution on six faces has more entropy.$$,
         'https://kconrad.math.uconn.edu/blurbs/analysis/entropypost.pdf#page=4',
         ARRAY['maximum-entropy']
  FROM topics WHERE slug = 'information-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One half each for 3 and for 4$$, false),
  (1, $$The most for 3 and 4, less for 1 and 6$$, false),
  (2, $$The same probability for every face$$, true),
  (3, $$None, until more facts are known$$, false)
) AS v(position, text, is_correct);
