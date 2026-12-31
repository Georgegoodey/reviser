INSERT INTO topics (slug, title, field, category, description)
VALUES ('graph-traversal', $$Graphs: breadth-first and depth-first search$$, 'Computer science', 'Graphs', $$How breadth-first and depth-first search work, the order they visit vertices, their running time and memory use, shortest paths in unweighted graphs, search trees and edge types, cycle and bipartite tests, and searching graphs that are never fully stored.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-uses-queue', 'easy',
         $$Which data structure does breadth-first search use to hold the vertices it has found but not yet explored?$$,
         $$A queue gives back vertices in the order they were found, so all vertices at one distance are explored before any at the next. A stack would make the search go deep first instead.$$,
         'https://www.cs.cornell.edu/courses/cs2112/2012sp/lectures/lec24/lec24-12sp.html',
         ARRAY['bfs', 'queue']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A last-in, first-out stack$$, false),
  (1, $$A priority queue ordered by the vertex labels$$, false),
  (2, $$A first-in, first-out queue$$, true),
  (3, $$A binary search tree ordered by the degree of each vertex$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-fewest-edges', 'easy',
         $$In an unweighted graph, breadth-first search from `s` reaches a vertex `t`. What is special about the path it finds?$$,
         $$Breadth-first search reaches vertices in order of their distance from the start. The first time it reaches `t` is therefore along a path with the fewest edges.$$,
         'https://cp-algorithms.com/graph/breadth-first-search.html#description-of-the-algorithm',
         ARRAY['bfs', 'shortest-path']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No other path from `s` to `t` has fewer edges$$, true),
  (1, $$It is the only path from `s` to `t` in the graph$$, false),
  (2, $$It passes through as many vertices as possible$$, false),
  (3, $$It comes first in alphabetical order among all paths from `s` to `t`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dfs-backtracks', 'easy',
         $$Depth-first search is at a vertex whose neighbours have all been visited. What does it do next?$$,
         $$Depth-first search goes as deep as it can, then backs up. It returns to the vertex it came from and carries on with that vertex's remaining neighbours.$$,
         'https://cp-algorithms.com/graph/depth-first-search.html#description-of-the-algorithm',
         ARRAY['dfs', 'backtracking']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stops, because the whole graph has now been visited$$, false),
  (1, $$It goes back to the vertex it came from and tries its other neighbours$$, true),
  (2, $$It starts again from the first vertex and clears all the visited marks$$, false),
  (3, $$It visits the same neighbours again in the opposite order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-mark-visited', 'easy',
         $$Why do graph searches mark each vertex as visited, when a simple walk over a tree from its root does not need to?$$,
         $$In a graph with a cycle, following edges can bring you back to where you started. Marking vertices means each one is explored only once, so the search ends.$$,
         'https://chalmersgu-data-structure-courses.github.io/OpenDSA/Published/ChalmersGU-DSABook/html/GraphTraversal.html',
         ARRAY['dfs', 'bfs', 'visited']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A graph has more vertices than a tree, so memory would run out$$, false),
  (1, $$The marks are what put the neighbours of each vertex in sorted order$$, false),
  (2, $$The marks let the search skip vertices that have no edges at all$$, false),
  (3, $$A graph can have cycles, so the search could go round for ever$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'python-deque-for-bfs', 'easy',
         $$A Python breadth-first search uses a list as its queue and calls `queue.pop(0)`. Why is `collections.deque` with `popleft()` a better choice?$$,
         $$Removing the first item of a list makes Python move all the others along, which costs `O(n)` each time. A `deque` is built for fast appends and pops at both ends.$$,
         'https://docs.python.org/3/library/collections.html#deque-objects',
         ARRAY['bfs', 'python', 'queue']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`pop(0)` removes the newest item, so the search would become depth-first$$, false),
  (1, $$A list cannot hold vertices that are strings or tuples, while a `deque` can hold any type$$, false),
  (2, $$`pop(0)` shifts every remaining item, while `popleft()` takes constant time$$, true),
  (3, $$A `deque` drops repeated vertices, so no visited marks are needed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unmarked-after-search', 'easy',
         $$You run depth-first search once from `s` in an undirected graph. When it ends, vertex `t` is not marked. What does this tell you?$$,
         $$Depth-first search marks every vertex that is connected to its start. If `t` is unmarked, it lies in a different connected component.$$,
         'https://algs4.cs.princeton.edu/41graph/',
         ARRAY['dfs', 'connectivity']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is no path between `s` and `t`$$, true),
  (1, $$`t` is further from `s` than any marked vertex$$, false),
  (2, $$`t` has a path to `s`, but it uses a cycle$$, false),
  (3, $$The search visited neighbours in the wrong order and should be repeated$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'traversal-linear-time', 'easy',
         $$A graph with `V` vertices and `E` edges is stored as adjacency lists. What is the tightest bound on the worst-case time of a full breadth-first or depth-first search?$$,
         $$Each vertex is explored once, and each edge is looked at once or twice from its ends. The total is in line with the size of the graph, `O(V + E)`.$$,
         'https://opendatastructures.org/ods-java/12_3_Graph_Traversal.html',
         ARRAY['running-time', 'adjacency-list']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`O(V * E)` for both$$, false),
  (1, $$`O(V + E)` for both$$, true),
  (2, $$`O(V)` for depth-first and `O(E)` for breadth-first$$, false),
  (3, $$`O(log V)` for both$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'preorder-vs-postorder', 'easy',
         $$In a recursive depth-first search, when is a vertex added to the postorder list?$$,
         $$Preorder records a vertex on the way in, before the recursive calls. Postorder records it on the way out, once everything reached from it is finished.$$,
         'https://algs4.cs.princeton.edu/42digraph/',
         ARRAY['dfs', 'postorder']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As soon as it is first reached, before looking at any of its neighbours$$, false),
  (1, $$When it is first seen in the list of another vertex, even if it is not visited yet$$, false),
  (2, $$Between the call for its first neighbour and the call for its second$$, false),
  (3, $$After the calls for all its unvisited neighbours have returned$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-with-matrix-cost', 'medium',
         $$A graph with `V` vertices and `E` edges is stored as an adjacency matrix. Breadth-first search visits every vertex. What is the tightest bound on the time it takes?$$,
         $$To find the neighbours of a vertex, the search must read its whole row of `V` cells. Doing that for all `V` vertices costs `V * V`, however few edges there are.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/6d8aaabf67d391877f978172b293d7be_MIT6_006F11_rec13.pdf',
         ARRAY['bfs', 'adjacency-matrix', 'running-time']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`O(V + E)`, the same as with adjacency lists$$, false),
  (1, $$`O(V^2)`, even if there are few edges$$, true),
  (2, $$`O(E)`, because empty cells cost nothing to skip$$, false),
  (3, $$`O(V^3)`, because the full matrix is read for each vertex$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-visits-in-layers', 'medium',
         $$Breadth-first search starts at `s` in an unweighted graph. In what order does it reach the other vertices?$$,
         $$The queue is first in, first out, so vertices found from one layer are all explored before those in the next.$$,
         'https://cp-algorithms.com/graph/breadth-first-search.html#description-of-the-algorithm',
         ARRAY['bfs', 'layers']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Along one path as far as it goes, then back to the last branch$$, false),
  (1, $$From the vertex with the most edges to the one with the fewest$$, false),
  (2, $$First those 1 edge away, then those 2 edges away, and so on$$, true),
  (3, $$In the order in which the graph happens to store its vertices$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dfs-path-not-shortest', 'medium',
         $$An undirected graph is a single cycle 1-2-3-4-5-6-1. Depth-first search starts at 1 and visits 2 first. How many edges are on the path to 6 in the depth-first tree, and how many are on the shortest path?$$,
         $$The search follows 1, 2, 3, 4, 5, 6, so it reaches 6 after five edges even though 6 is next to 1. A depth-first tree gives valid paths, but not always short ones.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/f3e349e0eb3288592289d2c81e0c4f4d_MIT6_006S20_lec10.pdf',
         ARRAY['dfs', 'shortest-path', 'trace']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$5 in the tree, 1 on the shortest path$$, true),
  (1, $$1 in the tree, 1 on the shortest path$$, false),
  (2, $$3 in the tree, 3 on the shortest path$$, false),
  (3, $$6 in the tree, 2 on the shortest path$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'undirected-cycle-parent-check', 'medium',
         $$You use depth-first search to look for a cycle in a simple undirected graph. At vertex `v` you see a neighbour that is already visited. When does this not show a cycle?$$,
         $$Each undirected edge appears in the lists of both of its ends, so `v` always sees the vertex it was reached from. Any other visited neighbour closes a cycle.$$,
         'https://cp-algorithms.com/graph/finding-cycle.html',
         ARRAY['dfs', 'cycles', 'undirected']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When that neighbour is the vertex where the whole search started$$, false),
  (1, $$When that neighbour has more than two edges of its own$$, false),
  (2, $$When that neighbour was visited more than two steps earlier$$, false),
  (3, $$When that neighbour is the vertex from which the search came to `v`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'restarts-count-components', 'medium',
         $$You start a search at any unvisited vertex of an undirected graph, let it finish, and repeat until every vertex is visited. What does the number of searches tell you?$$,
         $$One search reaches everything connected to its starting vertex and nothing else, so each component needs exactly one search.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/f3e349e0eb3288592289d2c81e0c4f4d_MIT6_006S20_lec10.pdf',
         ARRAY['connected-components']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many cycles the graph has$$, false),
  (1, $$How many connected components the graph has$$, true),
  (2, $$How many vertices have no edges$$, false),
  (3, $$How far apart the two most distant vertices are$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mark-on-enqueue', 'medium',
         $$In breadth-first search, why is a vertex marked when it is added to the queue, and not later when it is taken out?$$,
         $$Between being added and being taken out, a vertex can be seen from several others. Marking it straight away means it goes into the queue only once.$$,
         'https://opendatastructures.org/ods-java/12_3_Graph_Traversal.html',
         ARRAY['bfs', 'visited', 'queue']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Otherwise the search would miss vertices that have only one neighbour$$, false),
  (1, $$Otherwise the queue would return vertices in last-in, first-out order$$, false),
  (2, $$Otherwise several neighbours could each add it before it is taken out$$, true),
  (3, $$Otherwise the start vertex would never be explored, as nothing points to it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'undirected-dfs-edge-types', 'medium',
         $$Depth-first search runs on an undirected graph, and each edge is given a type the first time it is followed. Which types can appear?$$,
         $$Suppose the edge `{u, v}` is there and `u` is visited first. Then `v` is visited before `u` finishes, so one of them is always an ancestor of the other, and forward and cross edges appear only in directed graphs.$$,
         'https://cp-algorithms.com/graph/depth-first-search.html#classification-of-edges-of-a-graph',
         ARRAY['dfs', 'edge-types', 'undirected']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only tree edges and back edges$$, true),
  (1, $$Only tree edges and cross edges$$, false),
  (2, $$Tree, back, forward and cross edges$$, false),
  (3, $$Only tree edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deep-recursion-explicit-stack', 'medium',
         $$A recursive depth-first search in Python works on small graphs, but raises `RecursionError` on a graph that is one long path of 100,000 vertices. What is the most reliable fix?$$,
         $$On a long path the recursion is as deep as the path, far beyond Python's default limit. Raising the limit a lot can crash the interpreter, while a stack kept in a list is limited only by memory.$$,
         'https://opendatastructures.org/ods-java/12_3_Graph_Traversal.html',
         ARRAY['dfs', 'recursion', 'python']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Store the graph as an adjacency matrix, so that each call returns sooner$$, false),
  (1, $$Visit the neighbours of each vertex in reverse order, so that the recursion stays shallow$$, false),
  (2, $$Mark vertices after the recursive calls and not before them$$, false),
  (3, $$Rewrite it as a loop that keeps its own stack in a list$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'implicit-graph-neighbours', 'medium',
         $$You want the fewest moves that solve a sliding-tile puzzle. The number of possible positions is far too large to store as a graph. How can breadth-first search still be used?$$,
         $$A search only ever asks for the neighbours of the current vertex. If the rules of the puzzle can produce them, the graph never has to be built, and only the positions reached so far are kept.$$,
         'https://en.wikipedia.org/wiki/Implicit_graph#Neighborhood_representations',
         ARRAY['bfs', 'implicit-graph']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Store all the positions in an adjacency matrix, because it uses one bit per pair of positions$$, false),
  (1, $$Work out the next positions from the rules, only when a position is explored$$, true),
  (2, $$Pick a random sample of positions and search only the graph that joins them$$, false),
  (3, $$Leave out the visited marks, because positions in a puzzle never repeat$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stack-reverses-neighbours', 'hard',
         $$An iterative depth-first search pushes a vertex's unvisited neighbours onto a stack in list order. A recursive one calls itself on them in list order. Why can the two visit vertices in a different order?$$,
         $$A stack is last in, first out, which reverses the order of the neighbours. Both are still correct depth-first searches.$$,
         'https://en.wikipedia.org/wiki/Depth-first_search#Pseudocode',
         ARRAY['dfs', 'stack']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The iterative version explores the graph layer by layer$$, false),
  (1, $$The recursive version visits some vertices twice when there is a cycle$$, false),
  (2, $$The stack returns the neighbour pushed last, so that one is explored first$$, true),
  (3, $$The iterative version skips neighbours that have no edges of their own$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'forward-versus-cross-edge', 'hard',
         $$Depth-first search of a directed graph builds a search tree. Among the edges that are not in the tree, how does a forward edge differ from a cross edge?$$,
         $$The names describe where the two ends sit in the search tree. An edge to an ancestor is a third kind, called a back edge.$$,
         'https://cp-algorithms.com/graph/depth-first-search.html#classification-of-edges-of-a-graph',
         ARRAY['dfs', 'edge-types']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A forward edge leads to a descendant, a cross edge to neither a descendant nor an ancestor$$, true),
  (1, $$A forward edge leads to an unvisited vertex, a cross edge to one already visited$$, false),
  (2, $$A forward edge leads to an ancestor, a cross edge to a descendant$$, false),
  (3, $$A forward edge follows its arrow, while a cross edge is followed backwards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dfs-intervals-nest', 'hard',
         $$Depth-first search notes the time it enters each vertex and the time it leaves it. What is true of the time intervals of any two vertices?$$,
         $$A vertex is left only after everything entered below it has been left. So the intervals nest like brackets and never partly overlap.$$,
         'https://www.cs.ox.ac.uk/files/12637/graphs.pdf#page=16',
         ARRAY['dfs', 'entry-exit-times']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They overlap in part when both vertices are on a cycle$$, false),
  (1, $$The vertex that is entered first is always left first$$, false),
  (2, $$They have equal lengths when the vertices are at equal depth$$, false),
  (3, $$One lies inside the other, or they do not overlap at all$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-neighbour-distance', 'hard',
         $$Breadth-first search from `s` on an undirected graph finds that vertex `u` is at distance 4. The graph has an edge between `u` and `v`. What can the distance of `v` be?$$,
         $$One step from `u` reaches `v`, so `v` is at distance 5 at most. The same step in the other direction means `v` cannot be below 3, or `u` would be closer than 4.$$,
         'https://williams-cs.github.io/cs256-s25/lectures/04-graphs.pdf',
         ARRAY['bfs', 'distance']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only 3 or 5$$, false),
  (1, $$3, 4 or 5$$, true),
  (2, $$Only 5$$, false),
  (3, $$Any value from 1 to 5$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-same-level-edge', 'hard',
         $$Breadth-first search on a connected undirected graph finds an edge between two vertices at the same distance from the start. What does this show?$$,
         $$The two shortest paths back to where they meet have equal length, and the edge adds one more, so the cycle is odd. A bipartite graph has no odd cycle.$$,
         'https://en.wikipedia.org/wiki/Bipartite_graph#Testing_bipartiteness',
         ARRAY['bfs', 'bipartite']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The graph has an even cycle, so it is bipartite$$, false),
  (1, $$The search has a bug, as such an edge cannot exist$$, false),
  (2, $$The graph has an odd cycle, so it is not bipartite$$, true),
  (3, $$The edge is a bridge, so removing it splits the graph$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'test-edge-on-shortest-path', 'hard',
         $$In an unweighted undirected graph, you know the distance `d` from `a` to every vertex and from every vertex to `b`. How do you test whether going from `u` to `v` along their edge is part of a shortest path from `a` to `b`?$$,
         $$The best route using the edge goes from `a` to `u`, along the edge, then from `v` to `b`. It is a shortest path only if that total is the shortest distance.$$,
         'https://cp-algorithms.com/graph/breadth-first-search.html#applications-of-bfs',
         ARRAY['bfs', 'shortest-path']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Check that `d(a, u) + 1 + d(v, b)` equals `d(a, b)`$$, true),
  (1, $$Check that `u` and `v` both lie on some shortest path$$, false),
  (2, $$Check that `d(a, u)` equals `d(v, b)`$$, false),
  (3, $$Check that removing the edge cuts `a` off from `b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-state-with-keys', 'hard',
         $$A maze is a 20 by 20 grid with 3 different keys, and some doors open only if you hold the matching key. Each step moves one cell. You want the fewest steps to the exit. How should you set up the search?$$,
         $$What you can do next depends on both where you are and which keys you hold, so both belong in the vertex. There are 8 possible sets of keys, giving at most `400 * 8 = 3,200` states, which is easy to search.$$,
         'https://cp-algorithms.com/graph/breadth-first-search.html#applications-of-bfs',
         ARRAY['bfs', 'implicit-graph', 'modelling']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Breadth-first search where each vertex is a cell, visiting each cell once and noting keys on the way$$, false),
  (1, $$Depth-first search over the cells, stopping the first time that the exit is reached$$, false),
  (2, $$Breadth-first search from the start to the nearest key, then from there to the next nearest, then to the exit$$, false),
  (3, $$Breadth-first search where each vertex is a cell plus the set of keys held$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bfs-dfs-memory-binary-tree', 'hard',
         $$You search a full binary tree with 21 levels, so its last level has about a million leaves. You compare the most vertices held at once in the breadth-first queue with the greatest depth of a recursive depth-first search. What do you find?$$,
         $$The queue holds a whole level at a time, and the last level has `2^20` vertices. Depth-first search only keeps the path from the root to the current vertex, which is at most 21 long.$$,
         'https://www.cs.cornell.edu/courses/cs2112/2012sp/lectures/lec24/lec24-12sp.html',
         ARRAY['bfs', 'dfs', 'memory']
  FROM topics WHERE slug = 'graph-traversal'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$21 for breadth-first, and about a million for depth-first$$, false),
  (1, $$About a million for breadth-first, and 21 for depth-first$$, true),
  (2, $$About a million for both, because both searches visit every vertex$$, false),
  (3, $$About 21 for both, because the tree has only 21 levels from top to bottom$$, false)
) AS v(position, text, is_correct);
