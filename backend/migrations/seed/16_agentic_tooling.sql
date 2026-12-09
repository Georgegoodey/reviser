INSERT INTO topics (slug, title, category, description)
VALUES ('agentic-tooling', $$Agentic tooling: building tools and extensions$$, 'AI and agents', $$Designing agent-friendly tools, building and testing MCP servers, extending agents with the Agent SDK and Claude Code (hooks, skills, subagents, plugins, permissions), evaluating tools, tracing agent runs with OpenTelemetry and implementing tools safely.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-namespace-by-service', 'easy',
         $$Your agent is connected to several MCP servers, and more than one of them exposes a tool that searches (for example Asana and Jira). Which naming approach does Anthropic's "Writing effective tools for agents" recommend?$$,
         $$Grouping related tools under shared prefixes, by service and optionally by resource, sets clear boundaries when many tools are available. Identical or numbered names leave the agent guessing which `search` it is calling.$$,
         'https://www.anthropic.com/engineering/writing-tools-for-agents',
         ARRAY['tool-design', 'naming']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give every server's tool the same name, `search`, so the agent learns one consistent pattern and calls each the same way$$, false),
  (1, $$Number the tools in the order the servers were added, as in `search_1` and `search_2`$$, false),
  (2, $$Prefix each tool with its service, such as `asana_search` and `jira_search`$$, true),
  (3, $$Use short abbreviations of the service name, such as `a_s` and `j_s`, to keep tool names cheap in tokens$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-response-format-enum', 'easy',
         $$A tool returns Slack messages. Some callers need only the message content, while others need IDs to chain follow-up calls. Which design does "Writing effective tools for agents" suggest?$$,
         $$A `response_format` enum lets the agent trade tokens for detail: `concise` returns only the essential content and `detailed` includes the IDs needed for follow-up calls. In the article's Slack example the concise form used about a third of the tokens of the detailed one.$$,
         'https://www.anthropic.com/engineering/writing-tools-for-agents',
         ARRAY['tool-design', 'token-efficiency']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add a `response_format` enum, such as `concise` and `detailed`, so the agent requests IDs only when needed$$, true),
  (1, $$Always return the detailed form, so that no field is ever missing and the agent never needs a second call$$, false),
  (2, $$Always return the concise form, because agents never need technical identifiers to chain later calls$$, false),
  (3, $$Return the raw API response unchanged and let the agent ignore the fields it does not need$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-error-actionable', 'easy',
         $$A tool receives a `start_date` argument in the wrong format. Which error response best follows the guidance on helpful error messages in "Writing effective tools for agents"?$$,
         $$Error messages should be specific and actionable and should show correctly formatted input, so the agent can fix the call and retry. Opaque error codes and raw tracebacks give it nothing to act on.$$,
         'https://www.anthropic.com/engineering/writing-tools-for-agents',
         ARRAY['tool-design', 'errors']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Error 4003`, with a pointer to the API changelog for the full list of error codes$$, false),
  (1, $$The full stack trace from the date parser, so the agent can see exactly where parsing failed$$, false),
  (2, $$An empty result list, so the agent concludes that nothing matched the requested date range$$, false),
  (3, $$A message that says what is wrong and shows a fix, such as "start_date must be YYYY-MM-DD, e.g. 2025-08-08"$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bloated-tool-sets-failure-mode', 'easy',
         $$In Anthropic's "Effective context engineering for AI agents", which problem with an agent's tools is called one of the most common failure modes?$$,
         $$The article warns against bloated tool sets that cover too much functionality or leave it unclear which tool applies. Its test is that if a human engineer cannot say which tool fits a situation, an agent cannot be expected to do better.$$,
         'https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents',
         ARRAY['tool-design', 'context']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tool results that are too short for the model to read reliably when it decides what to do next$$, false),
  (1, $$Bloated tool sets that cover too much or leave it unclear which tool applies$$, true),
  (2, $$Giving each tool a namespace prefix, which hides what the tool does from the model$$, false),
  (3, $$Declaring tool inputs with JSON Schema instead of free text, which the model cannot follow$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inspector-npx-three-clients', 'easy',
         $$Which statement about the MCP Inspector, the reference tool for testing and debugging MCP servers, is correct?$$,
         $$The Inspector runs with `npx @modelcontextprotocol/inspector` followed by the command that launches the server, and it ships a web client, a scriptable `--cli` client and a terminal `--tui` client. Remote servers can be reached with `--server-url`, but they are not required.$$,
         'https://modelcontextprotocol.io/docs/tools/inspector',
         ARRAY['mcp', 'testing']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is a browser-only tool with no scriptable command-line mode, so it cannot be used in CI or shell pipelines$$, false),
  (1, $$It can connect only to servers that are already deployed behind an HTTP URL, not to local stdio servers$$, false),
  (2, $$It runs via `npx` with the server's launch command as arguments, and has web, CLI and TUI clients$$, true),
  (3, $$The server must be published to a registry before the Inspector can list its tools$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sdk-setting-sources-default', 'easy',
         $$According to the Claude Code docs for the Agent SDK, what does `query()` load from the filesystem when `settingSources` is left out of the options?$$,
         $$Omitting `settingSources` is equivalent to `["user", "project", "local"]`, so an SDK agent picks up the same CLAUDE.md files, skills, agents, commands, hooks and permissions as the CLI. Pass `settingSources: []` to run without them.$$,
         'https://code.claude.com/docs/en/agent-sdk/claude-code-features#control-filesystem-settings-with-settingsources',
         ARRAY['claude-agent-sdk', 'settings']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The user, project and local settings, including their CLAUDE.md files, skills, agents and commands$$, true),
  (1, $$Nothing at all: the SDK reads no filesystem settings until each source is opted in explicitly with a list$$, false),
  (2, $$Only the project's `.claude/` directory, since user and local settings are reserved for the interactive CLI$$, false),
  (3, $$Only user-level settings from `~/.claude/`, to keep runs reproducible across different projects$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'plugin-package-for-second-repo', 'easy',
         $$A skill, a subagent and a hook work well in one repository, and a second repository now needs the same setup. Which Claude Code mechanism packages them as one installable unit?$$,
         $$Plugins are the packaging layer: one unit that can bundle skills, hooks, subagents and MCP servers, and can be distributed through a marketplace. A longer CLAUDE.md only carries instructions, and an output style only sets how responses look.$$,
         'https://code.claude.com/docs/en/features-overview#build-your-setup-over-time',
         ARRAY['claude-code', 'plugins', 'extensions']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A dynamic workflow, which is a script that runs the three pieces together in the background$$, false),
  (1, $$An output style that describes how the three pieces should behave in every response$$, false),
  (2, $$A longer CLAUDE.md that documents the three pieces and how they fit together$$, false),
  (3, $$A plugin, which bundles skills, hooks, subagents and MCP servers into one installable unit$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eval-tasks-realistic-multistep', 'easy',
         $$According to "Writing effective tools for agents", which kind of evaluation task best stress-tests a new set of tools?$$,
         $$The article favours realistic tasks, grounded in real data and services, that may need many tool calls, each paired with a verifiable outcome. It warns against simple one-shot lookups, verifiers so strict they reject correct answers, and over-specified tool-call sequences.$$,
         'https://www.anthropic.com/engineering/writing-tools-for-agents',
         ARRAY['evaluation', 'tool-design']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A single simple lookup against a minimal sandbox with mock data, so that failures are easy to diagnose$$, false),
  (1, $$A realistic multi-step task on real data and services, with a verifiable outcome$$, true),
  (2, $$A task whose verifier accepts only the exact wording of the expected final answer$$, false),
  (3, $$A task that prescribes the exact sequence of tool calls the agent must make, to keep runs comparable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sdk-tool-handler-throws', 'medium',
         $$In the Claude Agent SDK, a custom tool handler running in the in-process MCP server throws an uncaught exception. What happens?$$,
         $$A handler error does not stop the agent loop: the server turns the exception into an error result that Claude can react to. Catching the error and returning `isError: true` lets you write a more useful message than the raw exception text.$$,
         'https://code.claude.com/docs/en/agent-sdk/custom-tools#handle-errors',
         ARRAY['claude-agent-sdk', 'custom-tools', 'errors']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `query()` call aborts with the exception, and no further messages are produced for that run$$, false),
  (1, $$The tool call is dropped silently, so Claude never sees a result and has to guess what happened$$, false),
  (2, $$The SDK sends Claude an error result with the raw exception message, and the loop continues$$, true),
  (3, $$The tool is removed from the in-process server for the remainder of the session$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sdk-readonly-hint-not-enforced', 'medium',
         $$You register an Agent SDK custom tool with the annotation `readOnlyHint: true`, but its handler actually writes a file to disk. What does the SDK do?$$,
         $$The docs state that annotations are metadata, not enforcement, and that they should be kept accurate to the handler. The hint is used, for example, to let Claude call read-only tools in parallel, so a wrong hint is a bug in your tool.$$,
         'https://code.claude.com/docs/en/agent-sdk/custom-tools#add-tool-annotations',
         ARRAY['claude-agent-sdk', 'custom-tools', 'annotations']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing: annotations are metadata, not enforcement, so the write succeeds$$, true),
  (1, $$It blocks the write at runtime and returns an error result to Claude$$, false),
  (2, $$It rejects the tool when the server is created, because the hint contradicts the handler$$, false),
  (3, $$It runs the handler in a read-only sandbox so that the hint becomes true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hook-exit-code-1-non-blocking', 'medium',
         $$A `PreToolUse` command hook meant to veto dangerous Bash commands crashes with exit code 1 because of a bug. In current Claude Code, what happens to the tool call?$$,
         $$Exit 0 is success, exit 2 is a blocking error, and any other code is a non-blocking error, so a crashed guard fails open. Set `onFailure: "block"` on the handler if the guard must fail closed.$$,
         'https://code.claude.com/docs/en/hooks',
         ARRAY['claude-code', 'hooks', 'safety']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is blocked, because Claude Code treats any non-zero exit code from a `PreToolUse` hook as a veto$$, false),
  (1, $$It proceeds: exit code 2 is the blocking code, and other non-zero codes are non-blocking errors$$, true),
  (2, $$Claude Code reruns the hook until it exits with 0 or 2, then applies that result$$, false),
  (3, $$Claude Code asks the user to approve the call, because the hook outcome is unknown$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sdk-subagent-only-prompt-passes', 'medium',
         $$The main agent has found an error message and delegates the fix to a subagent defined with `AgentDefinition` (not a fork). How does the subagent learn the error text?$$,
         $$Unless it is a fork, a subagent starts with a fresh context, and the only content passed from parent to subagent is the Agent tool's prompt string. File paths, error messages and decisions must therefore go into that prompt.$$,
         'https://code.claude.com/docs/en/agent-sdk/subagents#what-subagents-inherit',
         ARRAY['claude-agent-sdk', 'subagents', 'context']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It inherits the parent's conversation history automatically, since subagents continue the same session$$, false),
  (1, $$It reads the parent's tool results, which are shared with every subagent that the parent spawns$$, false),
  (2, $$It inherits the parent's system prompt, which includes the latest findings$$, false),
  (3, $$Only through the prompt string in the Agent tool call, so the details must be written into it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'skill-disable-model-invocation', 'medium',
         $$You write a `/deploy` skill with real side effects and want it to run only when a person types `/deploy`. Which SKILL.md frontmatter setting does that?$$,
         $$`disable-model-invocation: true` means only the user can invoke the skill, and its description is kept out of Claude's context. `user-invocable: false` is the opposite: it hides the skill from the `/` menu so that only Claude can invoke it.$$,
         'https://code.claude.com/docs/en/skills#control-who-invokes-a-skill',
         ARRAY['claude-code', 'skills', 'safety']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`user-invocable: false`, which keeps the skill out of the `/` menu$$, false),
  (1, $$`context: fork`, which runs the skill in an isolated subagent$$, false),
  (2, $$`disable-model-invocation: true`$$, true),
  (3, $$`allowed-tools:` left empty, so that nothing is pre-approved$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-structured-content-text-copy', 'medium',
         $$In MCP spec revision 2026-07-28, a tool result includes `structuredContent`. What does the specification say the server SHOULD also do for backwards compatibility?$$,
         $$For clients that only read `content`, the serialized JSON should also appear in a text content block. If the tool declares an `outputSchema`, the server MUST return structured results that conform to it.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#structured-content',
         ARRAY['mcp', 'structured-output']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Also return the serialized JSON in a TextContent block, for older clients$$, true),
  (1, $$Set `isError` to true so that older clients know to look for the data somewhere else$$, false),
  (2, $$Repeat the tool's `outputSchema` inside the result so clients can validate it$$, false),
  (3, $$Return the same data again as an embedded resource with a `file://` URI$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'owasp-parameterize-model-output', 'medium',
         $$A tool builds a SQL query from filter text produced by the model. Which mitigation does OWASP's guidance on improper output handling (LLM05:2025) call for?$$,
         $$OWASP says to treat the model as an untrusted user, validate its output before it reaches backend functions, and use parameterized queries or prepared statements for database operations that involve model output. Asking the model to behave is no substitute.$$,
         'https://genai.owasp.org/llmrisk/llm052025-improper-output-handling/',
         ARRAY['safety', 'owasp', 'validation']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add a line to the tool description telling the model never to emit SQL keywords or comments$$, false),
  (1, $$Use parameterized queries or prepared statements, treating the model as an untrusted user$$, true),
  (2, $$Rely on the model's built-in refusals to prevent harmful query text from being produced$$, false),
  (3, $$Run the model text as it is whenever the request came from a signed-in user$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'otel-tool-call-args-opt-in', 'medium',
         $$In the OpenTelemetry GenAI conventions for the `execute_tool` span, what is the requirement level of `gen_ai.tool.call.arguments` and `gen_ai.tool.call.result`?$$,
         $$Both are Opt-In and are marked as possibly containing sensitive information, so instrumentation should not record tool inputs and outputs unless the user enables it. These conventions have Development status, so details may change.$$,
         'https://github.com/open-telemetry/semantic-conventions-genai/blob/main/docs/gen-ai/execute-tool.md',
         ARRAY['observability', 'opentelemetry']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Required, because every `execute_tool` span must show what the tool did$$, false),
  (1, $$Conditionally required, recorded only when the tool call fails or returns an error$$, false),
  (2, $$Recommended by default, and always redacted by the instrumentation before export$$, false),
  (3, $$Opt-In, and marked as possibly containing sensitive information in the conventions$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eval-redundant-calls-pagination', 'medium',
         $$Reading eval transcripts, you see an agent making many redundant calls to the same tool. According to "Writing effective tools for agents", what does that pattern suggest you adjust?$$,
         $$The article reads many redundant calls as a hint to tune the tool's pagination or token limits. Many invalid-parameter errors, by contrast, point to unclear descriptions or missing examples.$$,
         'https://www.anthropic.com/engineering/writing-tools-for-agents',
         ARRAY['evaluation', 'tool-design', 'token-efficiency']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The parameter names, by switching `user_id` back to the shorter, more general name `user`$$, false),
  (1, $$The response encoding, by switching from Markdown to XML for every tool result$$, false),
  (2, $$The tool's pagination, filtering or truncation defaults and its token limits$$, true),
  (3, $$The namespace, by moving the prefix to a suffix on every tool name$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sdk-hook-callback-throws-fails-open', 'hard',
         $$In the Claude Agent SDK, a `PreToolUse` callback registered as a security guard throws an exception. By default, what happens to the tool call?$$,
         $$On most events a throwing or invalid callback lets the action go ahead and surfaces a `hook_callback_failed` informational message, so a crashing guard fails open. Setting `onFailure: "block"` on the matcher (newer SDK versions) makes a failed callback block the action.$$,
         'https://code.claude.com/docs/en/agent-sdk/hooks#block-the-action-when-a-callback-fails',
         ARRAY['claude-agent-sdk', 'hooks', 'safety']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It continues into the normal permission flow, so the guard fails open$$, true),
  (1, $$It is denied automatically, because a guard that cannot run must fail closed$$, false),
  (2, $$The whole `query()` call fails with an error before any tool runs$$, false),
  (3, $$The SDK retries the callback until it returns a decision$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sdk-allowed-tools-bypass-permissions', 'hard',
         $$An Agent SDK app sets `allowed_tools=["Read"]` together with `permission_mode="bypassPermissions"`. Can Claude's calls to `Bash` and `Edit` run?$$,
         $$`allowed_tools` only pre-approves the tools it lists; it does not constrain `bypassPermissions`, which approves calls to unlisted tools too. To block specific tools in that mode, use `disallowed_tools`, deny rules or a hook, which are evaluated first.$$,
         'https://code.claude.com/docs/en/agent-sdk/permissions#allow-and-deny-rules',
         ARRAY['claude-agent-sdk', 'permissions', 'safety']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because `allowed_tools` is a strict whitelist and every unlisted tool is blocked in all modes$$, false),
  (1, $$Yes: `allowed_tools` only pre-approves, and bypass mode approves unlisted tools as well$$, true),
  (2, $$Only after each call is confirmed through the `canUseTool` callback$$, false),
  (3, $$Yes for `Edit`, but not for `Bash`, because shell commands always need an explicit allow rule$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'otel-invoke-workflow-vs-agent', 'hard',
         $$In the OpenTelemetry GenAI agent span conventions, which `gen_ai.operation.name` fits an entrypoint whose control flow is defined by application code, such as a LangGraph `StateGraph`, rather than by an LLM choosing tool calls?$$,
         $$`invoke_agent` is for an LLM driving control flow through tool calls, whereas `invoke_workflow` is for control flow defined by the application. `plan` is reserved for planning or task decomposition, and `create_agent` records agent creation. These agent spans are marked as Development.$$,
         'https://github.com/open-telemetry/semantic-conventions-genai/blob/main/docs/gen-ai/gen-ai-agent-spans.md',
         ARRAY['observability', 'opentelemetry', 'agents']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`invoke_agent`, the operation for an LLM that drives control flow through tool calls$$, false),
  (1, $$`create_agent`, the operation recorded when an agent is built$$, false),
  (2, $$`plan`, the operation for planning or task decomposition$$, false),
  (3, $$`invoke_workflow`, for control flow that the application itself defines$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'otel-mcp-trace-context-in-meta', 'hard',
         $$How do the OpenTelemetry MCP semantic conventions carry trace context from an MCP client to an MCP server?$$,
         $$Instrumentation injects `traceparent`, `tracestate` and `baggage` into the request's `params._meta` object, and the receiver extracts them as the remote parent. This MCP context is independent of any transport context, such as HTTP headers. These conventions have Development status, so details may change.$$,
         'https://github.com/open-telemetry/semantic-conventions-genai/blob/main/docs/gen-ai/mcp.md',
         ARRAY['observability', 'opentelemetry', 'mcp']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only through the `traceparent` HTTP header, so servers using the stdio transport cannot be traced$$, false),
  (1, $$As an extra `trace` field added to every tool's `arguments`, which the server strips before running it$$, false),
  (2, $$As `traceparent`, `tracestate` and `baggage` in the request's `params._meta`, whatever the transport$$, true),
  (3, $$Through a dedicated `notifications/trace` message that the client sends before each request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-tools-list-varies-by-authorization', 'hard',
         $$In MCP spec revision 2026-07-28, which of these may change the set of tools a server returns from `tools/list`?$$,
         $$The set MUST NOT vary per connection or as a side effect of other requests, but it MAY vary by the authorization presented on the request, because credentials are per-request input. Changes over time are announced through the list-changed notification.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#capabilities',
         ARRAY['mcp', 'security', 'tool-design']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The authorization presented on the request, such as the scopes the caller was granted$$, true),
  (1, $$The name of the client application, so that each client product gets its own tool set$$, false),
  (2, $$An earlier `tools/call` on the same connection that unlocks additional tools for later listings$$, false),
  (3, $$Anything the server decides on the fly for one particular connection, provided it later sends a list-changed notification$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-stateful-tools-explicit-handle', 'hard',
         $$MCP spec revision 2026-07-28 has no protocol-level session. What does the specification's guidance suggest for a server that must keep state, such as a shopping cart, across tool calls?$$,
         $$The non-normative guidance is to return an explicit handle from a creation tool (for example `create_basket`) and accept it as an argument on later calls, validating authorization on every call for authenticated servers. Implicit per-connection state cannot be relied on.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#stateful-tools',
         ARRAY['mcp', 'tool-design', 'state']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By keying the cart to the connection and looking it up implicitly on every call, as in a classic session$$, false),
  (1, $$By returning an explicit handle from a creation tool and taking it as an argument on later calls$$, true),
  (2, $$By storing the cart under the value of the `Mcp-Session-Id` header sent on every request$$, false),
  (3, $$By putting the cart in a cookie that the client replays on each `tools/call`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mcp-aggregator-tool-name-collision', 'hard',
         $$A proxy aggregates two MCP servers that both expose a tool named `search`. What does MCP spec revision 2026-07-28 say about handling the collision?$$,
         $$Tool name uniqueness is scoped to a single server, so aggregators can meet collisions and SHOULD disambiguate, for example by prefixing names with a server identifier. The server's self-reported `serverInfo.name` is not guaranteed unique and SHOULD NOT be relied on, and tool names SHOULD be treated as case-sensitive.$$,
         'https://modelcontextprotocol.io/specification/2026-07-28/server/tools#tool-names',
         ARRAY['mcp', 'naming', 'tool-design']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It should drop the second tool, because the spec requires tool names to be unique across all servers$$, false),
  (1, $$It should prefix names with `serverInfo.name`, which the spec guarantees is unique across servers$$, false),
  (2, $$It should treat names as case-insensitive and keep whichever tool was registered first$$, false),
  (3, $$It should disambiguate, for example with a server identifier prefix; `serverInfo.name` is not unique$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'owasp-complete-mediation-downstream', 'hard',
         $$An agent tool acts for individual users against a document store. Which approach follows OWASP's "complete mediation" guidance on excessive agency (LLM06:2025)?$$,
         $$OWASP advises enforcing authorization in downstream systems instead of relying on the LLM to decide whether an action is allowed, and executing in the user's context with narrowly scoped credentials. Prompts and descriptions are not access controls.$$,
         'https://genai.owasp.org/llmrisk/llm062025-excessive-agency/',
         ARRAY['safety', 'owasp', 'permissions']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tell the model in the tool description which documents the current user is allowed to open$$, false),
  (1, $$List the user's permissions in the system prompt, and instruct the model to respect them strictly$$, false),
  (2, $$Enforce it in the downstream system, using the user's own narrowly scoped credentials$$, true),
  (3, $$Add a second LLM call that reviews every tool call before it runs and rejects risky ones$$, false)
) AS v(position, text, is_correct);
