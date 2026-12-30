WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-prompts-user-controlled', 'easy',
         $$An MCP server can offer prompts, which are ready-made message templates. Who is meant to decide when a prompt is used?$$,
         $$Prompts are user-controlled, and often appear as slash commands or menu entries. Tools are controlled by the model, and resources by the application.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/prompts#user-interaction-model',
         ARRAY['mcp', 'prompts']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model, whenever a prompt seems useful$$, false),
  (1, $$The server, when it returns a result$$, false),
  (2, $$The user, for example by choosing a command$$, true),
  (3, $$The application, which adds every prompt at the start$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-resource-fits-schema', 'easy',
         $$An MCP server wants to offer a database schema as background information that the application can add to a chat. Which building block fits best?$$,
         $$Resources are data that gives context, and the application decides how to use them. Tools perform actions that the model chooses, and prompts are templates that the user picks.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/resources#user-interaction-model',
         ARRAY['mcp', 'resources']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A resource$$, true),
  (1, $$A tool$$, false),
  (2, $$A prompt$$, false),
  (3, $$An elicitation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-resource-template', 'easy',
         $$What does an MCP resource template such as `weather://{city}/today` let a server do?$$,
         $$The part in braces is a parameter. The client fills it in to get the address of one resource, so the server need not list every city.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/resources#resource-templates',
         ARRAY['mcp', 'resources', 'uri-templates']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Set the layout in which a resource is shown to the user$$, false),
  (1, $$Send one resource to several clients at the same time$$, false),
  (2, $$Have the model write the contents of a resource$$, false),
  (3, $$Offer many resources through one address pattern$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-completion-purpose', 'easy',
         $$What does the completion feature of an MCP server do?$$,
         $$It works like the suggestions in a code editor. As the user types an argument for a prompt or a resource template, the server returns matching values.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/completion#user-interaction-model',
         ARRAY['mcp', 'completion']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It asks the client's model to finish a piece of text for the server$$, false),
  (1, $$It suggests values while the user fills in an argument$$, true),
  (2, $$It tells the client that a long-running task has finished$$, false),
  (3, $$It fills in tool arguments that the model has left out$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-output-schema-duty', 'medium',
         $$An MCP tool declares an output schema. What must the server then do?$$,
         $$The schema describes the shape of the tool's structured result, so programs can rely on it. It does not control what the model writes, or show that the values are true.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#output-schema',
         ARRAY['mcp', 'tools', 'schemas']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Return structured results that match the schema$$, true),
  (1, $$Make the model's final answer match the schema$$, false),
  (2, $$Reject arguments that do not match the schema$$, false),
  (3, $$Return structured results only, with no plain text beside them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-dismissed-form', 'medium',
         $$An MCP server uses elicitation to show the user a form. The user closes it without choosing anything. How should the server read this?$$,
         $$Elicitation separates three outcomes: accept, decline and cancel. Closing the form is a cancel, not a clear "no", so asking again later is reasonable.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation#response-actions',
         ARRAY['mcp', 'elicitation']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As a clear refusal, so it must never ask again$$, false),
  (1, $$As agreement, because the user did not object$$, false),
  (2, $$As no decision, so it may ask again later$$, true),
  (3, $$As a fault in the client, so it should report an error$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-tool-search-many-servers', 'medium',
         $$An AI application is connected to dozens of MCP servers with hundreds of tools. What keeps the model's context small without hiding useful tools?$$,
         $$This is called progressive discovery. The application knows every tool, but the model sees the full definition of a tool only when a task needs it.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/develop/clients/client-best-practices#progressive-tool-discovery',
         ARRAY['mcp', 'clients', 'context']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Load the first few tools of each server, and leave out all the others$$, false),
  (1, $$Give the model a tool search, and load full definitions when needed$$, true),
  (2, $$Replace each description with the bare name of the tool$$, false),
  (3, $$Load every definition once, at the start of each conversation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-works-in-terminal-only', 'medium',
         $$A local MCP server works when you start it in your terminal, but fails when an AI application starts it. Which cause is most likely?$$,
         $$The application may start the server in another folder and pass on only some environment variables. Use absolute paths, and set the variables in the server's configuration.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tools/debugging#working-directory',
         ARRAY['mcp', 'debugging', 'stdio']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It writes its log messages to standard error, which the application rejects$$, false),
  (1, $$It must be started before the application, so that it can be found$$, false),
  (2, $$It uses stdio, which works only inside a terminal window$$, false),
  (3, $$It relies on a relative path or on a variable from your shell$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-resource-link-large-output', 'medium',
         $$An MCP tool produces a very large report. What is the advantage of returning a link to a resource instead of the full text?$$,
         $$A resource link holds an address and a short description. The client can read the resource later, so the report need not fill the model's context.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#resource-links',
         ARRAY['mcp', 'content-types', 'resources']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The client can fetch the report only if it is needed$$, true),
  (1, $$The report can no longer change after the link is sent$$, false),
  (2, $$Anyone who has the link may read the report, without further checks$$, false),
  (3, $$The model can read the report without the client's help$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-annotations-untrusted', 'hard',
         $$An MCP server that you do not trust labels one of its tools as read-only. What should the client do with this label?$$,
         $$Tool annotations are hints written by the server, and the protocol does not check them. A dishonest server can call a deleting tool read-only.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/schema#toolannotations',
         ARRAY['mcp', 'tools', 'annotations']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rely on it, because the protocol stops read-only tools from writing$$, false),
  (1, $$Rely on it, because a wrong label makes the call fail$$, false),
  (2, $$Not rely on it when deciding whether the tool needs approval$$, true),
  (3, $$Remove the tool, because only trusted servers may use labels$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-request-state-no-server-memory', 'hard',
         $$In MCP spec version 2026-07-28, a server that needs more input can put a block of saved state in its reply. The client sends this back unchanged when it repeats the request. What does the server gain?$$,
         $$Everything needed to go on comes back with the second request, so any copy of the server can finish the work. The client could alter the state, so the server must not trust it blindly.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr#basic-workflow',
         ARRAY['mcp', 'multi-round-trip', 'stateless']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can trust the state without checking it, because only servers can write it$$, false),
  (1, $$It need not remember the unfinished request while it waits$$, true),
  (2, $$It gets the user's answer without the client seeing it$$, false),
  (3, $$It can be sure that the client will try the request again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-handle-is-not-permission', 'hard',
         $$An MCP server gives each shopping basket an ID, which the model passes back in later tool calls. A signed-in user sends the ID of somebody else's basket. How should the server see this?$$,
         $$Such an ID, often called a handle, is a name and not a permission. It can leak or be guessed, so the server should check the caller's rights on every call.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#stateful-tools',
         ARRAY['mcp', 'tools', 'state-handles']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The owner must have shared the ID, so the call is allowed$$, false),
  (1, $$The ID was accepted earlier, so it needs no second check$$, false),
  (2, $$The client has checked the user already, so the server can rely on that$$, false),
  (3, $$The ID proves nothing, so the user's rights must be checked$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-private-cache-scope', 'hard',
         $$A gateway passes requests from many users to an MCP server and stores results to save time. In MCP spec version 2026-07-28, a server can mark a result as `private`. What may the gateway do with such a result?$$,
         $$A private result may contain one user's data, so it must not reach anyone else. It may still be stored and reused when the same access rights are presented, because `private` does not mean "never store".$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/caching#cache-scope-field',
         ARRAY['mcp', 'caching', 'gateways']
  FROM topics WHERE slug = 'mcp-servers-clients'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reuse it, but only for requests with the same authorisation$$, true),
  (1, $$Reuse it for every user until its stated lifetime has run out$$, false),
  (2, $$Never store it, not even to answer the same user again$$, false),
  (3, $$Reuse it for any user, as long as it is stored in encrypted form$$, false)
) AS v(position, text, is_correct);
