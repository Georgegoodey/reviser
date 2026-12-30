INSERT INTO topics (slug, title, field, category, description)
VALUES ('graph-dags', $$Graphs: directed acyclic graphs (DAGs)$$, 'Computer science', 'Graphs', $$What a DAG is, topological order with Kahn's algorithm and depth-first search, directed cycle detection, shortest, longest and critical paths, dynamic programming on a DAG, ancestors, reachability, transitive reduction, condensation, project schedules and Bayesian networks.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dag-definition', 'easy',
         $$What makes a directed graph a directed acyclic graph (DAG)?$$,
         $$Acyclic means that following the edges forward can never bring you back to where you started. A DAG may still have several paths between two vertices and vertices with many incoming edges, so it need not be a tree.$$,
         'https://en.wikipedia.org/wiki/Directed_acyclic_graph#Definitions',
         ARRAY['dag', 'definition']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every vertex has at most one incoming edge$$, false),
  (1, $$Every vertex can reach every other vertex$$, false),
  (2, $$There is at most one path between any two vertices$$, false),
  (3, $$It contains no directed cycle$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'topological-order-meaning', 'easy',
         $$What does a topological order of a directed graph guarantee?$$,
         $$A topological order lists the vertices so that all edges point forwards. If an edge means "must come before", working through the list never reaches an item before the things it depends on.$$,
         'https://cp-algorithms.com/graph/topological-sort.html',
         ARRAY['topological-sort', 'definition']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Vertices appear in order of their distance from the first vertex$$, false),
  (1, $$Every edge goes from an earlier vertex to a later one$$, true),
  (2, $$Vertices with more outgoing edges always come before those with fewer$$, false),
  (3, $$Each vertex in the list has an edge to the vertex right after it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kahn-starting-vertices', 'easy',
         $$Kahn's algorithm builds a topological order with a queue. An edge `u -> v` means `u` must come before `v`. Which vertices go into the queue at the start?$$,
         $$A vertex with in-degree 0 (a source) has nothing that must come before it, so it is safe to output. Removing it lowers the in-degree of its neighbours, and any that reach 0 join the queue.$$,
         'https://algs4.cs.princeton.edu/42digraph/',
         ARRAY['topological-sort', 'kahn']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any single vertex, chosen freely$$, false),
  (1, $$Those with the most outgoing edges$$, false),
  (2, $$Those with no incoming edges$$, true),
  (3, $$Those with no outgoing edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cycle-means-no-order', 'easy',
         $$Three tasks have these rules: A must come before B, B must come before C, and C must come before A. How many valid orders are there for running all three?$$,
         $$The rules form a directed cycle, so each task would have to run before itself. A directed graph has a topological order exactly when it has no directed cycle.$$,
         'https://algs4.cs.princeton.edu/42digraph/',
         ARRAY['topological-sort', 'cycles']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly one$$, false),
  (1, $$Three, one starting from each task$$, false),
  (2, $$None$$, true),
  (3, $$Six, since any order can be used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dag-ancestor-meaning', 'easy',
         $$In a DAG, what does it mean that `u` is an ancestor of `v`?$$,
         $$The path may have any number of edges, so ancestors include parents, their parents and so on. Two unrelated vertices can also be placed in either order, so the order alone does not make one an ancestor.$$,
         'https://www.stats.ox.ac.uk/~evans/APTS/gm.html#definitions',
         ARRAY['ancestors', 'reachability']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is a directed path from `u` to `v`$$, true),
  (1, $$There is a single edge from `u` to `v`$$, false),
  (2, $$`u` has no incoming edges, but `v` has some$$, false),
  (3, $$`u` can be placed before `v` in some topological order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dag-versus-tree', 'easy',
         $$Take a rooted tree in which every edge points away from the root. What can a vertex have in a DAG that it can never have in such a tree?$$,
         $$In the tree there is exactly one way to reach each vertex, so each has at most one parent. A DAG drops that rule but still allows no cycles.$$,
         'https://en.wikipedia.org/wiki/Arborescence_(graph_theory)',
         ARRAY['dag', 'trees']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$More than one outgoing edge$$, false),
  (1, $$No outgoing edges at all$$, false),
  (2, $$More than one incoming edge$$, true),
  (3, $$A path that leads back to it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'incomparable-tasks', 'easy',
         $$In a DAG of tasks, an edge means "must come before". There is no path from X to Y and no path from Y to X. What does this tell you about X and Y?$$,
         $$Reachability in a DAG is a partial order, and here X and Y are not ordered by it. Some valid orders put X first and others put Y first, and neither has to wait for the other.$$,
         'https://cp-algorithms.com/graph/topological-sort.html',
         ARRAY['reachability', 'partial-order']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They must be next to each other in every valid order$$, false),
  (1, $$The graph must contain a cycle$$, false),
  (2, $$They cannot both depend on the same task$$, false),
  (3, $$Either may come first in a valid order$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-routes-are-not-a-cycle', 'easy',
         $$In a directed graph, two separate paths lead from A to D, so the drawing contains a closed loop. Can the graph still be a DAG?$$,
         $$A directed cycle must follow the direction of every arrow. Two paths that both run from A to D do not form one, because going round that loop means going against some arrows.$$,
         'https://en.wikipedia.org/wiki/Directed_acyclic_graph#Reachability_relation,_transitive_closure,_and_transitive_reduction',
         ARRAY['dag', 'cycles']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as long as following the arrows never brings you back to where you started$$, true),
  (1, $$Yes, as long as the closed loop has an even number of edges$$, false),
  (2, $$No, because any closed loop in the drawing is a cycle$$, false),
  (3, $$No, because a DAG has at most one path between two vertices$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reverse-postorder-reason', 'medium',
         $$You run a full depth-first search on a DAG and add each vertex to a list when its call finishes. Reversing the list gives a topological order. Which fact makes this work?$$,
         $$When `u` is being explored, `v` is either already finished or is visited and finished before `u` returns. It cannot be an unfinished ancestor of `u`, as that would be a cycle. So `v` lands earlier in the list, and reversing puts `u` first.$$,
         'https://cp-algorithms.com/graph/topological-sort.html#the-algorithm',
         ARRAY['topological-sort', 'dfs']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first vertex to finish always has no incoming edges$$, false),
  (1, $$Vertices finish in order of their distance from the start$$, false),
  (2, $$For every edge `u -> v`, `v` finishes before `u`$$, true),
  (3, $$For every edge `u -> v`, `u` is first visited before `v`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'directed-cycle-on-stack', 'medium',
         $$A depth-first search of a directed graph follows an edge to a vertex it has already visited. When does this prove there is a directed cycle?$$,
         $$A vertex on the recursion stack is an ancestor of the current one, so the edge closes a loop. A finished vertex can be reached again by a second path, as in `A -> B`, `A -> C`, `B -> D`, `C -> D`, without any cycle.$$,
         'https://cp-algorithms.com/graph/finding-cycle.html',
         ARRAY['cycles', 'dfs']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Always, because each vertex should be reached only once$$, false),
  (1, $$Only when that vertex is still on the recursion stack$$, true),
  (2, $$Only when that vertex has already been fully explored$$, false),
  (3, $$Only when that vertex is the one the search started from$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unique-topological-order', 'medium',
         $$You have found one topological order of a DAG. Which condition guarantees that it is the only one?$$,
         $$If two neighbours in the list have no edge between them, they can be swapped to give a second valid order. If every such pair has an edge, those edges form a Hamiltonian path that fixes every position.$$,
         'https://en.wikipedia.org/wiki/Topological_sorting#Uniqueness',
         ARRAY['topological-sort', 'hamiltonian-path']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each vertex in the order has an edge to the next one$$, true),
  (1, $$No vertex in the DAG has more than one incoming edge$$, false),
  (2, $$The DAG has exactly one source and exactly one sink$$, false),
  (3, $$The DAG with `n` vertices has exactly `n - 1` edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'condensation-has-no-cycle', 'medium',
         $$Shrinking each strongly connected component of a directed graph to a single vertex gives its condensation. Why can the condensation never contain a cycle?$$,
         $$Components on a shared cycle could all reach each other, so by definition they would be a single component. This is why any directed graph can be treated as a DAG of its components.$$,
         'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions',
         ARRAY['scc', 'condensation']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The method only applies to graphs that had no cycles in the first place$$, false),
  (1, $$Every component has at most one edge leaving it, so the result is always a tree$$, false),
  (2, $$Shrinking a component removes all edges that leave it, so no path is left to follow$$, false),
  (3, $$Components on a cycle could all reach each other, so they would be one component$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kahn-queue-empties-early', 'medium',
         $$Kahn's algorithm runs on a directed graph with 10 vertices. The queue becomes empty after 7 vertices have been output. What can you conclude?$$,
         $$Every remaining vertex still has an incoming edge from another remaining vertex, which is only possible if there is a cycle among them. Vertices that merely come after the cycle are stuck too, so not all three need be on it.$$,
         'https://en.wikipedia.org/wiki/Topological_sorting',
         ARRAY['topological-sort', 'kahn', 'cycles']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The other 3 vertices have no edges, so they can go anywhere in the order$$, false),
  (1, $$The other 3 vertices all lie together on one single cycle$$, false),
  (2, $$The run should restart from a remaining vertex to complete the order$$, false),
  (3, $$There is a cycle among the other 3, though not all 3 need be on it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dag-shortest-path-method', 'medium',
         $$A weighted DAG has some negative edge weights. Which is the fastest correct way to find shortest paths from one source to all other vertices?$$,
         $$In topological order, every path into a vertex has been considered before its own edges are relaxed, so one pass is enough, taking time proportional to V + E. Negative weights do no harm, and swapping min for max finds longest paths just as quickly.$$,
         'https://algs4.cs.princeton.edu/44sp/',
         ARRAY['shortest-path', 'topological-sort']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run breadth-first search and add up the weights on the way$$, false),
  (1, $$Relax the edges of each vertex in topological order$$, true),
  (2, $$Run Dijkstra's algorithm with a binary heap$$, false),
  (3, $$Run Bellman-Ford with `V - 1` passes over all the edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transitive-reduction-purpose', 'medium',
         $$What does the transitive reduction of a DAG leave out?$$,
         $$It keeps the fewest edges that still give the same reachability. If `A -> B -> C` exists, then `A -> C` adds nothing.$$,
         'https://en.wikipedia.org/wiki/Directed_acyclic_graph#Reachability_relation,_transitive_closure,_and_transitive_reduction',
         ARRAY['transitive-reduction', 'reachability']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Vertices that have no incoming edges and no outgoing edges$$, false),
  (1, $$Edges between vertices that a longer path already connects in that direction$$, true),
  (2, $$Edges that would create a cycle if their direction were reversed$$, false),
  (3, $$Every edge that is not on the longest path$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'longest-path-dag-vs-general', 'medium',
         $$Finding the longest path that repeats no vertex is NP-hard in general graphs, so no fast method is known. Why can it be done in linear time in a DAG?$$,
         $$No path in a DAG can repeat a vertex, so the longest path ending at `v` is the best one ending at a predecessor of `v` plus one edge. Dynamic programming in topological order finds them all in O(V + E) time. In a graph with cycles this fails, because the best path to a predecessor may already use `v`.$$,
         'https://en.wikipedia.org/wiki/Longest_path_problem#Acyclic_graphs',
         ARRAY['longest-path', 'dynamic-programming']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In topological order, each vertex can build on finished answers$$, true),
  (1, $$A DAG has at most one path between any two of its vertices$$, false),
  (2, $$The longest path always joins the first and last vertices in topological order$$, false),
  (3, $$Always following the heaviest outgoing edge gives the longest path$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'every-dag-has-a-source', 'medium',
         $$Why must every DAG with a finite number of vertices have at least one vertex without incoming edges?$$,
         $$If every vertex had an incoming edge, you could always step back to an earlier vertex. With finitely many vertices you must meet one again, and that is a cycle.$$,
         'https://en.wikipedia.org/wiki/Topological_sorting#Kahn%27s_algorithm',
         ARRAY['sources', 'cycles']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Otherwise the graph would split into parts that are not connected$$, false),
  (1, $$Otherwise two vertices would need the same place in the order$$, false),
  (2, $$Otherwise you could walk backwards for ever, which means repeating a vertex$$, true),
  (3, $$Otherwise every vertex would also be without outgoing edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'single-source-comes-first', 'hard',
         $$Exactly one vertex of a DAG has no incoming edges. What must be true of every topological order of that DAG?$$,
         $$Whatever comes first cannot have an edge coming into it, because the start of that edge would have to be earlier. Only one vertex qualifies.$$,
         'https://en.wikipedia.org/wiki/Topological_sorting#Kahn.27s_algorithm',
         ARRAY['topological-sort']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It starts with that vertex$$, true),
  (1, $$It ends with that vertex$$, false),
  (2, $$It is the only valid order$$, false),
  (3, $$It can have that vertex anywhere$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'critical-path-speedup-limit', 'hard',
         $$The longest chain of dependent jobs sets how long a project takes. You make one job on that chain much faster. Why may the project finish earlier by less than the time you saved?$$,
         $$The project always takes as long as its longest chain. Once the shortened chain drops below another one, further savings on it change nothing.$$,
         'https://support.microsoft.com/en-us/office/manage-your-project-s-critical-path-bc692e65-6245-45cf-86b7-f7115c965d2f',
         ARRAY['critical-path', 'longest-path']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Jobs outside the chain now have to wait longer$$, false),
  (1, $$Another chain of jobs may now be the longest$$, true),
  (2, $$The faster job still has to wait for every other job$$, false),
  (3, $$The length of the chain is fixed once work begins$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reachability-needs-no-cycle', 'hard',
         $$In a DAG, "`v` can be reached from `u`" orders the vertices, much like "less than or equal to" orders numbers. Which rule of such an order would a directed cycle of two or more vertices break?$$,
         $$On a cycle, any two vertices can reach each other, so neither is really first. Chains of paths still join up with or without cycles, and even in a DAG some vertices cannot be compared.$$,
         'https://en.wikipedia.org/wiki/Directed_acyclic_graph#Reachability_relation,_transitive_closure,_and_transitive_reduction',
         ARRAY['reachability', 'partial-order']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `u` comes before `v`, and `v` before `w`, then `u` comes before `w`$$, false),
  (1, $$Every vertex counts as reachable from itself$$, false),
  (2, $$Two different vertices cannot each come before the other$$, true),
  (3, $$Any two vertices can be compared with each other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'several-orders-meaning', 'hard',
         $$A DAG has more than one valid topological order. What must be true of it?$$,
         $$If every pair were linked by a path, every pair's order would be fixed. One free pair is enough, even in a connected graph with a single starting vertex.$$,
         'https://en.wikipedia.org/wiki/Topological_sorting#Uniqueness',
         ARRAY['topological-sort', 'reachability']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has at least two vertices without incoming edges$$, false),
  (1, $$It has two vertices with no path between them in either direction$$, true),
  (2, $$It has a cycle that can be entered at different points$$, false),
  (3, $$It splits into parts that have no edges between them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'count-paths-dag-method', 'hard',
         $$How can you count all the paths from S to T in a large DAG without listing them?$$,
         $$Every path to a vertex arrives through one of its predecessors, so their counts add up. Topological order makes sure those counts are finished first.$$,
         'https://cses.fi/book/book.pdf#page=162',
         ARRAY['dynamic-programming', 'counting']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run breadth-first search from S and count how many times T is taken out of the queue$$, false),
  (1, $$Multiply together the number of outgoing edges of every vertex between S and T$$, false),
  (2, $$Count the edges between S and T and subtract the number of vertices$$, false),
  (3, $$Give S the count 1, then in topological order give each vertex the sum of its predecessors' counts$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'condensation-of-dag', 'hard',
         $$The condensation of a directed graph shrinks each strongly connected component to one vertex. What is the condensation of a graph that has no directed cycles?$$,
         $$Two different vertices are in one component only if each can reach the other, which would need a cycle. Without cycles there is nothing to shrink.$$,
         'https://en.wikipedia.org/wiki/Strongly_connected_component#Definitions',
         ARRAY['scc', 'condensation']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The graph itself, as every vertex is its own component$$, true),
  (1, $$A single vertex, as the whole graph is one component$$, false),
  (2, $$An empty graph, as there are no components to shrink$$, false),
  (3, $$The same graph with every edge reversed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bayesian-network-extra-parent', 'hard',
         $$In a Bayesian network of yes/no variables, each variable stores one probability for every combination of its parents' values. What happens to a variable's table when you give it one more parent?$$,
         $$Every old combination now splits in two, one with the new parent at yes and one at no. This is why networks with few parents per variable are cheap to store.$$,
         'https://en.wikipedia.org/wiki/Bayesian_network#Graphical_model',
         ARRAY['bayesian-networks', 'dag']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It grows by one entry$$, false),
  (1, $$It grows by two entries$$, false),
  (2, $$It keeps its size$$, false),
  (3, $$It doubles in size$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'when-new-edge-makes-cycle', 'hard',
         $$You want to add the edge `u -> v` to a DAG. What must you check to be sure that it stays acyclic?$$,
         $$A new cycle would have to use the new edge and then return from `v` to `u`. An existing path from `u` to `v` does no harm.$$,
         'https://arxiv.org/pdf/1112.0784#page=5',
         ARRAY['reachability', 'cycles']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That there is no path from `v` to `u`$$, true),
  (1, $$That there is no path from `u` to `v`$$, false),
  (2, $$That `u` and `v` share no neighbour$$, false),
  (3, $$That `v` has no other incoming edge$$, false)
) AS v(position, text, is_correct);
