INSERT INTO topics (slug, title, field, category, description)
VALUES ('graph-shortest-paths', $$Graphs: shortest paths$$, 'Computer science', 'Graphs', $$Relaxation, Dijkstra's algorithm and why negative edges break it, priority queue costs, Bellman-Ford and negative cycles, Floyd-Warshall, A* and its heuristics, 0-1 BFS, Johnson's reweighting, shortest path trees and how to choose an algorithm.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'relax-edge-meaning', 'easy',
         $$A shortest path algorithm keeps `dist[x]`, the best distance found so far from the source to `x`. What does relaxing the edge `u -> v` with weight `w` do?$$,
         $$Relaxation asks whether going through `u` gives a shorter route to `v` than the best one known, and keeps the better of the two. Most shortest path algorithms differ mainly in the order in which they relax edges.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/aa57a9785adf925bc85c1920f53755a0_MIT6_006S20_lec11.pdf',
         ARRAY['relaxation']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Removes the edge if `dist[u] + w` is larger than `dist[v]`$$, false),
  (1, $$Lowers `dist[v]` to `dist[u] + w` if that is smaller$$, true),
  (2, $$Sets `dist[v]` to `dist[u] + w`, whatever it was before$$, false),
  (3, $$Lowers `w` until `dist[u] + w` is equal to `dist[v]`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dijkstra-next-vertex', 'easy',
         $$At each step, which vertex does Dijkstra's algorithm finalise next?$$,
         $$With no negative weights, the unfinished vertex with the smallest distance from the source cannot be improved by going through a vertex that is further away. So its distance is final, and its outgoing edges are relaxed.$$,
         'https://cp-algorithms.com/graph/dijkstra.html#algorithm',
         ARRAY['dijkstra']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The unfinished one with the most outgoing edges$$, false),
  (1, $$The unfinished one joined to the last vertex by the lightest edge$$, false),
  (2, $$The unfinished one that was discovered first$$, false),
  (3, $$The unfinished one with the smallest distance from the source$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unweighted-use-bfs', 'easy',
         $$Every edge in a large graph has the same positive cost. Which algorithm finds shortest paths from one source with the least work?$$,
         $$When all edges cost the same, the shortest path is the one with the fewest edges, and breadth-first search reaches vertices in exactly that order. It takes O(V + E) time and needs no priority queue.$$,
         'https://networkx.org/documentation/stable/reference/algorithms/shortest_paths.html',
         ARRAY['bfs', 'choosing']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Bellman-Ford$$, false),
  (1, $$Floyd-Warshall$$, false),
  (2, $$Dijkstra's algorithm with a binary heap$$, false),
  (3, $$Breadth-first search$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'negative-edges-pick-algorithm', 'easy',
         $$A directed graph has some negative edge weights but no negative cycle. Which algorithm is guaranteed to find correct shortest paths from one source?$$,
         $$Bellman-Ford never treats a distance as final early, so a later negative edge can still improve it. The price is O(VE) time, which is slower than Dijkstra's algorithm.$$,
         'https://networkx.org/documentation/stable/reference/algorithms/shortest_paths.html',
         ARRAY['bellman-ford', 'choosing']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Bellman-Ford$$, true),
  (1, $$Dijkstra's algorithm, finalising each vertex once$$, false),
  (2, $$A* with a heuristic of zero, expanding each vertex once$$, false),
  (3, $$Breadth-first search$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'negative-cycle-no-shortest', 'easy',
         $$A path from S to T can pass through a cycle whose weights add up to a negative number. Why is there no shortest path from S to T?$$,
         $$Each extra trip round the cycle lowers the total, so for any path there is always a cheaper one. A single negative edge is not a problem by itself. The trouble comes only from a cycle with a negative total.$$,
         'https://algs4.cs.princeton.edu/44sp/',
         ARRAY['negative-cycles']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each extra trip round the cycle makes the total smaller$$, true),
  (1, $$Going round the cycle means that T is never reached$$, false),
  (2, $$All routes through the cycle have the same total weight$$, false),
  (3, $$A path with a negative total weight is not allowed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rebuild-path-predecessors', 'easy',
         $$During Dijkstra's algorithm you store, for each vertex, the vertex its best known path came from. How do you get the actual shortest path from S to T?$$,
         $$Each vertex remembers only the step before it, so the path is read backwards from T and then reversed. Together these links form a shortest path tree rooted at S, which holds one shortest path to every reachable vertex.$$,
         'https://cp-algorithms.com/graph/dijkstra.html#restoring-shortest-paths',
         ARRAY['shortest-path-tree', 'dijkstra']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$From S, keep taking the lightest outgoing edge until T is reached$$, false),
  (1, $$Follow the stored links from T back to S, then reverse them$$, true),
  (2, $$List the vertices in the order in which they were finalised$$, false),
  (3, $$Follow the stored links from S forwards until T is reached$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'astar-priority', 'easy',
         $$A* search picks the next vertex `n` from a priority queue. What is the priority of `n`?$$,
         $$A* adds the known cost so far to an estimate of the cost still to go, so it favours vertices that seem to lie on a good complete path. Using only the first part gives Dijkstra's algorithm, and using only the second gives greedy best-first search.$$,
         'https://www.redblobgames.com/pathfinding/a-star/introduction.html#astar',
         ARRAY['a-star', 'heuristics']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The estimated cost from `n` to the goal, ignoring the cost paid so far$$, false),
  (1, $$Cost from the start to `n`, ignoring how far away the goal might be$$, false),
  (2, $$Cost from the start to `n`, minus the estimated cost from `n` to the goal$$, false),
  (3, $$Cost from the start to `n`, plus the estimated cost from `n` to the goal$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'floyd-warshall-purpose', 'easy',
         $$What does the Floyd-Warshall algorithm compute, and at what cost for `n` vertices?$$,
         $$It fills an `n` by `n` table of distances with three nested loops over the vertices. That is simple and works well when the graph is small or dense and you need every pair.$$,
         'https://cp-algorithms.com/graph/all-pair-shortest-path-floyd-warshall.html',
         ARRAY['floyd-warshall', 'all-pairs']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Shortest distances from one source to all vertices, in O(n^3) time$$, false),
  (1, $$The shortest distance between one chosen pair of vertices, in O(n) time$$, false),
  (2, $$Shortest distances between all pairs of vertices, in O(n^3) time$$, true),
  (3, $$Shortest distances between all pairs of vertices, in O(n log n) time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dijkstra-negative-assumption', 'medium',
         $$Which assumption in Dijkstra's algorithm is broken by a negative edge?$$,
         $$The algorithm finalises the closest unfinished vertex, trusting that any other route must first go through something at least as far away and can only get longer. A negative edge later on that route can make it cheaper after all.$$,
         'https://cp-algorithms.com/graph/dijkstra.html#proof',
         ARRAY['dijkstra', 'negative-edges']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The shortest path is also the one with the fewest edges$$, false),
  (1, $$No two paths to a vertex have the same total weight$$, false),
  (2, $$Extending a path never makes it cheaper$$, true),
  (3, $$Every vertex can be reached from the source$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dijkstra-dense-array', 'medium',
         $$A graph has V vertices, and nearly every pair is joined by an edge. For Dijkstra's algorithm, how does scanning a plain array for the minimum compare with a binary heap?$$,
         $$The array costs O(V^2) for all the scans, plus O(1) for each edge. The heap costs O(log V) per edge update, and with about V^2 edges that is O(V^2 log V). On sparse graphs the heap wins clearly.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/d819e7f4568aced8d5b59e03db6c7b67_MIT6_006S20_lec13.pdf',
         ARRAY['dijkstra', 'priority-queue', 'complexity']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are the same: both take O(V^2 log V)$$, false),
  (1, $$The array is better: O(V^2) against O(V^2 log V)$$, true),
  (2, $$The heap is better: O(V^2) against O(V^3)$$, false),
  (3, $$The heap is better: O(V log V) against O(V^2)$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dijkstra-stale-heap-entries', 'medium',
         $$Your heap cannot change the priority of an item, so your version of Dijkstra's algorithm pushes a new `(distance, vertex)` entry each time a distance improves. What should you do when you pop an entry whose distance is larger than the vertex's current distance?$$,
         $$The entry is out of date, because a shorter path was found after it was pushed and the vertex was handled with the better value. Skipping it keeps the result correct and avoids relaxing the same edges many times.$$,
         'https://cp-algorithms.com/graph/dijkstra_sparse.html#priority_queue',
         ARRAY['dijkstra', 'priority-queue']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Push it again with the current distance$$, false),
  (1, $$Set the vertex's distance back to the popped value$$, false),
  (2, $$Stop, because all distances are now final$$, false),
  (3, $$Skip it and pop the next entry$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bellman-ford-pass-count', 'medium',
         $$In a graph with V vertices and no negative cycle, why are `V - 1` passes over all the edges enough for Bellman-Ford?$$,
         $$After pass `k`, every shortest path that uses at most `k` edges is correct. Without negative cycles some shortest path never repeats a vertex, so it has at most `V - 1` edges. If a further pass still improves something, there is a reachable negative cycle.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/2430d7903a5529451d80c17f89a41fe8_MIT6_006S20_lec12.pdf',
         ARRAY['bellman-ford', 'negative-cycles']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A connected graph on V vertices has at most `V - 1` edges$$, false),
  (1, $$Each pass removes one edge that cannot be on a shortest path$$, false),
  (2, $$Each pass finalises the closest vertex that is not yet finished$$, false),
  (3, $$Some shortest path to each vertex uses at most `V - 1` edges$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-one-bfs-deque', 'medium',
         $$Every edge weight in a graph is 0 or 1. A breadth-first search with a double-ended queue (deque) can find shortest paths in linear time. When an edge improves a vertex, where should that vertex be added?$$,
         $$The deque must stay sorted by distance. A weight 0 edge keeps the same distance as the vertex just taken from the front, so its target goes to the front. A weight 1 edge leads one step further, so its target goes to the back.$$,
         'https://cp-algorithms.com/graph/01_bfs.html#algorithm',
         ARRAY['zero-one-bfs']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Always at the back, as in ordinary breadth-first search$$, false),
  (1, $$Always at the front, so that new vertices are used first$$, false),
  (2, $$At the front for weight 0, at the back for weight 1$$, true),
  (3, $$At the back for weight 0, at the front for weight 1$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'astar-overestimate', 'medium',
         $$The heuristic in an A* search sometimes overestimates the remaining cost to the goal. What is the effect?$$,
         $$An overestimate can make a vertex on the best path look too expensive, so the search may reach the goal another way first. A heuristic that never overestimates is called admissible and keeps the result optimal. Overestimating is sometimes used on purpose to gain speed.$$,
         'https://theory.stanford.edu/~amitp/GameProgramming/Heuristics.html#a-starx27s-use-of-the-heuristic',
         ARRAY['a-star', 'admissible']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The path is still shortest, but the search is always slower$$, false),
  (1, $$The search behaves exactly like Dijkstra's algorithm$$, false),
  (2, $$The path found may not be the shortest$$, true),
  (3, $$The search can fail to find any path, even if one exists$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'floyd-warshall-phase', 'medium',
         $$Floyd-Warshall updates `d[i][j] = min(d[i][j], d[i][k] + d[k][j])` with `k` in the outermost loop. What does `d[i][j]` hold once the rounds for `k = 1` to `m` are complete, if there are no negative cycles?$$,
         $$Each round allows one more vertex to be used as a stop along the way. A best path either avoids `k`, or splits into two parts that meet at `k` and use only earlier vertices. This is dynamic programming over the set of allowed middle vertices.$$,
         'https://cp-algorithms.com/graph/all-pair-shortest-path-floyd-warshall.html#description-of-the-algorithm',
         ARRAY['floyd-warshall', 'dynamic-programming']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The shortest distance over paths that visit all of the vertices 1 to `m`$$, false),
  (1, $$The shortest distance using only vertices 1 to `m` as stops in between$$, true),
  (2, $$The shortest distance using paths of at most `m` edges, over any vertices$$, false),
  (3, $$The final shortest distance, but only when `i` and `j` are at most `m`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'add-constant-fails', 'medium',
         $$To remove negative weights, someone adds the same large constant to every edge, so that none is negative, and then runs Dijkstra's algorithm. Why can this give a wrong shortest path?$$,
         $$A path with `k` edges grows by `k` times the constant, so paths with more edges are penalised more. A safe change must alter every path between the same two vertices by the same amount, which is what Johnson's algorithm does.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/7d7d5c35490f41b7b037cafbda7019ad_MIT6_006S20_lec14.pdf',
         ARRAY['reweighting', 'negative-edges']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Paths with more edges have more added to their total$$, true),
  (1, $$The added constant changes which vertices can be reached$$, false),
  (2, $$Dijkstra's algorithm needs every edge weight to be different$$, false),
  (3, $$Adding a constant can create a new negative cycle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'consistent-heuristic-benefit', 'medium',
         $$A heuristic is consistent if, for every edge `n -> p`, `h(n) <= cost(n, p) + h(p)`, with `h` equal to 0 at the goal. What does this give you in A* that a heuristic which merely never overestimates does not?$$,
         $$With a consistent heuristic the priority never falls along a path, so a vertex's best path is already known when it is expanded. A heuristic that only avoids overestimating is still optimal if vertices can be reopened, but that can mean repeated work.$$,
         'https://en.wikipedia.org/wiki/Consistent_heuristic#Consequences_of_monotonicity',
         ARRAY['a-star', 'consistent']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The estimate always equals the true remaining cost$$, false),
  (1, $$No vertex ever needs to be expanded again$$, true),
  (2, $$Only vertices that lie on the shortest path are expanded$$, false),
  (3, $$The cost from the start no longer needs to be tracked$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dijkstra-early-stop', 'hard',
         $$You only need the distance from S to one target T, and no edge weight is negative. When can Dijkstra's algorithm safely stop?$$,
         $$A distance can still improve until its vertex is picked. After that it is final, so the rest of the graph does not matter.$$,
         'https://en.wikipedia.org/wiki/Dijkstra%27s_algorithm#Algorithm',
         ARRAY['dijkstra']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When T is picked as the closest unfinished vertex$$, true),
  (1, $$When T is given a distance for the first time$$, false),
  (2, $$When every neighbour of T has been given a distance$$, false),
  (3, $$Only when every vertex in the graph is finished$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dijkstra-negative-failure', 'hard',
         $$Dijkstra's algorithm never changes a vertex once it is finished. How can a negative edge make its answer wrong?$$,
         $$It assumes that vertices still waiting cannot lead to a cheaper route. A negative edge from one of them can break that, and the finished distance is not corrected.$$,
         'https://en.wikipedia.org/wiki/Dijkstra%27s_algorithm#Negative_edge_issues',
         ARRAY['dijkstra', 'negative-edges']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The search can go round the negative edge for ever$$, false),
  (1, $$A cheaper route to a finished vertex can turn up later$$, true),
  (2, $$The priority queue cannot hold a negative distance$$, false),
  (3, $$Vertices with a negative edge are never visited$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bellman-ford-quiet-pass', 'hard',
         $$During Bellman-Ford, one full pass over all the edges changes no distance. What can you conclude?$$,
         $$The next pass would do exactly the same work on the same distances, so nothing could ever change again. With a reachable negative cycle, every pass changes something.$$,
         'https://cp-algorithms.com/graph/bellman_ford.html#a-better-implementation',
         ARRAY['bellman-ford']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is a negative cycle, so no answer exists$$, false),
  (1, $$Some vertices cannot be reached from the source$$, false),
  (2, $$The distances are final, so the algorithm can stop early$$, true),
  (3, $$The edges have to be tried again in another order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'johnson-reweighting-safe', 'hard',
         $$Johnson's algorithm changes each weight `w(u, v)` to `w(u, v) + h(u) - h(v)`, where `h` gives each vertex a number. Why does this keep the same shortest paths?$$,
         $$Along a path, each vertex in the middle is added once and subtracted once. Only `h(S) - h(T)` is left, which does not depend on the path.$$,
         'https://en.wikipedia.org/wiki/Johnson%27s_algorithm#Correctness',
         ARRAY['johnson', 'reweighting']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every edge changes by the same amount, so the edges stay in the same order$$, false),
  (1, $$The new weights are all equal, so only the number of edges on a path matters$$, false),
  (2, $$The `h` values in the middle cancel, so all paths from S to T change by the same amount$$, true),
  (3, $$The `h` values are positive, so no path can become cheaper than it was before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sparse-all-pairs-negative', 'hard',
         $$You need shortest distances between all pairs in a directed graph with 10,000 vertices and 30,000 edges. Some weights are negative, but there are no negative cycles. Which correct method does the least work as graphs like this grow?$$,
         $$Johnson's algorithm runs Bellman-Ford once and then Dijkstra V times, about V^2 log V + VE steps, or a few billion here. Floyd-Warshall takes V^3 and repeated Bellman-Ford takes V^2 E, both around 10^12. Dijkstra on the raw weights can be wrong.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/7d7d5c35490f41b7b037cafbda7019ad_MIT6_006S20_lec14.pdf',
         ARRAY['johnson', 'choosing', 'complexity']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run Dijkstra from each vertex on the original weights$$, false),
  (1, $$Run Floyd-Warshall once on the full table of distances$$, false),
  (2, $$Run Bellman-Ford separately from each vertex$$, false),
  (3, $$Reweight with one Bellman-Ford run, then run Dijkstra from each vertex$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'astar-zero-estimate', 'hard',
         $$What does A* turn into if its estimate of the remaining cost is always 0?$$,
         $$A* ranks vertices by cost so far plus estimate. With an estimate of 0 only the cost so far is left, which is how Dijkstra's algorithm chooses.$$,
         'https://theory.stanford.edu/~amitp/GameProgramming/Heuristics.html',
         ARRAY['a-star', 'dijkstra']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Dijkstra's algorithm$$, true),
  (1, $$Greedy best-first search$$, false),
  (2, $$Depth-first search$$, false),
  (3, $$The Bellman-Ford algorithm$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'arbitrage-negative-cycle', 'hard',
         $$Each edge of a currency graph has an exchange rate, and a cycle makes a profit if its rates multiply to more than 1. How can you turn finding a profit into a standard shortest path problem?$$,
         $$Logarithms turn a product into a sum, so a product above 1 becomes a sum of logs above 0. Negating makes that sum negative, which means a profitable cycle is exactly a negative cycle, and Bellman-Ford can detect those.$$,
         'https://algs4.cs.princeton.edu/44sp/',
         ARRAY['negative-cycles', 'bellman-ford', 'modelling']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use `rate` as the weight and look for a cycle with a sum above 1$$, false),
  (1, $$Use `-log(rate)` as the weight and look for a negative cycle$$, true),
  (2, $$Use `1 / rate` as the weight and look for a negative cycle$$, false),
  (3, $$Use `-rate` as the weight and run Dijkstra from each currency$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-free-edge', 'hard',
         $$All edge weights are non-negative, and you may travel along one edge of your choice for free. What is a correct way to find the cheapest cost from S to T?$$,
         $$Trying each edge as the free one covers every case, and two Dijkstra runs, one from S and one backwards from T, give all the distances needed. The best route may differ from the normal shortest path, for example one with a single very heavy edge.$$,
         'https://algs4.cs.princeton.edu/44sp/',
         ARRAY['dijkstra', 'modelling']
  FROM topics WHERE slug = 'graph-shortest-paths'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Over all edges `u -> v`, take the smallest `dist(S, u) + dist(v, T)`$$, true),
  (1, $$Find the path from S to T with the fewest edges, then drop its heaviest edge$$, false),
  (2, $$Find the shortest path from S to T, then subtract its heaviest edge$$, false),
  (3, $$Set the heaviest edge in the graph to 0, then find the shortest path$$, false)
) AS v(position, text, is_correct);
