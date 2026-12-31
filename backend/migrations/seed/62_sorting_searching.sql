INSERT INTO topics (slug, title, path, description) VALUES ('sorting-searching', $$Sorting and searching$$, ARRAY['Computer science', 'Algorithms and data structures'], $$How to put data in order and find items in it: linear and binary search, insertion, selection, merge, quick, heap, counting and radix sort, stability and extra memory, choosing pivots, the limit on comparison sorts, quickselect, and sorting data larger than memory.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'binary-search-needs-order', 'easy',
         $$What must be true of an array before you can use binary search on it?$$,
         $$Binary search looks at the middle item and throws away one half. That is safe only if everything on one side of the middle is known to be smaller and everything on the other side larger.$$,
         'https://en.wikipedia.org/wiki/Binary_search',
         ARRAY['binary-search']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its items must all be different$$, false),
  (1, $$Its items must all be whole numbers$$, false),
  (2, $$Its length must be a power of two$$, false),
  (3, $$Its items must be in sorted order$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'missing-value-linear-search', 'easy',
         $$You look for a value that is not in an unsorted list of `n` items. How many items must you check before you can be sure?$$,
         $$With no order to go by, any item that you have not checked could be the value. Checking about half is the average for a value that is in the list once.$$,
         'https://en.wikipedia.org/wiki/Linear_search#Analysis',
         ARRAY['linear-search']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About half of them$$, false),
  (1, $$About `log n` of them$$, false),
  (2, $$All `n` of them$$, true),
  (3, $$Just the first and the last$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'selection-sort-step', 'easy',
         $$How does selection sort choose which item to put in the next position?$$,
         $$It swaps that item into the next position and repeats with the rest. Each item is therefore in its final place as soon as it is put there.$$,
         'https://algs4.cs.princeton.edu/21elementary/',
         ARRAY['selection-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It finds the smallest item not yet placed$$, true),
  (1, $$It takes the next item, whatever its size is$$, false),
  (2, $$It picks one of the items that are left at random$$, false),
  (3, $$It compares two neighbours and takes the larger$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'insertion-sort-cards', 'easy',
         $$Which way of sorting a hand of playing cards works like insertion sort?$$,
         $$Insertion sort keeps the first part of the array sorted and inserts the next item into it, moving larger items along to make room.$$,
         'https://algs4.cs.princeton.edu/21elementary/',
         ARRAY['insertion-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Take one card at a time and slide it into place among those sorted$$, true),
  (1, $$Look for the lowest card left each time and add it to the end$$, false),
  (2, $$Split the hand in two, sort each half, and then combine the halves$$, false),
  (3, $$Put the cards into one pile for each number, then collect the piles$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merge-compares-fronts', 'easy',
         $$You merge two sorted lists into one sorted list. Which items do you compare at each step?$$,
         $$The smallest item left must be at the front of one of the two lists. Taking the smaller front item each time merges the lists in linear time.$$,
         'https://en.wikipedia.org/wiki/Merge_algorithm#Merging_two_lists',
         ARRAY['merge-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The middle remaining item of each list$$, false),
  (1, $$The last item of one and the first of the other$$, false),
  (2, $$Every item of one list and every item of the other$$, false),
  (3, $$The first remaining item of each list$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partition-places-pivot', 'easy',
         $$Quicksort has split an array of distinct items: everything before the pivot is now smaller than it, and everything after it is larger. What is now certain?$$,
         $$Exactly the items that belong before the pivot are before it, so it never has to move again. The two sides may still be out of order and have to be sorted.$$,
         'https://algs4.cs.princeton.edu/23quicksort/',
         ARRAY['quicksort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The pivot is in its final place in the sorted order$$, true),
  (1, $$The items before the pivot are in sorted order$$, false),
  (2, $$The pivot is as close to the middle as possible$$, false),
  (3, $$The items on both sides of the pivot are sorted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stable-sort-meaning', 'easy',
         $$What does it mean that a sorting algorithm is stable?$$,
         $$For example, sorting a list of people by town with a stable sort keeps the people of each town in the order in which they were before.$$,
         'https://en.wikipedia.org/wiki/Sorting_algorithm#Stability',
         ARRAY['stability']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It takes the same time on every input of one size$$, false),
  (1, $$Items with equal keys keep their original order$$, true),
  (2, $$It never needs more memory than the input does$$, false),
  (3, $$It leaves the original array exactly as it was$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'in-place-meaning', 'easy',
         $$What does it mean that an array is sorted in place?$$,
         $$The items are rearranged inside the array that holds them. The strictest definition allows only a constant amount of extra memory, while a looser one also allows a small stack for recursion.$$,
         'https://en.wikipedia.org/wiki/In-place_algorithm',
         ARRAY['space']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Items that are already in the right place are not read$$, false),
  (1, $$Very little memory is used beyond the array itself$$, true),
  (2, $$The sorted items are returned in a new, separate array$$, false),
  (3, $$Each item is moved no more than once during the sort$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'first-item-pivot-on-sorted', 'medium',
         $$A simple quicksort always uses the first item as its pivot. Why is an array of distinct items that is already sorted a bad case?$$,
         $$The first item is the smallest, so each partition removes only the pivot from the problem. That gives about `n` levels of work, not about `log n`, and so quadratic time.$$,
         'https://en.wikipedia.org/wiki/Quicksort#Choice_of_pivot',
         ARRAY['quicksort', 'worst-case']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each partition has to move all of the items to new places$$, false),
  (1, $$The pivot is always the item that belongs in the middle$$, false),
  (2, $$The sort stops early and leaves some items unchecked$$, false),
  (3, $$Each partition leaves all the other items on the same side$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nearly-sorted-input', 'medium',
         $$The items in a large array are all different, and each is at most three places away from where it belongs. Which of these sorts takes only linear time on it?$$,
         $$Insertion sort moves each item back only as far as it needs to go, which is at most a few steps here. Selection sort always scans everything that is left.$$,
         'https://algs4.cs.princeton.edu/21elementary/',
         ARRAY['insertion-sort', 'choosing-a-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Insertion sort$$, true),
  (1, $$Selection sort$$, false),
  (2, $$Heapsort$$, false),
  (3, $$Quicksort with a first-item pivot$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merge-sort-memory-cost', 'medium',
         $$Merge sort and heapsort both sort an array in `O(n log n)` time in the worst case. What is the usual drawback of merge sort?$$,
         $$The standard merge step copies items to a second array. In return, merge sort is stable, which heapsort is not.$$,
         'https://en.wikipedia.org/wiki/Merge_sort#Comparison_with_other_sort_algorithms',
         ARRAY['merge-sort', 'space']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It becomes quadratic if the array is already sorted$$, false),
  (1, $$It cannot keep equal items in their original order$$, false),
  (2, $$It needs extra memory in proportion to the array size$$, true),
  (3, $$It has to jump around in memory much more than heapsort$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'guaranteed-time-little-memory', 'medium',
         $$You need a sort that takes `O(n log n)` time on every array and uses only a constant amount of extra memory. Which standard algorithm fits?$$,
         $$Heapsort builds a heap inside the array and moves the largest item to the end again and again. Quicksort with a random pivot is usually fast but can still be quadratic.$$,
         'https://en.wikipedia.org/wiki/Heapsort#Comparison_with_other_sorts',
         ARRAY['heapsort', 'choosing-a-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Merge sort$$, false),
  (1, $$Heapsort$$, true),
  (2, $$Quicksort with a random pivot$$, false),
  (3, $$Insertion sort$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'counting-sort-small-range', 'medium',
         $$When is counting sort a good choice?$$,
         $$It counts how often each key occurs, using one counter for each possible key. The time is `O(n + k)` for `k` possible keys, so a huge range makes it slow and wastes memory.$$,
         'https://en.wikipedia.org/wiki/Counting_sort#Complexity_analysis',
         ARRAY['counting-sort', 'choosing-a-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When there are few items but their keys are huge$$, false),
  (1, $$When the keys are whole numbers from a small range$$, true),
  (2, $$When all you can do with two items is compare them$$, false),
  (3, $$When the keys are decimals with many digits$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'double-the-array-one-more-step', 'medium',
         $$A sorted array becomes twice as long. How does this change the worst case of a binary search?$$,
         $$One extra step cuts the doubled array back to its old size. This is why binary search is still fast on huge arrays.$$,
         'https://en.wikipedia.org/wiki/Binary_search#Performance',
         ARRAY['binary-search']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It needs about twice as many steps$$, false),
  (1, $$It needs about half as many steps again$$, false),
  (2, $$It needs as many more steps as items were added$$, false),
  (3, $$It needs about one more step$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quickselect-one-side', 'medium',
         $$Quickselect finds the item of a given rank, such as the median, in an unsorted array. After partitioning like quicksort, what does it do differently?$$,
         $$The sizes of the two parts show which one holds the wanted item. Skipping the other part brings the expected time down to linear when pivots are chosen at random.$$,
         'https://en.wikipedia.org/wiki/Quickselect#Algorithm',
         ARRAY['quickselect']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It goes on with only the part that holds the wanted item$$, true),
  (1, $$It sorts both parts, but stops once the median is reached$$, false),
  (2, $$It always goes on with the smaller part, to save some time$$, false),
  (3, $$It repeats the partition until both parts are the same size$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'selection-sort-few-writes', 'medium',
         $$Data is held in memory where writing is very slow but reading is fast. What advantage does selection sort have over insertion sort there?$$,
         $$Selection sort does many comparisons but only one swap for each position. Insertion sort may shift a large part of the array for every item.$$,
         'https://en.wikipedia.org/wiki/Selection_sort#Comparison_to_other_sorting_algorithms',
         ARRAY['selection-sort', 'choosing-a-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes fewer comparisons if the array is nearly in order$$, false),
  (1, $$It can stop as soon as it sees that the array is in order$$, false),
  (2, $$It makes at most `n - 1` swaps, however mixed up the items are$$, true),
  (3, $$It reads each item only once, and so it needs fewer passes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'random-pivot-purpose', 'medium',
         $$What does quicksort gain by choosing its pivots at random, when all the items are distinct?$$,
         $$On every input, the sort is very likely to take `O(n log n)` time, because the luck is in the choices and not in the data. A very unlucky run could still take quadratic time.$$,
         'https://en.wikipedia.org/wiki/Randomized_algorithm#Quicksort',
         ARRAY['quicksort', 'randomness']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No single input is slow every time, so none can be prepared to be bad$$, true),
  (1, $$Quadratic time can no longer happen, however unlucky the choices are$$, false),
  (2, $$The two parts always have the same size, so the recursion stays shallow$$, false),
  (3, $$The sort no longer needs to compare every item with the pivot$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'comparison-sort-lower-bound', 'hard',
         $$Why does every sort that only compares items need at least about `n log n` comparisons in the worst case?$$,
         $$With `k` comparisons, a sort can tell at most `2^k` orders apart. To cover all `n!` orders, `k` must be at least `log2(n!)`, which is about `n log n`. Sorts that use the digits of a key avoid this limit.$$,
         'https://en.wikipedia.org/wiki/Comparison_sort#Number_of_comparisons_required_to_sort_a_list',
         ARRAY['lower-bounds', 'comparison-sorts']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each item has to be compared with every other item at least once$$, false),
  (1, $$Each item has to move about `log n` times to get to its final place$$, false),
  (2, $$Each comparison has only two results, but `n!` orders must be told apart$$, true),
  (3, $$Each pass can put only one item into place, and there are `log n` passes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'radix-sort-needs-stability', 'hard',
         $$A radix sort orders whole numbers by their last digit, then by the digit before it, and so on. Why must every pass after the first be stable?$$,
         $$Two numbers with the same digit in this pass were already put in the right order by the lower digits. An unstable pass could undo that work.$$,
         'https://opendatastructures.org/ods-python/11_2_Counting_Sort_Radix_So.html',
         ARRAY['radix-sort', 'stability']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Numbers that are equal must be removed before the next pass begins$$, false),
  (1, $$Each pass must take the same time, whichever digit it looks at$$, false),
  (2, $$Numbers that tie on this digit must keep the order of earlier passes$$, true),
  (3, $$The first digit must already be in order when the last one is sorted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'binary-search-over-answers', 'hard',
         $$You want the lowest whole-number speed at which a delivery round finishes on time. You can test any one speed. What makes it valid to use binary search over the speeds?$$,
         $$Binary search needs only a yes-or-no test that changes from no to yes once. Each result then rules out half of the speeds, and no array is needed.$$,
         'https://cp-algorithms.com/num_methods/binary_search.html#search-on-arbitrary-predicate',
         ARRAY['binary-search']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly one of the speeds lets the round finish on time$$, false),
  (1, $$The results for all speeds have been stored in an array$$, false),
  (2, $$The test takes the same time for every speed that is tried$$, false),
  (3, $$If one speed is fast enough, then every higher speed is too$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'three-way-partition', 'hard',
         $$An array has millions of items but only three different keys. Why does it help quicksort to split into three parts: less than, equal to and greater than the pivot?$$,
         $$Each round finishes one whole key, so a few rounds are enough. A simple two-way split can put all equal items on one side, which leads to quadratic time.$$,
         'https://en.wikipedia.org/wiki/Quicksort#Repeated_elements',
         ARRAY['quicksort', 'duplicates']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The items equal to the pivot can be found without any comparisons$$, false),
  (1, $$The three parts have about the same size, whichever pivot is used$$, false),
  (2, $$The items equal to the pivot are finished and are not sorted again$$, true),
  (3, $$The sort becomes stable, so equal items stay in their original order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merge-many-runs-at-once', 'hard',
         $$A file much larger than memory has been turned into many sorted chunks on disk. Why merge many chunks at once, and not just two at a time?$$,
         $$Every merge pass reads and writes the whole file, and disk access is the slow part. Merging too many chunks can backfire, because each one gets only a tiny share of memory for reading.$$,
         'https://en.wikipedia.org/wiki/External_sorting#Additional_passes',
         ARRAY['external-sorting', 'merge-sort']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each chunk can then be loaded into memory as a whole$$, false),
  (1, $$All the data is read and written in fewer passes$$, true),
  (2, $$No item has to be compared with any other item$$, false),
  (3, $$The chunks no longer have to be sorted beforehand$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'neighbour-swaps-are-slow', 'hard',
         $$A sort moves items only by swapping two neighbours. Why does it need a quadratic number of swaps on average, for distinct items in random order?$$,
         $$Swapping neighbours changes the order of just that one pair. In a random array about half of all pairs are in the wrong order, which is a quadratic number. Faster sorts move items over long distances.$$,
         'https://www.cs.odu.edu/~zeil/cs361/sum24/Public/insertion/index.html#a-speed-limit-on-adjacent-swap-sorting',
         ARRAY['lower-bounds', 'inversions']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each swap has to be undone later, when a smaller item is found$$, false),
  (1, $$Each swap has to be followed by a check of the whole array$$, false),
  (2, $$Each swap corrects at most one of the many pairs in the wrong order$$, true),
  (3, $$Each item has to be swapped with every other item at least once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'smaller-side-first', 'hard',
         $$After each partition, a quicksort calls itself on the smaller part and handles the larger part in a loop, without a new call. What does this guarantee, even with bad pivots?$$,
         $$The smaller part has at most half of the items, so the size at least halves with each nested call. This limits the memory for the stack, but bad pivots can still make the time quadratic.$$,
         'https://en.wikipedia.org/wiki/Quicksort#Optimizations',
         ARRAY['quicksort', 'space']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The running time is never more than about `n log n` steps$$, false),
  (1, $$The number of partitions is never more than about `log n`$$, false),
  (2, $$The larger part is never more than twice the smaller one$$, false),
  (3, $$The recursion is never more than about `log n` calls deep$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'first-of-equal-values', 'hard',
         $$A sorted array holds many equal values, and a binary search for that value has just landed on one of them. How do you find the first one and still take logarithmic time?$$,
         $$An earlier copy can only be to the left, and halving keeps the search fast. Stepping left item by item would take linear time if most of the array holds the same value.$$,
         'https://en.wikipedia.org/wiki/Binary_search#Procedure_for_finding_the_leftmost_element',
         ARRAY['binary-search', 'duplicates']
  FROM topics WHERE slug = 'sorting-searching'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Stop, as binary search lands on the first one by itself$$, false),
  (1, $$Go on with the left half, and remember this position$$, true),
  (2, $$Step to the left one item at a time until the value changes$$, false),
  (3, $$Go on with the right half, and remember this position$$, false)
) AS v(position, text, is_correct);
