INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'graph-traversal';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'searching-a-graph', 0, $$Searching a graph$$, $note$From here, where can you get to? A **graph** has **vertices**, such as stations, and **edges** that each join two of them, such as direct railway lines. Vertices joined by an edge are **neighbours**. In an **undirected** graph you can follow an edge both ways. In a **directed** graph each edge is an arrow, which you follow one way only. There, a search looks only at the neighbours that the arrows lead to. [1] [2]

A **walk** goes from vertex to vertex along edges. A **path** is a walk that visits no vertex twice. A vertex is **reachable** from another if there is a path to it from there. A **cycle** is a walk that ends where it started and visits no vertex twice before that. In an undirected graph it needs at least three edges, so going along an edge and straight back is no cycle. A **tree** is an undirected graph without cycles in which every vertex is reachable from every other. [1] [8]

### Marks stop the search going in circles

Call one vertex of a tree its **root**. If you go away from the root and never turn back, you cannot meet a vertex twice. But a graph can have cycles, and a search could follow a cycle for ever. So it marks the vertices it has found: [2] [3]

1. Mark the start vertex and put it on a to-do list.
2. Take any vertex off the list.
3. Mark each of its neighbours that has no mark yet, and put it on the list.
4. Repeat steps 2 and 3 until the list is empty.

Each vertex goes on the list at most once, so the search must end. The choice in step 2 changes the order, but not which vertices are marked in the end: exactly those reachable from the start. [2]

### An example

Take an undirected graph with the vertices A to H and six edges: A–B, A–C, B–D, C–D, E–F and F–G. A search from A marks A, B, C and D. E has no mark at the end, so no path joins A and E.

Now keep the marks and start again at an unmarked vertex. A search from E marks E, F and G, and one from H marks only H. That makes three searches, one for each **connected component**. This is a group of vertices that can all reach each other and that no other vertex can reach. In an undirected graph, a search covers one whole component and nothing else, so the number of searches is the number of components. [1] [2] In a directed graph, that number can depend on where you start. [4]

### What a search costs

Let $V$ be the number of vertices and $E$ the number of edges. With **adjacency lists**, every vertex has a list of its neighbours. A search of the whole graph handles every vertex once and reads every list once. An undirected edge is in the lists of both its ends, so the example has 12 entries for 6 edges. [2] [5]

If marking a vertex, adding it to the to-do list and taking it off take **constant time**, a number of steps that does not grow with the graph, the whole search takes time $O(V + E)$: for large graphs, at most some fixed multiple of $V + E$ steps. [2] [6] The next sections take the two best known searches, breadth-first and depth-first search. Both are of this kind. Neither number is enough alone, because even a vertex without edges, such as H, must be checked, and a graph can have far more edges than vertices. [2] [3]

### The storage matters

A usual mistake is to forget that this time needs adjacency lists. An **adjacency matrix** is a table with a row and a column for each vertex. Each cell says whether an edge goes from the row's vertex to the column's vertex. To find a vertex's neighbours you must read its whole row, empty cells included. The example has 8 rows of 8 cells, so a full search reads 64. In general this takes time $O(V^2)$, even when the edges are few. [5] [7]$note$
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Erickson, Algorithms, chapter 5: Basic Definitions$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    (2, $$Erickson, Algorithms, chapter 5: Whatever-First Search$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=13'),
    (3, $$OpenDSA: Graph Traversals$$, 'https://chalmersgu-data-structure-courses.github.io/OpenDSA/Published/ChalmersGU-DSABook/html/GraphTraversal.html#graph-traversals'),
    (4, $$Erickson, Algorithms, chapter 6: Depth-First Search$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=3'),
    (5, $$Erickson, Algorithms, chapter 5: Data Structures$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=9'),
    (6, $$Open Data Structures: Mathematical Background$$, 'https://opendatastructures.org/ods-java/1_3_Mathematical_Background.html'),
    (7, $$MIT 6.006, Recitation 13: Graph Representation$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/6d8aaabf67d391877f978172b293d7be_MIT6_006F11_rec13.pdf#page=2'),
    (8, $$University of Toronto, CSC110/111: Cycles and Trees$$, 'https://www.cs.toronto.edu/~david/course-notes/csc110-111/17-graphs/06-cycles-and-trees.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('reachable-meaning', $card$When is a vertex of a graph reachable from a start vertex?$card$, $card$When there is a path from the start vertex to it.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    ('component-meaning', $card$What is a connected component of an undirected graph?$card$, $card$A group of vertices that can all reach each other, and that no other vertex can reach.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=5'),
    ('undirected-edge-in-lists', $card$How often does an edge of an undirected graph appear in its adjacency lists?$card$, $card$Twice: once in the list of each end.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=9'),
    ('search-order-same-marks', $card$Two graph searches start at the same vertex but choose the next vertex differently. What is the same at the end?$card$, $card$The set of marked vertices.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=14')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('why-mark-visited', 'unmarked-after-search', 'restarts-count-components', 'traversal-linear-time', 'bfs-with-matrix-cost');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'breadth-first-search', 1, $$Breadth-first search$$, $note$Often you want to reach a vertex in as few steps as possible. **Breadth-first search** finds such a path in an **unweighted** graph, where every edge counts as one step. [1]

The **length** of a path is its number of edges. [2] The **distance** from one vertex to another is the length of a shortest path between them. [5]

### Layer by layer

The search first reaches all vertices at distance 1 from the start, then all those at distance 2, and so on. [1] [3] All vertices at the same distance form a **layer**. To take the layers in turn, the search must handle vertices in the order in which it found them. So its to-do list is a **queue**, where items join at the back and leave at the front: first in, first out. [2]

1. Mark the start vertex, give it distance 0 and put it in the queue.
2. Take the vertex at the front out of the queue.
3. Look at each of its neighbours. If a neighbour is not marked, mark it, give it a distance one greater than that of the vertex from step 2, note that vertex as its **parent**, and add it to the back of the queue.
4. Repeat steps 2 and 3 until the queue is empty.

To get the path to a vertex, follow the parents back to the start and reverse the order. [1]

### An example

An undirected graph has the edges S–A, S–B, A–C, B–C, B–D, C–E and D–E. Start at S, and look at neighbours in alphabetical order:

| Taken out | Newly found | Queue afterwards |
| --- | --- | --- |
| S | A, B (distance 1) | A, B |
| A | C (distance 2) | B, C |
| B | D (distance 2) | C, D |
| C | E (distance 3) | D, E |
| D | none | E |
| E | none | empty |

The parent of E is C, that of C is A, and that of A is S. So the path found is S, A, C, E, with 3 edges. The route S, B, D, E is just as short. When there are several shortest paths, the order of the neighbours decides which one you get. No other path has fewer edges. [1] [4]

### Why the path is shortest

Everything at distance 1 joins the queue before anything at distance 2, so it also leaves first, and the same holds for each later layer. When a vertex is found for the first time, no shorter way to it can turn up afterwards. [3] [5]

### Mark on joining the queue

In the example, C is a neighbour of both A and B. It is found from A and then waits in the queue. Meanwhile, B is taken out and looks at C too. C already has its mark, so B leaves it alone. If vertices were marked only on leaving the queue, each neighbour handled while C waits could add another copy of it. [3] [4]

### A queue that is quick at the front

Each vertex joins and leaves the queue once, and both steps should take constant time. [3] An **array** is a row of numbered places. Suppose that the front of the queue must always be place 0. When the item there leaves, each item behind it has to move up one place. With 1,000 items behind it, that is 1,000 moves, and more for a longer queue.

A better queue leaves the items where they are, and only notes which place is now the front. Then an item leaves in constant time, however many are waiting. [6]

### Fewest edges is not always cheapest

A usual mistake is to apply this search to a **weighted** graph, where each edge carries a number, its **weight**, such as a length or a cost. There the shortest path is the one with the smallest sum of weights. [4] Breadth-first search only counts edges.

Say that just two paths lead to a vertex. One has two edges of weight 5, the other three edges of weight 1. The search finds the first, although its sum is 10 and that of the other only 3. Unless all edges have the same positive weight, you need another method. [7]$note$
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$cp-algorithms: Breadth-first search, Description of the algorithm$$, 'https://cp-algorithms.com/graph/breadth-first-search.html#description-of-the-algorithm'),
    (2, $$Algorithms, 4th edition: Undirected Graphs$$, 'https://algs4.cs.princeton.edu/41graph/'),
    (3, $$Open Data Structures: Graph Traversal$$, 'https://opendatastructures.org/ods-java/12_3_Graph_Traversal.html'),
    (4, $$Erickson, Algorithms, chapter 5: Whatever-First Search and Important Variants$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=14'),
    (5, $$Cornell University, CS 2112: Graph traversals$$, 'https://www.cs.cornell.edu/courses/cs2112/2012sp/lectures/lec24/lec24-12sp.html'),
    (6, $$University of San Francisco, CS 112: Queues$$, 'https://www.cs.usfca.edu/~srollins/courses/cs112-f07/web/notes/queues.html'),
    (7, $$cp-algorithms: 0-1 BFS$$, 'https://cp-algorithms.com/graph/01_bfs.html#0-1-bfs')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('unweighted-distance', $card$What is the distance between two vertices of an unweighted graph?$card$, $card$The number of edges on a shortest path between them.$card$, 'https://algs4.cs.princeton.edu/41graph/'),
    ('bfs-parent-meaning', $card$What is the parent of a vertex in breadth-first search?$card$, $card$The vertex from which the search first found it.$card$, 'https://cp-algorithms.com/graph/breadth-first-search.html#description-of-the-algorithm'),
    ('bfs-rebuild-path', $card$Breadth-first search has noted each vertex's parent. How do you get the path to a vertex?$card$, $card$Follow the parents back to the start, then reverse the order.$card$, 'https://cp-algorithms.com/graph/breadth-first-search.html#description-of-the-algorithm'),
    ('bfs-tied-paths', $card$Several shortest paths lead to the same vertex. What decides which one breadth-first search finds?$card$, $card$The order in which it looks at neighbours.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=16')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('bfs-uses-queue', 'bfs-fewest-edges', 'bfs-visits-in-layers', 'mark-on-enqueue', 'python-deque-for-bfs');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'distances-and-states', 2, $$Using distances and states$$, $note$Breadth-first search finds the distance from the start to every reachable vertex, which is the fewest edges needed to get there. [3] [4]

### Neighbours have close distances

Suppose that an undirected graph has an edge between $u$ and $v$, and that $u$ is at distance $k$ from the start, where $k$ is at least 1. You can go to $u$ and then take the edge, so $v$ is at distance $k + 1$ at most. The edge also works the other way. If $v$ were nearer than $k - 1$, you could reach $u$ through $v$ in fewer than $k$ steps, which is impossible. So $v$ is at distance $k - 1$, $k$ or $k + 1$: in the same layer as $u$, or in the one before or after it. [1]

### An edge inside a layer

A graph is **bipartite** if its vertices can be split into two groups so that every edge joins one group to the other. Going round a cycle, you change group at every step and end in the group where you began, so the number of steps is even. A bipartite graph therefore has no **odd cycle**, a cycle with an odd number of edges. [2]

Breadth-first search can test a connected undirected graph for this. Suppose that an edge joins two vertices of the same layer. Follow the search's paths back from both until they meet, after $m$ steps each. With the edge, this makes a cycle of $2m + 1$ edges. That is odd, so the graph is not bipartite. If no edge lies inside a layer, the graph is bipartite: the even layers are one group and the odd layers are the other. [2]

Take a ring of five vertices P, Q, R, S and T, and start at P. The layers are P, then Q and T, then R and S. The edge R–S lies inside the last one. So $m = 2$, and the cycle has $2 \times 2 + 1 = 5$ edges.

### Is this edge on a shortest path?

Write $d(x, y)$ for the distance from $x$ to $y$. The shortest walk from $a$ to $b$ that goes along an edge from $u$ to $v$ has length $d(a, u) + 1 + d(v, b)$. Going from $u$ to $v$ is part of a shortest path exactly when this length equals $d(a, b)$. In an undirected graph, one search from $a$ and one from $b$ give all these distances. [3]

Take the undirected edges $a$–$p$, $a$–$q$, $p$–$b$, $q$–$b$ and $p$–$q$. Here $d(a, b) = 2$.

- From $a$ to $p$: $0 + 1 + 1 = 2$, so this edge is on a shortest path.
- From $p$ to $q$: $1 + 1 + 1 = 3$, so this one is not.

Yet $p$ and $q$ are both on shortest paths, so checking only the ends is a mistake.

### Puzzles as graphs

In a puzzle, each position can be a vertex, and each move an edge. Breadth-first search then finds a solution with the fewest moves. [3] [4]

Such a graph may be far too large to store, but it need not be stored. A search only asks for the neighbours of the vertex in hand, and the rules of the puzzle can produce these when they are needed. This is an **implicit graph**. [4] [5] Marks are still necessary, but only for positions already reached.

### What belongs in a vertex

Sometimes your place alone does not decide what you can do next. Then a vertex must be a full **state**: the place together with every other fact that affects later moves. [3] [6]

Say that you cross a grid of 12 by 12 cells. Some are walls, and you may step onto a wall at most twice. A state is then your cell and the number of wall steps used, 0, 1 or 2. This makes up to $144 \times 3 = 432$ states. [6]

With cells alone, the search can miss the only way out. Suppose that the quickest route to a cell X takes 4 steps and uses both wall steps. A route round the walls takes 6 steps and uses none. Beyond X, one more wall bars the way. The search marks X after 4 steps, with no wall step left, and then ignores the arrival after 6 steps, the only one that could go on. With full states, these arrivals are different vertices.$note$
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Williams College, CS 256: Graphs$$, 'https://williams-cs.github.io/cs256-s25/lectures/04-graphs.pdf'),
    (2, $$Wayne, slides for Kleinberg and Tardos, Algorithm Design: Testing bipartiteness$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=26'),
    (3, $$cp-algorithms: Breadth-first search, Applications of BFS$$, 'https://cp-algorithms.com/graph/breadth-first-search.html#applications-of-bfs'),
    (4, $$MIT 6.006, Lecture 13: Breadth First Search$$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/1208e162775f6f5cedfbb9f2b694ede0_MIT6_006F11_lec13.pdf#page=2'),
    (5, $$Erickson, Algorithms, chapter 5: Data Structures$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=13'),
    (6, $$University of California, Berkeley, CS 188: State Spaces and Search Problems$$, 'https://inst.eecs.berkeley.edu/~cs188/textbook/search/state.html#121-state-space-size')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('bipartite-meaning', $card$When is a graph bipartite?$card$, $card$When its vertices can be split into two groups so that every edge joins one group to the other.$card$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=26'),
    ('bipartite-groups-from-layers', $card$A connected graph is bipartite. How do the layers of a breadth-first search give its two groups?$card$, $card$The even layers form one group, the odd layers the other.$card$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=30'),
    ('puzzle-as-graph', $card$You solve a puzzle by searching a graph. What are the vertices, and what are the edges?$card$, $card$The vertices are positions, and the edges are single moves.$card$, 'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/1208e162775f6f5cedfbb9f2b694ede0_MIT6_006F11_lec13.pdf#page=2')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('bfs-neighbour-distance', 'bfs-same-level-edge', 'test-edge-on-shortest-path', 'implicit-graph-neighbours', 'bfs-state-with-keys');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'depth-first-search', 3, $$Depth-first search$$, $note$If any path will do, or if you want to visit everything, another order is simple and often needs less memory. **Depth-first search** follows one route as far as it goes, and only then tries another. [1] [4]

### Go on, then go back

To visit a vertex:

1. Mark it.
2. Look through its neighbours in order. If one has no mark, visit it with these same steps, and finish that visit before you look at the next neighbour.
3. When none is left, go back to the vertex you came from, and carry on with its neighbours. This is **backtracking**. At the start vertex, the search is over. [1] [2]

A method that uses itself like this is **recursive**. The computer remembers the visits that it has begun but not finished in the **call stack**. A **stack** is last in, first out: the newest item leaves first. [2]

### An example

An undirected graph has the edges S–A, S–B, A–C, B–C, B–D, C–E and D–E. Start at S, and take neighbours in alphabetical order:

- Go from S to A, then to C, B, D and E.
- All neighbours of E are marked, so go back to D, then B, C, A and S. None of them has an unmarked neighbour left.

The edges that led to a new vertex form the **depth-first tree**. [3] Its path from S to B is S, A, C, B, with 3 edges, although an edge joins S and B directly. Do not take the paths of this tree for shortest paths: they can be much longer. In a graph that is itself a tree they are always shortest, as just one path joins any two vertices. [1]

### Your own stack

The search can also be a loop with a stack that you keep yourself: [2]

1. Put the start vertex on the stack.
2. Take the newest vertex off the stack. If it is marked, ignore it. Otherwise, mark it and add all its unmarked neighbours to the stack, in order.
3. Repeat step 2 until the stack is empty.

Here a vertex is marked only when it comes off, so it can be on the stack more than once.

On the same graph this gives S, B, D, E, C, A. B comes off before A because it was added last. The stack reverses the order of the neighbours, while the recursive version visits each one as soon as it comes to it. Both are depth-first searches. [4]

### How deep it gets

The recursive version has one unfinished visit for every vertex on its current route. On a long chain of vertices, searched from one end, there is just one way on. So the route gets as long as the chain, whatever the order of the neighbours and however the graph is stored. [4]

In some languages, the call stack gets far less room than the program's other data. [6] If the route is too long for it, the call stack overflows and the program fails. [5] The loop is safer: its stack is kept with that other data. [5] [6]

### Memory compared

Besides the marks, a recursive depth-first search only has to remember the path from the start to the current vertex. Breadth-first search can hold a whole layer in its queue. [4]

In a tree, the **children** of a vertex are its neighbours one level further from the root. A **leaf** has none. A **binary** tree allows at most two children each. A tree is **full** if every level holds as many vertices as it can. Now take a full tree with three children each and levels of 1, 3, 9, 27, 81 and 243 vertices. Once breadth-first search has handled the level of 81, all 243 leaves are in its queue. Depth-first search is never more than 6 vertices deep.

In a long chain, started from one end, it is the other way round: each layer is a single vertex, but a recursive depth-first search goes as deep as the chain is long. In the worst case, the queue or the call stack grows in proportion to the number of vertices. [4]$note$
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$cp-algorithms: Depth First Search$$, 'https://cp-algorithms.com/graph/depth-first-search.html#description-of-the-algorithm'),
    (2, $$Erickson, Algorithms, chapter 5: Whatever-First Search$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/05-graphs.pdf#page=13'),
    (3, $$OpenDSA: Depth-First Search$$, 'https://chalmersgu-data-structure-courses.github.io/OpenDSA/Published/ChalmersGU-DSABook/html/GraphTraversal.html#depth-first-search'),
    (4, $$Cornell University, CS 2112: Graph traversals$$, 'https://www.cs.cornell.edu/courses/cs2112/2012sp/lectures/lec24/lec24-12sp.html'),
    (5, $$Open Data Structures: Graph Traversal$$, 'https://opendatastructures.org/ods-java/12_3_Graph_Traversal.html'),
    (6, $$Wikipedia: Recursion, Stack space$$, 'https://en.wikipedia.org/wiki/Recursion_(computer_science)#Stack_space')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('depth-first-tree-meaning', $card$Which edges make up the tree of a depth-first search?$card$, $card$Those along which the search reached a new vertex.$card$, 'https://chalmersgu-data-structure-courses.github.io/OpenDSA/Published/ChalmersGU-DSABook/html/GraphTraversal.html#depth-first-search'),
    ('dfs-shortest-in-tree', $card$Why does depth-first search always find shortest paths in a graph that is a tree?$card$, $card$Because only one path joins any two vertices.$card$, 'https://cp-algorithms.com/graph/depth-first-search.html'),
    ('call-stack-in-search', $card$What does the call stack remember during a recursive search?$card$, $card$The visits that have begun but are not finished.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=4'),
    ('chain-search-memory', $card$A long chain of vertices is searched from one end. Which has less to remember: breadth-first search or recursive depth-first search?$card$, $card$Breadth-first search, because each layer is a single vertex.$card$, 'https://www.cs.cornell.edu/courses/cs2112/2012sp/lectures/lec24/lec24-12sp.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('dfs-backtracks', 'dfs-path-not-shortest', 'stack-reverses-neighbours', 'deep-recursion-explicit-stack', 'bfs-dfs-memory-binary-tree');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'visit-times-edge-types', 4, $$Visit times and edge types$$, $note$A recursive depth-first search **enters** a vertex, visits whatever is new from there, and then **leaves** it. These moments show how the graph is built, for example whether it has a cycle. [2] [3]

### Two orders and a clock

The vertices can be listed in two orders: [1]

- **Preorder** lists a vertex on entering it, before any of its neighbours is visited from it.
- **Postorder** lists a vertex on leaving it. By then, the visits to all its new neighbours are complete.

A clock that goes up by one at every entry and every exit gives each vertex two times. [2]

Take a directed graph with the edges P→Q, P→R, P→S, Q→S, R→S and S→P. Start at P and take neighbours in alphabetical order:

| Vertex | P | Q | R | S |
| --- | --- | --- | --- | --- |
| Entered | 1 | 2 | 6 | 3 |
| Left | 8 | 5 | 7 | 4 |

The preorder is P, Q, S, R. The postorder is S, Q, R, P. The start vertex always comes first in one and last in the other.

### Times nest like brackets

The time from entry to exit is a vertex's **interval**. Here S has 3 to 4, inside 2 to 5 for Q. R has 6 to 7, entirely after Q.

A vertex is left only after everything entered from it has been left. So for any two vertices, either one interval contains the other, or the two are completely separate. [2]

The edges that led to a new vertex form the depth-first tree. If its path from the start to $y$ goes through $x$, then $x$ is an **ancestor** of $y$, and $y$ is a **descendant** of $x$. This is so exactly when the interval of $x$ contains that of $y$. [2]

### Four types of edge

The tree gives every edge of a directed graph a type: [2] [3]

| Type | Leads from a vertex to | Example |
| --- | --- | --- |
| tree edge | a new vertex | P→Q, Q→S, P→R |
| back edge | one of its ancestors | S→P |
| forward edge | a descendant that it had already reached by another route | P→S |
| cross edge | a vertex that is neither its ancestor nor its descendant | R→S |

The type of an edge depends on the order in which the search takes the vertices. [2] Had P looked at S first, P→S would have been a tree edge.

### Undirected graphs have only two types

In an undirected graph, give each edge its type the first time it is followed. Then only tree edges and back edges can occur. [3]

To see why, let $x$ be the end of an edge that is entered first, and $y$ the other end. The search cannot leave $x$ before it has entered its neighbour $y$, so $y$ is a descendant of $x$. Either the edge itself led to $y$, which makes it a tree edge, or it is first followed from $y$ up to its ancestor $x$, which makes it a back edge.

### Finding a cycle

A back edge always completes a cycle: the tree leads from the ancestor down to the vertex, and the back edge returns. [3] So to find a cycle in an undirected graph, look for a neighbour that is already marked.

The usual mistake is to forget the one exception. If you came to a vertex from $x$, you will see $x$ again among its neighbours, because the edge works both ways. That is the edge you have just used, not a cycle. In a **simple** graph, where no two edges join the same pair and no edge joins a vertex to itself, every other marked neighbour does show a cycle. [4]

With the edges K–L, L–M, M–N and N–L, a search from K goes K, L, M, N. At L it sees K, which proves nothing, because it came from there. At N it came from M but also sees L, so L, M, N is a cycle.$note$
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/'),
    (2, $$Erickson, Algorithms, chapter 6: Preorder and Postorder$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=3'),
    (3, $$cp-algorithms: Depth First Search, Classification of edges of a graph$$, 'https://cp-algorithms.com/graph/depth-first-search.html#classification-of-edges-of-a-graph'),
    (4, $$cp-algorithms: Checking a graph for acyclicity and finding a cycle$$, 'https://cp-algorithms.com/graph/finding-cycle.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('start-in-both-orders', $card$Where does the start vertex of a depth-first search stand in preorder and in postorder?$card$, $card$First in preorder, and last in postorder.$card$, 'https://algs4.cs.princeton.edu/42digraph/'),
    ('ancestor-in-search-tree', $card$What is an ancestor of a vertex in a depth-first tree?$card$, $card$A vertex on the tree path from the start to that vertex.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=4'),
    ('back-edge-makes-cycle', $card$Why does a back edge in a depth-first search always complete a cycle?$card$, $card$The tree leads from the ancestor down to the vertex, and the back edge returns to the ancestor.$card$, 'https://cp-algorithms.com/graph/depth-first-search.html#classification-of-edges-of-a-graph'),
    ('edge-type-depends-on-order', $card$Does an edge have the same type in every depth-first search of a graph?$card$, $card$No, its type depends on the order in which the search takes the vertices.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=5')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('preorder-vs-postorder', 'dfs-intervals-nest', 'forward-versus-cross-edge', 'undirected-dfs-edge-types', 'undirected-cycle-parent-check');
