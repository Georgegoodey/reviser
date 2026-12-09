INSERT INTO topics (slug, title, description)
VALUES ('ai-llm-practices', $$AI and LLM application practices$$, $$Tokens and context windows, sampling temperature, prompting techniques (roles, examples, XML tags), tool calling and structured output, prompt caching, retrieval-augmented generation, hallucination and grounding, evaluation, OWASP LLM security risks, streaming, rate limits and retries, and cost and latency trade-offs.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'token-definition', 'easy',
         $$When an LLM API reports input and output usage in tokens, what is a token?$$,
         $$A token is the smallest unit the model processes, and it can correspond to a word, a subword, a character or even a byte. It is not a fixed-size chunk or a whole sentence, so token counts differ from word counts.$$,
         'https://platform.claude.com/docs/en/about-claude/glossary#tokens',
         ARRAY['tokens', 'basics']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One whole word, always delimited by spaces$$, false),
  (1, $$A fixed block of four bytes cut from the raw input$$, false),
  (2, $$A small unit of text that can be a word, a subword, a character or even a byte$$, true),
  (3, $$One complete sentence of the input$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'context-window-includes-output', 'easy',
         $$Which of these counts toward an LLM's context window in a single API request?$$,
         $$The context window is the model's working memory for the request, and it covers the system prompt, all messages, tool definitions and the response the model generates. It is separate from the training corpus, which the model cannot look up while answering.$$,
         'https://platform.claude.com/docs/en/build-with-claude/context-windows#how-the-context-window-works',
         ARRAY['context-window', 'tokens']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The system prompt, every message and tool definition in the request, plus the output the model generates$$, true),
  (1, $$Only the latest user message, because earlier turns are summarised separately$$, false),
  (2, $$Only the input, because generated output is tracked elsewhere and never uses the same space$$, false),
  (3, $$The model's whole training corpus, which it can look up while it answers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'temperature-lower-effect', 'easy',
         $$In text generation, what does lowering the temperature parameter do?$$,
         $$Lower temperatures make output more conservative and deterministic, favouring the most probable phrasing, while higher temperatures allow more varied and surprising choices. Even at temperature 0 the output is not guaranteed to be identical across calls.$$,
         'https://platform.claude.com/docs/en/about-claude/glossary#temperature',
         ARRAY['sampling', 'temperature']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes the model explore rare, surprising wording more often$$, false),
  (1, $$It makes outputs more conservative, sticking to the most probable phrasing$$, true),
  (2, $$It guarantees byte-identical output on every identical call$$, false),
  (3, $$It limits how many tokens the model is allowed to generate$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xml-tags-purpose', 'easy',
         $$Why is it recommended to wrap the different parts of a long prompt (instructions, context, examples, variable input) in their own XML tags?$$,
         $$Tags let the model parse a complex prompt unambiguously and reduce misinterpretation when instructions, context, examples and inputs are mixed. The guidance is to use consistent, descriptive tag names, not a fixed reserved list, and the API does not require tags.$$,
         'https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#structure-prompts-with-xml-tags',
         ARRAY['prompting', 'xml-tags', 'structure']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The API rejects any request whose prompt does not contain XML tags$$, false),
  (1, $$Tags are free, because they are not counted as input tokens$$, false),
  (2, $$Only a fixed list of reserved tag names is recognised, so every prompt must use exactly those$$, false),
  (3, $$It helps the model parse the prompt unambiguously when different kinds of content are mixed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'few-shot-examples-diverse', 'easy',
         $$When writing few-shot examples for a prompt, why should the examples be diverse rather than near-identical?$$,
         $$Diverse examples cover edge cases and vary enough that the model does not pick up unintended patterns from them. A few well-crafted examples improve accuracy and consistency, so more than one is useful.$$,
         'https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#use-examples-effectively',
         ARRAY['prompting', 'few-shot', 'examples']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Diverse examples are cheaper because the API caches each distinct example separately$$, false),
  (1, $$They cover edge cases and vary enough that the model does not pick up unintended patterns$$, true),
  (2, $$One example is always enough, so extra variety only adds tokens$$, false),
  (3, $$The API rejects prompts whose examples all share the same format$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'system-prompt-role', 'easy',
         $$What does setting a role in the system prompt, for example "You are a helpful coding assistant specializing in Python", do?$$,
         $$A role in the system prompt focuses the model's behaviour and tone for your use case, and even one sentence makes a difference. It does not grant permissions or change the model's weights.$$,
         'https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role',
         ARRAY['prompting', 'system-prompt', 'role']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It focuses the model's behaviour and tone for your use case, even when the role is one sentence$$, true),
  (1, $$It gives the model permission to run code on your servers$$, false),
  (2, $$It retrains the model permanently on Python material$$, false),
  (3, $$Nothing, because the model ignores system prompt text and only reads user messages$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rate-limit-retry-after', 'easy',
         $$A Claude API request exceeds a rate limit and the 429 response includes a `retry-after` header. What should the client do?$$,
         $$The header says how many seconds to wait, and earlier retries might fail, so the client should wait at least that long before retrying. Retrying immediately in a loop just burns requests against a limit that has not recovered.$$,
         'https://platform.claude.com/docs/en/api/rate-limits#rate-limits',
         ARRAY['rate-limits', 'retries', 'errors']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Retry immediately in a tight loop, since the limit resets after every request$$, false),
  (1, $$Treat the request as permanently failed and discard it$$, false),
  (2, $$Retry at once, because the header only reports how long the failed call took$$, false),
  (3, $$Wait at least that many seconds before retrying$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rag-definition', 'easy',
         $$In retrieval-augmented generation (RAG), what happens when a query arrives?$$,
         $$Relevant information is retrieved from an external knowledge base at runtime and passed to the model together with the original query, so the model can use information beyond its training data. The model's weights are not updated, which is what distinguishes RAG from fine-tuning.$$,
         'https://platform.claude.com/docs/en/about-claude/glossary',
         ARRAY['rag', 'retrieval']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model's weights are updated with the retrieved documents before it answers$$, false),
  (1, $$The model is fine-tuned on the whole knowledge base each time a query arrives$$, false),
  (2, $$Relevant information is retrieved from an external knowledge base and passed to the model alongside the query$$, true),
  (3, $$The model answers from its training data alone and the answer is checked against documents afterwards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hallucination-allow-unknown', 'medium',
         $$A user asks a question about a long report that might not contain the answer. Which prompting change does Anthropic recommend to reduce fabricated answers?$$,
         $$Explicitly giving the model permission to say it lacks enough information can drastically reduce false information. Telling it to always guess, or to fall back on general knowledge, pushes it toward inventing an answer instead.$$,
         'https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/reduce-hallucinations',
         ARRAY['hallucination', 'grounding', 'prompting']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tell it to fall back on its general knowledge whenever the report is silent$$, false),
  (1, $$Explicitly allow it to say it does not have enough information to answer$$, true),
  (2, $$Ask for a longer, more detailed answer so that gaps in the report get filled in$$, false),
  (3, $$Tell it to always give its single best guess so the user never receives an empty reply$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'batch-api-fit', 'medium',
         $$Which workload is the best fit for an asynchronous batch API such as the Claude Message Batches API?$$,
         $$Batch processing suits large volumes of requests where an immediate response is not required, and it trades latency for lower cost and higher throughput. Interactive uses such as voice, streamed chat or real-time agent loops need synchronous responses.$$,
         'https://platform.claude.com/docs/en/build-with-claude/batch-processing',
         ARRAY['cost', 'latency', 'batch']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Scoring a large stored set of documents overnight, where results are not needed immediately$$, true),
  (1, $$A voice assistant that must start speaking within a second of the user finishing$$, false),
  (2, $$A chat interface that streams tokens to the user as they are produced$$, false),
  (3, $$An agent loop whose next step depends on each tool result as it arrives$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'client-tool-round-trip', 'medium',
         $$With a client tool (a function you define) in the Claude Messages API, what happens when Claude decides to call it?$$,
         $$For client tools the response carries stop_reason tool_use and a tool_use block; your application runs the operation and sends the output back in a tool_result block. Only server tools run on Anthropic's infrastructure, and the model never executes your code itself.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview#how-tool-use-works',
         ARRAY['tool-calling', 'tool-use']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Claude executes your function on Anthropic's servers and returns its result in the same response$$, false),
  (1, $$The model runs the function itself during generation, so no tool_result is needed$$, false),
  (2, $$The response has stop_reason tool_use and a tool_use block, and your code runs the function and sends back a tool_result$$, true),
  (3, $$The API pauses and calls a webhook URL registered for the tool, then resumes the request automatically$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sensitive-data-mitigations', 'medium',
         $$Which approach reflects OWASP's mitigations for sensitive information disclosure in an LLM application?$$,
         $$OWASP lists sanitising or redacting sensitive content before processing and least-privilege access controls so only the user or process that needs data can reach it. Prompt-level restrictions can help but may not be honoured and can be bypassed through prompt injection, so they are not enough on their own, and clear retention and deletion policies are recommended over keeping everything.$$,
         'https://genai.owasp.org/llmrisk/llm022025-sensitive-information-disclosure/',
         ARRAY['security', 'owasp', 'privacy', 'sensitive-data']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rely solely on a system-prompt instruction telling the model not to return sensitive data$$, false),
  (1, $$Keep all prompts and responses indefinitely, unredacted, so that any leak can be audited later$$, false),
  (2, $$Give the model broad read access to every data source so that it can decide what is relevant$$, false),
  (3, $$Redact or mask sensitive content before processing, and apply least-privilege access so only whoever needs the data can reach it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cache-static-content-first', 'medium',
         $$To get prompt cache hits with the Claude API, how should you arrange a prompt that has a long fixed instruction block and a different user question on every request?$$,
         $$Caching covers a prefix in the order tools, system, messages, and a hit needs that prefix to be identical, so static content goes first with the breakpoint at its end. A block that changes every request, such as a question or timestamp, must come after the breakpoint or the cache is invalidated.$$,
         'https://platform.claude.com/docs/en/build-with-claude/prompt-caching',
         ARRAY['prompt-caching', 'cost', 'latency']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Put the user's question first so that the model reads it before the static content$$, false),
  (1, $$Put the static content first and place the cache breakpoint at its end, so the varying question comes after the cached prefix$$, true),
  (2, $$Place the cache breakpoint on the user's question, since it is the part most worth reusing$$, false),
  (3, $$Start the system prompt with the current timestamp so that each cached entry stays fresh$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'evals-volume-over-quality', 'medium',
         $$When you must trade off, what does Anthropic's guidance on designing evals say is generally better?$$,
         $$The guidance is to prioritise volume over quality: more questions with slightly lower-signal automated grading beat fewer questions that are hand-graded to high quality. It also says to mirror your real task distribution and factor in edge cases.$$,
         'https://platform.claude.com/docs/en/test-and-evaluate/develop-tests',
         ARRAY['evaluation', 'evals', 'testing']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Fewer questions, each hand-graded to a high standard, beat a large automated set$$, false),
  (1, $$Eval inputs should exclude unusual edge cases so that scores stay comparable between runs$$, false),
  (2, $$Skip automated grading altogether and rely on a developer's overall impression of the outputs$$, false),
  (3, $$More questions with slightly lower-signal automated grading beat fewer questions with high-quality hand grading$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'improper-output-handling', 'medium',
         $$An application inserts LLM-generated text into a web page and into SQL queries. What does OWASP recommend for handling that output?$$,
         $$Improper output handling arises when model output reaches downstream systems unchecked, enabling XSS, SQL injection or code execution. Treat the model like any other user: validate output, encode it for its context, and use parameterized queries.$$,
         'https://genai.owasp.org/llmrisk/llm052025-improper-output-handling/',
         ARRAY['security', 'owasp', 'output-handling']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Treat it like untrusted user input: encode it for where it lands, such as HTML, and use parameterized queries for SQL$$, true),
  (1, $$Trust it because your own system produced it, and validate only the user's original input$$, false),
  (2, $$Trust it when the system prompt tells the model to emit only safe text$$, false),
  (3, $$Let it through raw, because a well-aligned model never emits markup or SQL that could be harmful$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'indirect-prompt-injection', 'medium',
         $$What distinguishes indirect prompt injection from direct prompt injection?$$,
         $$In indirect injection the model ingests external content, such as web pages or files, that contains instructions which alter its behaviour. Direct injection comes from the user's own input, and either kind can be deliberate or accidental.$$,
         'https://genai.owasp.org/llmrisk/llm01-prompt-injection/',
         ARRAY['security', 'owasp', 'prompt-injection']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The attacker changes the model's weights during training$$, false),
  (1, $$It is always accidental, whereas direct injection is always deliberate$$, false),
  (2, $$The malicious instructions arrive in external content the model ingests, such as a web page or file, not in the user's own prompt$$, true),
  (3, $$It only works against models that have been fine-tuned$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rag-embeddings-plus-bm25', 'medium',
         $$In a RAG retrieval pipeline, why is a lexical method such as BM25 often used alongside embeddings?$$,
         $$Embeddings capture meaning but can miss crucial exact matches, such as a specific error code, which lexical matching finds. Anthropic's article says combining embeddings with BM25 retrieves the most applicable chunks more accurately, and its contextual-retrieval experiments cut top-20 retrieval failures by 49%, or 67% with reranking.$$,
         'https://www.anthropic.com/engineering/contextual-retrieval',
         ARRAY['rag', 'embeddings', 'retrieval', 'chunking']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$BM25 supplies the semantic understanding of paraphrases that embeddings lack$$, false),
  (1, $$Embeddings capture meaning but can miss exact matches such as a specific error code, which lexical matching finds$$, true),
  (2, $$BM25 removes the need to split documents into chunks$$, false),
  (3, $$Embeddings can only index one document at a time, so BM25 covers the rest$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rag-finetune-not-injection-fix', 'hard',
         $$A team says "we use RAG and fine-tuning, so prompt injection is solved". What does OWASP LLM01 say about this?$$,
         $$OWASP states that research shows RAG and fine-tuning do not fully mitigate prompt injection, because they improve relevance and accuracy rather than prevent injection. Layered controls such as least privilege, output validation and human approval for high-risk actions are still needed.$$,
         'https://genai.owasp.org/llmrisk/llm01-prompt-injection/',
         ARRAY['security', 'owasp', 'prompt-injection', 'rag']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Fine-tuning removes the risk, but RAG does not$$, false),
  (1, $$RAG removes direct injection, leaving only indirect injection to handle$$, false),
  (2, $$They fully mitigate it, provided the system prompt forbids changing the core instructions$$, false),
  (3, $$They do not fully mitigate it, so layered controls such as least privilege and human approval are still needed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'excessive-agency-complete-mediation', 'hard',
         $$An LLM agent can call a "delete record" tool. According to OWASP's guidance on excessive agency, where should authorization for that action be enforced?$$,
         $$OWASP calls this complete mediation: authorization is enforced in downstream systems, validating every request against security policy, rather than by asking the LLM whether an action is allowed. Logging and rate limiting can limit damage but do not prevent excessive agency.$$,
         'https://genai.owasp.org/llmrisk/llm062025-excessive-agency/',
         ARRAY['security', 'owasp', 'excessive-agency', 'agents']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the downstream system, which validates every request against policy, not by asking the LLM whether the action is allowed$$, true),
  (1, $$In the system prompt, by telling the model to delete only records the user owns$$, false),
  (2, $$In the model, by having it answer a yes or no self-check before each call$$, false),
  (3, $$Nowhere extra, because logging, monitoring and rate limiting are enough to prevent excessive agency$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'system-prompt-not-a-secret', 'hard',
         $$A developer puts a database connection string in the system prompt and instructs the model never to reveal it. What does OWASP's guidance on system prompt leakage say?$$,
         $$OWASP says sensitive data such as credentials should not be in the system prompt, which should not be considered a secret or used as a security control. Behaviour that matters for security must be enforced by systems outside the LLM, because prompt injection can defeat instructions.$$,
         'https://genai.owasp.org/llmrisk/llm072025-system-prompt-leakage/',
         ARRAY['security', 'owasp', 'system-prompt', 'secrets']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is acceptable, provided the instruction forbidding disclosure is worded firmly, because models reliably obey such rules$$, false),
  (1, $$It is acceptable if the string is Base64-encoded first, since the model cannot decode it$$, false),
  (2, $$It is wrong: secrets do not belong in a system prompt, which is neither secret nor a security control$$, true),
  (3, $$It is acceptable in a private deployment, since prompt injection can only alter user-supplied text$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'streaming-error-after-200', 'hard',
         $$A Claude Messages API request with `stream: true` has already returned HTTP 200 and started sending events. Which statement about errors is correct?$$,
         $$An error can occur after the 200 response, in which case the API sends an error event in the stream (for example overloaded_error), so ordinary HTTP status handling will not see it. The SDK does not retry an error in a stream, so your code must handle it.$$,
         'https://platform.claude.com/docs/en/api/handle-errors#handle-an-error-in-a-stream',
         ARRAY['streaming', 'errors', 'retries']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Once HTTP 200 has been returned no further error can occur, and the stream always ends with message_stop$$, false),
  (1, $$The API can still send an error event in the stream, such as overloaded_error, which HTTP status handling will not catch$$, true),
  (2, $$The SDK automatically retries any error in a stream and restarts it from the beginning$$, false),
  (3, $$A mid-stream failure replaces the earlier 200 with an HTTP 529 status$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'itpm-counts-uncached-input', 'hard',
         $$For the Claude API's input-tokens-per-minute (ITPM) rate limits, which tokens count toward the limit?$$,
         $$ITPM limits are cache-aware: input_tokens (after the last breakpoint) and cache_creation_input_tokens count, but cache_read_input_tokens do not. That is why prompt caching can raise effective throughput without raising the limit.$$,
         'https://platform.claude.com/docs/en/api/rate-limits#cache-aware-itpm',
         ARRAY['rate-limits', 'prompt-caching', 'throughput']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All input tokens including those read from the cache, so caching never raises effective throughput$$, false),
  (1, $$Only output tokens, because input is limited by request count alone$$, false),
  (2, $$Only tokens read from the cache, while newly written tokens are free$$, false),
  (3, $$Uncached input tokens and tokens written to the cache, but not tokens read from the cache$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spend-cap-429-no-retry', 'hard',
         $$A Claude Messages API call returns 429 `rate_limit_error` with `error.details.error_code` set to `enforced_spend_limit_reached` and no `retry-after` header. How should the client handle it?$$,
         $$This 429 means the organization hit its spend cap, so retrying, including the SDK's automatic retries, fails until access resumes or the limit is raised. Surface the problem and stop retrying, unlike an ordinary rate limit where backoff works.$$,
         'https://platform.claude.com/docs/en/api/rate-limits#reaching-your-spend-cap',
         ARRAY['rate-limits', 'retries', 'cost', 'errors']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Retry with exponential backoff indefinitely, since the limit clears within seconds like any other 429$$, false),
  (1, $$Wait 60 seconds and retry, which is the fixed reset time for every 429$$, false),
  (2, $$Stop retrying and surface the problem, because it keeps failing until access resumes or the limit is raised$$, true),
  (3, $$Split the request into smaller ones so that the spend limit counts less$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'api-citations-vs-prompted-quotes', 'hard',
         $$Why are the Claude API's built-in citations (enabled on document blocks) more reliable than simply asking the model in the prompt to quote its sources?$$,
         $$The API parses citations into a standard format and extracts cited_text directly, so citations are guaranteed to contain valid pointers to the provided documents. They ground answers in supplied sources but do not make hallucination impossible, and they cannot be combined with structured outputs.$$,
         'https://platform.claude.com/docs/en/build-with-claude/citations',
         ARRAY['grounding', 'citations', 'hallucination']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The API parses citations and extracts cited_text itself, so the pointers into the provided documents are guaranteed valid$$, true),
  (1, $$Citations let the model draw on knowledge beyond the supplied documents$$, false),
  (2, $$They make the rest of the answer immune to hallucination$$, false),
  (3, $$They can be combined with structured outputs to get a guaranteed JSON schema as well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'json-outputs-vs-strict-tool-use', 'hard',
         $$In the Claude API, how do JSON outputs (`output_config.format`) differ from strict tool use (`strict: true`)?$$,
         $$JSON outputs control what Claude says, giving a structured final response, while strict tool use validates how Claude calls your functions. Both use constrained decoding, so schema violations need no retries, and forcing a tool call is done with tool_choice, not strict.$$,
         'https://platform.claude.com/docs/en/build-with-claude/structured-outputs',
         ARRAY['structured-output', 'tool-calling', 'json-schema']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both only check the schema after generation, so you must retry whenever a response violates it$$, false),
  (1, $$JSON outputs shape Claude's final response, while strict tool use guarantees tool-call inputs match the tool's schema$$, true),
  (2, $$JSON outputs validate tool names and inputs, while strict tool use shapes the final answer$$, false),
  (3, $$Setting strict: true forces Claude to call a tool on every turn$$, false)
) AS v(position, text, is_correct);
