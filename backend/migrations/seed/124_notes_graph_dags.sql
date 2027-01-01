INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'graph-dags';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'what-a-dag-is', 0, $$What a DAG is$$, $note$Some connections only work one way round. Dough has to be mixed before it can be baked. A **graph** can record such facts. It has points, called **vertices**, and lines between them, called **edges**. In a **directed graph** every edge is an arrow. The edge $u \to v$ goes from the vertex $u$ to the vertex $v$. [1]

If the arrows mean "must come before", they should never lead round in a circle. A DAG is a directed graph where that cannot happen.

### Paths, ancestors and cycles

A **directed walk** goes from vertex to vertex along edges, always in the direction of the arrows. If it visits no vertex twice, it is a **directed path**. [8] If there is a directed path from $u$ to $v$, then $v$ is **reachable** from $u$. [2] The vertex $u$ is then an **ancestor** of $v$. The path may have one edge or many. If a single edge $u \to v$ is enough, $u$ is also a **parent** of $v$, and $v$ is a **child** of $u$. So every parent is an ancestor, but an ancestor need not be a parent. Some authors also count each vertex as its own ancestor. [3]

A **directed cycle** is a directed walk with at least one edge that ends where it began and visits no vertex twice before that. Even a **self loop**, a single edge from a vertex to itself, is one. [8] A **directed acyclic graph**, or **DAG**, is a directed graph without any directed cycle. [2]

A walk that comes back to a vertex always contains a cycle. Among its stretches from a vertex back to the same vertex, the shortest repeats nothing on the way. [8] So in a DAG, every walk is a path.

### A loop in the drawing is not enough

Take the edges $P \to Q$, $Q \to R$, $R \to S$ and $P \to S$. On paper they make a closed shape with four sides. But to go all the way round, you would have to cross $P \to S$ against its arrow. Only a round trip that follows every arrow is a directed cycle, so this graph is a DAG.

Now turn the last edge round, to $S \to P$. The drawing has the same shape, but $P \to Q \to R \to S \to P$ follows every arrow. The graph is no longer a DAG.

### More freedom than a tree

Take a graph in one piece whose drawing has no closed loop at all. Choose one vertex as the **root**, and let every edge point away from it. This is a **rooted tree**. Every vertex except the root has exactly one parent. [4] So only one path leads from the root to each vertex. In a DAG, a vertex may have several parents, and several paths may lead to it. In the first graph above, $S$ has the parents $R$ and $P$.

Several parents are useful. In a **Bayesian network**, the vertices of a DAG stand for uncertain quantities, called variables. The edges show which variables each one depends on directly. Each variable has a table of its probabilities for every combination of its parents' values. [5]

If a variable is either yes or no, one number for each combination is enough, the probability of yes. The number of combinations comes from multiplying: each yes/no parent doubles it, and one with three possible values would triple it. So a variable with no parents needs 1 number, with three yes/no parents 8, and with ten 1,024.

### There is always a start

A vertex with no incoming edges is a **source**. One with no outgoing edges is a **sink**. [6]

Every DAG with a finite number of vertices, and at least one, has a source. Suppose it had none. Then from any vertex you could step back along incoming edges without end. But a graph with 6 vertices has only 6 places to be, so by the seventh stop at the latest you are somewhere for the second time. Stop there. The steps between the two visits form a directed cycle, which a DAG does not have. [7] Stepping forwards in the same way shows that there is a sink.

A DAG can have more than one source and more than one sink. A vertex without any edges is both. [6]$note$
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: Directed graphs and Partial Orders$$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders'),
    (2, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/'),
    (3, $$University of Oxford, Graphical Models: definitions for directed graphs$$, 'https://www.stats.ox.ac.uk/~evans/APTS/gm.html#definitions'),
    (4, $$Princeton University, Graphs: Rooted trees$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=13'),
    (5, $$Stanford University, CS 228: Bayesian networks$$, 'https://ermongroup.github.io/cs228-notes/representation/directed/#graphical-representation'),
    (6, $$Algorithms by Jeff Erickson: Detecting Cycles$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=7'),
    (7, $$Princeton University, Graphs: a node with no entering edges$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=49'),
    (8, $$Mathematics for Computer Science: Walks and Paths$$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.02%3A_Walks_and_Paths')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('directed-cycle-meaning', $card$What is a directed cycle?$card$, $card$A walk along the arrows, with at least one edge, that ends where it began and visits no vertex twice before that.$card$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.02%3A_Walks_and_Paths'),
    ('parent-and-ancestor', $card$In a directed graph, how does a parent of a vertex differ from its other ancestors?$card$, $card$A parent is joined to it by a single edge.$card$, 'https://www.stats.ox.ac.uk/~evans/APTS/gm.html#definitions'),
    ('source-and-sink', $card$In a directed graph, what are a source and a sink?$card$, $card$A source has no incoming edges, and a sink has no outgoing edges.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=7'),
    ('bayesian-network-table', $card$In a Bayesian network, what does a variable's table hold?$card$, $card$Its probabilities for every combination of its parents' values.$card$, 'https://ermongroup.github.io/cs228-notes/representation/directed/#graphical-representation')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('dag-definition', 'dag-versus-tree', 'two-routes-are-not-a-cycle', 'every-dag-has-a-source', 'dag-ancestor-meaning', 'bayesian-network-extra-parent');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'topological-order', 1, $$Topological order$$, $note$Suppose that the vertices of a directed graph are tasks, and that an edge $u \to v$ means that $u$ must be finished before $v$ starts. You can do only one task at a time. You need a list of all tasks in which nothing comes before something it depends on.

### The idea

A **topological order** of a directed graph is a list of all its vertices in which every edge goes from an earlier vertex to a later one. [1] Following edge after edge, you only ever move forwards in the list. So every vertex also comes before everything that is reachable from it, not only before its children. [2]

Here is a small building job with six tasks:

- plan $\to$ wire, wire $\to$ plaster, plaster $\to$ paint, paint $\to$ furnish
- plan $\to$ order, order $\to$ furnish (to order the furniture)

One topological order is: plan, wire, plaster, paint, order, furnish. The order says only that no edge points backwards. Two vertices that stand next to each other in the list, like paint and order, need not be joined by an edge.

### When an order exists

A directed graph has a topological order exactly when it has no directed cycle. [3]

- **A cycle rules out every order.** In any list, one vertex of the cycle would come first. But the cycle enters that vertex by an edge from another of its vertices, which is later in the list, so this edge points backwards. [4] A self loop cannot point forwards either. The rest of the graph makes no difference.
- **Every finite DAG has an order.** It has a source, a vertex with no incoming edges. Put it first and remove it. What is left is still a DAG, because removing something cannot create a cycle. Do the same again until no vertex is left. [5]

### What is fixed

Only a source can come first, as the beginning of any incoming edge would have to be even earlier. So if a DAG has just one source, every topological order begins with it. Here that is plan. In the same way, a sink that is the only one always comes last.

For two vertices $u$ and $v$, look for a path:

- If a path leads from $u$ to $v$, then $u$ comes first in every order.
- If no path joins them in either direction, each of them comes first in some order. To put $u$ first, list all the ancestors of $u$ in a topological order, then $u$ itself, then the rest in a topological order. The vertex $v$ is not among those ancestors, so it is in the rest. [6]

In the example, no path joins order to wire, plaster or paint. So order can stand anywhere between plan and furnish, and there are four topological orders.

### When there is only one

Look at two vertices that stand next to each other in a topological order. If no edge joins them, no path does, since the other vertices of the path would have to stand between them. You can then swap the two and get a second order. If instead every vertex in the list has an edge to the next one, nothing can move, and the order is the only one. [3]

So a DAG has more than one order exactly when some pair of its vertices has no path between them in either direction.

Having one source and one sink is not enough for a single order. The job above has only one of each, and still has four orders. It is also a mistake to read a dependency out of one order: wire comes before order in the list above, but order does not need wire.$note$
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Princeton University, Graphs: Directed acyclic graphs$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=45'),
    (2, $$Mathematics for Computer Science: Directed Acyclic Graphs and Scheduling$$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.05%3A_Directed_Acyclic_Graphs_and_Scheduling'),
    (3, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/'),
    (4, $$Princeton University, Graphs: an order rules out cycles$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=47'),
    (5, $$Princeton University, Graphs: every DAG has an order$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=50'),
    (6, $$Algorithms for Competitive Programming: Topological Sorting$$, 'https://cp-algorithms.com/graph/topological-sort.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('order-exists-when', $card$When does a directed graph have a topological order?$card$, $card$Exactly when it has no directed cycle.$card$, 'https://algs4.cs.princeton.edu/42digraph/'),
    ('path-fixes-order', $card$In a DAG, a path leads from $u$ to $v$. What does this fix in every topological order?$card$, $card$$u$ comes before $v$.$card$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.05%3A_Directed_Acyclic_Graphs_and_Scheduling'),
    ('remove-vertex-from-dag', $card$Why is a DAG still a DAG after you remove a vertex?$card$, $card$Removing something cannot create a cycle.$card$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=50'),
    ('why-dag-has-order', $card$Why does every finite DAG have a topological order?$card$, $card$It has a source. Put that first, remove it, and repeat with the DAG that is left.$card$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=50')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('topological-order-meaning', 'cycle-means-no-order', 'incomparable-tasks', 'unique-topological-order', 'single-source-comes-first', 'several-orders-meaning');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'finding-an-order', 2, $$Finding an order, or a cycle$$, $note$Trying every list of the vertices is hopeless for a large graph. Two methods find a topological order in time proportional to $V + E$, where $V$ is the number of vertices and $E$ the number of edges. [2] [8] Both also notice a directed cycle, which means that there is no order. [1] [3]

Both are shown with the edges $M \to P$, $N \to P$, $N \to Q$, $P \to R$ and $Q \to R$.

### Kahn's algorithm

The **in-degree** of a vertex is its number of incoming edges. [4] A vertex is ready to be placed once every vertex with an edge into it has been placed. Ready vertices wait in a **queue**, a list in which the first to arrive is the first to leave.

1. Count the incoming edges of every vertex.
2. Put every vertex with the count 0 in the queue.
3. Take a vertex out of the queue and write it down as the next in the order. Lower the count of each vertex that it has an edge to. Any vertex whose count reaches 0 joins the queue.
4. Repeat step 3 until the queue is empty. [1]

| Written down | Count of P | Count of Q | Count of R | Queue |
| --- | --- | --- | --- | --- |
| nothing yet | 2 | 1 | 2 | M, N |
| M | 1 | 1 | 2 | N |
| N | 0 | 0 | 2 | P, Q |
| P | 0 | 0 | 1 | Q |
| Q | 0 | 0 | 0 | R |
| R | 0 | 0 | 0 | empty |

The order is M, N, P, Q, R.

### When the queue empties too soon

If the queue is empty but some vertices have not been written down, the graph has a directed cycle. [1] Every vertex left over still has an incoming edge from a vertex that is left over too. So you can step backwards among them for ever, and that is possible only if they contain a cycle. [5]

Not every vertex left over has to be on a cycle. Add the edges $R \to P$ and $R \to T$ to the example. Now P and R wait for each other, so only M, N and Q are written down. T is left over too, because it has to wait for R, but it is on no cycle.

### With depth-first search

**Depth-first search** follows edges from a vertex as far as it can, then goes back to the last vertex with an edge still to try. A vertex is **open** from the moment the search enters it until all its outgoing edges have been tried and the search has come back from every vertex it entered through them. Then it is **finished**. [3] The search is usually written as a step that calls itself for the next vertex. The open vertices are then those on the **recursion stack**, the list of calls that have not ended.

To find a topological order of a DAG, search from every vertex not yet visited. Add each vertex to a list when it finishes, then reverse the list. [6]

This works because in a DAG, for every edge $u \to v$, the vertex $v$ finishes first. When the search at $u$ looks at this edge, there are three cases:

- $v$ is new: the search enters $v$ and finishes it before it returns to $u$.
- $v$ is finished already.
- $v$ is open: then a path leads from $v$ to $u$, and the edge closes a cycle. In a DAG this cannot happen. [2]

Starting at M and then at N, the vertices finish in the order R, P, M, Q, N. Reversed, this is N, Q, M, P, R, another correct order. The order of first visits, M, P, R, N, Q, would be wrong, because it has P before N.

### Spotting a cycle

The third case is also the test for a cycle. An edge to an open vertex proves that there is one. If there is a cycle, a search of the whole graph always meets such an edge. [7] An edge to a finished vertex proves nothing by itself. It may be just a second way to the same place, like $N \to P$ above.$note$
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Stanford University, CS 106X: Kahn's Algorithm$$, 'https://web.stanford.edu/class/archive/cs/cs106x/cs106x.1192/lectures/Lecture25/Lecture25.pdf#page=90'),
    (2, $$Algorithms by Jeff Erickson: Topological Sort$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=8'),
    (3, $$Algorithms by Jeff Erickson: Detecting Cycles$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=7'),
    (4, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/'),
    (5, $$Princeton University, Graphs: a node with no entering edges$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=49'),
    (6, $$Competitive Programmer's Handbook: Topological sorting$$, 'https://cses.fi/book/book.pdf#page=160'),
    (7, $$Algorithms by Dasgupta, Papadimitriou and Vazirani: Directed acyclic graphs$$, 'https://people.eecs.berkeley.edu/~vazirani/algorithms/chap3.pdf#page=10'),
    (8, $$Princeton University, Graphs: running time of topological sorting$$, 'https://www.cs.princeton.edu/~wayne/kleinberg-tardos/pdf/03Graphs.pdf#page=51')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('in-degree-meaning', $card$What is the in-degree of a vertex in a directed graph?$card$, $card$Its number of incoming edges.$card$, 'https://algs4.cs.princeton.edu/42digraph/'),
    ('kahn-lowers-counts', $card$In Kahn's algorithm, which counts fall by one when a vertex is placed in the order?$card$, $card$Those of the vertices that it has an edge to.$card$, 'https://web.stanford.edu/class/archive/cs/cs106x/cs106x.1192/lectures/Lecture25/Lecture25.pdf#page=90'),
    ('dfs-finished-vertex', $card$In a depth-first search, when is a vertex finished?$card$, $card$When all its outgoing edges have been tried and the search has come back from every vertex it entered through them.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=7'),
    ('ordering-time', $card$How long does it take to find a topological order of a DAG with depth-first search?$card$, $card$Time proportional to the number of vertices plus the number of edges.$card$, 'https://algs4.cs.princeton.edu/42digraph/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('kahn-starting-vertices', 'kahn-queue-empties-early', 'reverse-postorder-reason', 'directed-cycle-on-stack');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'reachability-and-condensation', 3, $$Reachability and condensation$$, $note$Different sets of edges can say the same thing about what comes before what. Often you care less about the single edges than about **reachability**: which vertices you can get to by following the arrows.

### Reachability as an order

Write $u \preceq v$ if $v$ can be reached from $u$. Each vertex counts as reachable from itself, by a path with no edges. Two rules hold in every directed graph: [1]

- **Reflexive:** $u \preceq u$.
- **Transitive:** if $u \preceq v$ and $v \preceq w$, then $u \preceq w$, because the two paths can be joined. If this walk comes back to a vertex, leave out the round trip, until a path remains.

In a DAG there is a third:

- **Antisymmetric:** two different vertices are never each reachable from the other. Otherwise the path there and the path back would make a walk that returns to its start, and such a walk contains a directed cycle.

A relation that follows all three rules is a **partial order**. [1] The relation $\le$ on numbers follows them too. It also lets you compare any two numbers, but a partial order does not promise that. A DAG may well have two vertices with no path between them.

If a graph has a cycle with two or more vertices, the first two rules still hold, and the third one fails. Going round the cycle, each of its vertices reaches the others.

### Adding an edge

Take the DAG with the edges $F \to G$, $G \to H$, $H \to J$ and $F \to K$. Which new edges are safe?

A new edge $u \to v$ can only create a cycle that uses it. After that edge you are at $v$, and the rest of the cycle must lead back to $u$ along old edges. So the new edge creates a cycle exactly when $u$ can already be reached from $v$. [2]

- $J \to G$ creates a cycle, as the path $G \to H \to J$ already exists.
- $F \to J$ is safe. A path from $F$ to $J$ exists, but it runs the same way as the new edge. What matters is a path the opposite way.

### Leaving out edges that add nothing

The edge $F \to J$ is safe, but reachability does not change, because $F$ already led to $J$ through $G$ and $H$. The **transitive reduction** of a graph has as few edges as possible while keeping the same reachability. [3] In a finite DAG, you get it by dropping every edge $u \to v$ for which a longer path also leads from $u$ to $v$. There is only one result. [1] [4]

After adding $F \to J$, the reduction drops just that edge. $F \to K$ stays, although it is not on the longest path, as without it $K$ could not be reached.

### Shrinking the cycles

A **strongly connected component** is a group of vertices that can all reach each other, and that is as large as possible. Every vertex belongs to exactly one, which may hold only that vertex. To build the **condensation** of a directed graph: [5]

1. Make one vertex for each component.
2. Draw an edge from component $C$ to a different component $D$ if the graph has an edge from a vertex in $C$ to a vertex in $D$.

Take the edges $a \to b$, $b \to c$, $c \to a$, $c \to d$, $d \to e$, $e \to d$ and $e \to f$. The components are $\{a, b, c\}$, $\{d, e\}$ and $\{f\}$. The condensation is a path of three vertices with two edges. Edges between components are kept, except that several from $C$ to $D$ become a single one. The edges inside a component disappear.

The condensation is always a DAG. If two components lay on a cycle, you could get from each to the other and back. All their vertices could then reach each other, so they would have been one component from the start. [6] This means that the components of any directed graph can be put in a topological order, a list in which every edge between them points forwards. [6] [7]

In a DAG, no two different vertices can reach each other both ways. Each vertex is then a component by itself, and the condensation is the same graph again. [7]$note$
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: Partial Orders$$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.06%3A_Partial_Orders'),
    (2, $$Bender, Fineman, Gilbert and Tarjan: Incremental Cycle Detection$$, 'https://arxiv.org/pdf/1112.0784#page=5'),
    (3, $$Algorithms by Jeff Erickson, exercises: transitive reduction$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=22'),
    (4, $$Mathematics for Computer Science, problem 10.31: covering edges$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=474'),
    (5, $$Algorithms for Competitive Programming: Strongly connected components$$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions'),
    (6, $$Algorithms by Dasgupta, Papadimitriou and Vazirani: Strongly connected components$$, 'https://people.eecs.berkeley.edu/~vazirani/algorithms/chap3.pdf#page=12'),
    (7, $$Algorithms by Jeff Erickson: Strong Connectivity$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=13')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('partial-order-rules', $card$Which three rules does a partial order like $\le$ follow?$card$, $card$It is reflexive, transitive and antisymmetric.$card$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.06%3A_Partial_Orders'),
    ('partial-in-partial-order', $card$What does the word "partial" in "partial order" allow?$card$, $card$Two items that cannot be compared in either direction.$card$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.06%3A_Partial_Orders'),
    ('strongly-connected-component', $card$What is a strongly connected component of a directed graph?$card$, $card$A group of vertices, as large as possible, that can all reach each other.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions'),
    ('condensation-edges', $card$In the condensation of a directed graph, when is there an edge from component $C$ to another component $D$?$card$, $card$When the graph has an edge from a vertex in $C$ to a vertex in $D$.$card$, 'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('reachability-needs-no-cycle', 'transitive-reduction-purpose', 'condensation-has-no-cycle', 'condensation-of-dag', 'when-new-edge-makes-cycle');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'solving-in-order', 4, $$Solving problems in topological order$$, $note$A large DAG can have far too many paths to look at one by one. Many questions about them can still be answered by visiting each vertex once.

### The pattern

In a topological order, every edge points from an earlier vertex to a later one. So all **predecessors** of a vertex, the vertices with an edge into it, come before it. When you reach a vertex, the answers for its predecessors are finished, and you can build its own answer from them. Reusing the answers of smaller parts, solved first, is called **dynamic programming**. [1] [2]

Take this DAG, in which every edge has a number, its **weight**. The length of a path is the sum of its weights.

$P \to Q$: 2, $P \to R$: 4, $Q \to R$: 1, $Q \to U$: 5, $R \to U$: −2, $R \to W$: 5, $U \to W$: 3

A topological order is P, Q, R, U, W. All the paths below start at P.

| | P | Q | R | U | W |
| --- | --- | --- | --- | --- | --- |
| number of paths | 1 | 1 | 2 | 3 | 5 |
| shortest length | 0 | 2 | 3 | 1 | 4 |
| longest length | 0 | 2 | 4 | 7 | 10 |

### Counting paths

Every path to a vertex arrives through exactly one predecessor. So the number of paths to it is the sum of the numbers for its predecessors. The start counts as 1, and any other vertex without predecessors as 0. [2] For U, with the predecessors Q and R, this gives $1 + 2 = 3$.

### Shortest and longest paths

To **relax** an edge $u \to v$ means to test if the best known path to $u$, followed by this edge, is shorter than the best known path to $v$. If it is, you record the new length for $v$. [3]

1. Give the start the length 0 and all other vertices infinity.
2. Take the vertices in topological order. For each one, relax all its outgoing edges.

When a vertex is taken, its length is final, as all edges into it have been relaxed. So one pass is enough, and the time is proportional to $V + E$, vertices plus edges. Negative weights do no harm. [3]

The general methods are less suited here. Breadth-first search finds the paths with the fewest edges and ignores weights. [7] Dijkstra's algorithm is slower in the worst case, and meant for weights that are not negative. The simple Bellman-Ford method allows negative weights, but goes over all edges repeatedly. [3]

For the longest paths, keep the larger length, and use minus infinity instead of infinity. [3] For W this compares $4 + 5 = 9$ with $7 + 3 = 10$. Always taking the heaviest edge would fail: from P it goes to R, and ends with 9. The longest path from P has the largest number in the row, which need not be the last.

A path repeats no vertex. In graphs with cycles, the longest path is **NP-hard** to find: at least as hard as many problems for which no fast method is known. [1] The method above fails there for two reasons. There is no topological order, and the best path to a predecessor may already use the vertex you want to add. Take $X \to Y$: 1, $X \to Z$: 1, $Y \to Z$: 5 and $Z \to Y$: 5. The longest path from X to Y is X, Z, Y. You cannot extend it to Z, because it already uses Z. In a DAG no walk can return to a vertex, so neither problem exists.

### How long a project takes

Let the vertices be jobs, any number of which can run at the same time. A job starts when all the jobs it depends on are done. The project then takes as long as its longest chain of dependent jobs, the **critical path**. [3] [4] Several chains may tie for it. [6]

Suppose design takes 3 days, then building (7) and the manual (5) run side by side, then comes the launch (1). The chains take $3 + 7 + 1 = 11$ and $3 + 5 + 1 = 9$ days, so the project takes 11.

Now cut building from 7 days to 4. Its chain falls to 8 days, but the other still needs 9. The project ends only two days sooner. A saving on the critical path counts only until another chain becomes the longest. [5] Speeding up jobs that are on no critical path saves no time at all. [6]$note$
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms by Jeff Erickson: Dynamic Programming in Dags$$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=11'),
    (2, $$Competitive Programmer's Handbook: Counting the number of paths$$, 'https://cses.fi/book/book.pdf#page=162'),
    (3, $$Algorithms, 4th edition: Shortest Paths$$, 'https://algs4.cs.princeton.edu/44sp/'),
    (4, $$Mathematics for Computer Science: Directed Acyclic Graphs and Scheduling$$, 'https://eng.libretexts.org/Bookshelves/Computer_Science/Programming_and_Computation_Fundamentals/Mathematics_for_Computer_Science_(Lehman_Leighton_and_Meyer)/02%3A_Structures/09%3A_Directed_graphs_and_Partial_Orders/9.05%3A_Directed_Acyclic_Graphs_and_Scheduling'),
    (5, $$NPTEL: Project Crashing, Heuristic Procedures$$, 'https://archive.nptel.ac.in/content/storage2/courses/112102107/mod3/mod31/p11.htm'),
    (6, $$Pennsylvania State University, MANGT 515: Crashing Project Activities$$, 'https://courses.worldcampus.psu.edu/welcome/mangt515/001/content/lesson05/lesson05_27.html'),
    (7, $$Algorithms, 4th edition: Directed Graphs$$, 'https://algs4.cs.princeton.edu/42digraph/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('dynamic-programming-meaning', $card$What is dynamic programming?$card$, $card$Solving small parts of a problem first and reusing their answers.$card$, 'https://jeffe.cs.illinois.edu/teaching/algorithms/book/06-dfs.pdf#page=11'),
    ('relax-edge-meaning', $card$In a shortest path method, what does it mean to relax the edge from $u$ to $v$?$card$, $card$Test if going through $u$ gives a shorter path to $v$, and record it if so.$card$, 'https://algs4.cs.princeton.edu/44sp/'),
    ('critical-path-meaning', $card$What is the critical path of a project?$card$, $card$The longest chain of dependent jobs, measured in time.$card$, 'https://algs4.cs.princeton.edu/44sp/'),
    ('speed-up-off-critical-path', $card$What do you gain by speeding up a job that is not on a project's critical path?$card$, $card$No time: the project still ends on the same day.$card$, 'https://courses.worldcampus.psu.edu/welcome/mangt515/001/content/lesson05/lesson05_27.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('dag-shortest-path-method', 'longest-path-dag-vs-general', 'count-paths-dag-method', 'critical-path-speedup-limit');
