WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'update-index-not-model', 'easy',
         $$An assistant must answer from company documents that change every week. Why does retrieval suit this?$$,
         $$The facts live in the index, outside the model, so a new document can be used as soon as it is indexed. Putting the same facts into the model itself would need another round of training.$$,
         'https://docs.aws.amazon.com/prescriptive-guidance/latest/retrieval-augmented-generation-options/rag-vs-fine-tuning.html',
         ARRAY['basics', 'fine-tuning']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each search teaches the model what it found$$, false),
  (1, $$The model then needs no instructions about how to answer$$, false),
  (2, $$New text can be indexed without retraining the model$$, true),
  (3, $$Every answer that uses retrieved text is certain to be correct$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chunk-overlap', 'easy',
         $$Documents are cut into chunks of a fixed size before they are indexed. Why let neighbouring chunks share a little text?$$,
         $$A fixed cut can fall in the middle of an idea and leave half of it in each chunk. With some overlap, the text around the cut appears together in at least one chunk, at the cost of storing a little more.$$,
         'https://learn.microsoft.com/en-us/azure/search/vector-search-how-to-chunk-documents#content-overlap-considerations',
         ARRAY['chunking']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The index becomes smaller, so that each search takes less time$$, false),
  (1, $$Text near a cut is more likely to stay together in one chunk$$, true),
  (2, $$Each chunk can then be embedded with a different embedding model$$, false),
  (3, $$A search can then never return two chunks from the same document$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-embedding-model', 'easy',
         $$The documents were embedded with one model, and user questions are now embedded with a different, unrelated model. What goes wrong?$$,
         $$Each embedding model places meanings in its own space, so positions from two models cannot be compared. After a change of model, the documents have to be embedded again.$$,
         'https://aistudio.google.com/docs/embeddings#migration',
         ARRAY['embeddings']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, if both models know the same language$$, false),
  (1, $$Closeness between the vectors no longer shows similar meaning$$, true),
  (2, $$Only speed suffers, because the vectors must first be translated$$, false),
  (3, $$Only long documents are affected, because short ones have no vector$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reranker-role', 'easy',
         $$A first search returns 100 passages. What does a reranker then do?$$,
         $$The first search is fast but rough. The reranker is slower and more accurate, so it is used only on this short list, and the best few passages go to the model.$$,
         'https://www.sbert.net/examples/sentence_transformer/applications/retrieve_rerank/README.html#re-ranker-cross-encoder',
         ARRAY['reranking']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It searches the whole collection again with different words$$, false),
  (1, $$It joins the passages into one summary for the model to read$$, false),
  (2, $$It scores each passage against the question and reorders them$$, true),
  (3, $$It removes the passages that the user is not allowed to see$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recall-at-k', 'easy',
         $$What does recall@10 measure for a search?$$,
         $$Recall asks how much of what should be found was found. The share of the 10 results that are relevant is a different measure, precision@10.$$,
         'https://weaviate.io/blog/retrieval-evaluation-metrics#recall',
         ARRAY['evaluation', 'recall']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The share of all relevant passages that are in the top 10$$, true),
  (1, $$The share of the top 10 passages that are relevant$$, false),
  (2, $$How often the first of the 10 results is the best one$$, false),
  (3, $$The average position of the relevant passages in the list$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'approximate-search-tradeoff', 'easy',
         $$What does an approximate nearest-neighbour index give up in order to search millions of vectors quickly?$$,
         $$It compares the query with only some of the vectors, so it can miss a close one. Comparing the query with every vector finds the true nearest ones, but takes longer as the collection grows.$$,
         'https://github.com/pgvector/pgvector#indexing',
         ARRAY['vector-index']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The ability to return more than one result$$, false),
  (1, $$The guarantee of finding the true nearest vectors$$, true),
  (2, $$The link between a vector and the text it came from$$, false),
  (3, $$The ability to compare vectors that have many dimensions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-corpus-no-retrieval', 'easy',
         $$The only source is a 20-page handbook that fits easily in the model's context window. What is the simplest workable design?$$,
         $$With so little text, the model can be given all of it, and no search can miss the right page. Retrieval becomes worthwhile when the material is too large or too costly to send each time.$$,
         'https://www.anthropic.com/research/contextual-retrieval#a-note-on-simply-using-a-longer-prompt',
         ARRAY['long-context', 'design']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Cut it into chunks and search a vector index$$, false),
  (1, $$Train a new model on the handbook$$, false),
  (2, $$Rely on what the model already knows$$, false),
  (3, $$Put the whole handbook in the prompt$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chunk-too-broad', 'medium',
         $$Each chunk is a whole chapter that covers many subjects. What tends to go wrong in vector search?$$,
         $$One vector has to stand for everything in the chunk, so any single detail counts for little. Smaller chunks with one subject each are easier to match, as long as they still make sense alone.$$,
         'https://www.pinecone.io/learn/chunking-strategies/#Embedding-short-and-long-content',
         ARRAY['chunking', 'embeddings']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The search gets slower, because there are more chunks to compare$$, false),
  (1, $$All chapters get the same vector, so results come back at random$$, false),
  (2, $$The chapters match only questions that are equally long$$, false),
  (3, $$A question about one detail matches its chapter only weakly$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chunk-lost-context', 'medium',
         $$A chunk says "It closed two factories in the spring." The company is named only at the start of the report. What helps a search for that company to find this chunk?$$,
         $$Cut out of the report, the chunk no longer says who "it" is. A line such as "From the annual report of Acme" puts the missing context back, for both keyword and vector search.$$,
         'https://www.anthropic.com/research/contextual-retrieval#introducing-contextual-retrieval',
         ARRAY['chunking', 'context']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Cut the chunk into smaller pieces$$, false),
  (1, $$Tell the model in the prompt to guess the company from the chunk$$, false),
  (2, $$Add a line naming the company to the chunk before indexing$$, true),
  (3, $$Store the similarity scores with a larger number of decimals$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rewrite-follow-up-question', 'medium',
         $$In a chat about a laptop, the user asks "How heavy is it?" Why rewrite this message before searching?$$,
         $$The search sees only the text it is given. Rewriting the message as "How heavy is the X200 laptop?" makes it understandable outside the conversation.$$,
         'https://arxiv.org/html/2004.14652#S1',
         ARRAY['query-rewriting', 'conversation']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A search needs at least five words in order to run$$, false),
  (1, $$The rewriting teaches the embedding model a new product$$, false),
  (2, $$A question has to be turned into a statement to be embedded$$, false),
  (3, $$On its own, it does not say what "it" is$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'style-needs-fine-tuning', 'medium',
         $$An assistant has the right facts but does not keep to the firm's writing style, even with instructions and several examples in the prompt. Which change is aimed at this problem?$$,
         $$Retrieval supplies facts that the model lacks. Fine-tuning changes how the model behaves, such as its tone or format, which is what is missing here.$$,
         'https://developers.openai.com/api/docs/guides/optimizing-llm-accuracy#llm-optimization-context',
         ARRAY['fine-tuning', 'design']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Fine-tuning on examples of the style$$, true),
  (1, $$Adding more factual documents to the index$$, false),
  (2, $$Retrieving more passages for each question$$, false),
  (3, $$Switching from keyword search to vector search$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deleted-source-still-quoted', 'medium',
         $$A policy was deleted from the file store last month, but the assistant still quotes it. What is the most likely cause?$$,
         $$The index is a separate copy, so a change in the source does not reach it by itself. Each update has to handle deleted and changed files as well as new ones.$$,
         'https://docs.aws.amazon.com/bedrock/latest/userguide/kb-data-source-sync-ingest.html#kb-data-source-sync-ingest-resync',
         ARRAY['freshness', 'index']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its chunks are still in the search index$$, true),
  (1, $$The model learned it from an earlier question$$, false),
  (2, $$The reranker puts older passages first$$, false),
  (3, $$The embedding of a deleted file can never be removed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'permissions-in-search', 'medium',
         $$Some documents may be read only by certain staff. Where should a RAG system apply that limit?$$,
         $$Text that is never retrieved for a user cannot leak into that user's answer. A model that has the text in its prompt may reveal it whatever it was told.$$,
         'https://learn.microsoft.com/en-us/azure/search/search-security-trimming-for-azure-search#about-the-security-filter-pattern',
         ARRAY['access-control', 'metadata-filters']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the prompt, by telling the model which passages are secret$$, false),
  (1, $$After the answer, by asking the model whether it revealed a secret$$, false),
  (2, $$In the search, so that the model never receives forbidden text$$, true),
  (3, $$In the ranking, by giving secret passages a lower score$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'locate-the-failure', 'medium',
         $$An answer is wrong. You look at the passages that the model was given, and the correct answer is stated there clearly. What should you work on first?$$,
         $$Retrieval did its job, so the mistake was made afterwards. If the right passage had been missing, no prompt could have repaired it, and the search would be the place to look.$$,
         'https://developers.openai.com/api/docs/guides/optimizing-llm-accuracy#retrieval-augmented-generation-rag',
         ARRAY['evaluation', 'debugging']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How documents are cut into chunks before indexing$$, false),
  (1, $$Which embedding model turns the questions into vectors$$, false),
  (2, $$How often new and changed documents are indexed$$, false),
  (3, $$How the model uses the passages, such as the prompt$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'citation-must-support-claim', 'medium',
         $$Every sentence of an answer cites a passage that really exists in the collection. What still has to be checked?$$,
         $$A citation can point to a real passage that says something else or only part of the claim. Citations make checking possible, but they do not replace it.$$,
         'https://arxiv.org/html/2304.09848#S2.SS4',
         ARRAY['citations', 'grounding']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether each passage supports the sentence that cites it$$, true),
  (1, $$Nothing: a real passage is enough to prove the sentence$$, false),
  (2, $$Whether each passage uses the same words as the sentence$$, false),
  (3, $$Whether every passage that was retrieved has been cited$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multi-hop-search', 'hard',
         $$"In which year was the university founded that this book's author attended?" The facts are spread over several pages. Why does one search with this question often fail?$$,
         $$The page about the university does not mention the book or its author. The system must first find the author, then the university, and only then can it search for the founding year.$$,
         'https://arxiv.org/html/2212.10509#S1',
         ARRAY['multi-hop', 'query-rewriting']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$What to search for next depends on facts not yet found$$, true),
  (1, $$A question with two parts is too long to be embedded$$, false),
  (2, $$A model can use only one retrieved passage per answer$$, false),
  (3, $$Pages about people and places need separate indexes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'filter-after-search', 'hard',
         $$A vector search takes the 10 nearest passages and then drops those from other departments. Why can it return almost nothing, although the user's own department has many relevant passages?$$,
         $$The filter only sees the 10 passages that were already chosen, and it cannot bring in others. Applying the condition before or during the search lets all 10 places go to allowed passages.$$,
         'https://qdrant.tech/documentation/search-design/vector-search-filtering/#filter-during-the-search-not-before-or-after',
         ARRAY['metadata-filters', 'vector-index']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The filter changes the vectors, so that they no longer match the query$$, false),
  (1, $$Other departments can fill the 10 places before the filter runs$$, true),
  (2, $$The nearest passages to a query always come from one department$$, false),
  (3, $$The filter lowers the scores of passages from the user's department$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'near-miss-passages', 'hard',
         $$The prompt holds the right passage and one extra passage. Which kind of extra passage is most likely to lead the model to a wrong answer?$$,
         $$A passage that looks relevant offers believable but wrong details, and a retriever tends to rank such passages high. Clearly unrelated text is easier to ignore, so retrieving more passages is not always better.$$,
         'https://arxiv.org/html/2401.14887#S5.SS1',
         ARRAY['irrelevant-context', 'precision']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One on a subject that has nothing to do with the question$$, false),
  (1, $$One on the same subject that does not contain the answer$$, true),
  (2, $$One that gives the right answer in different words$$, false),
  (3, $$One that is an exact copy of the right passage$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'faithful-but-incorrect', 'hard',
         $$An answer agrees fully with the retrieved passage, but the passage is out of date and wrong. How does the answer score on faithfulness (agreement with the retrieved text) and on correctness?$$,
         $$Faithfulness compares the answer only with the text the model was given, not with the real world. This is why both are measured, and why the quality of the documents matters.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/ai-ml/guide/rag/rag-llm-evaluation-phase#groundedness-and-correctness',
         ARRAY['evaluation', 'grounding']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Low on faithfulness, high on correctness$$, false),
  (1, $$Low on both faithfulness and correctness$$, false),
  (2, $$High on both faithfulness and correctness$$, false),
  (3, $$High on faithfulness, low on correctness$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hypothetical-answer-search', 'hard',
         $$Instead of embedding the user's question, a system embeds an answer that a model made up, and searches with that. Why can this work even if the made-up answer has wrong details?$$,
         $$A short question and a passage that answers it can look quite different. A made-up answer has the form and vocabulary of a real one, so its vector lands near real passages, and the final answer is then based on those.$$,
         'https://arxiv.org/html/2212.10496#S3.SS2',
         ARRAY['query-rewriting', 'embeddings']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It looks more like the wanted passages than the question does$$, true),
  (1, $$Its wrong details are corrected before the search is run$$, false),
  (2, $$It is stored in the index, so that the next search can find it$$, false),
  (3, $$Its wrong details push away passages that contain mistakes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-recall-not-relevance', 'hard',
         $$An approximate index returns 99% of the passages that an exact vector search would return, yet users say that the results are off the subject. Where is the problem most likely to be?$$,
         $$The 99% says only that the index is a good copy of exact search. An exact search would return nearly the same poor results, so making the index more accurate cannot help much.$$,
         'https://qdrant.tech/documentation/tutorials-search-engineering/ann-recall/#the-retrieval-evaluation-stack',
         ARRAY['evaluation', 'vector-index']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the index, because the missing 1% holds the best passages$$, false),
  (1, $$In the index, because approximate search returns random passages$$, false),
  (2, $$In the embeddings or the chunks, not in the index$$, true),
  (3, $$In the users' judgement, as 99% is relevant$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fuse-ranks-not-scores', 'hard',
         $$A keyword search and a vector search each return a list with scores. Why do many systems merge the lists by position (rank) and not by adding up the scores?$$,
         $$A keyword score may be 25 where a similarity score lies between 0 and 1, so the larger kind would decide the result. Positions mean the same in both lists.$$,
         'https://learn.microsoft.com/en-us/azure/search/hybrid-search-ranking#scores-in-hybrid-search-results',
         ARRAY['hybrid-search', 'rank-fusion']
  FROM topics WHERE slug = 'retrieval-augmented-generation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keyword search does not produce scores$$, false),
  (1, $$The two kinds of score are on different scales$$, true),
  (2, $$Positions show by how much one result beats the next$$, false),
  (3, $$Scores can be added only if both lists hold the same passages$$, false)
) AS v(position, text, is_correct);
