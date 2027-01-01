INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'graph-shortest-paths';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'distances-relaxation', 0, $$Distances and relaxation$$, $note$A route planner looks for the quickest way, not the one with the fewest roads. So each road needs a number, and the search has to compare sums of these numbers.

### Weighted graphs

A **graph** is a set of points, its **vertices**, joined by **edges**. The edges here are **directed**: $u \to v$ leads from $u$ to $v$ only. A connection that works both ways is two edges. [2] Each edge has a number, its **weight**, such as minutes or cost. A **path** follows edges from vertex to vertex, and its weight is the sum of their weights. In this topic a path may visit a vertex more than once. Other topics call that a walk. A **shortest path** from $s$ to $t$ is a path of the least weight, and that weight is the **distance** from $s$ to $t$. If there is no path, the distance is infinite, written $\infty$. [1]

### Relaxing an edge

Most methods start from one vertex, the **source**. For each vertex $v$ they store $\text{dist}[v]$, the weight of the best path to $v$ found so far. At first it is 0 for the source and $\infty$ for the others. To **relax** an edge $u \to v$ of weight $w$: [1] [2]

1. Add $\text{dist}[u] + w$. This is the weight of going to $u$ by its best known path and then along this edge.
2. If the sum is smaller than $\text{dist}[v]$, store it there, and note $u$ as the **predecessor** of $v$.
3. Otherwise change nothing.

So relaxing never raises a stored distance, and never changes the graph. Take the source A and four edges, relaxed in this order:

| Edge | Weight | Sum | Result |
| --- | --- | --- | --- |
| A to B | 6 | 0 + 6 = 6 | B gets 6, predecessor A |
| A to C | 2 | 0 + 2 = 2 | C gets 2, predecessor A |
| C to B | 3 | 2 + 3 = 5 | B falls from 6 to 5, predecessor C |
| B to D | 1 | 5 + 1 = 6 | D gets 6, predecessor B |

Now no edge can lower anything, and then all stored distances are right. The common methods differ in the order in which they relax the edges. [3]

### Reading off the path

A predecessor gives a single step backwards. So start at the end: the predecessor of D is B, that of B is C, and that of C is A. This gives D, B, C, A, and in reverse order the path is A, C, B, D. [4] Together, the predecessors form a **shortest path tree**. It starts at the source and holds one shortest path to each vertex that can be reached. [2]

### Negative weights and cycles

A weight can be negative, for example if a step earns money. That alone does no harm to the idea of a shortest path. A **cycle** is a path that ends where it starts, and a **negative cycle** is one with a total below 0. Weights 3, $-5$ and 1 add up to $-1$. A path may go round such a cycle as often as it likes, and each round lowers its total by another 1. There is no least total. So if some path from $s$ to $t$ meets a negative cycle, there is no shortest path from $s$ to $t$. [1]

### When weights multiply

Sometimes each edge multiplies an amount by a factor above 0, and you want the largest product. Adding the factors themselves does not help: 0.5, 0.5 and 0.5 have a sum above 1 but a product of only 0.125.

A **logarithm** turns a product into a sum. It is above 0 for numbers above 1, and below 0 for numbers between 0 and 1. Shortest path methods look for the smallest sum, so use the negated logarithm of the factor as the weight. Then the largest product belongs to the smallest sum, and a cycle whose factors multiply to more than 1 is exactly a negative cycle. [2] For the factors 2, 0.8 and 0.7 the product is 1.12. To two decimal places, their negated logarithms to base 10 are $-0.30$, 0.10 and 0.15, with the sum $-0.05$.$note$
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MIT 6.006: Weighted Shortest Paths$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf'),
    (2, $$Algorithms, 4th edition: Shortest Paths$$, 'https://algs4.cs.princeton.edu/44sp/'),
    (3, $$Jeff Erickson, Algorithms: Shortest Paths$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/08-sssp.pdf'),
    (4, $$Algorithms for Competitive Programming: Dijkstra, Restoring Shortest Paths$$, 'https://cp-algorithms.com/graph/dijkstra.html#restoring-shortest-paths')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('distance-weighted-graph', $card$What is the distance from one vertex to another in a weighted graph?$card$, $card$The least total weight of any path from the first to the second.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf'),
    ('source-start-values', $card$Which distances does a shortest path method store before it relaxes any edge?$card$, $card$0 for the source, and infinity for every other vertex.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf'),
    ('predecessor-meaning', $card$What is the predecessor of a vertex in a shortest path method?$card$, $card$The vertex just before it on the best path found so far.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/08-sssp.pdf'),
    ('shortest-path-tree', $card$What is a shortest path tree?$card$, $card$A tree from the source that holds one shortest path to each vertex that can be reached.$card$, 'https://algs4.cs.princeton.edu/44sp/'),
    ('negative-cycle-meaning', $card$What is a negative cycle in a weighted graph?$card$, $card$A path that ends where it starts and has a total weight below 0.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('relax-edge-meaning', 'rebuild-path-predecessors', 'negative-cycle-no-shortest', 'arbitrage-negative-cycle');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'dijkstra', 1, $$Dijkstra's algorithm$$, $note$A weighted graph has vertices joined by edges, each with a number, its weight. You want the **distance** from one vertex, the **source**, to every other: the least total weight of a path. To **relax** an edge means to store a smaller distance for its end, if going along this edge gives one. In a careless order, edges may have to be relaxed again and again. **Dijkstra's algorithm** has an order in which once is enough, provided that no weight is negative. [1]

### Always the closest vertex

A vertex is **finished** when its distance can no longer change. [2]

1. Store 0 for the source and $\infty$ for the others. No vertex is finished.
2. Of all unfinished vertices, pick the one with the smallest stored distance. This is measured from the source, not from the vertex picked last.
3. Finish it, and relax each edge that leaves it.
4. Repeat steps 2 and 3 until all vertices are finished, or the rest are at $\infty$ and cannot be reached.

Take the edges S to A (4), S to B (2), B to C (3), A to D (5) and C to D (1). Each row shows the distances after one vertex is finished:

| Finished | A | B | C | D |
| --- | --- | --- | --- | --- |
| S | 4 | 2 | $\infty$ | $\infty$ |
| B | 4 | 2 | 5 | $\infty$ |
| A | 4 | 2 | 5 | 9 |
| C | 4 | 2 | 5 | 6 |
| D | 4 | 2 | 5 | 6 |

After B comes A, although no edge joins B to A. What counts is that 4 is the smallest distance left.

### Why the closest is final

Suppose $v$ is picked. Any other path to $v$ must first step from the finished vertices to some unfinished one. That part of the path weighs at least as much as the distance stored for that vertex, and so at least as much as the one stored for $v$, which is the smallest. The rest of the path cannot bring the total down, because no edge is negative. So no other path is better. [3]

This is the only place where the signs of the weights matter. With weights of 0 or more, the running total along a path **can rise or stand still, but not fall**. An edge of weight $-4$ makes it fall, so a detour through a vertex further away could still win. Nothing else is needed: weights may be equal, paths may tie, and some vertices may be out of reach. [3]

### Finding the smallest distance

Let $V$ be the number of vertices and $E$ the number of edges. $O(\ldots)$ says how the number of steps grows for large graphs, without constant factors. There are two usual ways to find the closest vertex: [1] [4]

- **A plain list of distances.** Each of the $V$ picks looks through the whole list. Lowering a distance is one step. Total: $O(V^2 + E)$.
- **A binary heap**, a structure that keeps the smallest item on top. Taking it out, or changing an item, takes $O(\log V)$ steps. Here $\log V$ is about how often you can halve $V$ before 1 is left. Total: $O((V + E) \log V)$.

The better choice depends on the number of edges. Roughly, for 1,000 vertices, where $\log V$ is about 10:

| Graph | Edges | List | Heap |
| --- | --- | --- | --- |
| **sparse**, few edges for each vertex | 3,000 | 1,003,000 | 40,000 |
| **dense**, near the most possible | 900,000 | 1,900,000 | 9,010,000 |

In a dense graph $E$ is close to $V^2$, so the list takes about $2V^2$ steps, and the 2 is only a constant factor. The heap pays its $\log V$ for about $V^2$ edges, and the simple list wins.

### Out-of-date entries

Many ready-made heaps cannot change an item inside. Then you add a second entry with the smaller distance and leave the old one where it is. In the example, D goes in with 9 and later with 6. The entry with 6 comes out first, and D is finished. When 9 comes out, it is larger than the stored distance 6, so it is out of date. Throw it away and take the next entry, because others may still matter. If you leave out this check, the edges of D are looked at again for nothing, and a large graph can take far longer. [5]$note$
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MIT 6.006: Dijkstra's Algorithm$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/d819e7f4568aced8d5b59e03db6c7b67_MIT6_006S20_lec13.pdf'),
    (2, $$Algorithms for Competitive Programming: Dijkstra, Algorithm$$, 'https://cp-algorithms.com/graph/dijkstra.html#algorithm'),
    (3, $$Algorithms for Competitive Programming: Dijkstra, Proof$$, 'https://cp-algorithms.com/graph/dijkstra.html#proof'),
    (4, $$Algorithms for Competitive Programming: Dijkstra on sparse graphs$$, 'https://cp-algorithms.com/graph/dijkstra_sparse.html#algorithm'),
    (5, $$Algorithms for Competitive Programming: Dijkstra on sparse graphs, priority_queue$$, 'https://cp-algorithms.com/graph/dijkstra_sparse.html#priority_queue')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('dijkstra-requirement', $card$What must be true of the weights for Dijkstra's algorithm to need each vertex only once?$card$, $card$None of them is negative.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/d819e7f4568aced8d5b59e03db6c7b67_MIT6_006S20_lec13.pdf'),
    ('finished-vertex', $card$What happens when Dijkstra's algorithm finishes a vertex?$card$, $card$Its distance is final, and the edges that leave it are relaxed.$card$, 'https://cp-algorithms.com/graph/dijkstra.html#algorithm'),
    ('sparse-dense-graph', $card$What is the difference between a sparse and a dense graph?$card$, $card$A sparse graph has few edges for each vertex. A dense one has nearly as many edges as possible.$card$, 'https://cp-algorithms.com/graph/dijkstra_sparse.html#algorithm'),
    ('dijkstra-heap-time', $card$How long does Dijkstra's algorithm take with a binary heap, for $V$ vertices and $E$ edges?$card$, $card$$O((V + E) \log V)$.$card$, 'https://cp-algorithms.com/graph/dijkstra_sparse.html#algorithm'),
    ('duplicate-heap-entries', $card$Why can one vertex be in the heap several times during Dijkstra's algorithm?$card$, $card$Many heaps cannot change an item, so each better distance is added as a new entry.$card$, 'https://cp-algorithms.com/graph/dijkstra_sparse.html#priority_queue')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('dijkstra-next-vertex', 'dijkstra-dense-array', 'dijkstra-stale-heap-entries', 'dijkstra-negative-assumption');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'simple-weights-single-target', 2, $$Simple weights and single targets$$, $note$General methods for shortest paths can do more work than a problem needs. If the weights are simple, or only one target matters, there are shorter ways.

Some words first. The **distance** from the **source** $s$ to a vertex is the least total weight of a path. To **relax** an edge is to store a smaller distance for its end, if this edge gives one. **Dijkstra's algorithm** repeatedly picks the vertex with the smallest stored distance that it has not yet picked, and relaxes the edges that leave it. It needs weights that are not negative.

### All weights equal

If every edge has the same positive weight, the lightest path is simply the one with the fewest edges. **Breadth-first search** visits vertices in exactly this order: first those one edge away, then those two edges away, and so on. It needs only a **queue**, a line in which the first in is the first out. [1] [2] If each weight is 4, a vertex three edges away has the distance $3 \times 4 = 12$.

With $V$ vertices and $E$ edges, the work grows only like $V + E$, written $O(V + E)$. Each vertex and each edge is handled once, and no heap is needed to find the closest vertex. [2] Methods made for unequal weights also give the right answer, but with more work.

With unequal weights, counting edges fails. One edge of weight 10 is heavier than two edges of weight 3.

### Weights 0 and 1

If each weight is 0 or 1, a small change to breadth-first search is enough. Use a **deque**, a line that lets you add items at both ends, and keep it sorted by distance. Suppose you take a vertex with distance 3 from the front. Those still waiting have distance 3 or 4, in this order. Relax its edges. If an edge lowers the distance stored for its end, add that end: [3]

- An edge of weight 0 gives its end the distance 3. No one waiting is closer, so it goes to the **front**.
- An edge of weight 1 gives its end the distance 4. No one waiting is further, so it goes to the **back**.

A vertex may then be in the line twice. Its older entry, with the larger distance, is skipped when it comes out. In this way the line stays sorted without a heap, and the time is still $O(V + E)$. [3]

### Stopping at one target

Suppose you need only the distance to one target $t$. The first distance stored for $t$ belongs to some path, not always the best. Take the edges $s \to t$ (9), $s \to a$ (2) and $a \to t$ (3). Relaxing the edges from $s$ gives $t$ the distance 9. Then $a$ is picked, and $t$ falls to 5.

In Dijkstra's algorithm a distance is final once its vertex is **picked** as the closest one left. So stop when $t$ itself is picked, and not before. The vertices that remain cannot change the answer. If only vertices at $\infty$ are left, there is no path to $t$. [4] [5]

### Distances to a target

One run from $s$ gives the distances from $s$ to all vertices. To get the distances from all vertices to $t$, turn every edge round and run from $t$. Each path from $v$ to $t$ has become a path from $t$ to $v$ with the same weight. [6]

With both lists you can look at any single edge $u \to v$ of weight $w$. The best path from $s$ to $t$ that uses this edge has the weight [4]

$$
\text{dist}(s, u) + w + \text{dist}(v, t)
$$

This helps if the weight of one edge may be lowered. Say that you may halve one edge. The paths are $s \to a \to t$ with weights 4 and 4, and $s \to b \to t$ with weights 1 and 8. The shortest path weighs 8, and halving an edge on it gives 6. But halving the edge of weight 8 gives $1 + 4 = 5$.

So do not start from the old shortest path, because the change can make another path the best. Work out the formula for **every** edge, with its lowered weight in place of $w$, and take the smallest result. [4]$note$
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MIT 6.006: Weighted Shortest Paths$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf'),
    (2, $$Algorithms for Competitive Programming: Breadth-first search$$, 'https://cp-algorithms.com/graph/breadth-first-search.html'),
    (3, $$Algorithms for Competitive Programming: 0-1 BFS$$, 'https://cp-algorithms.com/graph/01_bfs.html#algorithm'),
    (4, $$Algorithms, 4th edition: Shortest Paths$$, 'https://algs4.cs.princeton.edu/44sp/'),
    (5, $$Algorithms for Competitive Programming: Dijkstra, Algorithm$$, 'https://cp-algorithms.com/graph/dijkstra.html#algorithm'),
    (6, $$Cornell CS 410: Shortest paths$$, 'https://www.cs.cornell.edu/courses/cs410/1999fa/Lectures/lec20.txt')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('deque-meaning', $card$What is a deque?$card$, $card$A line of items that lets you add and remove at both ends.$card$, 'https://docs.python.org/3/library/collections.html#deque-objects'),
    ('bfs-visit-order', $card$In which order does breadth-first search visit the vertices?$card$, $card$By the number of edges from the source, fewest first.$card$, 'https://cp-algorithms.com/graph/breadth-first-search.html'),
    ('bfs-shortest-condition', $card$Which condition on the weights makes a path with the fewest edges a shortest path?$card$, $card$All edges have the same positive weight.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf'),
    ('distances-to-target', $card$How do you find the distances from every vertex to one target?$card$, $card$Turn every edge round and search from the target.$card$, 'https://www.cs.cornell.edu/courses/cs410/1999fa/Lectures/lec20.txt'),
    ('bfs-time', $card$How does the time of breadth-first search grow with $V$ vertices and $E$ edges?$card$, $card$Like $V + E$, because it handles each vertex and each edge once.$card$, 'https://cp-algorithms.com/graph/breadth-first-search.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('unweighted-use-bfs', 'zero-one-bfs-deque', 'dijkstra-early-stop', 'one-free-edge');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'a-star', 3, $$Searching towards a target: A*$$, $note$If no edge has a negative weight, **Dijkstra's algorithm** finds the lightest paths from a start by always picking the vertex with the smallest cost from the start. It spreads in all directions, also away from the target. If there is only one target, or **goal**, an estimate of what is still to come can guide the search. [1]

### Cost so far plus estimate

**A\*** (say "A star") uses two numbers for a vertex $n$: [1] [2]

- $g(n)$ is the cost of the best path found so far from the start to $n$.
- $h(n)$ is the **heuristic**, an estimate of the cost from $n$ to the target. At the target itself it is 0.

Their sum, $f(n) = g(n) + h(n)$, estimates the cost of a whole path through $n$. A vertex is **waiting** if a path to it has been found, but it has not been taken since its cost was last lowered. At first, only the start is waiting. A\* always takes the waiting vertex with the smallest $f$ and **expands** it, which means that it looks at each edge leaving it and stores any smaller cost. It stops when the target is taken. If nothing is left waiting before that, there is no path.

Suppose two vertices wait. One has $g = 6$ and $h = 3$, the other has $g = 4$ and $h = 8$. Dijkstra's algorithm would take the second, because 4 is less than 6. A\* takes the first, because 9 is less than 12.

The heuristic depends on the problem. If the weights are road lengths, it can be the straight-line distance. On a grid where each step costs 1 and goes up, down, left or right, add the rows and the columns that are still to cross. [1] [4]

### Two extremes

If $h$ is 0 everywhere, then $f = g$, and A\* is the same as Dijkstra's algorithm. If you use only $h$ and ignore $g$, you get **greedy best-first search**. It heads for the target, but the path that it finds may not be the shortest. [2] [3]

### Never too high

A heuristic is **admissible** if it is never higher than the true remaining cost. Then A\* finds a shortest path, if it may expand a vertex more than once (see the last part). When the target is taken with the cost $C$, each waiting vertex has an $f$ of at least $C$. The estimate is not too high, so no path through a waiting vertex can cost less than $C$. [1]

An estimate that is too high can hide the best path. Take the edges $s \to a$ (2), $a \to t$ (2) and $s \to t$ (5). The best path goes through $a$ and costs 4. Suppose $h(a) = 4$, although only 2 remains. Then $f(a) = 2 + 4 = 6$, but $f(t) = 5$, so $t$ is taken first and the answer is 5. With $h(a) = 2$, A\* takes $a$ first and finds 4.

If a finite graph has a path to the target, A\* still finds one, because the heuristic only changes the order in which vertices are taken. But it may not be the shortest. People accept this at times, because the search can be faster. [2] [3]

### Consistent heuristics

Even with an admissible heuristic, A\* may first reach a vertex in the middle by a costly path and expand it. If a cheaper path to it turns up later, the vertex has to go back among the waiting ones and be expanded again. [1]

A stricter condition rules this out. A heuristic is **consistent** if it is 0 at the target and, for each edge from $u$ to $v$ of weight $w$,

$$
h(u) \le w + h(v)
$$

Along an edge, the estimate may fall by at most the weight of the edge. Values $h(u) = 7$, $w = 2$ and $h(v) = 3$ break the rule, because 7 is more than 5.

Along a path, $g$ grows by $w$ with each edge and $h$ falls by at most $w$, so $f$ never falls. It follows that the best path to a vertex is known when the vertex is first expanded. So each vertex is expanded at most once. [1] [5] A consistent heuristic is always admissible too. [5]

This does not mean that only vertices on a shortest path are expanded. To be sure of that, the estimates would have to be exact. [3]$note$
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$University of Illinois CS 440: A* Search$$, 'https://courses.grainger.illinois.edu/cs440/fa2024/lectures/astar.html'),
    (2, $$Red Blob Games: Introduction to the A* Algorithm$$, 'https://www.redblobgames.com/pathfinding/a-star/introduction.html#astar'),
    (3, $$Amit Patel, Stanford: Heuristics, A*'s Use of the Heuristic$$, 'https://theory.stanford.edu/~amitp/GameProgramming/Heuristics.html#a-starx27s-use-of-the-heuristic'),
    (4, $$Amit Patel, Stanford: Heuristics, Manhattan distance$$, 'https://theory.stanford.edu/~amitp/GameProgramming/Heuristics.html#manhattan-distance'),
    (5, $$Cornell CS 4700: Informed Search$$, 'https://www.cs.cornell.edu/courses/cs4700/2017fa/lectures/pdf/CS4700-04-Search_informed_v2.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('heuristic-meaning', $card$What is the heuristic in A* search?$card$, $card$An estimate of the cost from a vertex to the target.$card$, 'https://courses.grainger.illinois.edu/cs440/fa2024/lectures/astar.html'),
    ('admissible-meaning', $card$When is a heuristic for A* admissible?$card$, $card$When it is never higher than the true remaining cost.$card$, 'https://courses.grainger.illinois.edu/cs440/fa2024/lectures/astar.html'),
    ('greedy-best-first', $card$How does greedy best-first search choose the next vertex?$card$, $card$It takes the one with the smallest estimated cost to the target, and ignores the cost so far.$card$, 'https://www.redblobgames.com/pathfinding/a-star/introduction.html#astar'),
    ('consistent-implies-admissible', $card$Which is the stricter condition on a heuristic, admissible or consistent?$card$, $card$Consistent. Every consistent heuristic is also admissible.$card$, 'https://www.cs.cornell.edu/courses/cs4700/2017fa/lectures/pdf/CS4700-04-Search_informed_v2.pdf'),
    ('a-star-stops', $card$When does A* search stop?$card$, $card$When the target is taken as the vertex with the smallest estimated total, not when it is first seen.$card$, 'https://courses.grainger.illinois.edu/cs440/fa2024/lectures/astar.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('astar-priority', 'astar-overestimate', 'consistent-heuristic-benefit', 'astar-zero-estimate');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'bellman-ford', 4, $$Negative weights: Bellman-Ford$$, $note$A weight can be negative, for example if a step earns money instead of costing it. Then the fast methods can fail, and a slower, more patient one is needed. As usual, the **distance** to a vertex is the least total weight of a path from the **source**. To **relax** an edge is to store a smaller distance for its end, if going along this edge gives one.

### What goes wrong

**Dijkstra's algorithm** always picks the vertex with the smallest stored distance, relaxes the edges that leave it, and then treats it as finished. Take the edges S to A (3), S to B (5), B to A ($-4$) and A to C (1):

1. S is picked. A gets 3 and B gets 5.
2. A is picked and finished with 3. C gets $3 + 1 = 4$.
3. C is picked and finished with 4.
4. B is picked. The path S, B, A weighs $5 - 4 = 1$. That is less than 3, but A is already finished.

So the answers for A and C are wrong. A lighter path to a finished vertex appeared too late. Any method that takes vertices in order of distance, of an estimate or of the number of edges, and never returns to one, can fail in this way. [1] [2]

### Relax every edge, again and again

The **Bellman-Ford algorithm** treats no distance as final until the end: [3]

1. Store 0 for the source and $\infty$ for all other vertices.
2. Make one **pass**: relax every edge of the graph once, in any order. An edge from a vertex at $\infty$ changes nothing.
3. With $V$ vertices, make $V - 1$ passes in all.

This gives the right distances, also with negative weights, as long as the source cannot reach a **negative cycle**, a round trip with a total below 0. Here are the passes for the example, with the edges in the order A to C, B to A, S to A, S to B:

| After pass | A | B | C |
| --- | --- | --- | --- |
| 1 | 3 | 5 | $\infty$ |
| 2 | 1 | 5 | 4 |
| 3 | 1 | 5 | 2 |

With $E$ edges the work is $O(VE)$: it grows like $V$ times $E$. That is more than Dijkstra's algorithm needs, so use Bellman-Ford only if some weights are negative. [4]

### Why V - 1 passes are enough

After one pass, every vertex that has a shortest path of one edge has the right distance. Each further pass does the same for paths with one more edge. So after $k$ passes, the distance is right for every vertex that has a shortest path of at most $k$ edges. [5]

How many edges can a shortest path need? If there is no negative cycle, cutting a round trip out of a path never makes it heavier. So for each vertex that can be reached, some shortest path visits no vertex twice. With $V$ vertices in total, such a path has at most $V - 1$ edges. [4] The limit concerns the edges of one path. The graph as a whole may have far more.

### Stopping early

Suppose a whole pass changes no distance. The next pass would compare the same numbers and again change nothing, and so would all later ones. So the distances are final, and you can stop, however few passes you have made. [6]

### Finding a negative cycle

If the source can reach a negative cycle, every pass lowers something, without end. This gives a test: after $V - 1$ passes, make one more. If a distance still falls, the source can reach a negative cycle. If not, it cannot. [7]

A common mistake is to use an undirected edge, one that works both ways, with a negative weight. Going there and back is already a negative cycle. [1]$note$
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Jeff Erickson, Algorithms: Shortest Paths$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/08-sssp.pdf'),
    (2, $$Algorithms, 4th edition: Shortest Paths$$, 'https://algs4.cs.princeton.edu/44sp/'),
    (3, $$Algorithms for Competitive Programming: Bellman-Ford, Description of the algorithm$$, 'https://cp-algorithms.com/graph/bellman_ford.html#description-of-the-algorithm'),
    (4, $$MIT 6.006: Bellman-Ford$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/2430d7903a5529451d80c17f89a41fe8_MIT6_006S20_lec12.pdf'),
    (5, $$Algorithms for Competitive Programming: Bellman-Ford, The proof of the algorithm$$, 'https://cp-algorithms.com/graph/bellman_ford.html#the-proof-of-the-algorithm'),
    (6, $$Algorithms for Competitive Programming: Bellman-Ford, A better implementation$$, 'https://cp-algorithms.com/graph/bellman_ford.html#a-better-implementation'),
    (7, $$Algorithms for Competitive Programming: Bellman-Ford, The case of a negative cycle$$, 'https://cp-algorithms.com/graph/bellman_ford.html#the-case-of-a-negative-cycle')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('bellman-ford-pass', $card$What is one pass of the Bellman-Ford algorithm?$card$, $card$Relaxing every edge of the graph once, in any order.$card$, 'https://cp-algorithms.com/graph/bellman_ford.html#description-of-the-algorithm'),
    ('bellman-ford-time', $card$How long does the Bellman-Ford algorithm take for $V$ vertices and $E$ edges, in the worst case?$card$, $card$$O(VE)$.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/2430d7903a5529451d80c17f89a41fe8_MIT6_006S20_lec12.pdf'),
    ('negative-cycle-test', $card$How do you use Bellman-Ford to test whether the source can reach a negative cycle?$card$, $card$Make one more pass after the usual $V - 1$. If a distance still falls, it can.$card$, 'https://cp-algorithms.com/graph/bellman_ford.html#the-case-of-a-negative-cycle'),
    ('simple-shortest-path', $card$Why does some shortest path visit no vertex twice, if there is no negative cycle?$card$, $card$Cutting a round trip out of a path never makes it heavier.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/2430d7903a5529451d80c17f89a41fe8_MIT6_006S20_lec12.pdf'),
    ('negative-undirected-edge', $card$Why does an undirected edge with a negative weight cause trouble for shortest paths?$card$, $card$Going there and back along it is already a negative cycle.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/08-sssp.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('dijkstra-negative-failure', 'negative-edges-pick-algorithm', 'bellman-ford-pass-count', 'bellman-ford-quiet-pass');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'all-pairs', 5, $$Shortest paths between all pairs$$, $note$Sometimes you need the **distance**, the least total weight of a path, from every vertex to every other. You can run a method with one source from each vertex in turn, or fill one table with all the distances at once. [1]

### The Floyd-Warshall algorithm

Number the vertices from 1 to $n$. The table entry $d[i][j]$ holds the best distance found so far from $i$ to $j$. There must be no **negative cycle**, a round trip with a total below 0. Negative weights alone are allowed. [2]

1. Enter 0 for $d[i][i]$, the weight of the edge from $i$ to $j$ if there is one, and $\infty$ otherwise.
2. Choose $k = 1$. For every pair $i, j$, compare $d[i][j]$ with $d[i][k] + d[k][j]$, the way through $k$. Keep the smaller.
3. Do the same for $k = 2$, and so on up to $n$.

There are $n$ rounds with $n^2$ pairs each, so the time is $O(n^3)$: it grows like $n^3$, however many edges there are. [2]

### What the table means between rounds

After round $k$, $d[i][j]$ is the least weight of a path from $i$ to $j$ **whose stops in between all have numbers from 1 to $k$**. The ends $i$ and $j$ can have any number. A path need not use all the allowed stops. The limit is on which vertices it may pass, not on how many edges it has. [1] [2]

Each round allows one new stop, $k$. The best path either does not use it, and the old value stays, or it goes from $i$ to $k$ and then from $k$ to $j$. Both parts use only earlier stops, so their weights are already in the table. [1]

Take the edges 4 to 2 (1), 2 to 1 (2), 1 to 3 (3) and 4 to 3 (9):

- At the start, $d[4][3] = 9$.
- Round 1 allows vertex 1. Now $d[2][3] = 2 + 3 = 5$, but $d[4][3]$ is still 9.
- Round 2 allows vertex 2 as well. Now $d[4][3] = 1 + 5 = 6$.

### Removing negative weights

**Dijkstra's algorithm**, which finds the distances from one source, is fast but can be wrong if a weight is negative. Can the weights be changed first?

Adding the same number to every edge does not work. Say one path has two edges of weights $-3$ and 4, total 1, and another is a single edge of weight 2. Adding 3 to each edge gives $0 + 7 = 7$ and 5. The wrong path wins, because the number was added twice to the first path and only once to the second. [1] [3]

**Johnson's algorithm** gives each vertex $v$ a number $h(v)$ and changes the weight $w$ of each edge $u \to v$ to

$$
w + h(u) - h(v)
$$

Follow a path $s \to a \to t$. The first edge subtracts $h(a)$, and the second adds it again. The same happens at every vertex in the middle. Only $h(s) - h(t)$ is left, and it is the same for all paths from $s$ to $t$. So their order does not change, whatever the numbers are. [3]

The numbers must also make every weight non-negative. If there is no negative cycle, the distances from a source that reaches every vertex do that. The distance to $v$ is never more than the distance to $u$ plus $w$, so $w + h(u) - h(v)$ cannot fall below 0. [1] [3]

1. Add a new vertex with an edge of weight 0 to every other vertex.
2. Find the distances from it with **Bellman-Ford**, a slower method that allows negative weights. Use them as $h$.
3. Change the weights, and run Dijkstra's algorithm from each vertex.
4. Undo the change: subtract $h(s)$ from each distance and add $h(t)$.

### Which method to choose

For $V$ vertices and $E$ edges, here is what the formulas give for 2,000 vertices and 10,000 edges, with $\log V$ about 11: [1]

| Method | Time | Result |
| --- | --- | --- |
| Johnson | $O(VE \log V)$ | 220 million |
| Floyd-Warshall | $O(V^3)$ | 8,000 million |
| Bellman-Ford from each vertex | $O(V^2 E)$ | 40,000 million |

So with few edges for each vertex, Johnson's algorithm does the least work. If nearly every pair has an edge, $E$ is close to $V^2$, and Johnson's algorithm takes about $V^3 \log V$ steps. Then Floyd-Warshall is both simpler and faster. If no weight is negative, you can run Dijkstra's algorithm from each vertex without any preparation. [1]$note$
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Jeff Erickson, Algorithms: All-Pairs Shortest Paths$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/09-apsp.pdf'),
    (2, $$Algorithms for Competitive Programming: Floyd-Warshall, Description of the algorithm$$, 'https://cp-algorithms.com/graph/all-pair-shortest-path-floyd-warshall.html#description-of-the-algorithm'),
    (3, $$MIT 6.006: Johnson's Algorithm$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/7d7d5c35490f41b7b037cafbda7019ad_MIT6_006S20_lec14.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('floyd-warshall-condition', $card$Which weights does the Floyd-Warshall algorithm allow?$card$, $card$Any, also negative ones, as long as there is no negative cycle.$card$, 'https://cp-algorithms.com/graph/all-pair-shortest-path-floyd-warshall.html#description-of-the-algorithm'),
    ('floyd-warshall-step', $card$In the round for vertex $k$, what does Floyd-Warshall compare for each pair of vertices?$card$, $card$The stored distance, and the distance by way of $k$.$card$, 'https://cp-algorithms.com/graph/all-pair-shortest-path-floyd-warshall.html#description-of-the-algorithm'),
    ('johnson-purpose', $card$What does Johnson's algorithm change the weights for?$card$, $card$To make them non-negative, so that Dijkstra's algorithm can be used.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/7d7d5c35490f41b7b037cafbda7019ad_MIT6_006S20_lec14.pdf'),
    ('johnson-numbers', $card$Where does Johnson's algorithm get its number for each vertex?$card$, $card$It is the distance from an added vertex, found with Bellman-Ford.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/7d7d5c35490f41b7b037cafbda7019ad_MIT6_006S20_lec14.pdf'),
    ('all-pairs-non-negative', $card$No weight is negative. What is a simple way to find the distances between all pairs of vertices?$card$, $card$Run Dijkstra's algorithm from each vertex.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/09-apsp.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('floyd-warshall-purpose', 'floyd-warshall-phase', 'add-constant-fails', 'johnson-reweighting-safe', 'sparse-all-pairs-negative');
