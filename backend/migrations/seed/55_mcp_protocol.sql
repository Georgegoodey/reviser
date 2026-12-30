WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-problem-solved', 'easy',
         $$What problem does the Model Context Protocol (MCP) mainly solve?$$,
         $$MCP is a shared standard between AI applications and outside systems. A tool or data source can be offered once and then used by any application that supports MCP.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/getting-started/intro',
         ARRAY['mcp', 'purpose']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Getting models from different companies to give the same answer to the same question$$, false),
  (1, $$Needing a custom connector between each AI application and each outside system$$, true),
  (2, $$Fitting long conversations into a model's limited context$$, false),
  (3, $$Training a model to call tools without showing it examples$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-one-client-per-server', 'easy',
         $$An AI application (the MCP host) connects to three MCP servers. How many MCP clients does it create?$$,
         $$The host makes a separate client for each server. Each client talks to exactly one server, which keeps the servers apart from each other.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture#participants',
         ARRAY['mcp', 'host-client-server']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One, which all three servers share$$, false),
  (1, $$One for each tool that the servers offer$$, false),
  (2, $$None, because the model connects to the servers directly$$, false),
  (3, $$Three, one for each server$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-notification-no-reply', 'easy',
         $$MCP messages follow JSON-RPC. How does a notification differ from a request?$$,
         $$A request carries an id so that its response can be matched to it. A notification is a one-way message, so it has no id and the receiver must not answer it.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic#notifications',
         ARRAY['mcp', 'json-rpc']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has no id, and the receiver must not reply to it$$, true),
  (1, $$It has an id, and the receiver may reply to it later$$, false),
  (2, $$It is always sent by the server, and never by the client$$, false),
  (3, $$It reports an error, where a request reports a success$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-match-replies-by-id', 'medium',
         $$An MCP client sends several requests over one connection, and the replies come back in a different order. How does it know which reply belongs to which request?$$,
         $$Each response must repeat the id of its request. For the same reason, a client must not reuse an id while a request with that id is still waiting for its response.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic#responses',
         ARRAY['mcp', 'json-rpc']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each reply names the method that was called$$, false),
  (1, $$It cannot know, so it must send one request at a time$$, false),
  (2, $$Each reply repeats the id of its request$$, true),
  (3, $$Each reply repeats the full text of its request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-choose-streamable-http', 'medium',
         $$A company wants to run one MCP server that many employees' applications use over the network. Which standard transport fits?$$,
         $$With stdio, the client starts the server as its own child process on the same machine. With Streamable HTTP, the server runs independently and can serve many clients.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture#transport-layer',
         ARRAY['mcp', 'transports']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$stdio, because many clients on different machines can share one server process$$, false),
  (1, $$Streamable HTTP, because the server runs on its own and serves many clients$$, true),
  (2, $$stdio, because it encrypts messages before they cross the network$$, false),
  (3, $$Streamable HTTP, because stdio servers cannot offer tools, only resources and prompts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-pagination-cursor', 'medium',
         $$An MCP server returns one page of its tool list together with a cursor for the next page. How should the client treat the cursor?$$,
         $$The cursor means something only to the server, which also decides the page size. A client that reads or changes it may break when the server changes its format.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/pagination#implementation-guidelines',
         ARRAY['mcp', 'pagination']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As an opaque value that it sends back unchanged$$, true),
  (1, $$As a page number that it can increase by one$$, false),
  (2, $$As a count of the tools that are still to come$$, false),
  (3, $$As encoded data that it decodes to find the page size$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-host-keeps-conversation', 'medium',
         $$An MCP server would give better results if it could read the user's whole conversation. What does MCP's design say about this?$$,
         $$A design principle of MCP is that servers cannot read the whole conversation or see into other servers. The host holds the conversation and enforces these limits.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/architecture#design-principles',
         ARRAY['mcp', 'host-client-server', 'isolation']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every connected server receives the whole conversation with each request$$, false),
  (1, $$Servers may read it, as long as they do not change it$$, false),
  (2, $$Servers pass it to one another, so that all of them stay up to date$$, false),
  (3, $$The host keeps the conversation and passes on only what the server needs$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-stateless-any-instance', 'hard',
         $$In MCP spec version 2026-07-28, each request contains all the information needed to process it. What does this allow a busy remote server to do?$$,
         $$No request depends on what an earlier one set up, so any copy of the server can handle it. Data that must outlast a request is named by an explicit identifier that the client sends.$$,
         'https://modelcontextprotocol.io/seps/2575-stateless-mcp#stateless-first-by-default',
         ARRAY['mcp', 'stateless', 'scaling']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Check a client's access token on its first request only, and trust the later ones$$, false),
  (1, $$Spread one client's requests over many machines without tying it to one of them$$, true),
  (2, $$Remember a client's capabilities, so that later requests can leave them out$$, false),
  (3, $$Recognise which conversation a request belongs to by its network connection$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-undeclared-capability', 'hard',
         $$In MCP spec version 2026-07-28, a server must ask the user a question to finish a request. This request does not declare that the client supports such questions, but an earlier one did. What should the server do?$$,
         $$Capabilities are declared on every request, and a server must not rely on earlier requests. It must not use a capability that the current request leaves out.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic#_meta',
         ARRAY['mcp', 'capabilities', 'stateless']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Ask the question, because the earlier request declared support$$, false),
  (1, $$Ask the question, and let the client ignore it if it must$$, false),
  (2, $$Return an error that names the missing capability$$, true),
  (3, $$Wait until the client sends a request that declares support$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-progress-overall-limit', 'hard',
         $$An MCP client restarts its timeout whenever the server reports progress on a request. Why should it still keep an overall time limit?$$,
         $$Progress suggests that work is going on, so extending the timeout is allowed. A maximum still protects the client from a server that misbehaves.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/cancellation#timeouts',
         ARRAY['mcp', 'progress', 'timeouts']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A faulty server could keep reporting progress and never finish$$, true),
  (1, $$Progress messages are sent only after the work has finished$$, false),
  (2, $$The client has to answer each progress message before the next one is sent$$, false),
  (3, $$Each progress message starts the work again from the beginning$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-late-reply-after-cancel', 'hard',
         $$An MCP client cancels a request over stdio, but the normal result arrives a moment later. What should the client do?$$,
         $$The server may have finished before the cancellation reached it, or may be unable to stop this kind of work. In both cases, the client should ignore the late result.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/cancellation#behavior-requirements',
         ARRAY['mcp', 'cancellation']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Close the connection, because the server broke the protocol$$, false),
  (1, $$Cancel again, because the first cancellation was lost$$, false),
  (2, $$Use the result as normal, because the server refused to cancel$$, false),
  (3, $$Ignore the result, because the messages may have crossed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-cancel-by-transport', 'hard',
         $$In MCP spec version 2026-07-28, a client cancels a Streamable HTTP request by closing its response stream. Over stdio, it must send a cancellation message instead. Why?$$,
         $$Over HTTP each request has its own response, so closing it is unambiguous. All stdio messages share one pair of streams, so the client has to say which request it means.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/stdio#cancellation',
         ARRAY['mcp', 'cancellation', 'transports']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Over stdio, a server cannot notice that the client has closed its input stream$$, false),
  (1, $$Over HTTP, a request has no id that a cancellation could refer to$$, false),
  (2, $$Over stdio, all requests share one channel, so none has a stream to close$$, true),
  (3, $$Over HTTP, a server finishes every request before it replies$$, false)
) AS v(position, text, is_correct);
