INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'graph-connectivity';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'components-bridges', 0, $$Components, bridges and articulation points$$, $note$In a network of roads or cables, two questions matter. Which places can reach each other? And which single failure would cut some of them off?

### Connected components

A **graph** is a set of points, called **vertices**, and of **edges** that each join two of them. In an **undirected** graph, every edge works both ways. Here, no two edges join the same pair. The **degree** of a vertex is the number of edges that meet at it. A **walk** goes from vertex to vertex along edges. A **path** is a walk that visits no vertex twice. A **cycle** is a walk of at least three edges that ends where it started and visits no vertex twice before that. Some books call these a simple path and a simple cycle. [1]

A **connected component** of an undirected graph is a group of vertices in which each can reach every other by a path. The group is also as large as possible: no path leads to a vertex outside it. [1] [2] Two of its vertices need not share an edge, because a path through others is enough.

Take nine vertices, A to I, and these edges:

- A–B, B–C, C–D, D–A
- C–E, E–F, F–C
- F–G
- H–I

There are two components: A to G, and H with I.

### Single points of failure

A **bridge** is an edge whose removal raises the number of components. An edge is a bridge exactly when it lies on no cycle. [1] If it lies on a cycle, the rest of the cycle still joins its two ends. If it lies on none, there is no other way between them. In the example, F–G and H–I are the bridges.

An **articulation point** is a vertex whose removal raises the number of components. Its edges are removed with it. [3] Here these are C and F. Without C, the vertices A, B and D lose contact with E, F and G. Without F, the vertex G is alone. But G is not an articulation point: it has only one edge, so no path between two other vertices needs it.

A common mistake is to expect a bridge at every articulation point. C has none. All of its edges lie on cycles, but the two cycles meet only in C.

### Finding them with one search

You could remove each edge or vertex in turn and count the components again. One **depth-first search** of each component does it faster. [1] The search moves on to an unvisited neighbour while there is one, and otherwise steps back.

The edges that lead to new vertices form a tree. Its top is the start, called the **root**. If $c$ was first reached from $v$, then $c$ is a **child** of $v$. The vertices between $v$ and the root, and the root itself, are the **ancestors** of $v$. Each edge outside the tree joins a vertex to one of its ancestors, and is a **back edge**. [4]

Now look at $c$ and everything below it. How far up do their back edges reach?

- The edge from $v$ to $c$ is a bridge exactly when none of them reaches $v$ or an ancestor of $v$. [4]
- If $v$ is not the root, it is an articulation point exactly when it has at least one child $c$ for which none of them reaches an ancestor of $v$. [3]
- The root is an articulation point exactly when it has more than one child. [3]

The first two rules differ because a back edge to $v$ itself replaces the lost edge, but is no help when $v$ is the vertex that is lost.

Suppose a search starts at A and visits B, C, D, E, F and G in that order. The child G of F has no back edge. So F–G is a bridge, and F is an articulation point. The root A has one child, B, so A is not one.

If each vertex has a list of its neighbours, the whole search takes time proportional to the number of vertices plus the number of edges. [3] [4]$note$
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Undirected Graphs$$, 'https://algs4.cs.princeton.edu/41graph/'),
    (2, $$Algorithms for Competitive Programming: Search for connected components$$, 'https://cp-algorithms.com/graph/search-for-connected-components.html#search-for-connected-components-in-a-graph'),
    (3, $$Algorithms for Competitive Programming: Finding articulation points$$, 'https://cp-algorithms.com/graph/cutpoints.html#algorithm'),
    (4, $$Algorithms for Competitive Programming: Finding bridges$$, 'https://cp-algorithms.com/graph/bridge-searching.html#algorithm')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('bridge-definition', $card$What does removing a bridge do to an undirected graph?$card$, $card$It raises the number of connected components.$card$, 'https://algs4.cs.princeton.edu/41graph/'),
    ('articulation-point-definition', $card$What is an articulation point of an undirected graph?$card$, $card$A vertex whose removal, together with its edges, raises the number of connected components.$card$, 'https://cp-algorithms.com/graph/cutpoints.html#algorithm'),
    ('undirected-back-edge', $card$In a depth-first search of an undirected graph, what is a back edge?$card$, $card$An edge outside the search tree that joins a vertex to one of its ancestors.$card$, 'https://cp-algorithms.com/graph/bridge-searching.html#algorithm'),
    ('search-root-articulation', $card$When is the root of a depth-first search tree of an undirected graph an articulation point?$card$, $card$When it has more than one child in the tree.$card$, 'https://cp-algorithms.com/graph/cutpoints.html#algorithm'),
    ('bridge-finding-time', $card$How long does one depth-first search take to find all bridges of a connected graph in which each vertex has a list of its neighbours?$card$, $card$Time proportional to the number of vertices plus the number of edges.$card$, 'https://cp-algorithms.com/graph/bridge-searching.html#algorithm')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('connected-component-meaning', 'bridge-lies-on-no-cycle', 'star-articulation-point', 'two-triangles-sharing-vertex', 'back-edge-to-parent-only');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'strong-components', 1, $$Strongly connected components$$, $note$In a **directed** graph every edge has a direction, and a directed path follows the edges forwards only. So you may get from one vertex to another, but not back.

### A way there and a way back

Two vertices are **strongly connected** if a directed path leads from the first to the second, and another leads back. [1] The two paths may run through different vertices, and no direct edge is needed.

A **strongly connected component** is a group of vertices in which every two are strongly connected, and which no further vertex could join. Every vertex is in exactly one such component, perhaps alone. [2]

Write A→B for an edge from A to B, and take these edges:

- A→B, B→C, C→A
- B→D, C→D
- D→E, E→D
- E→F

The components are {A, B, C}, {D, E} and {F}. A can reach D, but D cannot reach A.

### The condensation

Shrink each component to one node, and draw an edge between two nodes if some edge leads from the one component to the other. This is the **condensation**. [2] Here it is {A, B, C} → {D, E} → {F}.

The condensation never has a directed cycle. If you could go from one component through others and back, all their vertices could reach each other and would be one component. [2]

Now add an edge to the graph. Every old path is still there, so no component splits. New paths can only merge components. [3] Adding A→F changes nothing here. Adding F→A makes all three one.

### Giving every edge a direction

Can you direct every edge of a connected undirected graph so that all vertices can still reach each other? A **bridge** is an edge whose removal would disconnect the graph. It is the only edge between its two sides, so once it has a direction, no edge leads back. By **Robbins' theorem**, nothing else stands in the way: suitable directions exist exactly when there is no bridge. [1] [4] A vertex whose removal would disconnect the graph does no harm. If two rings share one vertex, direct each ring all the way round.

### Kosaraju's algorithm

In a depth-first search, a vertex **finishes** when the search steps back from it for good. The method is: [2]

1. Search the whole graph, and start again at an unvisited vertex while there is one. Note the order in which the vertices finish.
2. Reverse every edge.
3. Take the vertex that finished last among those without a component. Search the reversed graph from it, and ignore vertices that already have a component. Everything reached is one component. Repeat until every vertex has one.

In the example above, the vertices can finish in the order F, E, D, C, B, A. Step 3 then finds {A, B, C} from A, {D, E} from D, and {F}.

The vertex that finished last of all is in a component that no edge enters from another. In the original graph, a search from there could run on into other components. Reversing keeps the components the same, because a way there and a way back change places, but it turns round each edge between components. So the component with no way in becomes one with no way out, and the search stays inside it. [2]

### Tarjan's algorithm

Tarjan's algorithm searches the graph only once. The first vertex of a component to be visited is the component's **root**. All vertices of the component are assigned to it at once, when the search finishes the root. [2]

Suppose the search is at $v$ and meets an edge to a vertex $u$ that was already visited: [2]

- **$u$ is not assigned yet.** The root of its component is unfinished, so the search passed it on the way to $v$. So $u$ can reach the root, the root can reach $v$, and $v$ can reach $u$. They share a component.
- **$u$ is already assigned.** Its component was complete without $v$, and the edge only leads out to it.

If the example is visited in the order A to F, the edge C→A meets an unassigned vertex. Later, B→D meets an assigned one.$note$
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/'),
    (2, $$Algorithms for Competitive Programming: Strongly connected components and the condensation graph$$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions'),
    (3, $$Haeupler and others: Incremental Cycle Detection, Topological Ordering, and Strong Component Maintenance, section 6$$, 'https://arxiv.org/pdf/1105.2397#page=26'),
    (4, $$Algorithms for Competitive Programming: Strong Orientation$$, 'https://cp-algorithms.com/graph/strong-orientation.html#solution')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('strong-component-membership', $card$In how many strongly connected components of a directed graph is each vertex?$card$, $card$In exactly one. It may be the only vertex there.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions'),
    ('condensation-nodes-edges', $card$What are the nodes and edges of the condensation of a directed graph?$card$, $card$One node for each strongly connected component, and an edge wherever some edge leads from one component to another.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions'),
    ('reversal-keeps-components', $card$What happens to the strongly connected components when every edge of a directed graph is reversed?$card$, $card$They stay the same: a way there and a way back only change places.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#description-of-the-algorithm'),
    ('last-finished-vertex', $card$A depth-first search visits a whole directed graph. What is special about the component of the vertex that finishes last?$card$, $card$No edge enters it from another strongly connected component.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#description-of-the-algorithm'),
    ('component-root-tarjan', $card$In Tarjan's algorithm, what is the root of a strongly connected component?$card$, $card$The vertex of the component that the search visits first.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#tarjans-strongly-connected-components-algorithm')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('strongly-connected-meaning', 'new-edge-strong-components', 'one-way-streets-need-no-bridge', 'condensation-is-acyclic', 'kosaraju-why-reverse', 'tarjan-visited-vertex-rule');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'minimum-spanning-trees', 2, $$Minimum spanning trees$$, $note$Suppose some towns must be joined by cable as cheaply as possible, and the cost of each possible link is known. The towns are the vertices of an undirected graph, the links are its edges, and each edge has a number, its **weight**.

### Spanning trees

A **tree** is a connected graph without cycles, so exactly one path joins any two vertices. [3] A **spanning tree** of a graph consists of edges of the graph that form a tree and reach all of its vertices. Only a connected graph has one. [1] [2]

On $n$ vertices, every spanning tree has exactly $n - 1$ edges, however many edges the graph has. [3] Start with $n$ separate vertices. An edge that closes no cycle joins two separate pieces, so one piece fewer is left. Getting from $n$ pieces to one takes $n - 1$ such edges.

A **minimum spanning tree** (MST) is a spanning tree with the smallest possible sum of weights. Weights may be zero or negative. [1]

Take the vertices P, Q, R and S:

| Edge | R–S | P–Q | Q–R | P–R | Q–S |
| --- | --- | --- | --- | --- | --- |
| Weight | 1 | 4 | 6 | 8 | 10 |

The MST is R–S, P–Q and Q–R, with weight 11.

### Not a map of shortest paths

An MST makes the total small, not the distance between each pair. [4] From P to R the tree needs $4 + 6 = 10$, but the edge P–R, which is not in it, only 8. The detour can be far longer. In a ring of 10 edges of weight 1, an MST leaves out one edge. Its two ends are 1 apart in the graph and 9 apart in the tree.

### When an edge is added

A new edge between two vertices of a tree creates exactly one cycle. To update an MST, add the new edge and then delete the heaviest edge on that cycle. [1] Suppose the example gets an edge P–S of weight 5. The cycle has the weights 4, 6, 1 and 5. Q–R goes, and the MST now weighs $11 + 5 - 6 = 10$. If the new edge is the heaviest, the old tree stays.

### Only the order counts

An MST can be found just by comparing weights. So if you add the same number to all weights, or multiply all of them by the same positive number, the same edges form an MST as before. [1] The same holds for any formula that always keeps the smaller weight smaller. Test a formula on negative weights too. Dropping the minus signs turns $-6 < 1$ into $6 > 1$. The order changes, so the MST can change too.

### Is there only one?

If all weights are different, there is exactly one MST. Given two, you could swap an edge and get a lighter tree. [1] [5] With repeated weights there may be several: in the ring above, any edge can be the one left out. But there need not be. If P–R in the table weighed 10, like Q–S, that graph would still have only one MST. So different weights are sufficient for a single MST, but not necessary. [5]$note$
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Minimum Spanning Trees$$, 'https://algs4.cs.princeton.edu/43mst/'),
    (2, $$MIT OpenCourseWare 6.046J, Lecture 12: Minimum Spanning Tree$$, 'https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/4a7fdddff3bc419c70bb470106a1663a_MIT6_046JS15_lec12.pdf'),
    (3, $$Algorithms for Competitive Programming: Prim's algorithm$$, 'https://cp-algorithms.com/graph/mst_prim.html#minimum-spanning-tree-prims-algorithm'),
    (4, $$McGill University, COMP 252: Minimal Spanning Tree and Shortest Path Problems$$, 'https://www.cs.mcgill.ca/~ytamit/files/mst_sp.pdf#page=1'),
    (5, $$Jeff Erickson, Algorithms: Minimum Spanning Trees$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/07-mst.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('spanning-tree-definition', $card$What is a spanning tree of a graph?$card$, $card$Edges of the graph that form a tree and reach all of its vertices.$card$, 'https://algs4.cs.princeton.edu/41graph/'),
    ('minimum-spanning-tree-definition', $card$What makes a spanning tree a minimum spanning tree?$card$, $card$No other spanning tree of the graph has a smaller sum of weights.$card$, 'https://algs4.cs.princeton.edu/43mst/'),
    ('tree-plus-one-edge', $card$What happens when you add an edge between two vertices of a tree?$card$, $card$It creates exactly one cycle.$card$, 'https://algs4.cs.princeton.edu/43mst/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('spanning-tree-edge-count', 'mst-is-not-shortest-paths', 'new-edge-updates-mst', 'weight-change-that-breaks-mst', 'distinct-weights-unique-mst');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'kruskal-prim-union-find', 3, $$Kruskal, Prim and union-find$$, $note$A **minimum spanning tree** (MST) joins all vertices of a connected graph, without a cycle, by edges with the smallest total weight. Trying every possible tree can take far too long. [1] Kruskal's and Prim's algorithms instead add one edge at a time, always the lightest that their rule allows.

### Kruskal's algorithm

This algorithm grows many small trees until they are one. [2]

1. Treat every vertex as a tree of its own.
2. Sort the edges from lightest to heaviest.
3. Take the next edge. If its ends are in different trees, keep it, which joins the two trees. If its ends are in the same tree, skip it, because it would close a cycle.
4. Repeat step 3 until only one tree is left.

Take the edges C–D 1, A–B 4, A–C 5, B–C 6, B–D 8 and D–E 9, where the number is the weight. The algorithm keeps C–D, A–B and A–C, skips B–C and B–D, and keeps D–E. The total is $1 + 4 + 5 + 9 = 19$.

### Prim's algorithm

This algorithm grows a single tree. [3]

1. Start with any one vertex as the tree.
2. Of all edges with one end in the tree and the other outside it, add the lightest, together with its new vertex.
3. Repeat step 2 until the tree holds every vertex.

In the same graph, starting at A:

| Edges that leave the tree | Added |
| --- | --- |
| A–B 4, A–C 5 | A–B |
| A–C 5, B–C 6, B–D 8 | A–C |
| C–D 1, B–D 8 | C–D |
| D–E 9 | D–E |

C–D is the lightest edge of all, but it has to wait until the tree touches it. In the second row, the edge added starts at A, not at the newest vertex B. Only the weight of the edge itself counts, not how far its new vertex is from the start.

### Union-find

Kruskal's algorithm must ask again and again whether two vertices are in the same tree. A **union-find** structure answers this quickly. It stores sets that do not overlap, each as a tree of links: every element links to a **parent**, up to the element at the top, the **root**. These trees are only bookkeeping, not the trees that Kruskal's algorithm builds. [4]

- **Find**, written find(x), follows the links from x up to the root, which stands for the whole set. Two elements are in the same set exactly when find gives the same root for both, even if their parents differ.
- **Union** finds the roots of two sets and, if they differ, links one root to the other. [4]

### Keeping the trees low

If union links the roots carelessly, a tree can become one long chain, and find may have to pass every element. [4]

**Union by rank** changes union. The **height** of a tree is the largest number of links between an element and the root. Without path compression, described next, the rank is simply the height. Union links the root of the lower tree to the root of the higher one. A strictly lower tree fits beneath without adding height. Only two equal heights give a tree that is one higher. So each extra level needs two trees of the height before, and a tree of height $h$ has at least $2^h$ elements. With $n$ elements, the height is at most $\log_2 n$, the power to which 2 is raised to give $n$. [5]

**Path compression** changes find. Once find has reached the root, it links every element that it passed directly to the root. [4] Suppose a links to b, b to c, and c to the root d. After find(a), all of a, b and c link to d, so the next find from any of them takes one step.

With both improvements, find and union take almost constant time on average over a long series. [4]$note$
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$MIT OpenCourseWare 6.046J, Lecture 12: Minimum Spanning Tree$$, 'https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/4a7fdddff3bc419c70bb470106a1663a_MIT6_046JS15_lec12.pdf'),
    (2, $$Algorithms for Competitive Programming: Kruskal's algorithm$$, 'https://cp-algorithms.com/graph/mst_kruskal.html#kruskals-algorithm'),
    (3, $$Algorithms, 4th edition: Minimum Spanning Trees$$, 'https://algs4.cs.princeton.edu/43mst/'),
    (4, $$Algorithms for Competitive Programming: Disjoint Set Union$$, 'https://cp-algorithms.com/data_structures/disjoint_set_union.html#build-an-efficient-data-structure'),
    (5, $$Algorithms, 4th edition: Case Study, Union-Find$$, 'https://algs4.cs.princeton.edu/15uf/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('prim-start', $card$What does Prim's algorithm start from?$card$, $card$A tree that is just one vertex. Any vertex will do.$card$, 'https://algs4.cs.princeton.edu/43mst/'),
    ('kruskal-prim-growth', $card$How does the growth of a minimum spanning tree differ between Kruskal's and Prim's algorithms?$card$, $card$Kruskal's grows many trees that merge into one. Prim's grows a single tree.$card$, 'https://cp-algorithms.com/graph/mst_kruskal.html#kruskals-algorithm'),
    ('union-operation', $card$How does a union-find structure join two sets that are stored as trees?$card$, $card$It finds the two roots and links one to the other.$card$, 'https://cp-algorithms.com/data_structures/disjoint_set_union.html#naive-implementation'),
    ('find-worst-chain', $card$Why can find be slow if union links the roots carelessly?$card$, $card$The tree can become one long chain, and find may have to pass every element.$card$, 'https://cp-algorithms.com/data_structures/disjoint_set_union.html#naive-implementation'),
    ('rank-height-limit', $card$With union by rank and no path compression, how high can a union-find tree with $n$ elements be?$card$, $card$At most $\log_2 n$.$card$, 'https://algs4.cs.princeton.edu/15uf/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('kruskal-skip-rule', 'prim-next-edge', 'union-find-same-set-test', 'union-by-rank-height', 'path-compression-purpose');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'cuts-maximum-flow', 4, $$Cuts and maximum flow$$, $note$Split the vertices of a graph into two groups, neither of them empty. This is a **cut**, and an edge with one end in each group **crosses** it. [1] Cuts explain both cheap networks and the limits of flows.

### The lightest crossing edge

A **minimum spanning tree** (MST) joins all vertices of a connected graph, without a cycle, by edges with the smallest total weight. The **cut property** says: a lightest edge that crosses a cut is in at least one MST. [2]

Suppose an MST lacks this edge. Adding it closes a cycle, which must cross the cut a second time. Any other crossing edge on the cycle is at least as heavy. Remove one, and the rest still joins all vertices and is no heavier. [2]

Kruskal's and Prim's algorithms rely on this: each edge they add is a lightest one that leaves one of their trees. [2]

Other crossing edges may be in an MST too. In a triangle with the weights P–Q 2, Q–R 4 and P–R 6, two edges cross between {Q} and {P, R}, and the MST has both. The property promises nothing to a light edge inside a group, which is left out if even lighter edges join its ends.

### Flow networks

A **flow network** is a graph whose edges have a direction. Each edge has a **capacity**, the most that it can carry. One vertex is the **source**, $s$, and another is the **sink**, $t$. A **flow** puts an amount on every edge and obeys two rules: [3]

- No edge carries more than its capacity.
- At every vertex except $s$ and $t$, as much comes in as goes out.

The flow's **value** is the amount that gets from $s$ to $t$. A **maximum flow** has the largest possible value. Take this network, where s→a is the edge from $s$ to $a$:

| Edge | s→a | s→b | a→b | a→t | b→t |
| --- | --- | --- | --- | --- | --- |
| Capacity | 3 | 4 | 3 | 2 | 3 |

### The capacity of a cut

An **s-t cut** has $s$ on its source side and $t$ on its sink side. Its **capacity** is the sum of the capacities of the edges that go from the source side to the sink side. Edges that go back are neither counted nor subtracted, and the current flow plays no part. [3] [4]

| Source side | Edges counted | Capacity |
| --- | --- | --- |
| s | s→a, s→b | 7 |
| s, a | s→b, a→b, a→t | 9 |
| s, b | s→a, b→t | 6 |
| s, a, b | a→t, b→t | 5 |

In the third row, a→b leads back, so it does not count.

Whatever gets from $s$ to $t$ must cross every cut, so no flow is larger than the capacity of any cut. The **max-flow min-cut theorem** adds that this limit is reached: the value of a maximum flow equals the smallest capacity of an s-t cut. [3] Here that is 5, not the 7 that could leave $s$.

### The Ford-Fulkerson method

This method uses the **residual graph**, which shows how the current flow can still change. An edge of capacity 3 that carries 1 appears there in two directions: forwards with $3 - 1 = 2$, the room that is left, and in reverse with 1, the amount that can be taken back. [3] [4]

1. Start with no flow.
2. Find a path from $s$ to $t$ in the residual graph, along edges whose number is above 0.
3. Send as much as the smallest number on the path allows. On a reverse edge, this means reducing the flow on the original edge.
4. Repeat from step 2. When no path is left, the flow is a maximum flow.

Suppose the first path is s→a→b→t, with 3. Then s→a and b→t are full, and from $b$ nothing can go forwards. But a→b carries 3, so the residual graph has the reverse edge b→a, and the path s→b→a→t can carry 2. Two units that arrive at $a$ now go straight to $t$, and $b$ gets two from $s$ instead. The value is 5, the maximum. Without reverse edges, the first choice would have left it at 3.$note$
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Minimum Spanning Trees$$, 'https://algs4.cs.princeton.edu/43mst/'),
    (2, $$MIT OpenCourseWare 6.046J, Lecture 12: Minimum Spanning Tree$$, 'https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/4a7fdddff3bc419c70bb470106a1663a_MIT6_046JS15_lec12.pdf'),
    (3, $$Algorithms for Competitive Programming: Maximum flow, Ford-Fulkerson and Edmonds-Karp$$, 'https://cp-algorithms.com/graph/edmonds_karp.html#flow-network'),
    (4, $$Jeff Erickson, Algorithms: Maximum Flows and Minimum Cuts$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/10-maxflow.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('graph-cut-definition', $card$What is a cut of an undirected graph, and when does an edge cross it?$card$, $card$A split of the vertices into two groups. An edge crosses it if it has one end in each group.$card$, 'https://algs4.cs.princeton.edu/43mst/'),
    ('flow-two-rules', $card$Which two rules must a flow in a flow network obey?$card$, $card$No edge carries more than its capacity, and at every vertex except source and sink as much comes in as goes out.$card$, 'https://cp-algorithms.com/graph/edmonds_karp.html#flow-network'),
    ('s-t-cut-definition', $card$What is an s-t cut of a flow network?$card$, $card$A split of the vertices into two sides, with the source $s$ on one and the sink $t$ on the other.$card$, 'https://cp-algorithms.com/graph/edmonds_karp.html#max-flow-min-cut-theorem'),
    ('residual-forward-capacity', $card$In a residual graph, which number does an edge have in its own direction?$card$, $card$The room that is left: its capacity minus its current flow.$card$, 'https://cp-algorithms.com/graph/edmonds_karp.html#ford-fulkerson-method'),
    ('ford-fulkerson-end', $card$How does the Ford-Fulkerson method know that the flow is a maximum flow?$card$, $card$The residual graph has no path from the source to the sink any more.$card$, 'https://cp-algorithms.com/graph/edmonds_karp.html#ford-fulkerson-method')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('cut-property-conclusion', 'max-flow-equals-min-cut', 'cut-capacity-edges-counted', 'residual-reverse-edge-purpose');
