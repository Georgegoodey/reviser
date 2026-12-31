INSERT INTO topics (slug, title, path, description) VALUES ('hash-tables-trees-heaps', $$Hash tables, trees and heaps$$, ARRAY['Computer science', 'Algorithms and data structures'], $$The main ways to organise data in memory and how to choose between them: arrays and linked lists, stacks and queues, hash tables and collisions, binary search trees and balancing, B-trees, tries, heaps and priority queues.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hash-function-role', 'easy',
         $$What does the hash function do in a hash table?$$,
         $$The position tells the table where to store the key and where to look for it later. This is why a lookup does not have to search through all the keys.$$,
         'https://algs4.cs.princeton.edu/34hash/',
         ARRAY['hash-tables']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It puts the keys into order before they are stored$$, false),
  (1, $$It encrypts the values so that they stay secret$$, false),
  (2, $$It turns a key into a position in the table's array$$, true),
  (3, $$It counts how many keys the table is holding$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hash-collision', 'easy',
         $$What is a collision in a hash table?$$,
         $$There are usually far more possible keys than positions, so different keys can land on the same one. Every hash table needs a way to deal with this.$$,
         'https://algs4.cs.princeton.edu/34hash/',
         ARRAY['hash-tables', 'collisions']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two different keys are given the same position$$, true),
  (1, $$The same key is added to the table twice$$, false),
  (2, $$Two threads write to the table at once$$, false),
  (3, $$The table has no free positions left$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stack-for-undo', 'easy',
         $$An undo command always reverses the most recent change that has not been undone yet. Which structure fits this best?$$,
         $$A stack is last in, first out: the item added most recently is the first to be removed.$$,
         'https://textbooks.cs.ksu.edu/cis300/stacks-queues/',
         ARRAY['stacks']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A queue$$, false),
  (1, $$A stack$$, true),
  (2, $$A hash table$$, false),
  (3, $$A sorted array$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'queue-first-in-first-out', 'easy',
         $$Jobs wait in a plain queue, with no priorities. Which job is taken out next?$$,
         $$A plain queue is first in, first out, like people waiting in a line.$$,
         'https://algs4.cs.princeton.edu/13stacks/',
         ARRAY['queues']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The one that has waited longest$$, true),
  (1, $$The one that was added last$$, false),
  (2, $$The one that is quickest to do$$, false),
  (3, $$The one with the smallest number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'array-index-address', 'easy',
         $$Why can an array give you its item number 5,000 as quickly as its first item?$$,
         $$All items have the same size and are stored one after another. The address is the start of the array plus the position times the item size, so no other items are visited.$$,
         'https://en.wikipedia.org/wiki/Array_(data_structure)#One-dimensional_arrays',
         ARRAY['arrays']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The item's address is worked out from its position$$, true),
  (1, $$The items are in order, so a search finds it quickly$$, false),
  (2, $$Each item stores the address of the item after it$$, false),
  (3, $$The computer keeps the whole array in its processor$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'search-tree-ordering', 'easy',
         $$In a binary search tree with distinct keys, what is true of every key in the left subtree of a node?$$,
         $$Everything on the left is smaller than the node's key and everything on the right is larger. A search can therefore ignore one side at each step.$$,
         'https://www.cs.cmu.edu/~15122/handouts/lectures/15-bst.pdf#page=6',
         ARRAY['binary-search-trees']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is larger than the node's key$$, false),
  (1, $$It was added before the node's key$$, false),
  (2, $$It is smaller than the node's key$$, true),
  (3, $$It is smaller than its own parent's key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'min-heap-root', 'easy',
         $$Which item can you always read from a binary min-heap in constant time?$$,
         $$Every item in a min-heap is no larger than its children, so the smallest is at the root. This makes heaps a common way to build priority queues.$$,
         'https://en.wikipedia.org/wiki/Binary_heap',
         ARRAY['heaps', 'priority-queues']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The largest item$$, false),
  (1, $$The middle item in size$$, false),
  (2, $$The smallest item$$, true),
  (3, $$The item added last$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linked-list-add-front', 'easy',
         $$Adding an item at the front of an ordinary array means moving every other item along. What happens in a singly linked list instead?$$,
         $$Only the new link and the record of where the list starts have to be set, so it takes constant time, however long the list is.$$,
         'https://en.wikipedia.org/wiki/Linked_list#Linked_lists_vs._dynamic_arrays',
         ARRAY['linked-lists', 'arrays']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every node is copied one place along$$, false),
  (1, $$The list is walked to reach its last node$$, false),
  (2, $$Every node is given a new position number$$, false),
  (3, $$The new node is linked to the old first node$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chaining-lookup', 'medium',
         $$A hash table uses chaining: each position holds a list of the entries that landed there. How does it find a key?$$,
         $$The hash picks the list, but different keys can share it, so the key itself must be compared. Lookups are fast as long as the lists stay short.$$,
         'https://en.wikipedia.org/wiki/Hash_table#Separate_chaining',
         ARRAY['hash-tables', 'collisions']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It hashes the key, then returns the first entry in that one list$$, false),
  (1, $$It compares the key with the entries of every list, one by one$$, false),
  (2, $$It hashes the key again and again until it reaches an empty list$$, false),
  (3, $$It hashes the key, then compares it with the keys in that one list$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rehash-when-growing', 'medium',
         $$A hash table moves to a larger array. Why are the keys given new positions, and not simply copied to the same ones?$$,
         $$The hash is reduced to fit the array, often by taking the remainder after dividing by its size. If the size changes, a lookup would go to a different position from the old one.$$,
         'https://en.wikipedia.org/wiki/Hash_table#Dynamic_resizing',
         ARRAY['hash-tables', 'resizing']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The old positions were lost when the table grew$$, false),
  (1, $$A key's position depends on the size of the array$$, true),
  (2, $$The larger array has to hold its keys in sorted order$$, false),
  (3, $$The hash function gives a random result on each call$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sorted-inserts-make-chain', 'medium',
         $$You add keys in increasing order to a binary search tree that never rebalances itself. What happens?$$,
         $$Each new key is larger than all the others, so it always goes to the far right. Balanced trees avoid this by changing their shape as keys are added.$$,
         'https://en.wikipedia.org/wiki/Self-balancing_binary_search_tree#Overview',
         ARRAY['binary-search-trees', 'balance']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays as low as possible, because the keys come in order$$, false),
  (1, $$Every key becomes a direct child of the root, one level down$$, false),
  (2, $$The largest key always moves up to the root of the tree$$, false),
  (3, $$It becomes one long chain, and searches can take linear time$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'heap-search-any-value', 'medium',
         $$What is the worst-case time to check whether a given value is in a binary min-heap of `n` items?$$,
         $$A heap orders each parent against its children, but says nothing about left against right. Unlike in a search tree, one comparison does not tell you which side to look in.$$,
         'https://en.wikipedia.org/wiki/Binary_heap#Search',
         ARRAY['heaps']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`O(log n)`, as one subtree can be ignored at each node$$, false),
  (1, $$`O(log n)`, as the path from the root to a leaf is short$$, false),
  (2, $$`O(n)`, as the value may be in either subtree of a node$$, true),
  (3, $$`O(1)`, as the heap always keeps its items in sorted order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'structure-for-key-ranges', 'medium',
         $$A program often lists all the keys between two given values, and keys are added and removed all the time. Which structure suits this best?$$,
         $$A search tree keeps its keys in order, so it can go to the start of the range and walk on from there. A hash table scatters neighbouring keys, so it would have to look at every key.$$,
         'https://en.wikipedia.org/wiki/Self-balancing_binary_search_tree#Applications',
         ARRAY['choosing-structures', 'binary-search-trees']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A balanced binary search tree$$, true),
  (1, $$A hash table with few collisions$$, false),
  (2, $$A binary heap stored in an array$$, false),
  (3, $$An unsorted doubly linked list$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'circular-array-queue', 'medium',
         $$A queue is kept in an array of fixed size, and its front and back move along as items leave and join. What should the back do after it has used the last slot?$$,
         $$Slots at the start become free as items leave the queue. Treating the array as a circle reuses them without moving any items.$$,
         'https://opendatastructures.org/ods-python/2_3_ArrayQueue_Array_Based_.html',
         ARRAY['queues', 'arrays']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Stop, as the array has to be replaced by a larger one$$, false),
  (1, $$Wait until all items have moved to the start$$, false),
  (2, $$Move backwards through the slots, towards the front$$, false),
  (3, $$Carry on from the first slot, if that is free$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'doubly-linked-removal', 'medium',
         $$You hold a reference to a node in the middle of a linked list, but not to its neighbours. Why is it quicker to remove the node from a doubly linked list than from a singly linked one?$$,
         $$The node before must be linked to the node after. A singly linked list normally has to be walked from the start to find the node before, which takes linear time.$$,
         'https://en.wikipedia.org/wiki/Linked_list#Doubly_linked_vs._singly_linked',
         ARRAY['linked-lists']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It links back to the node before, whose link must change$$, true),
  (1, $$Its nodes lie side by side in memory, so they are easy to reach$$, false),
  (2, $$It can jump straight to any node if you know its position$$, false),
  (3, $$Its other nodes need no changes when one node is removed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'array-scan-uses-cache', 'medium',
         $$Reading every item takes linear time in both an array and a linked list. Why is the array usually faster in practice?$$,
         $$Memory is loaded into the cache in blocks, so one slow access brings in several array items. List nodes may be scattered, so each one can need its own slow access.$$,
         'https://en.wikipedia.org/wiki/Array_(data_structure)#Efficiency',
         ARRAY['arrays', 'linked-lists', 'caches']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its items are side by side in memory, which suits the cache$$, true),
  (1, $$Its items are always sorted, so fewer of them have to be read$$, false),
  (2, $$Its items are kept in the processor, and not in main memory$$, false),
  (3, $$Its items are read once, but list nodes many times$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trie-cost-is-word-length', 'medium',
         $$A trie stores words as paths of letters from the root, so words with the same beginning share a path. What limits the number of steps in looking up a word?$$,
         $$A lookup follows one link for each letter, however many words are stored. Shared beginnings also make tries good for completing a word from its first letters.$$,
         'https://en.wikipedia.org/wiki/Trie#Searching',
         ARRAY['tries']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of words stored$$, false),
  (1, $$The number of letters in the word$$, true),
  (2, $$The order in which words were added$$, false),
  (3, $$The number of words with that length$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'probing-deletion-gap', 'hard',
         $$In a hash table with linear probing, a key whose slot is taken goes into the next free slot. Why can you not delete a key by simply emptying its slot?$$,
         $$A search moves on until it finds the key or an empty slot. A new gap can cut it off from a key that was pushed further along, so the table must mark the slot as deleted or move later keys back.$$,
         'https://en.wikipedia.org/wiki/Linear_probing#Deletion',
         ARRAY['hash-tables', 'open-addressing']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A later search may stop at the gap and miss a key beyond it$$, true),
  (1, $$The next key to be added would be given the same hash value$$, false),
  (2, $$The remaining keys would no longer hash to the same positions$$, false),
  (3, $$The empty slot could never be used for another key afterwards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'probing-runs-grow', 'hard',
         $$In a hash table with linear probing, a key whose slot is taken goes into the next free slot. Why do long runs of full slots tend to get even longer?$$,
         $$The longer the run, the more likely a new key is to land in it and extend it. Two runs can also join into one. This is called primary clustering, and it gets much worse as the table fills up.$$,
         'https://en.wikipedia.org/wiki/Primary_clustering#Causes_of_primary_clustering',
         ARRAY['hash-tables', 'open-addressing']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A good hash function sends similar keys to slots near each other$$, false),
  (1, $$A new key that hashes to any slot in the run is added at its end$$, true),
  (2, $$A key is moved into the nearest run whenever another is deleted$$, false),
  (3, $$A search copies each key that it finds to the end of the run$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bottom-up-heap-is-linear', 'hard',
         $$A binary heap can be built by moving items down, starting from the lowest parents. One move down can take `O(log n)` steps. Why is the whole build only `O(n)`?$$,
         $$About half of the nodes are leaves and do not move at all, and a quarter can move only one level. Only a few nodes near the top can move the full height, so the total is linear.$$,
         'https://en.wikipedia.org/wiki/Binary_heap#Building_a_heap_(Heapify)',
         ARRAY['heaps']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Most items are already in sorted order, so they stay put$$, false),
  (1, $$Each item is compared only with the item at the root$$, false),
  (2, $$Only the items on one path from the root have to move$$, false),
  (3, $$Most nodes are near the bottom, so they cannot move far$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hostile-keys', 'hard',
         $$A server puts keys sent by strangers into a hash table with a fixed, publicly known hash function. What is the risk?$$,
         $$The fast expected time assumes that keys are spread out. Colliding keys bring back the linear worst case. Adding a secret random value to the hash makes such keys hard to find.$$,
         'https://en.wikipedia.org/wiki/Collision_attack#Hash_flooding',
         ARRAY['hash-tables', 'collisions']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They can work out the stored values from the positions of the keys$$, false),
  (1, $$They can make two equal keys land in two different positions$$, false),
  (2, $$They can choose keys that all collide, which makes lookups slow$$, true),
  (3, $$They can add keys that the table has no way of deleting later$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'b-tree-wide-nodes', 'hard',
         $$A B-tree node holds many keys, not just one. Why does this suit data that is kept on disk?$$,
         $$Reading a block from disk takes far longer than comparing the keys inside it. A node that fills a block makes each read narrow the search to one of many children, not one of two.$$,
         'https://en.wikipedia.org/wiki/B-tree#Comparison_to_other_trees',
         ARRAY['b-trees', 'storage']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The whole tree fits in one block, so one read is enough$$, false),
  (1, $$The keys need no order, so new ones are simply put at the end$$, false),
  (2, $$The tree is lower, so a search needs fewer slow disk reads$$, true),
  (3, $$The search skips all key comparisons, which are slow on a disk$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'checking-children-is-not-enough', 'hard',
         $$To test whether a binary tree is a valid search tree, you check only that each node's key lies between the keys of its left and right children. Why is this not enough?$$,
         $$The rule covers whole subtrees, not just children. A key can fit its own parent and still be larger than a node whose left subtree it is in. The check must pass limits down from every node above.$$,
         'https://www.cs.cmu.edu/~15122/handouts/lectures/15-bst.pdf#page=12',
         ARRAY['binary-search-trees']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A tree that passes may be unbalanced, which makes it invalid$$, false),
  (1, $$A key further down may be on the wrong side of a higher node$$, true),
  (2, $$A node that has only one child cannot be checked in this way$$, false),
  (3, $$A tree that passes may be so tall that a search never ends$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rotation-keeps-order', 'hard',
         $$Balanced search trees use rotations to change their shape. What does every rotation leave unchanged?$$,
         $$A rotation moves one node up and another down, and passes one subtree across. The keys still come out in the same sorted order, so searches keep working.$$,
         'https://en.wikipedia.org/wiki/Tree_rotation#Inorder_invariance',
         ARRAY['binary-search-trees', 'balance']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of levels in the tree$$, false),
  (1, $$The left-to-right order of the keys$$, true),
  (2, $$The distance of each key from the root$$, false),
  (3, $$The parent that each key hangs from$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'least-recently-used-cache', 'hard',
         $$A cache must look up an item by key, and also throw out the least recently used item, both in constant expected time. Which pair of structures can do this?$$,
         $$The hash table finds the node for a key. The list keeps nodes in order of use, so a used node can be moved to one end and the oldest removed from the other, both in constant time. A heap would need logarithmic time to update.$$,
         'https://www.algorist.com/algowiki/Chapter_6/solutions/6.7.html',
         ARRAY['choosing-structures', 'caches']
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A hash table and a binary min-heap$$, false),
  (1, $$A sorted array and a queue$$, false),
  (2, $$A balanced search tree and a stack$$, false),
  (3, $$A hash table and a doubly linked list$$, true)
) AS v(position, text, is_correct);
