INSERT INTO topics (slug, title, description)
VALUES ('mcp', $$Model Context Protocol (MCP)$$, $$The stateless 2026-07-28 revision: per-request version and capabilities, server/discover, multi round-trip requests, subscriptions/listen, Streamable HTTP and stdio, tools, resources, elicitation, caching, extensions and tasks, deprecations, OAuth based authorization and security principles.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-handshake-per-request-meta', 'easy',
         $$In MCP spec version 2026-07-28, how do a client and a server establish the protocol version and the client's capabilities?$$,
         $$There is no negotiation handshake any more: every request carries its protocol version (and the client capabilities) in `_meta`, and the server accepts or rejects each request independently. The `initialize` handshake belongs to the legacy revisions 2025-11-25 and earlier.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/versioning',
         ARRAY['new-in-2026-07-28', 'versioning', 'stateless', 'initialize']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Through an `initialize` request and a `notifications/initialized` notification at the start of each connection$$, false),
  (1, $$The client must call `server/discover` first, and the server remembers the result for the rest of the connection$$, false),
  (2, $$The client puts its protocol version and capabilities in the `_meta` of every request$$, true),
  (3, $$The server announces its version in an unsolicited message when the connection opens, and the client echoes it back$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'session-id-header-ignored', 'easy',
         $$In MCP spec version 2026-07-28, how should a server that supports only this revision treat an `Mcp-Session-Id` header that an older client sends?$$,
         $$Protocol-level sessions were removed from Streamable HTTP, so the server should ignore the header and neither mint nor echo session IDs. Servers that need state across calls use explicit handles passed as ordinary arguments instead.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http#earlier-streamable-http-revisions',
         ARRAY['new-in-2026-07-28', 'streamable-http', 'sessions', 'stateless']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Ignore it, and do not mint or echo session IDs$$, true),
  (1, $$Validate it and answer HTTP 404 if the session is unknown$$, false),
  (2, $$Echo it back in the response so the old client can keep its session$$, false),
  (3, $$Answer HTTP 405 Method Not Allowed, as it does for GET and DELETE requests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tools-model-controlled', 'easy',
         $$Which MCP server primitive is described as model-controlled, so the language model can discover and invoke it automatically?$$,
         $$Tools are model-controlled; the LLM decides to call them based on context and the user's prompts. Resources are application-driven and prompts are user-controlled, and elicitation is a client feature rather than a server primitive.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#user-interaction-model',
         ARRAY['tools', 'primitives']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Prompts$$, false),
  (1, $$Resources$$, false),
  (2, $$Elicitation$$, false),
  (3, $$Tools$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mrtr-retry-new-id', 'easy',
         $$In MCP spec version 2026-07-28, a client receives an `InputRequiredResult` and retries the original request. What must the JSON-RPC `id` of the retry be?$$,
         $$The retry is an independent request, so its `id` must differ from the initial request's `id`. The initial request is terminated by the interim result, and the server needs nothing but what is in the retry itself.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr#client-requirements-basic-workflow',
         ARRAY['new-in-2026-07-28', 'mrtr', 'json-rpc']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same `id`, because the retry is the same logical request$$, false),
  (1, $$A different `id` from the first request$$, true),
  (2, $$No `id` at all, because the retry is sent as a notification$$, false),
  (3, $$The key of the first entry in `inputRequests`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deprecated-roots-sampling-logging', 'easy',
         $$Which three MCP features were deprecated together in spec version 2026-07-28 (SEP-2577)?$$,
         $$Roots, Sampling and Logging are listed as Deprecated in 2026-07-28: they keep working during the deprecation window, but new implementations should not adopt them. Tools, resources, prompts, elicitation, pagination and the standard transports are not deprecated.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/deprecated',
         ARRAY['new-in-2026-07-28', 'deprecation', 'roots', 'sampling', 'logging']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Roots, sampling and logging$$, true),
  (1, $$Tools, resources and prompts$$, false),
  (2, $$Elicitation, pagination and completion$$, false),
  (3, $$The stdio, Streamable HTTP and custom transports$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tasks-moved-to-extension', 'easy',
         $$What happened to the experimental tasks feature in MCP spec version 2026-07-28?$$,
         $$Tasks were moved out of the core protocol into the official extension `io.modelcontextprotocol/tasks`. The redesign replaces the blocking `tasks/result` with polling via `tasks/get` and adds `tasks/update`, so tasks were neither kept as-is nor dropped.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/changelog',
         ARRAY['new-in-2026-07-28', 'tasks', 'extensions']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They stayed in the core protocol, still returning results through a blocking `tasks/result` call$$, false),
  (1, $$They were removed entirely, with no replacement$$, false),
  (2, $$They were merged into the sampling feature$$, false),
  (3, $$They moved into the official extension `io.modelcontextprotocol/tasks`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stdio-logs-to-stderr', 'easy',
         $$A server using the stdio transport wants to write log text. Under MCP spec version 2026-07-28, where may it write it, given that stdout is reserved for protocol messages?$$,
         $$The server may write UTF-8 log text to its standard error, which the client may capture, forward or ignore. Anything on stdout that is not a valid MCP message breaks the stream, and servers must not write JSON-RPC requests to stdout.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/stdio',
         ARRAY['stdio', 'logging', 'transports']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Standard output, as plain text lines between the JSON-RPC messages$$, false),
  (1, $$Standard error (`stderr`)$$, true),
  (2, $$Standard input, echoing the text back to the client$$, false),
  (3, $$Standard output, as JSON-RPC requests that the client must answer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-api-failure-is-error', 'easy',
         $$In MCP spec version 2026-07-28, a tools/call reaches the server but the downstream API that the tool uses fails. How should the server report this?$$,
         $$API failures are tool execution errors, reported in the result with `isError: true` so the model can see the problem and adjust. Protocol errors are for things like unknown tools and malformed requests, which the model is less likely to fix.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#error-handling',
         ARRAY['tools', 'errors', 'iserror']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As a JSON-RPC error response with code -32603$$, false),
  (1, $$By answering the HTTP POST with status 500 and no JSON-RPC body$$, false),
  (2, $$In the tool result, with `isError` set to true$$, true),
  (3, $$By closing the connection so the client reconnects and retries$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'server-discover-required', 'medium',
         $$Which statement about `server/discover` is correct in MCP spec version 2026-07-28?$$,
         $$Servers must implement `server/discover` to advertise their versions, capabilities and identity, but clients only may call it first; they can send any request directly and handle a version error. It is not an `initialize` replacement that must run once per connection.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/discover',
         ARRAY['new-in-2026-07-28', 'server-discover', 'capabilities']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Clients must call it once before any other request, in the way they used to call `initialize`$$, false),
  (1, $$Servers may omit it, because it is only an optional extension$$, false),
  (2, $$Its result stays valid for the whole connection, so clients must not call it more than once$$, false),
  (3, $$Servers must implement it; clients may call it first but need not$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mrtr-input-required-flow', 'medium',
         $$In MCP spec version 2026-07-28, how does a server ask the user for input (for example through elicitation) while it is handling a `tools/call`?$$,
         $$It returns an `InputRequiredResult` carrying `inputRequests`, and the client retries the original request with `inputResponses`. Servers must not send their own server-initiated requests any more, and the initial request is terminated rather than held open.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr',
         ARRAY['new-in-2026-07-28', 'mrtr', 'elicitation']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns an `InputRequiredResult`, and the client retries with `inputResponses`$$, true),
  (1, $$It sends its own `elicitation/create` JSON-RPC request on the SSE response stream$$, false),
  (2, $$It keeps the `tools/call` open and waits for the client to push the answer on a separate stream$$, false),
  (3, $$It returns a complete result that tells the user to start a new session with `initialize`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subscriptions-listen-notifications', 'medium',
         $$In MCP spec version 2026-07-28, how does a client receive `notifications/tools/list_changed`?$$,
         $$The client sends `subscriptions/listen` with a `notifications` filter such as `toolsListChanged: true`, and the long-lived response stream carries only the types it opted in to. This replaces `resources/subscribe` and the HTTP GET endpoint.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/subscriptions',
         ARRAY['new-in-2026-07-28', 'subscriptions', 'notifications']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By opening a standalone HTTP GET stream on the MCP endpoint and waiting for events$$, false),
  (1, $$By sending `subscriptions/listen` with `toolsListChanged: true`$$, true),
  (2, $$By sending `resources/subscribe` for the tool list$$, false),
  (3, $$By receiving it unprompted, because the server declared `listChanged`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'resource-not-found-32602', 'medium',
         $$Which JSON-RPC error code must a server return in MCP spec version 2026-07-28 when the requested resource does not exist?$$,
         $$The 2026-07-28 revision uses -32602 (Invalid Params) for a missing resource, aligning with JSON-RPC. The old -32002 comes from earlier revisions, and clients should only still accept it from older servers.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/resources#error-handling',
         ARRAY['new-in-2026-07-28', 'resources', 'errors']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$-32002$$, false),
  (1, $$-32601 (Method not found)$$, false),
  (2, $$-32602 (Invalid Params)$$, true),
  (3, $$-32603 (Internal error)$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'caching-ttlms-freshness-hint', 'medium',
         $$In MCP spec version 2026-07-28, what does the `ttlMs` field on a `tools/list` result tell the client?$$,
         $$`ttlMs` says for how many milliseconds the client may consider the result fresh, analogous to HTTP `max-age`. It is a hint, not a guarantee, and clients should not treat it as a polling interval.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/caching#time-to-live-ttl-field',
         ARRAY['new-in-2026-07-28', 'caching', 'tools']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The longest time the server will take to answer the request$$, false),
  (1, $$An interval at which the client should refetch the list automatically in the background$$, false),
  (2, $$A guarantee that the list will not change until that many milliseconds have passed$$, false),
  (3, $$For how many milliseconds the client may consider the result fresh, as a hint$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unsupported-version-error', 'medium',
         $$A client sends a request with a protocol version the server does not implement. What must the server respond with in MCP spec version 2026-07-28?$$,
         $$The server must respond with an `UnsupportedProtocolVersionError` that lists the versions it supports, and the client should retry with a mutually supported one. Silently serving another version would break per-request version declarations.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/versioning#protocol-version-negotiation',
         ARRAY['new-in-2026-07-28', 'versioning', 'errors']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An `UnsupportedProtocolVersionError` listing supported versions$$, true),
  (1, $$A normal result produced with the newest version that the server happens to support$$, false),
  (2, $$An error to an `initialize` request, then close the connection$$, false),
  (3, $$A `HeaderMismatch` error with code -32020$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'extensions-capability-map', 'medium',
         $$In MCP spec version 2026-07-28, where does a party advertise support for an optional extension such as `io.modelcontextprotocol/tasks`?$$,
         $$Extensions are advertised in the `extensions` field of the capabilities, a map from extension identifier to a settings object. If only one side supports an extension, the supporting party must fall back to core behaviour or reject the request.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/versioning#extension-negotiation',
         ARRAY['new-in-2026-07-28', 'extensions', 'capabilities']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the name and version fields of `clientInfo` or `serverInfo`$$, false),
  (1, $$In the `extensions` map of its capabilities$$, true),
  (2, $$In a special header sent with every Streamable HTTP POST$$, false),
  (3, $$As extra tools listed by `tools/list` whose names are the identifiers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'client-registration-cimd', 'medium',
         $$Dynamic Client Registration is deprecated as of MCP spec version 2026-07-28. Which mechanism do new implementations use instead for clients with no prior relationship to the authorization server?$$,
         $$Client ID Metadata Documents are the preferred approach: the client_id is an HTTPS URL that points to a JSON metadata document. Dynamic Client Registration remains only for backwards compatibility, and pre-registration is one of three mechanisms, not the only one.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/client-registration',
         ARRAY['new-in-2026-07-28', 'authorization', 'oauth', 'client-registration']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Pre-registration, which is now the only permitted mechanism$$, false),
  (1, $$Dynamic Client Registration, which stays the recommended default for all new clients$$, false),
  (2, $$Client ID Metadata Documents, where the `client_id` is an HTTPS URL to a JSON document$$, true),
  (3, $$A random `client_id` that the client invents and presents without any registration$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'log-level-per-request', 'medium',
         $$In MCP spec version 2026-07-28, how does a client ask a server to send log messages for a request?$$,
         $$The client includes `io.modelcontextprotocol/logLevel` in that request's `_meta`, and the server must not emit `notifications/message` for requests without it. The messages flow only on that request's response stream; `logging/setLevel` was removed.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/utilities/logging#per-request-log-level',
         ARRAY['new-in-2026-07-28', 'logging', '_meta']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By sending `logging/setLevel` once, which then applies to the whole connection$$, false),
  (1, $$By asking for log notifications in a `subscriptions/listen` filter$$, false),
  (2, $$By doing nothing, since servers send warning level logs by default$$, false),
  (3, $$By including `io.modelcontextprotocol/logLevel` in the request's `_meta`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'request-state-integrity', 'hard',
         $$A server returned an `InputRequiredResult` with a `requestState`, and the client's retry echoes it back. In MCP spec version 2026-07-28, what must the server do if `requestState` influences authorization, resource access or business logic?$$,
         $$The server must treat `requestState` as attacker-controlled input, protect its integrity (for example with HMAC or AEAD) and reject state that fails verification. The rule that clients must not modify it does not make it trustworthy.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/patterns/mrtr#server-requirements-basic-workflow',
         ARRAY['new-in-2026-07-28', 'mrtr', 'security', 'request-state']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Protect its integrity (HMAC or AEAD) and reject state that fails verification$$, true),
  (1, $$Trust it, because clients are forbidden to inspect or modify it$$, false),
  (2, $$Require the client to sign it with the OAuth access token before every retry$$, false),
  (3, $$Parse it on the client side first, so that obviously invalid state is dropped early$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'broken-stream-reissue-request', 'hard',
         $$In MCP spec version 2026-07-28, the SSE response stream of a Streamable HTTP request breaks before the final response arrives. What must the client do?$$,
         $$Stream resumability (`Last-Event-ID`, SSE event IDs) was removed, so the in-flight request is lost and the client must re-issue it as a new request with a new request ID. Reconnecting with the old ID or asking for a replay is no longer possible.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/changelog',
         ARRAY['new-in-2026-07-28', 'streamable-http', 'resumability']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reconnect with an HTTP GET carrying the `Last-Event-ID` header to resume the stream$$, false),
  (1, $$Re-issue the request as a new request with a new request ID$$, true),
  (2, $$Resend the same request with the same ID so the server can de-duplicate it$$, false),
  (3, $$Send `notifications/cancelled` and wait for the server to replay the result$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'header-mismatch-400', 'hard',
         $$A Streamable HTTP request in MCP spec version 2026-07-28 has an `Mcp-Name` header of `foo`, but `params.name` in the body is `bar`. What must the server do?$$,
         $$Servers must reject requests whose mirrored headers do not match the body, with HTTP 400 Bad Request and a JSON-RPC `HeaderMismatch` error (-32020). Trusting either source alone is the inconsistency that routing intermediaries could exploit.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http#server-validation',
         ARRAY['new-in-2026-07-28', 'streamable-http', 'headers', 'errors']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Execute the call using the body value and ignore the header$$, false),
  (1, $$Answer 404 Not Found with a `-32601` method not found error$$, false),
  (2, $$Reject it: HTTP 400 with a `HeaderMismatch` error (-32020)$$, true),
  (3, $$Answer 200 OK with a tool result that has `isError` set to true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stdio-legacy-probe', 'hard',
         $$A client supports both modern and legacy MCP servers over stdio. How should it find out which kind it launched, under spec version 2026-07-28?$$,
         $$It should probe with `server/discover`: a `DiscoverResult` or a recognized modern error means a modern server, while any other error or a timeout means a legacy one and the client falls back to `initialize`. The fallback must not depend on one specific error code.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/stdio#backward-compatibility',
         ARRAY['new-in-2026-07-28', 'stdio', 'backward-compatibility', 'server-discover']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Send `initialize` first and switch to per-request metadata if that fails$$, false),
  (1, $$Send `tools/list` and treat only the error code -32601 as proof of a legacy server$$, false),
  (2, $$Read the first line the server writes to `stderr` and parse a version banner$$, false),
  (3, $$Probe with `server/discover`; any non-modern error or timeout means legacy$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'url-elicitation-outcome-by-retry', 'hard',
         $$A user accepts a URL mode elicitation in MCP spec version 2026-07-28 and completes the out-of-band step. How does the flow continue?$$,
         $$The client is not directly informed of the outcome: when it retries the original request, the server decides from the echoed `requestState` (or its own state) whether the interaction finished. An `accept` response only means the user consented, and the old completion notification and `-32042` error are gone.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation#url-mode-elicitation-requests',
         ARRAY['new-in-2026-07-28', 'elicitation', 'mrtr', 'url-mode']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The client retries the original request, and the server checks the outcome$$, true),
  (1, $$The server sends `notifications/elicitation/complete` with the `elicitationId` to the client$$, false),
  (2, $$The `accept` action already means the interaction is complete, so the server proceeds without any retry$$, false),
  (3, $$The server keeps returning a `URLElicitationRequiredError` (-32042) until the step is done$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'iss-missing-reject', 'hard',
         $$An authorization server's metadata sets `authorization_response_iss_parameter_supported` to true, but the authorization response carries no `iss` parameter. What must the MCP client do under spec version 2026-07-28?$$,
         $$The client must reject the response, because the server advertised that it includes `iss` and the mix-up check (RFC 9207) cannot be done. The check must happen before the authorization code goes to any token endpoint.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization#authorization-response-validation',
         ARRAY['new-in-2026-07-28', 'authorization', 'oauth', 'mix-up', 'iss']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Proceed, relying on PKCE and the `state` parameter for protection$$, false),
  (1, $$Reject the response$$, true),
  (2, $$Fetch the issuer from the token endpoint and compare it afterwards$$, false),
  (3, $$Proceed, but compare the issuer case-insensitively on the next request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'token-passthrough-forbidden', 'hard',
         $$An MCP server must call an upstream API for the user and has just received a valid access token from the MCP client. What does the authorization security guidance of spec version 2026-07-28 require?$$,
         $$The token used at the upstream API is a separate token issued by the upstream authorization server, and the MCP server must not pass through the token it received from the client. Passing it on would break audience binding and invite confused deputy problems.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/security-considerations#access-token-privilege-restriction',
         ARRAY['authorization', 'oauth', 'token-passthrough', 'security']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Forward the client's token unchanged, as long as the upstream API belongs to the same organization$$, false),
  (1, $$Forward the client's token after verifying its signature, leaving its audience claim as it is$$, false),
  (2, $$Use a separate upstream token and never pass the client's token through$$, true),
  (3, $$Forward the client's token in a custom header so the upstream API can tell the call came via MCP$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pkce-absent-refuse', 'hard',
         $$An MCP client reads authorization server metadata in which `code_challenge_methods_supported` is absent. What must it do under spec version 2026-07-28?$$,
         $$The absent field means the authorization server does not support PKCE, and MCP clients must refuse to proceed. They also must use the `S256` challenge method when technically capable.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/security-considerations#authorization-code-protection',
         ARRAY['authorization', 'oauth', 'pkce', 'security']
  FROM topics WHERE slug = 'mcp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Proceed without PKCE, since OAuth 2.1 only recommends it for public clients$$, false),
  (1, $$Assume `S256` is supported and send a code challenge anyway$$, false),
  (2, $$Fall back to the `plain` challenge method with a longer verifier$$, false),
  (3, $$Refuse to proceed with the authorization flow$$, true)
) AS v(position, text, is_correct);
