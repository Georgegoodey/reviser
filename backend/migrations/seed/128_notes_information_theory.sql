INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'information-theory';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'surprise-and-entropy', 0, $$Surprise and entropy$$, $note$A message that tells you what you already expected tells you little. To measure information, start from this idea: the less likely an outcome was, the more you learn when it happens. Only its probability matters, not its meaning. [1]

### Surprise

A **random variable** is a quantity whose value depends on chance. It is **discrete** if its possible values, called **outcomes**, can be listed one by one.

The **logarithm in base 2** of a number, written $\log_2$, is the power to which you raise 2 to get that number: $\log_2 8 = 3$, because $2^3 = 8$. Doubling a number adds exactly 1 to its logarithm.

The **surprise** or **information content** of an outcome with a probability $p$ above 0 is [2]

$$
\log_2 \frac{1}{p}
$$

and its unit is the **bit**. A certain outcome has $p = 1$ and a surprise of 0. Each time the probability is halved, $\frac{1}{p}$ doubles, so the surprise grows by one bit. It grows by a fixed step, not by a fixed factor.

Why a logarithm? Two events are independent if neither says anything about the other. The probability that both happen is the product of their probabilities. The logarithm turns this product into a sum, so their surprises simply add up. [1]

### Entropy

Before you see the outcome, you can only say how much surprise to expect. The **entropy** $H(X)$ of a discrete random variable $X$ is its average surprise. Each outcome counts according to its probability, and outcomes with probability 0 are left out: [2]

$$
H(X) = \sum_x P(x) \log_2 \frac{1}{P(x)}
$$

Here $P(x)$ is the probability of the outcome $x$, and the sign $\sum_x$ means: add this up over all outcomes $x$. An outcome with probability 0 adds nothing. Entropy uses only the probabilities. Changing the values themselves, say from 1 and 2 to 10 and 500, leaves it as it was, as long as different values stay different.

Two facts show what entropy measures: [3]

- It is never negative, and it is 0 only when a single outcome has probability 1. Then there is nothing left to learn.
- For a fixed, finite number $n$ of outcomes, it is largest when all are equally likely. The **distribution**, which is the list of all the probabilities, is then called **uniform**, and the entropy is $\log_2 n$.

So entropy measures uncertainty: how hard the outcome is to predict.

### Worked example

Five buses stop at a corner. The next one is A, B or C with probability $\frac{1}{4}$ each, and D or E with probability $\frac{1}{8}$ each.

1. The surprise of A, B or C is $\log_2 4 = 2$ bits. That of D or E is $\log_2 8 = 3$ bits.
2. Weigh each surprise by its probability: $3 \cdot \frac{1}{4} \cdot 2 + 2 \cdot \frac{1}{8} \cdot 3 = 1.5 + 0.75 = 2.25$ bits.
3. Five equally likely buses would give $\log_2 5 \approx 2.32$ bits. The real mix is slightly easier to predict.

### The usual mistake

Some quantities, such as a waiting time, can take any value in a range. Their probability is described by a **density**: probability per unit of the quantity. The average of $\log_2(1/\text{density})$ is called **differential entropy**. It looks like entropy, but it can be negative, and it depends on the units. [4] [5]

Take a waiting time that is spread evenly over a quarter of an hour. Measured in hours, the density is $1 / \frac{1}{4} = 4$, so the differential entropy is $\log_2 \frac{1}{4} = -2$. Measured in minutes, the density is $\frac{1}{15}$, so the differential entropy is $\log_2 15 \approx 3.9$. Nothing about the wait has changed.

In general, a change of units multiplies all the numbers by some $c$ above 0. The density is then divided by $c$, and the differential entropy changes by $\log_2 c$. [5] With a smaller unit the numbers get larger, so it rises. What you know about the quantity stays the same.$note$
  FROM topics WHERE slug = 'information-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MIT 6.02, Digital Communication Systems: Information and Entropy (chapter 2)$$, 'https://ocw.mit.edu/courses/6-02-introduction-to-eecs-ii-digital-communication-systems-fall-2012/4bcb4b872e8e98459ce71e77d4fe9c42_MIT6_02F12_chap02.pdf#page=2'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: Definition of entropy (section 2.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=44'),
    (3, $$MacKay, Information Theory, Inference, and Learning Algorithms: Properties of entropy (section 2.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=45'),
    (4, $$Keith Conrad, Probability Distributions and Maximum Entropy: Definition and examples$$, 'https://kconrad.math.uconn.edu/blurbs/analysis/entropypost.pdf#page=2'),
    (5, $$Keith Conrad, Probability Distributions and Maximum Entropy: Change of coordinates$$, 'https://kconrad.math.uconn.edu/blurbs/analysis/entropypost.pdf#page=3')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('surprises-add', $card$What happens to the surprises of two independent outcomes when both occur?$card$, $card$They add up, because the probabilities are multiplied and the logarithm turns a product into a sum.$card$, 'https://ocw.mit.edu/courses/6-02-introduction-to-eecs-ii-digital-communication-systems-fall-2012/4bcb4b872e8e98459ce71e77d4fe9c42_MIT6_02F12_chap02.pdf#page=2'),
    ('entropy-upper-bound', $card$How large can the entropy of a random variable with $n$ outcomes be?$card$, $card$At most $\log_2 n$ bits.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=45'),
    ('entropy-ignores-values', $card$You change the values of a discrete random variable but keep their probabilities, and no two values become equal. What happens to its entropy?$card$, $card$Nothing. Entropy depends only on the probabilities.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=44'),
    ('differential-entropy-negative', $card$Can an entropy be negative?$card$, $card$Not for a discrete random variable. Differential entropy, for a density, can be negative.$card$, 'https://kconrad.math.uconn.edu/blurbs/analysis/entropypost.pdf#page=2')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('surprise-of-half-the-chance', 'entropy-is-average-surprise', 'entropy-zero-means-certain', 'entropy-largest-when-uniform', 'differential-entropy-depends-on-units');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'codes-and-codewords', 1, $$Codes and codewords$$, $note$To store or send the results of a random variable, each one is written as a string of 0s and 1s. These digits are also called bits. How short can such strings be, if every result must be recovered exactly? A code that allows exact recovery is called **lossless**.

### Questions and bits

One bit can record the answer to one yes/no question. With $k$ answers you can tell apart at most $2^k$ cases. The best questions split the remaining cases into halves, or as near to halves as possible. So to be sure of finding one of $N$ cases, you need the smallest whole number $k$ with $2^k \geq N$. [1] For 50 cases that is 6, because $2^5 = 32$ is too few and $2^6 = 64$ is enough.

### Prefix codes

A code gives each symbol, such as a letter, its own string, its **codeword**. Likely symbols can have shorter codewords than rare ones. The codewords are then written one after another, without gaps. The reader must still see where each one ends.

In a **prefix code**, no codeword is the beginning of another. As soon as the bits read so far form a codeword, that codeword must be finished, as no longer one starts in the same way. So you can decode symbol by symbol, and never have to wait for later bits. [2]

### A fixed budget

How many short codewords can there be? A codeword that is $n$ bits long uses up $\frac{1}{2^n}$ of all long strings, namely those that start with it. No other codeword may use the same strings. So the shares add up to at most 1. This is the **Kraft inequality**. Any list of lengths that obeys it belongs to some prefix code. [3] [4]

A shorter codeword takes a larger share and leaves less for the others. Once the budget is used up, shortening one codeword makes others longer. The best use of the budget is to spend the large shares on the symbols that occur often. [4]

If the result of a random variable $X$ is coded with a prefix code, the average codeword length is never below the entropy $H(X)$. It equals $H(X)$ only if every symbol with probability $p$ has a codeword of $\log_2 \frac{1}{p}$ bits. [4]

### Blocks

Codeword lengths are whole numbers, and $\log_2 \frac{1}{p}$ often is not. Rounding has a price, but the best prefix code stays less than 1 bit above the entropy, on average. [5] If the entropy is far below 1 bit, this is still poor: with two or more symbols, every codeword has at least one bit.

The way out is to let one codeword stand for a **block** of $n$ symbols. The loss stays below 1 bit for each codeword, so it is now below $\frac{1}{n}$ bit for each symbol. Longer blocks bring the average cost per symbol as close to the entropy of one symbol as you like, if the symbols are independent and their probabilities stay the same. The price is a much larger code. [6]

### Worked example

A sensor reports Q (quiet) with probability 0.8 or E (event) with probability 0.2, independently each time. The entropy is about 0.72 bits. A codeword for each report costs 1 bit. Now code pairs:

| Pair | Probability | Codeword |
|---|---|---|
| QQ | 0.64 | 0 |
| QE | 0.16 | 10 |
| EQ | 0.16 | 110 |
| EE | 0.04 | 111 |

1. The budget is used up exactly: $\frac{1}{2} + \frac{1}{4} + \frac{1}{8} + \frac{1}{8} = 1$.
2. The average length is $0.64 \cdot 1 + 0.16 \cdot 2 + 0.16 \cdot 3 + 0.04 \cdot 3 = 1.56$ bits for a pair, or 0.78 bits for one report.
3. The string 100110 can only be read as 10, 0, 110: QE, QQ, EQ.

### The usual mistake

It is tempting to hope that a cleverer choice of 0s and 1s would make all codewords short. The budget depends only on the lengths, so no pattern gets round it. The same limit holds for every code whose strings of codewords can be read in only one way, even if it is not a prefix code. [3]$note$
  FROM topics WHERE slug = 'information-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MacKay, Information Theory, Inference, and Learning Algorithms: Guessing games (section 4.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=82'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: Symbol codes (section 5.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=104'),
    (3, $$MacKay, Information Theory, Inference, and Learning Algorithms: The Kraft inequality (section 5.2)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=107'),
    (4, $$MacKay, Information Theory, Inference, and Learning Algorithms: The symbol code budget and the lower bound on length (sections 5.2 and 5.3)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=109'),
    (5, $$MacKay, Information Theory, Inference, and Learning Algorithms: How much can we compress? (section 5.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=110'),
    (6, $$MIT 6.02, Digital Communication Systems: Huffman coding with grouped symbols (chapter 3)$$, 'https://ocw.mit.edu/courses/6-02-introduction-to-eecs-ii-digital-communication-systems-fall-2012/95605227801c1ef2e1b6ddfd8da7a8a2_MIT6_02F12_chap03.pdf#page=7')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('answers-tell-apart', $card$How many cases can $k$ yes/no answers tell apart?$card$, $card$At most $2^k$.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=82'),
    ('kraft-inequality', $card$Which condition must the codeword lengths $l_1, l_2, \dots$ of a binary prefix code meet?$card$, $card$The sum of all $\frac{1}{2^{l_i}}$ is at most 1. This is the Kraft inequality.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=107'),
    ('ideal-codeword-length', $card$What is the ideal codeword length, in bits, for a symbol with probability $p$?$card$, $card$$\log_2 \frac{1}{p}$, its information content.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=109'),
    ('entropy-lower-bound', $card$Each result of $X$ gets a codeword of a prefix code. Which quantity can the average length never be below?$card$, $card$The entropy of $X$.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=109')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('yes-no-questions-halve', 'prefix-code-needs-no-gaps', 'kraft-budget-for-codewords', 'coding-blocks-nears-entropy');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'models-and-wasted-bits', 2, $$Models and wasted bits$$, $note$A good code gives short codewords to likely symbols. But who says which symbols are likely? In practice you need a **model**, a rule that gives a probability to each possible symbol. How well you can compress depends on how good this model is.

### Redundancy

The symbols of real data are seldom independent. In English, the chance of a u jumps once you have seen a q. [1] So the letters already seen partly predict the next one, and a letter that was easy to predict adds little information.

Text therefore uses more letters than its information needs. This surplus is called **redundancy**. People who guess a text letter by letter are often right at the first try. [2] Redundancy has two uses:

- A compressor can remove it, by means of a model that predicts well.
- A reader can use it to fill a gap or repair an error, because what is still there says something about what is lost. For this reason, redundancy is added on purpose before data is sent over an unreliable line. [3]

### The cost of a wrong model

Suppose that the symbols really have the probabilities $P(x)$, but the code was made for the probabilities $Q(x)$. Ignore rounding, so that symbol $x$ gets $\log_2 \frac{1}{Q(x)}$ bits. The average number of bits spent on a symbol is then

$$
\sum_x P(x) \log_2 \frac{1}{Q(x)}
$$

This is the **cross-entropy**. [9] The right model would have cost only the entropy of $P$. The difference is the **KL divergence** from $P$ to $Q$, short for Kullback-Leibler: [4] [5]

$$
D(P \,\|\, Q) = \sum_x P(x) \log_2 \frac{P(x)}{Q(x)}
$$

So the KL divergence is not the whole cost. It is the part that is wasted, in bits for each symbol on average. It is never negative, and it is 0 only if $P$ and $Q$ are the same. [5]

Now let $Q(x)$ shrink towards 0 for an outcome that does occur. Its codeword grows without limit. If $Q(x)$ is exactly 0 while $P(x)$ is above 0, the KL divergence is infinite, however small $P(x)$ is. [6] An outcome with $P(x) = 0$ adds nothing, because it never has to be coded.

### Worked example

A signal shows red, green or blue.

- $P$ gives them the probabilities $\frac{1}{2}$, $\frac{1}{2}$ and 0.
- $Q$ gives them $\frac{1}{4}$, $\frac{1}{4}$ and $\frac{1}{2}$.

1. Let $P$ be true and $Q$ the model. Red and green get 2 bits each, so the average cost is 2 bits.
2. The entropy of $P$ is 1 bit, so $D(P \,\|\, Q) = 2 - 1 = 1$ bit.
3. Now let $Q$ be true and $P$ the model. Blue occurs half of the time, but the model calls it impossible. $D(Q \,\|\, P)$ is infinite.

So the order matters, and the KL divergence is not a distance in the usual sense. [5]

### Choosing a model

Sometimes you know only a few facts about a random variable, such as its average. Many distributions fit them. The **principle of maximum entropy** says: among those that fit, choose the one with the largest entropy. Any other choice would claim more than you know. [7]

For a finite number of outcomes, the uniform distribution has the largest entropy of all. [8] So if it fits the facts, it is the one to choose. If it does not fit, something else has to be. Say that you know only that the first of four outcomes has probability $\frac{1}{2}$. The best choice then shares the other half equally, $\frac{1}{6}$ for each of the other three. [5]

### The usual mistake

The principle sums up what you know. It does not prove that the model is true. Giving the sectors of an unknown wheel equal probabilities does not make the wheel balanced. If later data disagrees with the model, there is a fact that you have missed. Add it and choose again. [7]$note$
  FROM topics WHERE slug = 'information-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MacKay, Information Theory, Inference, and Learning Algorithms: Disadvantages of the Huffman code (section 5.6)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=113'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: The guessing game (section 6.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=122'),
    (3, $$MacKay, Information Theory, Inference, and Learning Algorithms: Communication over a noisy channel: the big picture (section 9.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=158'),
    (4, $$MacKay, Information Theory, Inference, and Learning Algorithms: The cost of using the wrong codelengths (section 5.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=110'),
    (5, $$MacKay, Information Theory, Inference, and Learning Algorithms: Decomposability of entropy and relative entropy (sections 2.5 and 2.6)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=46'),
    (6, $$MIT 6.441, Information Theory: Divergence (section 1.2)$$, 'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=15'),
    (7, $$Keith Conrad, Probability Distributions and Maximum Entropy: The principle$$, 'https://kconrad.math.uconn.edu/blurbs/analysis/entropypost.pdf#page=3'),
    (8, $$MacKay, Information Theory, Inference, and Learning Algorithms: Properties of entropy (section 2.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=45'),
    (9, $$Wikipedia: Cross-entropy, Definition$$, 'https://en.wikipedia.org/wiki/Cross-entropy#Definition')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('cross-entropy-meaning', $card$What is the cross-entropy of $P$ and $Q$, in terms of codes?$card$, $card$The average number of bits for each symbol when the symbols follow $P$ but the code is ideal for $Q$.$card$, 'https://en.wikipedia.org/wiki/Cross-entropy#Definition'),
    ('kl-divergence-zero', $card$When is the KL divergence $D(P \,\|\, Q)$ equal to 0?$card$, $card$Only when $P$ and $Q$ are the same distribution. Otherwise it is positive.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=46'),
    ('kl-divergence-order', $card$Is $D(P \,\|\, Q)$ always equal to $D(Q \,\|\, P)$?$card$, $card$No. So the KL divergence is not a true distance.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=46'),
    ('maximum-entropy-principle', $card$What does the principle of maximum entropy tell you to choose?$card$, $card$Among the distributions that fit the known facts, the one with the largest entropy.$card$, 'https://kconrad.math.uconn.edu/blurbs/analysis/entropypost.pdf#page=3')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('redundancy-lets-you-guess', 'kl-divergence-is-wasted-bits', 'kl-divergence-infinite', 'maximum-entropy-die');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'limits-of-compression', 3, $$The limits of compression$$, $note$Compression makes some data shorter. It cannot make all data shorter. The reason also shows what a good compressor has to do.

### Counting

There are $2^n$ strings of $n$ bits. All the shorter strings together, with the empty one, number $2^n - 1$. For $n = 3$ that is 8 strings, but only 7 shorter ones. So if every string of $n$ bits were made shorter, two of them would become the same string, and nobody could tell which one to restore. [1]

The argument holds for every lossless method, however clever. A lossless compressor that accepts every file, and shortens some, must make others longer. The aim is to shorten the files that are likely to turn up. [2]

### Typical sequences

Which ones are likely? Take a long sequence of $n$ independent symbols, all with the same distribution of entropy $H$. Almost certainly, each symbol occurs about as often as its probability says. Such sequences are called **typical**. There are about $2^{nH}$ of them, each with a probability near $2^{-nH}$. Both exponents are right up to an error that is small compared with $n$. Together they hold almost all the probability. So about $nH$ bits are enough to number them, and a compressor can treat the rest as rare exceptions. [3]

The one most likely sequence need not be typical. [3] A group of sequences can be likely because it is large, although each member is less likely than some sequence outside it.

### Worked example

A sensor reports Q with probability 0.8 and E with probability 0.2. It makes 100 independent reports.

1. All Q has probability $0.8^{100}$, about $2^{-32}$. No other sequence is as likely.
2. One particular sequence with 20 E has probability $0.8^{80} \cdot 0.2^{20}$, about $2^{-72}$. That is $2^{40}$ times less.
3. But there are about $2^{69}$ sequences with exactly 20 E. Together they have a probability of about 0.1. Sequences with 8 to 32 E have more than 99% of the probability.

So you should expect about 20 E, and be astonished to see none.

### When errors are allowed

**Lossy** compression gives up exact recovery in return for fewer bits. **Rate-distortion theory** asks how few errors are possible for a given number of bits for each symbol.

Coding many symbols jointly can help even when the symbols are independent and every value is equally likely. A stored bit need not belong to one symbol. It can say a little about many, and this can make errors fewer on average. [4] [5] Take five independent digits, each 0 or 1 with equal probability, and room for 1 bit. If you store the first digit and guess the others, 2 of the 5 are wrong on average. If you store whether 0 or 1 came up more often, and guess that for all five, only 1.5625 are wrong on average.

### One single string

Entropy belongs to a probability distribution. [8] The **Kolmogorov complexity** belongs to one string. It is the length of the shortest program, in a fixed programming language, that prints the string. [6] Another general-purpose language changes this length by no more than a constant, which is the same for all strings. [6] A million zeros have a low complexity, because a short program can repeat a zero. By counting, most strings have no description much shorter than themselves. [6]

No program can compute this length for every string. [7] Suppose that one could. Then choose a large number $N$, and build a second program from it. It goes through all strings, shorter ones first, computes the complexity of each, and prints the first one whose complexity is above $N$. Such strings exist, because there are only finitely many programs of length $N$ or less. This second program is short: besides a fixed part, it only contains the digits of $N$. So for a large $N$ it is far shorter than $N$. Yet it prints a string that, by its choice, no program of length $N$ or less can print. That is a contradiction.

### The usual mistake

"No program can compute it" does not mean that this takes too long. Even with unlimited time, no single program gives the right answer for every string. [7]$note$
  FROM topics WHERE slug = 'information-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MacKay, Information Theory, Inference, and Learning Algorithms: Solution to exercise 4.5 (section 4.8)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=98'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: Lossy and lossless compressors (section 4.2)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=86'),
    (3, $$MacKay, Information Theory, Inference, and Learning Algorithms: Typicality (section 4.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=92'),
    (4, $$MIT 6.441, Information Theory: Information-theoretic vector quantization (section 23.2)$$, 'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=241'),
    (5, $$MacKay, Information Theory, Inference, and Learning Algorithms: Communication with errors above capacity (section 10.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=180'),
    (6, $$Alexander Shen, Around Kolmogorov Complexity: Definition and basic properties (sections 2 to 5)$$, 'https://arxiv.org/pdf/1504.04955#page=2'),
    (7, $$Alexander Shen, Around Kolmogorov Complexity: Algorithmic properties (section 6)$$, 'https://arxiv.org/pdf/1504.04955#page=5'),
    (8, $$MacKay, Information Theory, Inference, and Learning Algorithms: Definition of entropy (section 2.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=44')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('lossless-trade-off', $card$A lossless compressor accepts every file and makes some of them shorter. What else must happen?$card$, $card$Some other files become longer.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=86'),
    ('number-of-typical-sequences', $card$Independent symbols all have a distribution with entropy $H$. About how many typical sequences of length $n$ are there, if $n$ is large?$card$, $card$$2^{nH}$, each with a probability near $2^{-nH}$.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=92'),
    ('kolmogorov-definition', $card$What is the Kolmogorov complexity of a string?$card$, $card$The length of the shortest program, in a fixed language, that prints it.$card$, 'https://arxiv.org/pdf/1504.04955#page=2'),
    ('entropy-against-complexity', $card$Entropy belongs to a probability distribution. What does Kolmogorov complexity belong to?$card$, $card$A single string.$card$, 'https://arxiv.org/pdf/1504.04955#page=2')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('no-compressor-shrinks-everything', 'likeliest-sequence-not-typical', 'lossy-coding-of-coin-tosses', 'kolmogorov-complexity-uncomputable');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'shared-information', 4, $$Information that variables share$$, $note$One quantity often says something about another: a symptom about an illness, a received signal about the one that was sent. Entropy can measure how much. All random variables here are discrete, with finite entropy.

### Two variables together

The **joint entropy** $H(X, Y)$ is the entropy of the pair, seen as one random variable. If $X$ and $Y$ are independent, and only then, it is $H(X) + H(Y)$. [1]

Otherwise, learn $X$ first. Some uncertainty about $Y$ may remain. For one value $x$ of $X$, it is the entropy of $Y$ calculated with the probabilities that hold once $x$ is known. Average this over all values of $X$, each weighted by its probability. The result is the **conditional entropy** $H(Y \mid X)$, read "$Y$ given $X$". [2] It is always true that [3]

$$
H(X, Y) = H(X) + H(Y \mid X)
$$

This is the **chain rule**. First count the uncertainty about $X$, then whatever is still open about $Y$. You could start with $Y$ just as well, so $H(X, Y) = H(Y) + H(X \mid Y)$.

### Mutual information

The **mutual information** is the average drop in uncertainty about $X$ when you learn $Y$: [3]

$$
I(X; Y) = H(X) - H(X \mid Y)
$$

Set the two forms of the chain rule equal and move the terms. You get $H(X) - H(X \mid Y) = H(Y) - H(Y \mid X)$. So $I(X; Y) = I(Y; X)$: on average, each variable tells you exactly as much about the other, whichever of them is the cause. [3]

Mutual information is never negative, and it is 0 only if $X$ and $Y$ are independent. So on average, learning $Y$ does not make you less certain about $X$. [4]

### Worked example

Ben drives the school bus on $\frac{1}{8}$ of all days, and Ana on the others. Ana is never late. Ben is late on half of his days. Let $X$ say whether the bus is late, and $Y$ who drives.

1. The bus is late with probability $\frac{1}{8} \cdot \frac{1}{2} = \frac{1}{16}$. This gives $H(X) \approx 0.3373$ bits.
2. If Ana drives, nothing is uncertain: 0 bits. If Ben drives, both results are equally likely: 1 bit.
3. On average, $H(X \mid Y) = \frac{7}{8} \cdot 0 + \frac{1}{8} \cdot 1 = 0.125$ bits.
4. So $I(X; Y) \approx 0.3373 - 0.125 = 0.2123$ bits.
5. The other way round: $H(Y) \approx 0.5436$, so $H(X, Y) \approx 0.5436 + 0.125 = 0.6686$. The chain rule gives $H(Y \mid X) \approx 0.6686 - 0.3373 = 0.3313$. Then $H(Y) - H(Y \mid X) \approx 0.2123$ bits again.

Look at step 2 once more. Seeing Ben at the wheel raises the uncertainty from about 0.34 bits to 1 bit. That is allowed. Only the average over all values of $Y$ cannot be above $H(X)$. A single value can leave you less certain than before. [4]

### Processing data

Let $D$ be data about an unknown quantity $W$. Calculate something from $D$ alone, such as an average, and call it $R$. Then [5] [6]

$$
I(W; R) \leq I(W; D)
$$

This is the **data processing inequality**. Everything that $R$ says about $W$ has come through $D$, so no calculation can add information about $W$.

Some calculations lose information and some do not. If $D$ can be worked out again from $R$, nothing is lost. [7] More generally, $R$ keeps all the information about $W$ if, once $R$ is known, the rest of $D$ says nothing more about $W$. [8]

### The usual mistake

A cleaned or summarised version of data can be far easier to use, so it seems to contain more. It does not. The gain is in convenience. The inequality does assume that $R$ depends on $W$ only through $D$. A second source about $W$, used in the calculation, can add information.$note$
  FROM topics WHERE slug = 'information-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MacKay, Information Theory, Inference, and Learning Algorithms: Joint entropy (section 2.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=45'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: Conditional entropy (section 8.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=150'),
    (3, $$MacKay, Information Theory, Inference, and Learning Algorithms: Chain rule and mutual information (section 8.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=151'),
    (4, $$MacKay, Information Theory, Inference, and Learning Algorithms: Solutions to exercises 8.2 to 8.4 (section 8.4)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=154'),
    (5, $$MacKay, Information Theory, Inference, and Learning Algorithms: The data-processing theorem (section 8.3)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=153'),
    (6, $$MIT 6.441, Information Theory: Further properties of mutual information (section 2.4)$$, 'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=27'),
    (7, $$MIT 6.441, Information Theory: Properties of mutual information (section 2.3)$$, 'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=23'),
    (8, $$MIT 6.441, Information Theory: Sufficient statistics (section 3.1)$$, 'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=31')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('joint-entropy-independent', $card$When is the joint entropy of $X$ and $Y$ equal to $H(X) + H(Y)$?$card$, $card$Exactly when $X$ and $Y$ are independent.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=45'),
    ('mutual-information-definition', $card$What does the mutual information of $X$ and $Y$ measure?$card$, $card$The average drop in uncertainty about one when you learn the other, $H(X) - H(X \mid Y)$.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=151'),
    ('mutual-information-zero', $card$What does it mean if the mutual information of two discrete random variables is 0?$card$, $card$They are independent: neither says anything about the other.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=155'),
    ('processing-without-loss', $card$You replace data by something calculated from it. When is certainly no information lost?$card$, $card$When the data can be worked out again from the result.$card$, 'https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/5d8f16adc3385c9ff2975b121bd620e4_MIT6_441S16_course_notes.pdf#page=23')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('chain-rule-for-entropy', 'mutual-information-is-symmetric', 'one-observation-can-raise-entropy', 'processing-adds-no-information');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'noisy-channels', 5, $$Noisy channels and error correction$$, $note$Radio links, cables and disks sometimes change a 0 into a 1. Extra bits can help the receiver to notice the damage, or even to undo it. How many of them does that take?

### Noticing an error

Add one bit to a message, chosen so that the number of 1s becomes even. This is a **parity bit**: 11010 has three 1s, so it is sent as 110101. If one bit is flipped, the number of 1s becomes odd, and the receiver notices. The same goes for three flips, or any other odd number. Two flips cancel out and go unnoticed. [1]

An odd count looks the same whichever bit was hit, and the parity bit itself may be the wrong one. So the receiver learns that something is wrong, but not where.

### Repairing an error

The **Hamming distance** of two strings of equal length is the number of places where they differ. [2] Use only certain strings as codewords, chosen far apart. Let $d$ be the smallest distance between any two of them. If $t$ bits are flipped, the received string is at distance $t$ from the codeword that was sent, and at least $d - t$ from every other codeword. If $t$ is below $d - t$, the codeword that was sent is the nearest one. So by choosing the nearest codeword, the receiver repairs every error of fewer than $\frac{d}{2}$ flips. [3]

For example, let 00000 and 11111 be the only codewords, so that $d = 5$. The string 01001 arrives. Its distance is 2 from 00000 and 3 from 11111, so it is read as 00000.

### Capacity

A **channel** takes in a symbol and gives out a symbol, which may have been changed by chance. Its **capacity** is the largest possible mutual information between the two, in bits for each use. [4] Mutual information is the average amount that the output tells you about the input. It depends on how often each input is used, so take the best choice.

Take a channel that flips each bit independently, with a known probability $f$. The harm is done by not knowing where the flips are, rather than by their number. Let $H_2(f)$ be the entropy of a single "flipped or not". The capacity is [5]

$$
C = 1 - H_2(f)
$$

If flips never happen, or always happen, $H_2(f) = 0$ and $C = 1$. A flip that is certain can be undone. The entropy $H_2(f)$ is largest, 1 bit, when flipped and not flipped are equally likely. Then $C = 0$: whatever was sent, 0 and 1 arrive equally often, so the output says nothing about the input.

### The price of reliability

The **rate** of a code is the number of message bits for each bit sent. [8] If each bit is flipped independently, with a probability below $\frac{1}{2}$, sending every bit many times and taking the majority makes errors rare. But the rate sinks towards 0. [6]

Shannon's **noisy-channel coding theorem** says that this is not necessary. Suppose that each use of the channel is independent of the others. Fix any rate below the capacity. Then there are codes with at least this rate whose probability of error is as small as you like, though in general not exactly 0. They need long blocks, in which many message bits are coded together. At rates above the capacity, this is impossible. [7]

### Worked example

A channel flips each bit with probability $f = 0.1$.

1. Its capacity is $1 - H_2(0.1) \approx 1 - 0.47 = 0.53$ bits for each use.
2. Send every bit five times and take the majority. This fails if at least three of the five are flipped, with probability about 0.009. The rate is only $\frac{1}{5}$.
3. A rate of 0.5 is still below the capacity. At this rate there are codes with an even smaller probability of error, if the blocks are long enough.

### The usual mistake

It is easy to think that a noisy channel can never be used reliably. What the noise limits is the rate. Below the capacity, well-chosen codes with long blocks give as much reliability as you want, short of certainty.$note$
  FROM topics WHERE slug = 'information-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MIT 6.02, Digital Communication Systems: Rectangular parity code (section 5.5)$$, 'https://ocw.mit.edu/courses/6-02-introduction-to-eecs-ii-digital-communication-systems-fall-2012/1cc286051b660feded4d17650bd21d61_MIT6_02F12_chap05.pdf#page=9'),
    (2, $$MacKay, Information Theory, Inference, and Learning Algorithms: Binary codes (chapter 13)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=218'),
    (3, $$MIT 6.02, Digital Communication Systems: Embeddings and Hamming distance (section 5.3)$$, 'https://ocw.mit.edu/courses/6-02-introduction-to-eecs-ii-digital-communication-systems-fall-2012/1cc286051b660feded4d17650bd21d61_MIT6_02F12_chap05.pdf#page=7'),
    (4, $$MacKay, Information Theory, Inference, and Learning Algorithms: Maximizing the mutual information (section 9.5)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=162'),
    (5, $$MacKay, Information Theory, Inference, and Learning Algorithms: Solution to exercise 9.12$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=170'),
    (6, $$MacKay, Information Theory, Inference, and Learning Algorithms: Repetition codes (section 1.2)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=20'),
    (7, $$MacKay, Information Theory, Inference, and Learning Algorithms: The noisy-channel coding theorem (section 10.1)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=174'),
    (8, $$MacKay, Information Theory, Inference, and Learning Algorithms: The rate of a code (section 9.6)$$, 'https://www.inference.org.uk/itprnn/book.pdf#page=164')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('parity-bit-blind-spot', $card$Which bit flips does a single parity bit fail to notice?$card$, $card$Any even number of them, such as two.$card$, 'https://ocw.mit.edu/courses/6-02-introduction-to-eecs-ii-digital-communication-systems-fall-2012/1cc286051b660feded4d17650bd21d61_MIT6_02F12_chap05.pdf#page=9'),
    ('hamming-distance-definition', $card$What is the Hamming distance of two strings of equal length?$card$, $card$The number of places where they differ.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=218'),
    ('capacity-definition', $card$What is the capacity of a channel?$card$, $card$The largest possible mutual information between its input and its output, in bits for each use.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=162'),
    ('code-rate', $card$What is the rate of a code that sends bits over a channel?$card$, $card$The number of message bits for each bit sent.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=164'),
    ('above-capacity', $card$What is impossible when you send at a rate above the capacity of a channel?$card$, $card$Making the probability of error as small as you like.$card$, 'https://www.inference.org.uk/itprnn/book.pdf#page=174')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('parity-detects-not-corrects', 'distance-three-corrects-one', 'channel-that-carries-nothing', 'reliable-below-capacity');
