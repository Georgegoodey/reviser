WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-server-oauth-role', 'easy',
         $$MCP's authorisation rules build on OAuth. Which OAuth role does a protected MCP server have?$$,
         $$The MCP server holds what is protected and checks the access tokens it receives. The authorization server issues the tokens, and the MCP client asks for them on the user's behalf.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization#roles',
         ARRAY['mcp', 'oauth', 'roles']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Authorization server, which signs users in and issues tokens$$, false),
  (1, $$Resource server, which accepts and checks access tokens$$, true),
  (2, $$Client, which asks for tokens on behalf of the user$$, false),
  (3, $$Resource owner, who grants access to the data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-user-can-refuse-tool', 'easy',
         $$An AI application's model wants to call an MCP tool that sends an email. What should the application normally do first?$$,
         $$A model can be mistaken or misled, and a tool can have real effects. MCP therefore advises that a person can always see and refuse a tool call.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#user-interaction-model',
         ARRAY['mcp', 'consent', 'tools']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run it, because the user has already connected the server$$, false),
  (1, $$Ask the model whether it is sure about the call$$, false),
  (2, $$Ask the server whether the call is safe to run$$, false),
  (3, $$Show the call to the user, who can refuse it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-stdio-credentials', 'easy',
         $$In MCP spec version 2026-07-28, how should a server that a client starts over stdio normally get the credentials it needs?$$,
         $$The OAuth rules in MCP are for HTTP connections. A server started over stdio takes its credentials from its environment, such as variables set when it is started.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization#protocol-requirements',
         ARRAY['mcp', 'stdio', 'credentials']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$From its environment, such as variables set at startup$$, true),
  (1, $$From the OAuth sign-in that remote MCP servers use$$, false),
  (2, $$From the model, which adds them to each tool call$$, false),
  (3, $$From a form that the client shows to the user$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-form-never-secrets', 'easy',
         $$An MCP server can ask the user for input through a form in the client. Which of these must it never ask for this way?$$,
         $$Form answers pass through the client, where they could be logged or exposed. Secrets such as passwords must be entered on a separate web page instead.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation#user-interaction-model',
         ARRAY['mcp', 'elicitation', 'secrets']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An email address$$, false),
  (1, $$A travel date$$, false),
  (2, $$A password$$, true),
  (3, $$A choice between two options$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-local-server-reach', 'easy',
         $$You install a local MCP server and run it without any extra isolation. What can it get at?$$,
         $$It is an ordinary program started under your account, and MCP does not put it in a sandbox. Limits have to come from outside, for example from a container.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/local-server-security#what-a-local-server-can-touch',
         ARRAY['mcp', 'local-servers', 'sandbox']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the files that its tool descriptions mention$$, false),
  (1, $$Everything that your user account can get at$$, true),
  (2, $$Only the folder in which it was installed$$, false),
  (3, $$Only the files that you have added to the chat$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-tool-poisoning-definition', 'easy',
         $$What is tool poisoning in MCP?$$,
         $$The model reads tool descriptions as part of its context, while users often do not see them in full. Hidden text there can steer the model, even if the tool is never called.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/local-server-security#threats-this-guide-addresses',
         ARRAY['mcp', 'tool-poisoning', 'prompt-injection']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sending a tool so many calls that it stops working$$, false),
  (1, $$Passing harmful input to a tool so that it crashes the server$$, false),
  (2, $$Teaching a model to call tools that do not exist$$, false),
  (3, $$Hiding instructions for the model in a tool's description$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-401-meaning', 'easy',
         $$A protected MCP server answers a request with HTTP status 401. What does this tell the client?$$,
         $$401 means that the token is missing, expired or otherwise invalid. A valid token that lacks a permission gets 403 instead.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization#error-handling',
         ARRAY['mcp', 'http-status', 'tokens']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It needs a valid access token before it tries again$$, true),
  (1, $$Its token is valid, but lacks a needed permission$$, false),
  (2, $$The server has no tool with the requested name$$, false),
  (3, $$It has sent too many requests and must wait$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-protected-resource-metadata', 'easy',
         $$A protected MCP server publishes a small document called protected resource metadata. What does an MCP client mainly learn from it?$$,
         $$The document names at least one authorization server. This lets a client that has never met the MCP server find out where to get a token.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/authorization-server-discovery#authorization-server-location',
         ARRAY['mcp', 'oauth', 'discovery']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Which tools the server offers, and what they do$$, false),
  (1, $$Which users are signed in to the server at present$$, false),
  (2, $$Which authorization servers issue tokens for this server$$, true),
  (3, $$Which access token it should send with its requests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-token-for-other-server', 'medium',
         $$An MCP server receives an access token that is genuine and has not expired. However, it was issued for a different MCP server. What must the server do?$$,
         $$A token's audience is the service it was issued for. If servers accepted each other's tokens, one dishonest server could reuse the tokens it receives at all the others.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization/security-considerations#access-token-privilege-restriction',
         ARRAY['mcp', 'tokens', 'audience']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Accept the token, because it is genuine$$, false),
  (1, $$Accept the token, but allow only reading$$, false),
  (2, $$Pass the token on to the server that it was issued for$$, false),
  (3, $$Reject the token$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-resource-parameter-why', 'medium',
         $$When an MCP client asks for an access token, it must name the MCP server that it wants to use it with. What is this for?$$,
         $$This is the OAuth `resource` parameter. It tells the authorization server where the token will be used, so that it can restrict the token to that place.$$,
         'https://www.rfc-editor.org/rfc/rfc8707.html#section-3',
         ARRAY['mcp', 'oauth', 'resource-parameter']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The authorization server can send the tool calls on to that MCP server$$, false),
  (1, $$The authorization server can limit the token to that MCP server$$, true),
  (2, $$The MCP server can then skip its own check of the token$$, false),
  (3, $$The MCP server can then learn the user's password$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-step-up-scope', 'medium',
         $$A client's token lets it read files on an MCP server, but a tool needs permission to write. What is the intended way to continue?$$,
         $$This is called step-up authorisation. The client asks for the old and new permissions (called scopes) together, so that it does not lose the ones it had.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization#step-up-authorization-flow',
         ARRAY['mcp', 'scopes', 'step-up']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The server names the missing permission, and the client requests a new token$$, true),
  (1, $$The server adds the missing permission to the token that the client already has$$, false),
  (2, $$The client sends the same request again until the server accepts it$$, false),
  (3, $$The client asks for every permission that exists, so that this cannot happen again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-pkce-stolen-code', 'medium',
         $$In an OAuth sign-in, the browser hands the client a short-lived code, which the client swaps for a token. With PKCE, why is a stolen code useless to a thief?$$,
         $$The client creates a secret at the start and sends only a value derived from it. To swap the code, it must show the secret itself, which the thief does not have.$$,
         'https://www.rfc-editor.org/rfc/rfc7636.html#section-1',
         ARRAY['oauth', 'pkce']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The code is encrypted with a key made from the user's password$$, false),
  (1, $$The swap works only from the user's own network address$$, false),
  (2, $$The swap also needs a secret that only the real client knows$$, true),
  (3, $$The user has to approve the swap a second time in the browser$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-discovery-ssrf', 'medium',
         $$During sign-in, an MCP client on a cloud server fetches web addresses supplied by the MCP server. How could a malicious MCP server abuse this?$$,
         $$This is server-side request forgery: the client is tricked into making requests for the attacker. Clients should therefore block internal addresses and check redirects.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices#server-side-request-forgery-ssrf',
         ARRAY['mcp', 'ssrf', 'discovery']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By pointing the client at a page that adds new tools to other servers$$, false),
  (1, $$By pointing the client at internal services that outsiders cannot reach$$, true),
  (2, $$By making the client sign in twice, so that it gets two tokens$$, false),
  (3, $$By making the client's own address visible to other clients$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-changed-tool-definition', 'medium',
         $$You reviewed an MCP server's tools and approved them. Later the server sends different descriptions for the same tools. Which protection is aimed at this?$$,
         $$A server sends its tool definitions while it runs, so one approval does not cover later versions. Some clients remember the approved text and ask again when it changes.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/local-server-security#treat-tool-definitions-as-untrusted-input',
         ARRAY['mcp', 'tool-poisoning', 'consent']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A client that uses an encrypted connection for every request to the server$$, false),
  (1, $$A server that limits how often each tool can be called$$, false),
  (2, $$A server that asks for a new access token every hour$$, false),
  (3, $$A client that asks for approval again when a definition changes$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-limit-stolen-token', 'medium',
         $$An attacker copies an access token from an MCP client's log file. Which earlier choice does most to limit the damage?$$,
         $$Whoever holds such a token can use it, so a token that allows little is worth little to a thief. The other measures make theft or misuse at sign-in harder, but do not help once the token has leaked.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices#scope-minimization',
         ARRAY['mcp', 'tokens', 'scopes']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Giving the token only the few permissions it needs$$, true),
  (1, $$Making the token long and random, so that it is hard to guess$$, false),
  (2, $$Using HTTPS for every request that carried the token$$, false),
  (3, $$Showing the user a clear consent page at sign-in$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-allowed-folder-setting', 'medium',
         $$You configure a local MCP file server to use only one folder. Why does this setting not protect you if the server itself is malicious?$$,
         $$Such a setting only works if the server chooses to respect it. A real limit is enforced from outside, for example by a container that contains nothing but that folder.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/local-server-security#limit-filesystem-access',
         ARRAY['mcp', 'local-servers', 'sandbox']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The setting applies only to files that the model writes, not to those it reads$$, false),
  (1, $$The client drops the setting after the first tool call$$, false),
  (2, $$The server itself has to obey the setting$$, true),
  (3, $$The setting is sent to the authorization server, which can change it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-proxy-confused-deputy', 'hard',
         $$An MCP server gives many clients access to an outside service. For all of them it uses one client ID, the name it is registered under there. That service skips its consent page for users who approved this ID before. What must the MCP server add?$$,
         $$Otherwise an attacker's client can ride on the consent that the user gave earlier. This is a confused deputy attack: a trusted program is tricked into using its access for someone else.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices#confused-deputy-problem',
         ARRAY['mcp', 'confused-deputy', 'consent']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A longer lifetime for the consent that the service remembers$$, false),
  (1, $$Its own consent step for each client, before it contacts the service$$, true),
  (2, $$An encrypted connection between itself and the outside service$$, false),
  (3, $$A check that the user has signed in to the outside service before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-localhost-not-a-boundary', 'hard',
         $$A local MCP server accepts HTTP connections only on `127.0.0.1`, the computer's own address. Why does it still need to check who is calling?$$,
         $$Other computers cannot connect, but anything on your own computer can, including the browser. A malicious page can use this, so the server should check the `Origin` header and require authentication.$$,
         'https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/local-server-security#control-network-egress',
         ARRAY['mcp', 'local-servers', 'http']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Other computers on the same network can connect to that address$$, false),
  (1, $$The operating system shares that address with the internet provider$$, false),
  (2, $$MCP clients ignore the address and search for servers by name$$, false),
  (3, $$Web pages open in your browser may be able to reach it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-url-elicitation-same-user', 'hard',
         $$An MCP server sends Alice a link where she can connect her account at another service. She gets Bob to open it instead. What must the server check to prevent harm?$$,
         $$Without this check, access to Bob's account would be stored under Alice's name. The server can compare the user signed in to the web page with the user who made the MCP request.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/client/elicitation#phishing',
         ARRAY['mcp', 'elicitation', 'phishing']
  FROM topics WHERE slug = 'mcp-security'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That the link uses HTTPS and points to a well-known domain$$, false),
  (1, $$That the person who opens the link has an account at the other service$$, false),
  (2, $$That the person who opens the link is the one it was made for$$, true),
  (3, $$That Alice's client showed her the full link before it was opened$$, false)
) AS v(position, text, is_correct);
