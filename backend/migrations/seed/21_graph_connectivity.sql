INSERT INTO topics (slug, title, field, category, description)
VALUES ('graph-connectivity', $$Graphs: connectivity and spanning trees$$, 'Computer science', 'Graphs', $$Connected and strongly connected components, bridges and articulation points, union-find, minimum spanning trees with the cut and cycle properties, Kruskal and Prim, and the basics of maximum flow and minimum cuts.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'connected-component-meaning', 'easy',
         $$What is a connected component of an undirected graph?$$,
         $$A component contains everything that can be reached from any of its vertices. The vertices need a path between them, not a direct edge.$$,
         'https://cp-algorithms.com/graph/search-for-connected-components.html#search-for-connected-components-in-a-graph',
         ARRAY['components']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A group of vertices in which every two are joined directly by an edge$$, false),
  (1, $$Any two vertices that have an edge between them$$, false),
  (2, $$A group of vertices that can all reach each other, with no outside vertex left to add$$, true),
  (3, $$All the vertices that lie on at least one cycle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bridge-lies-on-no-cycle', 'easy',
         $$In an undirected graph, when is an edge a bridge?$$,
         $$If an edge lies on a cycle, the rest of the cycle still joins its two ends after the edge is removed. If it lies on no cycle, it is the only link between its ends, so removing it splits a component.$$,
         'https://networkx.org/documentation/stable/reference/algorithms/generated/networkx.algorithms.bridges.bridges.html',
         ARRAY['bridges']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When it does not lie on any cycle$$, true),
  (1, $$When both of its endpoints have degree at least two$$, false),
  (2, $$When it lies on every cycle of the graph$$, false),
  (3, $$When it has the smallest weight among the edges at its endpoints$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'star-articulation-point', 'easy',
         $$A star graph has a centre vertex joined to each of four leaves, with no other edges. Which vertices are articulation points?$$,
         $$Removing the centre leaves four isolated leaves, so the number of components rises from one to four. Removing a leaf keeps the remaining vertices connected through the centre.$$,
         'https://networkx.org/documentation/stable/reference/algorithms/generated/networkx.algorithms.components.articulation_points.html',
         ARRAY['articulation-points']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the four leaves$$, false),
  (1, $$The centre and all four leaves$$, false),
  (2, $$None, because the graph has no cycles$$, false),
  (3, $$Only the centre$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strongly-connected-meaning', 'easy',
         $$What does it mean for two vertices v and w of a directed graph to be strongly connected?$$,
         $$Strong connectivity needs reachability in both directions, and the two paths may be different and may pass through other vertices. A path one way only is not enough.$$,
         'https://algs4.cs.princeton.edu/42digraph/',
         ARRAY['strong-components']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is an edge from v to w and also an edge from w to v$$, false),
  (1, $$There is a directed path from v to w and one from w to v$$, true),
  (2, $$There is a path between v and w once the edge directions are ignored$$, false),
  (3, $$There are two directed paths from v to w that share no edges$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spanning-tree-edge-count', 'easy',
         $$A connected undirected graph has 12 vertices and 30 edges. How many edges does each of its spanning trees have?$$,
         $$A tree on n vertices always has n - 1 edges: fewer cannot connect every vertex and more would create a cycle. The number of edges in the original graph does not matter.$$,
         'https://cp-algorithms.com/graph/mst_prim.html#minimum-spanning-tree-prims-algorithm',
         ARRAY['spanning-trees']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$12$$, false),
  (1, $$11$$, true),
  (2, $$18$$, false),
  (3, $$29$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kruskal-skip-rule', 'easy',
         $$Kruskal's algorithm goes through the edges from lightest to heaviest. When does it skip an edge?$$,
         $$If both ends are already in the same tree of the growing forest, the edge would close a cycle. Every other edge joins two different trees and is kept.$$,
         'https://cp-algorithms.com/graph/mst_kruskal.html#kruskals-algorithm',
         ARRAY['mst', 'kruskal']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When neither of its ends has been reached by an earlier edge$$, false),
  (1, $$When it is heavier than the edge that was added just before it$$, false),
  (2, $$When one of its ends already has two chosen edges$$, false),
  (3, $$When its two ends are already in the same tree$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'union-find-same-set-test', 'easy',
         $$In a union-find structure that stores each set as a tree, how do you test whether elements a and b are in the same set?$$,
         $$The root represents the whole set, so two elements are in the same set exactly when their roots match. Direct parents can differ inside one set.$$,
         'https://cp-algorithms.com/data_structures/disjoint_set_union.html#disjoint-set-union',
         ARRAY['union-find']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Check whether `find(a)` and `find(b)` return the same root$$, true),
  (1, $$Check whether `a` and `b` have the same direct parent in the forest$$, false),
  (2, $$Check whether `a` and `b` are at the same depth in their trees$$, false),
  (3, $$Check whether `union(a, b)` makes the tree taller$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'max-flow-equals-min-cut', 'easy',
         $$What does the max-flow min-cut theorem say about a flow network with source s and sink t?$$,
         $$Any flow must pass through every cut that separates s from t, so no cut can have less capacity than the flow. The theorem adds that the best flow and the smallest cut meet at the same number.$$,
         'https://cp-algorithms.com/graph/edmonds_karp.html#max-flow-min-cut-theorem',
         ARRAY['max-flow', 'min-cut']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The largest flow from s to t equals the number of edges in the smallest s-t cut$$, false),
  (1, $$The largest flow from s to t equals the smallest edge capacity in the whole network$$, false),
  (2, $$The largest flow from s to t equals the smallest capacity of an s-t cut$$, true),
  (3, $$The largest flow from s to t equals the total capacity of the edges that leave s$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mst-is-not-shortest-paths', 'medium',
         $$Is the path between two vertices inside a minimum spanning tree always a shortest path between them in the graph?$$,
         $$The tree picks the cheapest set of edges that connects everything. A direct edge can be left out even when it is the shortest way between its two ends.$$,
         'https://www.cs.mcgill.ca/~ytamit/files/mst_sp.pdf#page=1',
         ARRAY['mst', 'shortest-path']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, the tree keeps the total weight low, not the distance between each pair$$, true),
  (1, $$Yes, because otherwise a lighter spanning tree would exist$$, false),
  (2, $$Yes, as long as all the edge weights are different$$, false),
  (3, $$No, but it is never more than twice the shortest distance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prim-next-edge', 'medium',
         $$Prim's algorithm grows a single tree. Which edge does it add at each step?$$,
         $$Choosing from anywhere in the graph is Kruskal's rule, and closeness to the start is Dijkstra's. Prim's looks at every edge leaving the current tree.$$,
         'https://cp-algorithms.com/graph/mst_prim.html#algorithm-description',
         ARRAY['mst', 'prim']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The lightest one left anywhere in the graph$$, false),
  (1, $$The lightest one at the vertex that was added last$$, false),
  (2, $$The lightest one that joins the tree to a vertex outside it$$, true),
  (3, $$The one that leads to the vertex closest to the start$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'new-edge-strong-components', 'medium',
         $$You add one edge to a directed graph. What can happen to its number of strongly connected components?$$,
         $$A new edge can only make more vertices reachable, so components may merge but never split. One edge can close a loop through many components at once.$$,
         'https://walkccc.me/CLRS/Chap22/22.5/#225-1',
         ARRAY['strong-components']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays the same or rises$$, false),
  (1, $$It stays the same or falls$$, true),
  (2, $$It always falls by exactly one$$, false),
  (3, $$It can never change$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'union-by-rank-height', 'medium',
         $$Union by rank, without path compression, links the root of the shorter tree under the root of the taller one. When does the height of the resulting tree exceed that of both inputs?$$,
         $$Hanging a strictly shorter tree under a taller root adds no height. With equal heights the result is one taller, and since that needs two trees of that height, a tree of height h has at least 2^h nodes and the height stays logarithmic.$$,
         'https://algs4.cs.princeton.edu/15uf/',
         ARRAY['union-find', 'union-by-rank']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whenever the shorter tree holds more elements than the taller$$, false),
  (1, $$Every time, since a link always adds one level$$, false),
  (2, $$Only when one of the two trees is a single node$$, false),
  (3, $$Only when the two trees have equal height$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'path-compression-purpose', 'medium',
         $$What does path compression do during `find(x)` in a union-find forest?$$,
         $$The walk to the root is done once, and later calls for those elements take a single step. Linking the smaller tree to the larger one is a separate trick, used in `union`.$$,
         'https://cp-algorithms.com/data_structures/disjoint_set_union.html#path-compression-optimization',
         ARRAY['union-find', 'path-compression']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It links the root of the smaller tree to the larger one$$, false),
  (1, $$It removes elements that are alone in their set$$, false),
  (2, $$It makes the smallest element of the tree its root$$, false),
  (3, $$It links every element it passed directly to the root$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cut-property-conclusion', 'medium',
         $$The vertices of a connected graph are split into two groups. The edges between the groups have weights 3, 5 and 7, and some edges inside the groups are lighter. What must be true of every such graph?$$,
         $$By the cut property, a lightest edge crossing any cut is safe, and here it is the only lightest one. The tree may still use the 5 or 7 edge as well, and edges inside a group can be left out if they close cycles.$$,
         'https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/4a7fdddff3bc419c70bb470106a1663a_MIT6_046JS15_lec12.pdf',
         ARRAY['mst', 'cut-property']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The edges of weight 5 and 7 are in no minimum spanning tree$$, false),
  (1, $$The edge of weight 3 is in a minimum spanning tree$$, true),
  (2, $$Exactly one of the three crossing edges is in each minimum spanning tree$$, false),
  (3, $$Every edge lighter than 3 is in a minimum spanning tree$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-triangles-sharing-vertex', 'medium',
         $$Two triangles share exactly one vertex and nothing else, so the graph has 5 vertices and 6 edges. What are its bridges and articulation points?$$,
         $$Every edge lies on a triangle, so no edge is a bridge. Removing the shared vertex separates the two triangles, so it is an articulation point, which shows that a cut vertex can exist without any bridge.$$,
         'https://algs4.cs.princeton.edu/41graph/',
         ARRAY['bridges', 'articulation-points']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No bridges and no articulation points$$, false),
  (1, $$Two bridges and one articulation point$$, false),
  (2, $$No bridges and one articulation point$$, true),
  (3, $$One bridge and two articulation points$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'condensation-is-acyclic', 'medium',
         $$Contracting each strongly connected component of a directed graph to one node gives its condensation. Why can the condensation never contain a directed cycle?$$,
         $$If two contracted nodes lay on a cycle, every vertex in one could reach every vertex in the other and return. They would then be one strongly connected component, which contradicts components being maximal.$$,
         'https://cp-algorithms.com/graph/strongly-connected-components.html#definitions',
         ARRAY['strong-components', 'condensation']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Components on a cycle could all reach each other, so they would be a single component$$, true),
  (1, $$Contracting a component deletes all of the edges that leave it, so no path can return to it$$, false),
  (2, $$Each component has exactly one outgoing edge, so the contracted nodes form a simple path$$, false),
  (3, $$The original graph must itself be acyclic before it can be split into strong components$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cut-capacity-edges-counted', 'medium',
         $$A cut splits a flow network into a source side and a sink side. Which edges count towards the capacity of the cut?$$,
         $$The capacity limits how much can get across to the sink side. Edges coming back do not help with that, so they are not counted.$$,
         'https://cp-algorithms.com/graph/edmonds_karp.html#max-flow-min-cut-theorem',
         ARRAY['min-cut', 'max-flow']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All edges between the two sides, in either direction$$, false),
  (1, $$Those to the sink side, minus those coming back$$, false),
  (2, $$Only those from the source side to the sink side$$, true),
  (3, $$Only those that the current flow has filled up$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'back-edge-to-parent-only', 'hard',
         $$In a depth-first search of a simple undirected graph, vertex v is not the root, and c is one of its children in the search tree. From c and everything below it, back edges reach v itself, but nothing above v. What follows?$$,
         $$The back edge to v puts the edge v-c on a cycle, so it is not a bridge. Nothing at or below c reaches above v, so removing v cuts that part off.$$,
         'https://cp-algorithms.com/graph/cutpoints.html#algorithm',
         ARRAY['bridges', 'articulation-points', 'low-link']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$v-c is a bridge, but v is not an articulation point$$, false),
  (1, $$v is an articulation point and v-c is a bridge$$, false),
  (2, $$v is not an articulation point and v-c is not a bridge$$, false),
  (3, $$v is an articulation point, but v-c is not a bridge$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kosaraju-why-reverse', 'hard',
         $$Kosaraju's algorithm finds strongly connected components with two rounds of depth-first search. The second round starts from the vertex that finished last and uses the graph with every edge reversed. Why reverse the edges?$$,
         $$The reversed graph has the same components, but the edges between them point the other way. The vertex that finished last is in a component that now has no way out, so its search finds exactly that component.$$,
         'https://cp-algorithms.com/graph/strongly-connected-components.html#description-of-the-algorithm',
         ARRAY['strong-components', 'kosaraju']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$So that each search stays inside a single component$$, true),
  (1, $$So that edges that lie on no cycle are removed from the graph$$, false),
  (2, $$So that components that were split can be joined again$$, false),
  (3, $$So that the second round visits fewer vertices than the first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'new-edge-updates-mst', 'hard',
         $$In a minimum spanning tree T, the path between u and v has edges of weight 2, 7 and 3. A new edge u-v of weight 4 is added to the graph. How does the weight of the minimum spanning tree change?$$,
         $$Adding the new edge to T creates one cycle with weights 2, 7, 3 and 4. The heaviest edge on a cycle can be dropped, so the 7 edge goes and the 4 edge stays, a change of 4 - 7 = -3.$$,
         'https://algs4.cs.princeton.edu/43mst/',
         ARRAY['mst', 'cycle-property']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does not change$$, false),
  (1, $$It falls by 3$$, true),
  (2, $$It falls by 8$$, false),
  (3, $$It rises by 2$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'weight-change-that-breaks-mst', 'hard',
         $$A graph has distinct edge weights, some of them negative. Each weight w is replaced by a new value using one formula for all edges. Which formula could change which edges form the minimum spanning tree?$$,
         $$Kruskal's algorithm only compares weights, so any formula that keeps their order keeps the tree. Squaring does not: -5 is less than 2, but 25 is greater than 4. Adding a constant, scaling by a positive number and cubing are all increasing.$$,
         'https://algs4.cs.princeton.edu/43mst/',
         ARRAY['mst', 'kruskal']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Replace w by w + 100$$, false),
  (1, $$Replace w by w²$$, true),
  (2, $$Replace w by 3w$$, false),
  (3, $$Replace w by w³$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'distinct-weights-unique-mst', 'hard',
         $$Which statement about connected weighted graphs and the uniqueness of the minimum spanning tree (MST) is true?$$,
         $$With distinct weights, swapping an edge between two supposed MSTs would give a lighter tree, so there is only one. Repeated weights do not force a tie: a graph that is itself a tree has a single spanning tree whatever its weights are.$$,
         'https://cp-algorithms.com/graph/mst_kruskal.html#properties-of-the-minimum-spanning-tree',
         ARRAY['mst', 'uniqueness']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Distinct weights force a unique MST, but a unique MST can occur with repeated weights$$, true),
  (1, $$A graph has a unique MST exactly when all of its edge weights are distinct from each other$$, false),
  (2, $$Repeated weights always give at least two MSTs, whatever the shape of the graph happens to be$$, false),
  (3, $$Distinct weights still allow several MSTs, because different edge sets can have equal totals$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'residual-reverse-edge-purpose', 'hard',
         $$In the Ford-Fulkerson method, why does the residual graph have edges that run against the current flow?$$,
         $$Pushing flow along a reverse edge cancels flow on the original one. Without this, an early poor choice could block the maximum flow.$$,
         'https://cp-algorithms.com/graph/edmonds_karp.html#ford-fulkerson-method',
         ARRAY['max-flow', 'residual-network']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They return the flow from the sink to the source at the end$$, false),
  (1, $$They double the capacity of each edge that is already in use$$, false),
  (2, $$They mark the edges that later paths are not allowed to use$$, false),
  (3, $$They let a later path undo flow that was sent a poor way$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-way-streets-need-no-bridge', 'hard',
         $$A town has a connected network of two-way streets. The council wants to make every street one-way so that any place can still be reached from any other. When is this possible?$$,
         $$This is Robbins' theorem. A bridge is the only link between its two sides, so making it one-way blocks travel in the other direction, and when there is no bridge a suitable orientation always exists.$$,
         'https://algs4.cs.princeton.edu/42digraph/',
         ARRAY['bridges', 'strong-components']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly when no junction is an articulation point of the network$$, false),
  (1, $$Exactly when each junction has an even number of streets meeting at it$$, false),
  (2, $$Exactly when no street is a bridge of the network$$, true),
  (3, $$Always, provided that the directions of the streets are chosen carefully$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tarjan-visited-vertex-rule', 'hard',
         $$Tarjan's algorithm assigns the vertices of a strongly connected component when it finds the root of that component. While processing v, it follows an edge v→u to a vertex u that was already visited. When does this show that u and v share a component?$$,
         $$An unassigned u belongs to a component whose root is still open, and that root is an ancestor of v, so v and u can reach each other. If u was already assigned, its component was completed without v, so the edge only leads out to another component.$$,
         'https://cp-algorithms.com/graph/strongly-connected-components.html#tarjans-strongly-connected-components-algorithm',
         ARRAY['strong-components', 'tarjan']
  FROM topics WHERE slug = 'graph-connectivity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When u has not yet been assigned to a component$$, true),
  (1, $$Always, because reaching a visited vertex closes a directed cycle$$, false),
  (2, $$When u was visited later than v in the search$$, false),
  (3, $$Never, because only the edges to unvisited vertices matter$$, false)
) AS v(position, text, is_correct);
