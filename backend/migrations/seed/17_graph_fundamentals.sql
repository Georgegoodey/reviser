INSERT INTO topics (slug, title, field, category, description)
VALUES ('graph-fundamentals', $$Graphs: fundamentals and representations$$, 'Computer science', 'Graphs', $$Vertices, edges and degrees, directed and weighted graphs, paths and cycles, trees, forests, bipartite, complete and planar graphs, density, and the space and time costs of adjacency lists, adjacency matrices and edge lists.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'directed-edge-meaning', 'easy',
         $$In a directed graph, what does the edge `(u, v)` tell you?$$,
         $$A directed edge is an ordered pair, so it has a start and an end. The reverse edge `(v, u)` is a separate edge that may or may not be in the graph.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/196a95604877d326c6586e60477b59d4_MIT6_006S20_lec9.pdf',
         ARRAY['definitions', 'directed']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$You can go both ways between `u` and `v`, because an edge always joins its two ends equally$$, false),
  (1, $$You can go from `u` to `v`, but going back needs a separate edge `(v, u)`$$, true),
  (2, $$There is a path from `v` to `u`, but it may pass through other vertices$$, false),
  (3, $$`u` has a larger label or value than `v`, which is why it is written first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'self-loop-degree', 'easy',
         $$An undirected graph has vertex A with one edge to B, one edge to C and one self loop. What is the degree of A under the usual convention?$$,
         $$A self loop has both of its ends at the same vertex, so it adds two to the degree. The edges to B and C add one each, which gives 4.$$,
         'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/graphs.html',
         ARRAY['degree', 'self-loops']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2$$, false),
  (1, $$3$$, false),
  (2, $$4$$, true),
  (3, $$5$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tree-edge-count', 'easy',
         $$An undirected graph is a tree with 12 vertices. How many edges does it have?$$,
         $$A tree with `n` vertices always has `n - 1` edges. With fewer it could not be connected, and with more it would contain a cycle.$$,
         'https://discrete.openmathbooks.org/dmoi3/sec_trees.html',
         ARRAY['trees']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$11$$, true),
  (1, $$12$$, false),
  (2, $$24$$, false),
  (3, $$132$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'complete-graph-edges', 'easy',
         $$A complete undirected simple graph has 10 vertices, so every pair of vertices is joined by one edge. How many edges are there?$$,
         $$Each of the 10 vertices joins the 9 others, giving 90 edge ends. Every edge has two ends, so there are `10 * 9 / 2 = 45` edges.$$,
         'https://discrete.openmathbooks.org/dmoi3/sec_gt-intro.html',
         ARRAY['complete-graphs', 'counting']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$90$$, false),
  (1, $$100$$, false),
  (2, $$20$$, false),
  (3, $$45$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'matrix-constant-time-operation', 'easy',
         $$Which operation takes constant time with an adjacency matrix, but not in general with plain unsorted adjacency lists?$$,
         $$A matrix answers this by reading one cell, `matrix[u][v]`. With an unsorted list you may have to scan all the neighbours of `u`.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/6d8aaabf67d391877f978172b293d7be_MIT6_006F11_rec13.pdf',
         ARRAY['adjacency-matrix', 'running-time']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Listing all the neighbours of a vertex `u`$$, false),
  (1, $$Checking whether the edge `(u, v)` exists$$, true),
  (2, $$Visiting every edge in the whole graph once$$, false),
  (3, $$Counting all the edges in the graph$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'weights-on-edges', 'easy',
         $$You model a road map as a graph, with junctions as vertices and roads as edges. Where does the length of each road belong?$$,
         $$An edge-weighted graph attaches a number to each edge, which can stand for distance, time or cost. The length describes the link between two junctions, not either junction alone.$$,
         'https://algs4.cs.princeton.edu/43mst/',
         ARRAY['weighted', 'modelling']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As the degree of the junction at each end of the road$$, false),
  (1, $$As a value stored on just one of the two junctions$$, false),
  (2, $$As extra parallel edges, one for each unit of length$$, false),
  (3, $$As a weight on the edge for that road$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bipartite-natural-example', 'easy',
         $$Which of these graphs is certain to be bipartite, whatever the data looks like?$$,
         $$A graph is bipartite when its vertices split into two groups and every edge joins one group to the other. Enrolments only ever link a student to a course, so the two groups are built in.$$,
         'https://cp-algorithms.com/graph/bipartite-check.html',
         ARRAY['bipartite', 'modelling']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Students and courses, with an edge for each enrolment$$, true),
  (1, $$People in a town, with an edge for each pair of friends$$, false),
  (2, $$Cities in a country, with an edge for each direct road between them$$, false),
  (3, $$Computers in an office, with an edge for each network cable between them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-edges-needed', 'easy',
         $$You store flights as a graph with airports as vertices. Several flights a day run between the same two airports, and each must be its own edge. What must the graph type allow?$$,
         $$Two or more edges that join the same pair of vertices are called parallel edges. A graph type that allows them is often called a multigraph, and a simple graph would keep only one edge per pair.$$,
         'https://networkx.org/documentation/stable/reference/classes/index.html#which-graph-class-should-i-use',
         ARRAY['parallel-edges', 'modelling']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Self loops$$, false),
  (1, $$Isolated vertices$$, false),
  (2, $$Parallel edges$$, true),
  (3, $$Negative weights$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'degree-sequence-parity', 'medium',
         $$Can a simple undirected graph have five vertices with degrees 3, 3, 2, 2 and 1?$$,
         $$Every edge adds two to the total of the degrees, so the total must be even. Here it is 11, so no such graph exists.$$,
         'https://discrete.openmathbooks.org/dmoi3/sec_gt-intro.html',
         ARRAY['handshaking-lemma', 'degree']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because a vertex of degree 3 needs a graph with at least six vertices$$, false),
  (1, $$No, because the degrees add up to an odd number$$, true),
  (2, $$Yes, because every degree is smaller than the number of vertices$$, false),
  (3, $$Yes, because the largest degree appears more than once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'forest-component-count', 'medium',
         $$A forest (an undirected graph with no cycles) has 20 vertices and 16 edges. How many separate trees does it contain?$$,
         $$Each tree has one more vertex than it has edges. So the number of trees is the number of vertices minus the number of edges, which is `20 - 16 = 4`.$$,
         'https://en.wikipedia.org/wiki/Tree_(graph_theory)#Forest',
         ARRAY['forests', 'counting']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$4$$, true),
  (1, $$1$$, false),
  (2, $$5$$, false),
  (3, $$36$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'density-near-one', 'medium',
         $$A simple undirected graph has a density close to 1. What does that tell you?$$,
         $$Density is the number of edges divided by the largest number possible. It is 0 with no edges and 1 when every pair is joined.$$,
         'https://networkx.org/documentation/stable/reference/generated/networkx.classes.function.density.html',
         ARRAY['density']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The graph has hardly any cycles$$, false),
  (1, $$There are about as many edges as vertices$$, false),
  (2, $$Nearly all the edges have the same weight$$, false),
  (3, $$Nearly every pair of vertices is joined by an edge$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'edge-list-isolated-vertices', 'medium',
         $$You save a graph as a file that holds only its edges, one pair of vertices per line. What can be lost when you load it back?$$,
         $$A vertex appears in the file only if some edge mentions it. Vertices with no edges leave no trace, so they must be stored separately.$$,
         'https://networkx.org/documentation/stable/reference/readwrite/edgelist.html',
         ARRAY['edge-list', 'representation']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Edges that are part of a cycle$$, false),
  (1, $$Vertices that have only one edge$$, false),
  (2, $$Vertices that have no edges$$, true),
  (3, $$Which vertices are neighbours of each other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'undirected-list-entries', 'medium',
         $$A simple undirected graph has 1,000 vertices and 5,000 edges. It is stored as adjacency lists, one list per vertex. How many neighbour entries are there in all the lists together?$$,
         $$In an undirected graph each edge `{u, v}` is stored twice, as `v` in the list of `u` and as `u` in the list of `v`. That gives `2 * 5,000 = 10,000` entries.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/196a95604877d326c6586e60477b59d4_MIT6_006S20_lec9.pdf',
         ARRAY['adjacency-list', 'space']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$5,000$$, false),
  (1, $$10,000$$, true),
  (2, $$6,000$$, false),
  (3, $$1,000,000$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'matrix-neighbour-scan', 'medium',
         $$A graph has 50,000 vertices, and vertex `v` has just 3 neighbours. The graph is stored as a plain adjacency matrix. How much work is it to list the neighbours of `v`?$$,
         $$The matrix does not record where the neighbours are, so every cell in the row of `v` must be checked. An adjacency list would need only 3 steps.$$,
         'https://opendatastructures.org/ods-java/12_1_AdjacencyMatrix_Repres.html',
         ARRAY['adjacency-matrix', 'running-time']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 3 steps, because only real neighbours are stored in the row$$, false),
  (1, $$One step, because a matrix cell can be read in constant time$$, false),
  (2, $$About 2.5 billion steps, because every cell of the matrix must be read$$, false),
  (3, $$About 50,000 steps, to read the whole row for `v`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-paths-imply-cycle', 'medium',
         $$In a simple undirected graph, two vertices are joined by two different simple paths (paths that repeat no vertex). What must be true?$$,
         $$In a tree, any two vertices are joined by exactly one simple path. A second path splits from the first and joins it again, which closes a cycle.$$,
         'https://discrete.openmathbooks.org/dmoi3/sec_trees.html',
         ARRAY['paths', 'cycles', 'trees']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The graph contains a cycle$$, true),
  (1, $$The graph is a tree$$, false),
  (2, $$The graph is connected$$, false),
  (3, $$The two paths have the same number of edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'in-degree-sum', 'medium',
         $$A directed graph has 7 vertices and 15 edges. What do you get if you add up the in-degrees of all the vertices?$$,
         $$Each directed edge points to exactly one vertex, so it adds one to exactly one in-degree. The out-degrees also add up to 15, for the same reason.$$,
         'https://csd.uwo.ca/~abrandt5/teaching/DiscreteStructures/Chapter7/directedgraphs.html',
         ARRAY['directed', 'degree']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$30$$, false),
  (1, $$7$$, false),
  (2, $$15$$, true),
  (3, $$105$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cycle-graph-bipartite', 'medium',
         $$A simple undirected graph is one single cycle through `n` vertices, with no other edges. When is it bipartite?$$,
         $$Going round the cycle, the two groups must alternate. That works only if you return to the start after an even number of steps, and an odd cycle forces two neighbours into the same group.$$,
         'https://cp-algorithms.com/graph/bipartite-check.html',
         ARRAY['bipartite', 'cycles']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only when `n` is odd$$, false),
  (1, $$Only when `n` is even$$, true),
  (2, $$For every `n`$$, false),
  (3, $$Only when `n` is a multiple of 4$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sparse-with-edge-tests', 'hard',
         $$A social network has 1,000,000 users and about 8 connections per user. The program must often list a user's connections, and just as often check whether two given users are connected. Which way of storing the graph suits both needs best?$$,
         $$A hash set per vertex keeps space in line with the number of edges, lists neighbours directly and checks an edge in constant expected time. A full matrix would need a million million cells, nearly all empty.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/196a95604877d326c6586e60477b59d4_MIT6_006S20_lec9.pdf',
         ARRAY['adjacency-list', 'choosing', 'hash-table']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An adjacency matrix, because it checks a connection in constant time and lists connections quickly too$$, false),
  (1, $$One list of all the connections, sorted by the date each was made$$, false),
  (2, $$For each user, a hash set of that user's connections$$, true),
  (3, $$A linked list of all users, where each user points to the next one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reverse-adjacency-lists', 'hard',
         $$A sparse directed graph with `V` vertices and `E` edges is stored as lists of outgoing edges only. For every vertex, you now need the list of vertices that point to it. What is the cheapest approach?$$,
         $$Outgoing lists give no quick way to find incoming edges, so one lookup can mean reading everything. Reading all the lists once and adding `u` to the new list of `v` for each edge `(u, v)` answers it for all vertices in `O(V + E)`.$$,
         'https://algs4.cs.princeton.edu/42digraph/Digraph.java.html',
         ARRAY['adjacency-list', 'directed', 'running-time']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Go through all the lists once and build a second set of lists with each edge reversed$$, true),
  (1, $$For each vertex in turn, search all the lists for edges that point to it$$, false),
  (2, $$Build an adjacency matrix from the lists, then read down each of its columns to find the edges$$, false),
  (3, $$Use the lists as they are, because each one already holds the vertices that point to its owner$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'three-utilities-nonplanar', 'hard',
         $$Three houses must each be joined to three utilities, giving a simple connected graph with 6 vertices and 9 edges. Which argument correctly shows that it cannot be drawn in the plane without crossings?$$,
         $$The general limit `3V - 6` is 12 here, so it rules nothing out. The graph is bipartite and so has no triangles, and the tighter limit `2V - 4 = 8` is broken by its 9 edges.$$,
         'https://en.wikipedia.org/wiki/Planar_graph#Other_criteria',
         ARRAY['planar', 'bipartite']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any planar graph has at most `3V - 6` edges, and that limit is below 9 here$$, false),
  (1, $$It is bipartite, and a bipartite graph with a cycle is never planar$$, false),
  (2, $$Every vertex has degree 3, and a planar graph must have a vertex of degree 2 or less$$, false),
  (3, $$It has no triangles, so a planar drawing allows at most `2V - 4 = 8` edges$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'euler-formula-two-drawings', 'hard',
         $$A connected planar graph is drawn without crossings in two quite different ways. What does Euler's formula, `V - E + F = 2`, say about the two drawings?$$,
         $$The graph fixes the vertices `V` and edges `E`, so the formula fixes the number of faces `F` too. The shapes of the faces can still differ.$$,
         'https://discrete.openmathbooks.org/dmoi3/sec_planar.html',
         ARRAY['planar', 'euler-formula']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The one with longer edges has more faces$$, false),
  (1, $$They have the same number of faces$$, true),
  (2, $$Their faces have the same shapes$$, false),
  (3, $$One has a face more than the other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'euler-circuit-even-degrees', 'hard',
         $$A walk uses every edge of a graph exactly once and ends where it began. Why must every vertex have an even degree?$$,
         $$Arrivals and departures pair up the edges at each vertex, and the first departure pairs with the final arrival. An odd number of edges would leave one over.$$,
         'https://discrete.openmathbooks.org/dmoi3/sec_paths.html',
         ARRAY['euler-path', 'degree']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A vertex of odd degree would split the graph into two parts$$, false),
  (1, $$The number of edges in the whole graph has to be even$$, false),
  (2, $$Each visit to a vertex uses one edge to arrive and another to leave$$, true),
  (3, $$A vertex of odd degree can never lie on a cycle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adjacency-matrix-squared-meaning', 'hard',
         $$`M` is the adjacency matrix of a simple undirected graph. For two different vertices `i` and `j`, what does the entry of `M * M` in row `i`, column `j` count?$$,
         $$The entry counts walks of exactly two edges from `i` to `j`. Each one goes through a vertex that is joined to both.$$,
         'https://en.wikipedia.org/wiki/Adjacency_matrix#Matrix_powers',
         ARRAY['adjacency-matrix', 'walks']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The neighbours that `i` and `j` have in common$$, true),
  (1, $$The edges on a shortest path from `i` to `j`$$, false),
  (2, $$The paths of every length from `i` to `j`$$, false),
  (3, $$The edges that touch either `i` or `j`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'many-edges-still-disconnected', 'hard',
         $$Can a simple graph have far more edges than vertices and still not be connected?$$,
         $$What matters is where the edges are, not only how many there are. A large, fully joined group plus one vertex with no edges is not connected.$$,
         'https://www.cs.toronto.edu/~david/course-notes/csc110-111/17-graphs/05-a-limit-of-connectedness.html',
         ARRAY['connectivity', 'density']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, having more edges than vertices always connects the whole graph$$, false),
  (1, $$No, a graph is connected as soon as every vertex has at least one edge$$, false),
  (2, $$Yes, but only if it has parallel edges or self loops$$, false),
  (3, $$Yes, the edges can be packed among some vertices while another is left out$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'connected-v-edges-one-cycle', 'hard',
         $$A connected simple undirected graph has 8 vertices and 8 edges. What must be true of it?$$,
         $$A tree on 8 vertices has 7 edges, so this graph is a tree plus one extra edge. Adding an edge to a tree creates exactly one simple cycle, but that cycle can have any length from 3 to 8.$$,
         'https://mathworld.wolfram.com/UnicyclicGraph.html',
         ARRAY['trees', 'cycles']
  FROM topics WHERE slug = 'graph-fundamentals'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is one big cycle through all 8 vertices$$, false),
  (1, $$It contains exactly one simple cycle$$, true),
  (2, $$It contains no cycle$$, false),
  (3, $$It is bipartite$$, false)
) AS v(position, text, is_correct);
