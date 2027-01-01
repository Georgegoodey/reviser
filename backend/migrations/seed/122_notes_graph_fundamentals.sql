INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'graph-fundamentals';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'vertices-edges', 0, $$Vertices and edges$$, $note$Many problems are about which things are linked: which web pages link to which, or which machines share a cable. A **graph** records exactly that. It consists of a set of **vertices**, also called **nodes**, one for each thing, and a set of **edges**, each of which links two vertices. [1] In these notes the number of vertices is always finite.

Only the links count. Where a vertex is drawn, and how long or curved its edges look, is not part of the graph, so the same graph can be drawn in many ways. [2]

### One way or both ways

In an **undirected graph**, an edge is an unordered pair. The edge $\{u, v\}$ between $u$ and $v$ is the same as the edge between $v$ and $u$, like a cable between two machines. The two vertices are then **adjacent**, or **neighbours**. [1] [2]

In a **directed graph**, an edge is an ordered pair. The edge $(u, v)$ starts at $u$ and ends at $v$, and can be followed only in that direction. The edge $(v, u)$ is a different edge, so having one of the two does not mean having the other. [1] [3] If page A links to page B, this tells you nothing about a link from B back to A. For short, A–B stands for an undirected edge, and A→B for a directed one from A to B.

### Numbers on edges

In an **edge-weighted** graph, each edge carries a number, its **weight**. It can stand for a cost, a distance or any other quantity. [4]

Suppose that vertices are water tanks and edges are pipes, and you want to record how much water each pipe can carry. Tank X may have a wide pipe to Y and a narrow one to Z, so no single number stored at X would do. What describes a link belongs on its edge. What describes one thing, such as the size of a tank, belongs on its vertex.

### Loops and parallel edges

- **Parallel edges** are two or more edges that link the same pair of vertices. In a directed graph they must also have the same direction. [3] [5]
- A **self loop** is an edge from a vertex to itself. [3]

A **simple graph** has neither. A graph that may have parallel edges is called a **multigraph**. Books differ on whether a multigraph may also have self loops. [1] [5]

Take phone calls, with people as vertices. If each call has to be kept, with its own start time, then two calls between the same people need two parallel edges. If you only want to know who has ever spoken to whom, one edge for each pair is enough, and a simple graph will do.

### How many edges fit?

A simple undirected graph has the most edges when every pair of vertices is adjacent. It is then a **complete graph**. With $n$ vertices, its edges can be counted like this: [6]

1. Each vertex is linked to the $n - 1$ others.
2. Adding this up over all $n$ vertices gives $n(n - 1)$.
3. That counts every edge twice, once from each of its two vertices, so halve it.

$$
\text{edges of a complete graph} = \frac{n(n - 1)}{2}
$$

For $n = 6$ this gives $6 \times 5 / 2 = 15$. The usual mistake is to forget step 3 and answer 30. In a simple directed graph, 30 is the right limit, because each pair of vertices can have one edge in each direction. [1]$note$
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms (Erickson): Basic Graph Algorithms, Basic Definitions (this page and the next)$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=4'),
    (2, $$Discrete Structures for Computing (Western University): Graphs$$, 'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/graphs.html'),
    (3, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/'),
    (4, $$Algorithms, 4th edition: Minimum Spanning Trees$$, 'https://algs4.cs.princeton.edu/43mst/'),
    (5, $$Combinatorics and Graph Theory: The Basics$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.01.html'),
    (6, $$Discrete Mathematics, An Open Introduction: Definitions$$, 'https://discrete.openmathbooks.org/dmoi3/sec_gt-intro.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('graph-parts', $card$What two sets make up a graph?$card$, $card$Its vertices, and its edges, which each link two vertices.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=4'),
    ('adjacent-vertices', $card$What does it mean that two vertices of an undirected graph are adjacent?$card$, $card$An edge links them.$card$, 'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/graphs.html'),
    ('simple-graph', $card$What two kinds of edge can a simple graph not have?$card$, $card$Self loops and parallel edges.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.01.html'),
    ('complete-graph', $card$What is a complete graph?$card$, $card$A simple undirected graph in which every pair of vertices is adjacent.$card$, 'https://discrete.openmathbooks.org/dmoi3/sec_gt-intro.html'),
    ('complete-graph-halving', $card$You count the edges of a complete graph by adding up the links of every vertex. Why must you halve the total?$card$, $card$Each edge has been counted twice, once from each of its two vertices.$card$, 'https://discrete.openmathbooks.org/dmoi3/sec_gt-intro.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('directed-edge-meaning', 'weights-on-edges', 'parallel-edges-needed', 'complete-graph-edges');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'degrees', 1, $$Degrees$$, $note$Counting the edges at each vertex is simple, yet it can prove that a graph with certain properties cannot exist. Here $E$ is the number of edges.

### Counting edge ends

The **degree** of a vertex in an undirected graph is the number of edge ends at that vertex. [1] In a simple graph, which has no self loops and no parallel edges, this is the same as its number of neighbours. Parallel edges count separately. A self loop, which joins a vertex to itself, has both of its ends there, so it adds 2. [1] [2] A vertex with one edge to a neighbour and two self loops has degree $1 + 2 + 2 = 5$.

### The handshake lemma

Every edge has two ends, and each end is counted in the degree of one vertex. So for every undirected graph, with or without loops and parallel edges: [1]

$$
\text{sum of all degrees} = 2E
$$

This is the **handshake lemma**. [3] Take the vertices A, B, C and D with the edges A–B, A–C, A–D and B–C:

| Vertex | A | B | C | D | Sum |
| --- | --- | --- | --- | --- | --- |
| Degree | 3 | 2 | 2 | 1 | 8 |

There are 4 edges, and $2 \times 4 = 8$.

The sum is always even. A list of degrees with an odd sum therefore belongs to no graph at all. [1] No graph has the degrees 4, 4, 3, 3 and 3, because they add up to 17.

The usual mistake is to use this backwards. An even sum does not prove that a simple graph with these degrees exists. [1] The degrees 3, 3, 1 and 1 add up to 8. But in a simple graph on four vertices, a vertex of degree 3 is joined to all the others. With two such vertices, both of the others have a degree of at least 2, not 1.

### In and out

In a directed graph, each edge starts at one vertex and ends at one vertex. The **out-degree** of a vertex is the number of edges that start there. The **in-degree** is the number of edges that end there. [4]

An edge adds 1 to one out-degree and 1 to one in-degree. So the out-degrees add up to $E$, and the in-degrees also add up to $E$. [4] Neither sum is $2E$. For the three edges A→B, A→C and C→B:

| Vertex | A | B | C | Sum |
| --- | --- | --- | --- | --- |
| Out-degree | 2 | 0 | 1 | 3 |
| In-degree | 0 | 2 | 1 | 3 |

### A walk along every edge

In an undirected graph, a **walk** goes from vertex to vertex along edges, and may use a vertex or an edge again. A walk that uses every edge exactly once and returns to its start is an **Euler circuit**. [5]

It is possible only if every degree is even. Whenever the walk passes through a vertex, it arrives along one edge and leaves along another, so the edges there are used two at a time. At the starting vertex, the very first departure pairs up with the very last arrival. All the edges are used, so at every vertex they split into pairs. [5] The graph with degrees 3, 2, 2 and 1 above thus has no Euler circuit.

Now take two triangles that share only the vertex A: A–B, B–C, C–A and A–D, D–E, E–A. Here A has degree 4 and the others have degree 2. The walk A, B, C, A, D, E, A uses each edge once. In general, if every degree is even and the graph is **connected**, which means that a walk leads from any vertex to any other, then an Euler circuit exists. [5]$note$
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Combinatorics and Graph Theory: The Basics$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.01.html'),
    (2, $$Discrete Structures for Computing (Western University): Graphs$$, 'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/graphs.html'),
    (3, $$Discrete Mathematics, An Open Introduction: Definitions$$, 'https://discrete.openmathbooks.org/dmoi3/sec_gt-intro.html'),
    (4, $$Discrete Structures for Computing (Western University): Directed Graphs$$, 'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/directedgraphs.html'),
    (5, $$Combinatorics and Graph Theory: Euler Circuits and Walks$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.02.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('vertex-degree', $card$What does the degree of a vertex count in an undirected graph?$card$, $card$The edge ends at that vertex.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.01.html'),
    ('handshake-lemma', $card$What does the handshake lemma say about an undirected graph?$card$, $card$Its degrees add up to twice the number of edges.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.01.html'),
    ('even-degree-sum-not-enough', $card$A list of degrees has an even sum. Does this prove that a simple graph with these degrees exists?$card$, $card$No. An even sum is needed, but it is not enough.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.01.html'),
    ('out-degree', $card$What is the out-degree of a vertex in a directed graph?$card$, $card$The number of edges that start at it.$card$, 'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/directedgraphs.html'),
    ('euler-circuit', $card$What is an Euler circuit?$card$, $card$A walk that uses every edge exactly once and returns to its start.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.02.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('self-loop-degree', 'degree-sequence-parity', 'in-degree-sum', 'euler-circuit-even-degrees');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'cycles-trees', 2, $$Connection, cycles and trees$$, $note$Edges matter mostly because you can follow them one after another. This raises two questions. Can you get from any vertex to any other, and is there more than one way to do it? All graphs here are simple and undirected.

### Paths and components

A **walk** goes from vertex to vertex along edges. A **path** is a walk that visits no vertex twice. [1] Some books call every walk a path, and then say **simple path** for one without repeats. [2]

A graph is **connected** if there is a path between any two of its vertices. A graph that is not connected falls into separate connected pieces, its **components**. [1] A vertex without edges is a component by itself.

A **cycle** is a walk of at least three edges that ends where it started and visits no vertex twice before that. [3] Some books let a cycle repeat vertices, and call this kind a **simple cycle**. In a directed graph, paths and cycles follow the edges in their direction. There, a cycle can have just two edges, A→B and B→A, or even one, if self loops are allowed. [9]

### Two routes make a cycle

Suppose that two different paths lead from $u$ to $v$. They part at some vertex. Since both end at $v$, they must meet again. From the parting to the next vertex that they share, the two routes together form a cycle. So two vertices with two different paths between them are proof of a cycle. Without cycles, two vertices have at most one path between them. [4]

Take the edges A–B, B–C, C–D and B–D, and a vertex F without edges. Two paths lead from A to D: A, B, D and A, B, C, D. They part at B and meet at D, which gives the cycle B, C, D. Nothing more follows. The paths have different lengths, and F shows that the graph need not be connected.

### Trees

A **tree** is a connected graph without cycles. [5] A tree with $n$ vertices always has $n - 1$ edges. To see why, use the fact that a tree with at least two vertices has a vertex of degree 1, meaning one with a single edge. Remove that vertex and its edge, and a smaller tree is left. Repeat until one vertex remains. This takes $n - 1$ rounds, with one edge removed in each. [5]

Trees are the barest way to stay connected. With fewer than $n - 1$ edges, a graph on $n$ vertices cannot be connected. [5] If you add an edge between two vertices of a tree that are not adjacent, you get exactly one cycle: the new edge together with the only path that joined the two before. [6]

Every connected graph contains a tree that includes all its vertices. [5] So a connected graph with exactly as many edges as vertices is such a tree with one edge added, and has exactly one cycle. The cycle can have any number of edges from 3 up to the number of vertices, so it need not pass through every vertex.

### Forests

A graph without cycles, connected or not, is a **forest**. [5] Each of its components is a tree, and so has one more vertex than it has edges. [7] A vertex without edges counts as a tree too. So in a forest:

$$
\text{number of trees} = \text{number of vertices} - \text{number of edges}
$$

A forest of three trees with 5, 4 and 2 vertices has $4 + 3 + 1 = 8$ edges and 11 vertices, and $11 - 8 = 3$.

### Many edges do not connect a graph

Too few edges rule out a connected graph. The usual mistake is to think that many edges guarantee one. The edges may all lie inside some parts of the graph, and never link those parts to the rest. [8] Take two groups of 5 vertices, join every pair inside each group, and add no edge between the groups. That makes $10 + 10 = 20$ edges on 10 vertices, and still two components.$note$
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms (Erickson): Basic Graph Algorithms, walks, paths and components$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    (2, $$Massachusetts Institute of Technology, 6.006: Breadth-First Search, Paths$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/196a95604877d326c6586e60477b59d4_MIT6_006S20_lec9.pdf#page=3'),
    (3, $$University of Toronto, CSC110/111: Cycles and Trees$$, 'https://www.cs.toronto.edu/~david/course-notes/csc110-111/17-graphs/06-cycles-and-trees.html'),
    (4, $$Discrete Mathematics, An Open Introduction: Trees$$, 'https://discrete.openmathbooks.org/dmoi3/sec_trees.html'),
    (5, $$Combinatorics and Graph Theory: Trees$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.05.html'),
    (6, $$Algorithms, 4th edition: Minimum Spanning Trees, Underlying principles$$, 'https://algs4.cs.princeton.edu/43mst/'),
    (7, $$Mathematics for Computer Science: Forests and Trees$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=537'),
    (8, $$University of Toronto, CSC110/111: A Limit for Connectedness$$, 'https://www.cs.toronto.edu/~david/course-notes/csc110-111/17-graphs/05-a-limit-of-connectedness.html'),
    (9, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('path-in-graph', $card$In graph theory, how does a path (in the strict sense) differ from a walk?$card$, $card$A path visits no vertex twice. A walk may.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    ('connected-graph', $card$When is an undirected graph connected?$card$, $card$When there is a path between any two of its vertices.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    ('graph-component', $card$What are the components of an undirected graph?$card$, $card$The separate connected pieces that it falls into.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    ('tree-definition', $card$What makes an undirected graph a tree?$card$, $card$It is connected and has no cycles.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.05.html'),
    ('tree-extra-edge', $card$Why does a tree get a cycle when you join two of its non-adjacent vertices by a new edge?$card$, $card$A path between them already existed, and the new edge closes it.$card$, 'https://algs4.cs.princeton.edu/43mst/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('tree-edge-count', 'forest-component-count', 'two-paths-imply-cycle', 'many-edges-still-disconnected', 'connected-v-edges-one-cycle');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'bipartite-planar', 3, $$Bipartite and planar graphs$$, $note$Some graphs have a special structure, and so have properties that graphs in general lack. This section looks at two such kinds. All graphs here are simple and undirected.

### Two groups

A graph is **bipartite** if its vertices can be divided into two groups so that every edge joins a vertex of one group to a vertex of the other. No edge may lie inside a group. [1]

Sometimes the meaning of the edges guarantees this. Take workers and shifts as vertices, with an edge for each shift that a worker covers. An edge can only join a worker to a shift, so the graph is bipartite whatever the rota says. Now take only workers, with an edge between two who have shared a shift. All vertices are of one kind, and nothing keeps three workers from being joined in a triangle. Such a graph may happen to be bipartite, but it is not certain to be.

### The cycle test

Follow a cycle in a bipartite graph. Every edge takes you to the other group, so the groups alternate. To be back in the first group at the end, you need an even number of edges. A cycle with an odd number of edges therefore cannot occur. The reverse is also true: a graph is bipartite exactly when all its cycles have an even number of edges. [2]

Try a cycle of five vertices, A to E. Put A in group 1, B in 2, C in 1, D in 2 and E in 1. But E is joined to A, which is also in group 1. With a sixth vertex F in group 2 between E and A, the division works.

### Drawing without crossings

A graph is **planar** if it can be drawn in the plane so that no edges cross. One drawing with crossings proves nothing, because another may have none. [3] Draw four vertices as a square with both diagonals. The diagonals cross, but you can lead one of them round the outside.

The regions into which a drawing without crossings divides the plane are its **faces**. The region around the outside counts as one. [3] For a connected planar graph with $V$ vertices, $E$ edges and $F$ faces, **Euler's formula** holds: [3] [4]

$$
V - E + F = 2
$$

The square with diagonals has $4 - 6 + 4 = 2$. Since $V$ and $E$ belong to the graph, $F = 2 - V + E$ is the same in every drawing of it without crossings. Only the count is fixed. Take a triangle with a fourth vertex joined to one corner. That vertex can be drawn inside or outside the triangle. There are 2 faces both times, but their borders differ.

### Too many edges for the plane

Take a simple, connected planar graph with at least 3 vertices. Go round every face of its drawing and count the edges along the way. Each edge has two sides and is counted once for each of them, which makes $2E$ in total. Every face takes at least 3 edges, so $3F \le 2E$. Together with Euler's formula this gives: [4] [5]

$$
E \le 3V - 6
$$

If the graph has no triangles, every face takes at least 4 edges, so $4F \le 2E$. [3] That means $F \le E/2$. Since $F = 2 - V + E$, this says that $2 - V + E \le E/2$. Take away $E/2$ and add $V - 2$ on both sides, which leaves $E/2 \le V - 2$. Doubled, this is a stricter limit: [6]

$$
E \le 2V - 4
$$

It applies to every bipartite graph that is simple, connected and planar with at least 3 vertices, because a triangle is a cycle with an odd number of edges.

Suppose that 3 workers each cover the same 4 shifts. This graph has $V = 7$ and $E = 12$. The general limit, $3 \times 7 - 6 = 15$, is not broken. But the graph is bipartite, and the limit without triangles is $2 \times 7 - 4 = 10$. So it is not planar.

The usual mistake is to use a limit backwards. A graph that breaks a limit is not planar, but a graph within the limits may still not be planar. [4]$note$
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Combinatorics and Graph Theory: Introduction to Graph Theory$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section04.04.html'),
    (2, $$Combinatorics and Graph Theory: Bipartite Graphs$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.04.html'),
    (3, $$Discrete Mathematics, An Open Introduction: Planar Graphs$$, 'https://discrete.openmathbooks.org/dmoi3/sec_planar.html'),
    (4, $$Applied Combinatorics: Planar Graphs$$, 'https://www.appliedcombinatorics.org/book/s_graphs_planar.html'),
    (5, $$Combinatorics and Graph Theory: Coloring Planar Graphs$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section05.10.html'),
    (6, $$Wikipedia: Planar graph, Other criteria$$, 'https://en.wikipedia.org/wiki/Planar_graph#Other_criteria')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('bipartite-graph', $card$What is a bipartite graph?$card$, $card$One whose vertices can be divided into two groups so that every edge joins one group to the other.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section04.04.html'),
    ('planar-graph', $card$When is a graph planar?$card$, $card$When it can be drawn in the plane so that no edges cross.$card$, 'https://discrete.openmathbooks.org/dmoi3/sec_planar.html'),
    ('drawing-with-crossings', $card$A drawing of a graph has crossing edges. Why does this not prove that the graph is not planar?$card$, $card$Another drawing of the same graph may have no crossings.$card$, 'https://discrete.openmathbooks.org/dmoi3/sec_planar.html'),
    ('outer-face', $card$A planar graph is drawn without crossings. Is the region around the outside one of its faces?$card$, $card$Yes.$card$, 'https://discrete.openmathbooks.org/dmoi3/sec_planar.html'),
    ('planar-edge-limit-one-way', $card$A simple graph has $V$ vertices, at least 3, and no more than $3V - 6$ edges. Does that prove that it is planar?$card$, $card$No. More edges rule out a planar graph, but fewer do not guarantee one.$card$, 'https://www.appliedcombinatorics.org/book/s_graphs_planar.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('bipartite-natural-example', 'cycle-graph-bipartite', 'three-utilities-nonplanar', 'euler-formula-two-drawings');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'edge-adjacency-lists', 4, $$Edge lists and adjacency lists$$, $note$A program cannot look at a drawing. It has to store the graph in a form that quickly answers what the program asks most often, such as who the neighbours of a vertex are. How many edges there are also affects which form fits. Here $V$ is the number of vertices and $E$ the number of edges.

### Dense and sparse

The **density** of a simple undirected graph is the number of edges divided by the largest number possible, $V(V - 1)/2$. It is 0 without edges, and 1 when every two vertices are joined. [1] The closer it is to 1, the fewer pairs are left without an edge.

A graph is **sparse** if it has far fewer edges than pairs of vertices, and **dense** if it has nearly as many. [2] Do not judge by comparing $E$ with $V$. A graph with 101 vertices and 101 edges has a density of only $101/5{,}050 = 0.02$. Large graphs from the real world tend to be sparse. [3]

### Edge lists

The simplest form is an **edge list**: one pair of vertices for each edge. It is short and easy to save in a file. But to find the neighbours of one vertex, you have to read the whole list. [3]

It also has a gap. A vertex appears in the list only as an end of an edge. So a vertex without edges, called an **isolated vertex**, does not appear at all. [4] To keep isolated vertices, store the vertices separately as well.

### Adjacency lists

**Adjacency lists** hold one list for each vertex, with its neighbours. [5] Take the vertices A to E and the edges A–B, A–C, B–C and C–D:

| Vertex | Its list |
| --- | --- |
| A | B, C |
| B | A, C |
| C | A, B, D |
| D | C |
| E | (empty) |

To find the neighbours of a vertex, read only its own list. The number of steps grows with the number of its neighbours, not with the size of the graph. [5]

In an undirected graph each edge is stored twice, once in the list of each end. [5] Here 4 edges make 8 entries. The isolated vertex E keeps its place. The space needed is $O(V + E)$. [5] This means that it grows at most in proportion to $V + E$.

### Edges that come in

In a directed graph, each edge is stored once, normally in the list of the vertex where it starts. [5] The list of $u$ then says where you can go from $u$. It does not say which vertices have an edge to $u$. To find those, you may have to search the lists of all the vertices. [6]

If you need them for every vertex, do not repeat that search each time. Build the **reverse graph**, which has the same vertices with every edge turned round:

1. Make a new, empty list for each vertex.
2. Go through the old lists once. For each $v$ in the old list of $u$, add $u$ to the new list of $v$.

For the edges A→B, A→C, B→C and C→A:

| Vertex | Old list (edges out) | New list (edges in) |
| --- | --- | --- |
| A | B, C | C |
| B | C | A |
| C | A | A, B |

This takes only $O(V + E)$ steps for all vertices together, because every list and every edge is handled once. [7] A separate search for each vertex would mean $V$ passes through the lists. A table with a cell for every pair of vertices would also show the incoming edges, but it has $V \times V$ cells to fill and read, far more than $V + E$ when there are few edges.

The usual mistake is to read a list of outgoing edges as if its edges could also be followed back. This is certain only in an undirected graph.$note$
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$NetworkX documentation: density$$, 'https://networkx.org/documentation/stable/reference/generated/networkx.classes.function.density.html'),
    (2, $$Massachusetts Institute of Technology, 6.006: Review on Graphs, Representation Tradeoffs$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/6d8aaabf67d391877f978172b293d7be_MIT6_006F11_rec13.pdf#page=2'),
    (3, $$Algorithms, 4th edition, lecture slides: Graph representations$$, 'https://algs4.cs.princeton.edu/lectures/keynote/41UndirectedGraphs.pdf#page=24'),
    (4, $$NetworkX documentation: Edge List$$, 'https://networkx.org/documentation/stable/reference/readwrite/edgelist.html'),
    (5, $$Algorithms (Erickson): Basic Graph Algorithms, Adjacency Lists (this page and the next)$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=9'),
    (6, $$Open Data Structures: AdjacencyLists, A Graph as a Collection of Lists$$, 'https://opendatastructures.org/ods-java/12_2_AdjacencyLists_Graph_a.html'),
    (7, $$Algorithms, 4th edition: Digraph.java, reverse$$, 'https://algs4.cs.princeton.edu/42digraph/Digraph.java.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('sparse-graph', $card$When is a graph called sparse?$card$, $card$When it has far fewer edges than pairs of vertices.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/6d8aaabf67d391877f978172b293d7be_MIT6_006F11_rec13.pdf#page=2'),
    ('adjacency-lists', $card$How do adjacency lists store an undirected graph?$card$, $card$As one list for each vertex, which holds its neighbours.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=9'),
    ('adjacency-lists-space', $card$How does the space for the adjacency lists of a graph grow with $V$ vertices and $E$ edges?$card$, $card$In proportion to $V + E$.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=9'),
    ('reverse-graph', $card$What is the reverse of a directed graph?$card$, $card$The same vertices, with every edge turned round.$card$, 'https://algs4.cs.princeton.edu/42digraph/Digraph.java.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('density-near-one', 'edge-list-isolated-vertices', 'undirected-list-entries', 'reverse-adjacency-lists');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'adjacency-matrices', 5, $$Adjacency matrices and choosing a form$$, $note$A list of a vertex's neighbours is good for going through them. It is less good for a yes or no question: is there an edge between these two vertices? A table of all pairs answers that at once. Here $V$ is the number of vertices, $E$ the number of edges, and the graphs are simple.

### The table of pairs

An **adjacency matrix** has one row and one column for each vertex. The cell in row $u$ and column $v$ holds 1 if there is an edge from $u$ to $v$, and 0 if not. [1] For the undirected edges A–B, A–C, B–C, B–D and C–D:

| | A | B | C | D |
| --- | --- | --- | --- | --- |
| **A** | 0 | 1 | 1 | 0 |
| **B** | 1 | 0 | 1 | 1 |
| **C** | 1 | 1 | 0 | 1 |
| **D** | 0 | 1 | 1 | 0 |

In an undirected graph, rows and columns mirror each other, because an edge between $u$ and $v$ goes both ways. [1]

### One cell is quick, a row is not

To check one edge, read one cell. That takes **constant time**: the number of steps does not grow with the graph. With an unsorted list of the neighbours of $u$, you may have to read the whole list before you know that $v$ is not in it. [1] [2]

To list the neighbours of $u$, the matrix is the slower one. Nothing tells you which cells of the row hold a 1, so you must read all $V$ of them, even if $u$ has only one neighbour. [1] A list holds nothing but the neighbours.

The matrix also takes $V \times V$ cells, however few edges there are. [1] With 20,000 vertices of degree 5, that is 400 million cells. Adjacency lists would hold $20{,}000 \times 5 = 100{,}000$ entries.

### Sets instead of lists

Often a program needs both: to list neighbours and to check single edges. For this, keep the neighbours of each vertex in a **hash set**. This is a store that can look up an item in constant time on average, however many items it holds. [2] [3]

| | Matrix | Unsorted lists | Hash sets |
| --- | --- | --- | --- |
| Space | $V^2$ | $V + E$ | $V + E$ |
| Check one edge at $u$ | 1 | up to the degree of $u$ | 1 on average |
| List the neighbours of $u$ | $V$ | degree of $u$ | degree of $u$ |

The table shows how each cost grows, not the exact number of steps. [3]

For a sparse graph, which has far fewer edges than pairs of vertices, the matrix is nearly all zeros, and hash sets suit both needs. For a dense graph, with nearly as many edges as pairs, the matrix wastes little and is simple and fast. [3]

### Squaring the matrix

Multiply the adjacency matrix $M$ by itself. For the entry in row $i$ and column $j$ of $M^2$, go along row $i$ and down column $j$ of $M$ together. Multiply the two cells for each vertex $k$, and add up the results.

A product is 1 only if $i$ is joined to $k$ and $k$ is joined to $j$. Otherwise it is 0. So the entry counts the vertices $k$ that lead from $i$ to $j$ in two steps. [4] In an undirected graph, if $i$ and $j$ are different, these are exactly the vertices joined to both.

Row A is 0, 1, 1, 0 and column D is 0, 1, 1, 0. The entry is $0 + 1 + 1 + 0 = 2$, for B and C.

In general, multiply $n$ copies of $M$ to get $M^n$. Its entries count the walks of exactly $n$ edges from $i$ to $j$, where a **walk** goes from vertex to vertex along edges and may repeat them. [5] The usual mistake is to read the entry as a distance. B and C are joined directly, yet their entry in $M^2$ is 2, because of the two-step walks through A and D.$note$
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms (Erickson): Basic Graph Algorithms, Adjacency Matrices (this page and the next)$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=10'),
    (2, $$Algorithms (Erickson): Basic Graph Algorithms, Adjacency Lists (this page and the next)$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=9'),
    (3, $$Algorithms (Erickson): Basic Graph Algorithms, Comparison$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=12'),
    (4, $$Open Data Structures: AdjacencyMatrix, Representing a Graph by a Matrix$$, 'https://opendatastructures.org/ods-java/12_1_AdjacencyMatrix_Repres.html'),
    (5, $$Mathematics for Computer Science: Adjacency Matrices$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=436')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('adjacency-matrix-cell', $card$What does the cell in row $u$ and column $v$ of an adjacency matrix tell you?$card$, $card$Whether there is an edge from $u$ to $v$.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=10'),
    ('adjacency-matrix-space', $card$What decides how much space an adjacency matrix takes?$card$, $card$Only the number of vertices. It is the square of that number.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=11'),
    ('adjacency-matrix-mirror', $card$Why is the adjacency matrix of an undirected graph its own mirror image across the diagonal?$card$, $card$An edge between $u$ and $v$ goes both ways, so it fills both cells.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=11'),
    ('adjacency-matrix-dense', $card$For what kind of graph does an adjacency matrix waste little space?$card$, $card$A dense one, with nearly as many edges as pairs of vertices.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=12')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('matrix-constant-time-operation', 'matrix-neighbour-scan', 'sparse-with-edge-tests', 'adjacency-matrix-squared-meaning');
