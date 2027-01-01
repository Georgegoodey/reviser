INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'hash-tables-trees-heaps';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'arrays-linked-lists', 0, $$Arrays and linked lists$$, $note$Programs often hold many items and have to find, add and remove them. A **data structure** is a way of organising items. If it is chosen well, these steps need not look at every item. [1] Each way makes some steps fast and others slow.

### Counting steps

What matters is how the number of steps grows with the number of items, $n$. Three kinds of growth come up again and again in this topic:

| Time | Written | $n = 8$ | $n = 1{,}000$ | $n = 1{,}000{,}000$ |
| --- | --- | --- | --- | --- |
| constant | $O(1)$ | 1 | 1 | 1 |
| logarithmic | $O(\log n)$ | 3 | 10 | 20 |
| linear | $O(n)$ | 8 | 1,000 | 1,000,000 |

Here $\log n$ is roughly the number of times that you can halve $n$ before only 1 is left, so doubling $n$ adds just one step. $O(n)$ means that, once $n$ is large, the steps are at most some fixed multiple of $n$. The notation leaves out how big that multiple is. [2] The **worst case** is the most steps that any input of a given size can need. [3]

### Arrays

A computer's memory is a long row of numbered places, and the number of a place is its **address**. An **array** stores items of equal size in this row, normally side by side. An item's position is its **index**, usually counted from 0. The address of any item can be calculated: [4]

$$
\text{address} = \text{start} + \text{index} \times \text{item size}
$$

If an array starts at address 400 and each item takes 8 places, the item at index 6 is at $400 + 6 \times 8 = 448$. Index 600 needs the same two calculations, so reading any item takes constant time.

The weak point is adding or removing near the start. All later items must shift, to make room or to close the gap, which takes linear time. [5]

### Linked lists

A **linked list** is made of **nodes**. In a **singly linked** list, each node holds one item and a **link**, which is the address of the next node. The link of the last node is empty. The list itself records where the first node is. Nodes can be anywhere in memory, so nothing has to shift. [6] [7]

To add an item at the front:

1. Make a new node for the item.
2. Link it to the node that is first now.
3. Record the new node as the first.

That is constant time. [6] But no calculation gives the address of the item at index 6. You have to start at the first node and follow six links, so reaching an item takes linear time. [7]

### Links in both directions

Take the list A, B, C, D, and suppose you are given the node C to remove. B must now link to D. In a singly linked list, C does not know where B is, so you walk from the start to find it. In a **doubly linked** list each node also links to the node before. C then leads straight to B and D, and you join those two in constant time. The price is space for one more link in every node. [7]

### Equal growth is not equal speed

A common mistake is to think that two linear methods are equally fast. Processors keep copies of recently used data, and of its neighbours, in a small, fast memory called a **cache**. It is filled a block at a time. [8]

Suppose a block holds 8 items and you read 64 items in order. An array that begins at the start of a block needs 8 slow loads from the computer's ordinary, slower memory. The nodes of a linked list may be scattered, and then there can be up to 64 loads. This is why going through an array is faster on many machines. [7] [8]$note$
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Data Structures: The Need for Efficiency$$, 'https://opendatastructures.org/ods-python/1_1_Need_Efficiency.html'),
    (2, $$Open Data Structures: Mathematical Background$$, 'https://opendatastructures.org/ods-python/1_3_Mathematical_Background.html'),
    (3, $$Algorithms, 4th edition: Analysis of Algorithms$$, 'https://algs4.cs.princeton.edu/14analysis/'),
    (4, $$Wikipedia: Array (data structure), One-dimensional arrays$$, 'https://en.wikipedia.org/wiki/Array_(data_structure)#One-dimensional_arrays'),
    (5, $$Open Data Structures: Array-Based Lists$$, 'https://opendatastructures.org/ods-python/2_Array_Based_Lists.html'),
    (6, $$Open Data Structures: SLList, A Singly-Linked List$$, 'https://opendatastructures.org/ods-python/3_1_SLList_Singly_Linked_Li.html'),
    (7, $$Wikipedia: Linked list, Tradeoffs$$, 'https://en.wikipedia.org/wiki/Linked_list#Tradeoffs'),
    (8, $$Wikipedia: Locality of reference, Hierarchical memory$$, 'https://en.wikipedia.org/wiki/Locality_of_reference#Hierarchical_memory')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('linear-time-meaning', $card$What does it mean that a method takes $O(n)$ time?$card$, $card$For large $n$, its steps are at most some fixed multiple of $n$.$card$, 'https://opendatastructures.org/ods-python/1_3_Mathematical_Background.html'),
    ('doubling-logarithmic-time', $card$A method takes logarithmic time. What happens to its steps when the number of items doubles?$card$, $card$They grow by only about one.$card$, 'https://opendatastructures.org/ods-python/1_3_Mathematical_Background.html'),
    ('linked-list-node', $card$What does a node of a singly linked list hold?$card$, $card$One item, and a link to the next node.$card$, 'https://opendatastructures.org/ods-python/3_1_SLList_Singly_Linked_Li.html'),
    ('linked-list-position', $card$Why is it slow to reach the item at a given position of a linked list?$card$, $card$Its address cannot be calculated, so you follow the links from the start.$card$, 'https://en.wikipedia.org/wiki/Linked_list#Tradeoffs'),
    ('processor-cache', $card$What is a processor's cache?$card$, $card$A small, fast memory with copies of recently used data and its neighbours.$card$, 'https://en.wikipedia.org/wiki/Locality_of_reference#Hierarchical_memory')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('array-index-address', 'linked-list-add-front', 'doubly-linked-removal', 'array-scan-uses-cache');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'hash-tables', 1, $$Hash tables$$, $note$An array finds an item at once if you know its position. Usually you search by something else, the **key**, such as a name. A **hash table** calculates a position from the key, so that it can use an array after all. A key can have a value stored with it, such as a phone number, and the two together are an **entry**. [1] [2]

### From key to position

The **hash function** is the rule for this calculation. Often it first makes a number from the key, then divides by the array's size and keeps the remainder. Equal keys must always give the same result. A good hash function is quick and spreads the keys evenly over the positions. [1]

Take an array of 7 slots, numbered 0 to 6, and whole numbers as keys. The position is the remainder after dividing by 7:

| Key | 10 | 24 | 17 | 5 |
| --- | --- | --- | --- | --- |
| Position | 3 | 3 | 3 | 5 |

Two or more different keys with the same position, like the three at position 3, are a **collision**. The keys that could turn up normally outnumber the positions by far, so no hash function can rule collisions out. [2]

### Chaining

In **chaining**, each position holds a list, or chain, of all the entries that belong there. Position 3 holds 10, 24 and 17. To find 17: [1] [2]

1. Calculate its position, which is 3.
2. Go through the chain at 3 and compare each key with 17.
3. Stop when the key matches. If the chain ends first, 17 is not in the table.

Step 2 is needed because different keys can share a position. The other chains are never touched.

With $n$ keys and $m$ positions, a chain holds $n/m$ keys on average. While this number stays small and the keys are well spread, a search takes constant time on average. [2] So a table that gets too full moves to an array of about twice the size. Every position must then be calculated again, because the size is part of the calculation. With 14 slots, key 24 has position 10, not 3. Left in slot 3, it would never be found. [3]

### Linear probing

**Linear probing** keeps one key in each slot, without lists. If a slot is taken, the new key tries the next one, and goes back to slot 0 after the last. A search follows the same route until it finds the key or an empty slot. [4] Adding 10, 24, 17 and 5 in that order gives:

| Slot | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Key | | | | 10 | 24 | 17 | 5 |

**Runs.** Slots 3 to 6 form an unbroken run. A new key with position 3, 4, 5, 6 or 0 ends up in slot 0, and makes the run longer. Only a key with position 1 goes into slot 1. So long runs attract keys. A key that fills the gap between two runs also joins them into one. This is **primary clustering**. [5] The fuller the table, the stronger the effect. With well-spread keys, a search for a missing key looks at about 2.5 slots on average in a large table that is half full, but about 50 when it is nine tenths full. [1]

**Deleting.** Suppose you empty slot 4 to delete 24. A search for 17 starts at slot 3, reaches the empty slot 4 and gives up, although 17 is in slot 5. Instead, put a "deleted" mark in the slot, which searches pass over. [4] Another way is to move a later key of the run into the gap, but only one whose search passes the gap. Repeat this for each new gap, until no later key may move. [6]

### When the spread fails

Constant time is an average, not a promise. If all $n$ keys share one position, a search takes linear time. [2] This can be done on purpose. Anyone who knows the hash function can prepare keys that collide, here 3, 10, 17, 24 and so on, and send them to slow a server down. The defence is a hash function that also depends on a secret value, so that outsiders cannot predict collisions. [7]$note$
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Hash Tables$$, 'https://algs4.cs.princeton.edu/34hash/'),
    (2, $$Carnegie Mellon University, 15-122: Hash Tables$$, 'https://www.cs.cmu.edu/~15122/handouts/lectures/12-hashing.pdf'),
    (3, $$Wikipedia: Hash table, Dynamic resizing$$, 'https://en.wikipedia.org/wiki/Hash_table#Dynamic_resizing'),
    (4, $$Open Data Structures: LinearHashTable, Linear Probing$$, 'https://opendatastructures.org/ods-python/5_2_LinearHashTable_Linear_.html'),
    (5, $$Wikipedia: Primary clustering, Causes$$, 'https://en.wikipedia.org/wiki/Primary_clustering#Causes_of_primary_clustering'),
    (6, $$Wikipedia: Linear probing, Deletion$$, 'https://en.wikipedia.org/wiki/Linear_probing#Deletion'),
    (7, $$Wikipedia: Collision attack, Hash flooding$$, 'https://en.wikipedia.org/wiki/Collision_attack#Hash_flooding')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('hash-function-equal-keys', $card$What must a hash function always do with equal keys?$card$, $card$Give them the same result.$card$, 'https://algs4.cs.princeton.edu/34hash/'),
    ('collisions-unavoidable', $card$Why can no hash function rule out collisions?$card$, $card$The keys that could turn up normally outnumber the positions.$card$, 'https://www.cs.cmu.edu/~15122/handouts/lectures/12-hashing.pdf'),
    ('average-chain-length', $card$In a hash table with chaining, how long is a chain on average?$card$, $card$The number of keys divided by the number of positions.$card$, 'https://www.cs.cmu.edu/~15122/handouts/lectures/12-hashing.pdf'),
    ('probing-search-stops', $card$When does a search with linear probing stop?$card$, $card$When it finds the key or reaches an empty slot.$card$, 'https://opendatastructures.org/ods-python/5_2_LinearHashTable_Linear_.html'),
    ('hash-table-worst-case', $card$What is the worst that can happen to a search in a hash table with chaining?$card$, $card$All the keys share one position, so it takes linear time.$card$, 'https://www.cs.cmu.edu/~15122/handouts/lectures/12-hashing.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('hash-function-role', 'hash-collision', 'chaining-lookup', 'rehash-when-growing', 'probing-deletion-gap', 'probing-runs-grow', 'hostile-keys');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'stacks-queues-caches', 2, $$Stacks, queues and caches$$, $note$Sometimes you do not search for an item at all. You only want "the next one", and a simple rule says which one that is. Stacks and queues are two such rules. They can be built from arrays or linked lists.

### Stacks and queues

A **stack** is last in, first out: you always remove the item that was added most recently. A pile of plates works like this, because you add and take plates at the top. [1] A **queue** is first in, first out: items leave in the order in which they arrived, like customers at a till. [1]

The same five steps give different results:

| Step | Stack removes | Queue removes |
| --- | --- | --- |
| add A | | |
| add B | | |
| remove | B | A |
| add C | | |
| remove | C | B |
| Left over | A | C |

A stack suits work where you go back to what you did last. A web browser's back button is one example. A queue suits tasks that wait their turn. [2] A **priority queue** is different: it removes the smallest or most urgent item, whenever that item arrived. [1]

Stacks and plain queues are quick with a singly linked list. A stack adds and removes at the front. A queue removes at the front and adds at the end, so the list also records its last node. Each step takes constant time. [3]

### A queue in an array

In an array, the simple way is to keep the front item in slot 0. Then each time an item leaves, all the others must shift, which takes linear time. The better way moves the front, not the items. Keep two numbers: the slot of the front item, and how many items there are. [4]

Take 5 slots, numbered 0 to 4. Add A, B, C and D, then remove two items, then add E:

| Slot | 0 | 1 | 2 | 3 | 4 |
| --- | --- | --- | --- | --- | --- |
| Item | | | C | D | E |

The front is now slot 2, and there are 3 items. Where does F go? Slot 4 was the last, but slots 0 and 1 are free again. So the array is treated as a circle, in which slot 0 follows slot 4. The next free slot is front plus count, or the remainder of that after dividing by the size. Here $2 + 3 = 5$, and 5 divided by 5 leaves 0, so F goes into slot 0. [4]

It is a mistake to think that the array is full once its last slot has been used. It is full only when the count equals its size. Only then do the items have to move to a larger array. [4]

### Two structures working together

A **cache** is a small, quick store for items that are likely to be needed again. The processor's cache is one example. When it is full, something must be thrown out to make room. One rule is to throw out the **least recently used** item, the one that has gone unused for longest. [5]

This needs two abilities. A hash table finds an item by its key, but does not know which item has gone unused for longest. A list can hold the items in order of use, but finding one means walking along it. So use both: a doubly linked list with the latest item at the front, and a hash table that gives, for each key, its node in the list. [6]

When an item is used:

1. Find its node with the hash table.
2. Unlink it. Links in both directions make this a constant-time step.
3. Put it at the front.

When a new item needs room, remove the last node. Each node also holds its item's key, so you can delete that key from the hash table. Then add the new item to both, with its node at the front. [6]

For example, a cache with room for 3 items holds R, Q, P, with R used most recently. Using P gives P, R, Q. Adding S now throws out Q, which leaves S, P, R. The changes to the list always take constant time. [6] The search in the hash table does so only on average, so the same is true of the whole. This is also called constant **expected** time. [7]$note$
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Data Structures: Interfaces, 1.2.1 The Queue, Stack, and Deque Interfaces$$, 'https://opendatastructures.org/ods-python/1_2_Interfaces.html'),
    (2, $$Algorithms, 4th edition: Bags, Queues, and Stacks$$, 'https://algs4.cs.princeton.edu/13stacks/'),
    (3, $$Open Data Structures: SLList, A Singly-Linked List$$, 'https://opendatastructures.org/ods-python/3_1_SLList_Singly_Linked_Li.html'),
    (4, $$Open Data Structures: ArrayQueue, An Array-Based Queue$$, 'https://opendatastructures.org/ods-python/2_3_ArrayQueue_Array_Based_.html'),
    (5, $$Wikipedia: Cache replacement policies, Least Recently Used$$, 'https://en.wikipedia.org/wiki/Cache_replacement_policies#Least_Recently_Used_(LRU)'),
    (6, $$The Algorithm Design Manual, solution wiki: 6.7$$, 'https://www.algorist.com/algowiki/Chapter_6/solutions/6.7.html'),
    (7, $$Open Data Structures: LinearHashTable, Linear Probing$$, 'https://opendatastructures.org/ods-python/5_2_LinearHashTable_Linear_.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('stack-rule', $card$Which item does a stack remove?$card$, $card$The one that was added most recently.$card$, 'https://opendatastructures.org/ods-python/1_2_Interfaces.html'),
    ('priority-queue-rule', $card$Which item does a priority queue remove?$card$, $card$The smallest or most urgent one, whenever it arrived.$card$, 'https://opendatastructures.org/ods-python/1_2_Interfaces.html'),
    ('circular-queue-numbers', $card$Which two numbers describe a queue in a circular array?$card$, $card$The slot of the front item, and how many items there are.$card$, 'https://opendatastructures.org/ods-python/2_3_ArrayQueue_Array_Based_.html'),
    ('least-recently-used-rule', $card$Which item does a least recently used cache throw out when it is full?$card$, $card$The one that has gone unused for longest.$card$, 'https://en.wikipedia.org/wiki/Cache_replacement_policies#Least_Recently_Used_(LRU)'),
    ('cache-item-used', $card$A least recently used cache keeps its items in a list, in order of use. What happens to an item in the list when it is used?$card$, $card$It moves to the front.$card$, 'https://www.algorist.com/algowiki/Chapter_6/solutions/6.7.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('stack-for-undo', 'queue-first-in-first-out', 'circular-array-queue', 'least-recently-used-cache');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'search-trees', 3, $$Search trees$$, $note$In a sorted array you can find a key quickly: look at the middle one, drop the half that cannot hold the key, and repeat. But adding a key shifts many others. A hash table adds quickly, but keeps no order. A search tree keeps its keys in order and, as long as it stays low, also lets you add and remove quickly. [1] [8]

### The words

A **binary tree** is made of nodes. It starts at one node, the **root**, drawn at the top. Each node links to at most two **children**, a left and a right one, and is their **parent**. A node without children is a **leaf**. A node with everything below it is a **subtree**. The **height** is the number of links on the longest path from the root down to a leaf. [3]

### The ordering rule

In a **binary search tree**, this holds at every node: all keys in its left subtree are smaller than its own key, and all keys in its right subtree are larger. [4] For example:

| Node | Left child | Right child |
| --- | --- | --- |
| 40 (root) | 20 | 60 |
| 20 | 10 | 30 |
| 60 | 50 | 70 |

To find 50, compare it with 40 and go right, compare it with 60 and go left, and there it is. Each comparison rules out a whole subtree. A new key is added where the search for it runs out of nodes. [4]

**The usual mistake** is to check only each node against its children. Put 45 as the right child of 20 in a tree with root 40, where 20 is the left child. Then 45 is larger than 20, and 20 is smaller than 40, so each pair looks right. But 45 is in the left subtree of 40. A search for 45 goes right at 40 and misses it. A proper check passes limits down: everything to the right of 20 here must lie between 20 and 40. [1]

### Shape decides speed

In the worst case, a search takes time in proportion to the height. [4] A tree of height 19 with every level full has room for 1,048,575 keys, so 20 comparisons are enough. [5] But the shape depends on the order in which keys are added. Add 10, 20, 30, 40 in that order, and each new key goes to the right of the one before. The tree is then just a linked list, and a search takes linear time. [1]

**Balanced** search trees prevent this. They repair their shape as keys come and go, so the height stays logarithmic. [5] In a **red-black tree**, a common kind, finding, adding or removing a key takes logarithmic time even in the worst case. [6]

### Rotations

The repairs usually use **rotations**. A rotation moves a child up into its parent's place, and the parent down to become its child. Take this tree of height 3, and rotate 30 up over 10:

| Node | Children before | Children after |
| --- | --- | --- |
| 10 | right: 30 | right: 20 |
| 30 | left: 20, right: 40 | left: 10, right: 40 |
| 40 | right: 50 | right: 50 |

The root is now 30 and the height is 2. Key 20 had to change parents, since 30 already has a new left child. It fits to the right of 10, as it lies between 10 and 30. From left to right, both trees read 10, 20, 30, 40, 50. Levels and parents change in a rotation, but this order never does, so searches still work. [2] [7]

### Reading keys in order

To list all keys in order, list the left subtree, then the node, then the right subtree. For a range of keys, skip every subtree that cannot hold any. [4] In the first tree, the range 25 to 55 skips 10 (left of 20) and 70 (right of 60), and gives 30, 40, 50.

A hash table is of little help here: keys that are close in order can be anywhere in the array, so nothing can be skipped. [1] It is the better choice when you only look up single keys, since it takes constant time on average, and a balanced tree logarithmic time. [8]$note$
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Carnegie Mellon University, 15-122: Binary Search Trees$$, 'https://www.cs.cmu.edu/~15122/handouts/lectures/15-bst.pdf'),
    (2, $$Carnegie Mellon University, 15-122: AVL Trees$$, 'https://www.cs.cmu.edu/~15122/handouts/lectures/16-avl.pdf'),
    (3, $$Open Data Structures: Binary Trees$$, 'https://opendatastructures.org/ods-python/6_Binary_Trees.html'),
    (4, $$Algorithms, 4th edition: Binary Search Trees$$, 'https://algs4.cs.princeton.edu/32bst/'),
    (5, $$Wikipedia: Self-balancing binary search tree, Overview$$, 'https://en.wikipedia.org/wiki/Self-balancing_binary_search_tree#Overview'),
    (6, $$Open Data Structures: Red-Black Trees, Summary$$, 'https://opendatastructures.org/ods-python/9_3_Summary.html'),
    (7, $$Wikipedia: Tree rotation, Inorder invariance$$, 'https://en.wikipedia.org/wiki/Tree_rotation#Inorder_invariance'),
    (8, $$Wikipedia: Self-balancing binary search tree, Applications$$, 'https://en.wikipedia.org/wiki/Self-balancing_binary_search_tree#Applications')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('tree-height', $card$What is the height of a tree?$card$, $card$The number of links on the longest path from the root down to a leaf.$card$, 'https://opendatastructures.org/ods-python/6_Binary_Trees.html'),
    ('search-tree-time', $card$What decides how long a search in a binary search tree can take?$card$, $card$The height of the tree.$card$, 'https://algs4.cs.princeton.edu/32bst/'),
    ('balanced-tree-guarantee', $card$What does a red-black tree, a common balanced search tree, guarantee?$card$, $card$Logarithmic time to find, add or remove a key, even in the worst case.$card$, 'https://opendatastructures.org/ods-python/9_3_Summary.html'),
    ('tree-rotation', $card$What does a rotation do to a node and its parent?$card$, $card$The node moves up into its parent's place, and the parent becomes its child.$card$, 'https://en.wikipedia.org/wiki/Tree_rotation#Inorder_invariance'),
    ('tree-sorted-listing', $card$How do you list the keys of a binary search tree in order?$card$, $card$At every node: first its left subtree, then the node, then its right subtree.$card$, 'https://algs4.cs.princeton.edu/32bst/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('search-tree-ordering', 'sorted-inserts-make-chain', 'checking-children-is-not-enough', 'rotation-keeps-order', 'structure-for-key-ranges');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'heaps-b-trees-tries', 4, $$Heaps, B-trees and tries$$, $note$A search tree suits many jobs. The three trees here each do one job better: getting the smallest item, searching on a disk, and looking up words.

### Heaps

A priority queue removes the smallest item again and again. Keeping all items sorted would do more work than that needs. A **binary min-heap** is a binary tree with a weaker rule: no node is larger than its children. Every level is full, except that the last is filled from the left and may stop early, so the height is logarithmic. [1] [2] For example:

| Level | Items, left to right |
| --- | --- |
| 0 (root) | 3 |
| 1 | 8, 5 |
| 2 | 12, 9 (below 8), 7, 6 (below 5) |

Going down, items never get smaller. So the smallest is at the root, and you can read it in constant time. To add an item, put it in the next free place at the bottom, and swap it with its parent while it is smaller. To remove the root, put the last item, furthest right on the lowest level, in its place, and swap that with its smaller child while it is larger than that child. Both take logarithmic time. [2]

**The usual mistake** is to treat a heap as sorted. The rule says nothing about left and right: here 8 stands before 5. Look for 10, which is not in this heap. The items 3, 8 and 5 are all smaller, so 10 could be below any of them, on either side. You end up looking at all 7 items. In the worst case, then, a search takes linear time. [3]

### Building a heap

To turn $n$ unsorted items into a heap, place them in the tree in any order. Then start with the lowest parents and work up to the root. Move each item down, by swaps with its smaller child, until it is no larger than its children. [4]

One item near the top may need many swaps, but there are few such items. Count the most swaps possible for 31 items:

| Level | Items | Swaps for each, at most | Total |
| --- | --- | --- | --- |
| 0 | 1 | 4 | 4 |
| 1 | 2 | 3 | 6 |
| 2 | 4 | 2 | 8 |
| 3 | 8 | 1 | 8 |
| 4 | 16 | 0 | 0 |

That is 26 swaps, fewer than one for each item. For 63 items it is 57. However large the heap is, the total stays below one swap for each item. [1] So the build takes linear time, not $n$ times $\log n$. [4]

### B-trees

Reading from a disk is thousands of times slower than reading from memory, and a disk always delivers a whole block of data. [5] In a **binary** search tree, each block read might settle only one comparison. A **B-tree** is a search tree whose nodes hold many keys in order, enough to fill a block. A node with 99 keys has 100 children, one for each gap between keys and one for each end. Only the nodes of the lowest level, the leaves, have none. [6]

With 100 children to choose from, each read narrows the search far more than a choice between two, and the tree is much lower. Three levels of such nodes hold 999,999 keys, so three reads are enough. A binary tree needs 20 levels for that many. Finding the right gap still takes comparisons, but these happen in memory, where they cost little. [5] [6]

### Tries

In a **trie**, each link stands for one letter, and a word is a path from the root. The node where a word ends is marked. [7] Store "car", "cart", "cat" and "dog". The first three share the links c and a.

- **cat**: follow c, a, t. The node is marked, so the word is there.
- **ca**: follow c, a. The node is not marked, so this is only a beginning.
- **cow**: follow c. There is no link o, so stop.

A search takes at most one step for each letter of the word. The number of stored words does not matter. [8] To complete "ca", follow c and a, then collect every marked word below that node. [7]$note$
  FROM topics WHERE slug = 'hash-tables-trees-heaps'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Algorithms, 4th edition: Priority Queues$$, 'https://algs4.cs.princeton.edu/24pq/'),
    (2, $$Open Data Structures: BinaryHeap, An Implicit Binary Tree$$, 'https://opendatastructures.org/ods-python/10_1_BinaryHeap_Implicit_Bi.html'),
    (3, $$Wikipedia: Binary heap, Search$$, 'https://en.wikipedia.org/wiki/Binary_heap#Search'),
    (4, $$Open Data Structures: Comparison-Based Sorting, 11.1.3 Heap-sort$$, 'https://opendatastructures.org/ods-python/11_1_Comparison_Based_Sorti.html'),
    (5, $$Open Data Structures: External Memory Searching$$, 'https://opendatastructures.org/ods-python/14_External_Memory_Searchin.html'),
    (6, $$Open Data Structures: B-Trees$$, 'https://opendatastructures.org/ods-python/14_2_B_Trees.html'),
    (7, $$Algorithms, 4th edition, lecture slides: Tries$$, 'https://algs4.cs.princeton.edu/lectures/keynote/52Tries.pdf'),
    (8, $$Wikipedia: Trie, Searching$$, 'https://en.wikipedia.org/wiki/Trie#Searching')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('min-heap-rule', $card$What is the rule for the order of items in a min-heap?$card$, $card$No node is larger than its children.$card$, 'https://opendatastructures.org/ods-python/10_1_BinaryHeap_Implicit_Bi.html'),
    ('heap-add-item', $card$How do you add an item to a min-heap?$card$, $card$Put it in the next free place at the bottom, and swap it with its parent while it is smaller.$card$, 'https://opendatastructures.org/ods-python/10_1_BinaryHeap_Implicit_Bi.html'),
    ('heap-add-remove-time', $card$How long does it take to add an item to a heap, or to remove the root?$card$, $card$Logarithmic time, because the item moves along one path between root and leaf.$card$, 'https://opendatastructures.org/ods-python/10_1_BinaryHeap_Implicit_Bi.html'),
    ('b-tree-node-size', $card$How large is a B-tree node usually made?$card$, $card$As large as one block of the disk.$card$, 'https://opendatastructures.org/ods-python/14_2_B_Trees.html'),
    ('trie-word-path', $card$How does a trie store a word?$card$, $card$As a path from the root, with one link for each letter and a mark at the end.$card$, 'https://algs4.cs.princeton.edu/lectures/keynote/52Tries.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('min-heap-root', 'heap-search-any-value', 'bottom-up-heap-is-linear', 'b-tree-wide-nodes', 'trie-cost-is-word-length');
