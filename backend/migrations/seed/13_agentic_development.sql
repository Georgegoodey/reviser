INSERT INTO topics (slug, title, description)
VALUES ('agentic-development', $$Agentic development$$, $$Workflows versus agents, the tool-use loop, designing tools and tool descriptions, context management and subagents, orchestration patterns, permissions and human-in-the-loop, stopping limits, evaluating agents, prompt injection and least privilege, idempotent tool calls, and project instruction files for coding agents.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'workflow-vs-agent', 'easy',
         $$In Anthropic's "Building effective agents" terminology, what separates a workflow from an agent?$$,
         $$In a workflow, LLMs and tools are orchestrated along code paths that are predefined; in an agent, the LLM dynamically directs its own process and tool use. Workflows do use LLMs and tools, and agents can still pause for human input.$$,
         'https://www.anthropic.com/engineering/building-effective-agents',
         ARRAY['agents', 'workflows', 'fundamentals']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Workflows never call tools, and only agents are allowed to use tools$$, false),
  (1, $$Workflows run along predefined code paths, while in an agent the LLM directs its own process and tool use$$, true),
  (2, $$Workflows combine several models, while an agent is always a single model call$$, false),
  (3, $$Workflows need a human to approve every single step they take, while agents run end to end with no human involvement at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'start-with-simplest-solution', 'easy',
         $$What does Anthropic recommend as the starting point when building an application on top of an LLM?$$,
         $$Anthropic advises finding the simplest solution possible and adding complexity only when needed, since agentic systems trade latency and cost for performance. Often one optimised LLM call with retrieval and in-context examples is enough, so starting with heavy frameworks or full autonomy is the wrong default.$$,
         'https://www.anthropic.com/engineering/building-effective-agents',
         ARRAY['agents', 'simplicity', 'fundamentals']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Adopt a multi-agent framework first, so that the architecture can scale as the product grows later$$, false),
  (1, $$Build a fully autonomous agent first, and only add restrictions on its behaviour once it has misbehaved$$, false),
  (2, $$Assemble the largest possible tool set up front and prune it later$$, false),
  (3, $$Use the simplest solution that works, often one optimised LLM call, and add complexity only when needed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'client-tool-runs-in-your-app', 'easy',
         $$In the Claude API, when Claude decides to call a tool that you defined yourself (a client tool), what actually runs the tool's code?$$,
         $$The model never runs anything itself: it emits a structured tool_use request, your application runs the operation and sends the output back in a tool_result block. Claude only sees your schema, never your implementation.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/how-tool-use-works',
         ARRAY['tool-use', 'agent-loop', 'api']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Your application, which then returns the output in a tool_result block$$, true),
  (1, $$Anthropic's servers, which run it and put the result in the same response$$, false),
  (2, $$Claude itself, which executes the function from the source code you registered$$, false),
  (3, $$A sandbox that the API creates for every tool definition on its own$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stop-reason-tool-use', 'easy',
         $$In a manual tool-use loop with the Claude API, which `stop_reason` tells your code to run the requested tools and send the results back?$$,
         $$The loop continues while `stop_reason` is `tool_use` and exits on any other value, such as `end_turn` (a final answer), `max_tokens` or `stop_sequence`. Those other values mean Claude has finished or stopped for another reason your code must handle.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/how-tool-use-works',
         ARRAY['tool-use', 'agent-loop', 'api']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`end_turn`$$, false),
  (1, $$`max_tokens`$$, false),
  (2, $$`tool_use`$$, true),
  (3, $$`stop_sequence`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-result-matches-tool-use-id', 'easy',
         $$When your code returns a `tool_result` block to the Claude API, which field links it to the tool call it answers?$$,
         $$`tool_use_id` holds the `id` of the `tool_use` block that the result answers, which is how results are matched up. A single assistant message can contain several tool calls, so neither the message nor the tool name identifies one call.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls',
         ARRAY['tool-use', 'api', 'tool-results']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The name of the tool, copied unchanged from the tool_use block that it answers$$, false),
  (1, $$`tool_use_id`, set to the `id` of the matching `tool_use` block$$, true),
  (2, $$The position of the tool inside the `tools` array of the original request$$, false),
  (3, $$The id of the assistant message that contained the tool call in the history$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'claude-md-fresh-session', 'easy',
         $$In Claude Code, why do you put persistent project instructions in a CLAUDE.md file?$$,
         $$Each Claude Code session begins with a fresh context window, and CLAUDE.md files are loaded into every session, so the instructions carry across sessions. Nothing is retrained and nothing needs a manual command to load.$$,
         'https://code.claude.com/docs/en/memory',
         ARRAY['claude-md', 'guidance-files', 'context']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sessions start with a fresh context window, and CLAUDE.md is loaded into each one so the instructions carry over$$, true),
  (1, $$Claude Code keeps the full transcript of earlier sessions in memory, and CLAUDE.md only makes searching it faster$$, false),
  (2, $$CLAUDE.md is applied only when you explicitly run a slash command that loads it into the session$$, false),
  (3, $$CLAUDE.md updates the model's weights so the instructions become permanent$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'detailed-tool-descriptions', 'easy',
         $$According to the Claude API docs on defining tools, which factor is by far the most important for tool performance?$$,
         $$The docs call extremely detailed descriptions the most important factor: what the tool does, when to use it and when not to, what each parameter means, and any caveats. Terse descriptions are given as the poor example, and the docs recommend consolidating related operations and returning only high-signal fields.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/define-tools',
         ARRAY['tools', 'tool-descriptions', 'api']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A separate tool for every single action that the underlying API happens to offer$$, false),
  (1, $$Keeping every description to one short phrase so that fewer tokens are spent on tool definitions$$, false),
  (2, $$Returning every field the backend has, including internal identifiers, from each tool call$$, false),
  (3, $$Extremely detailed descriptions of what the tool does, when to use it and what its parameters mean$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'indirect-prompt-injection', 'easy',
         $$What is an indirect prompt injection against an LLM agent?$$,
         $$An indirect prompt injection happens when the LLM accepts input from external sources such as websites or files, and instructions hidden in that content alter its behaviour. A user typing adversarial text straight into the prompt is the direct variant.$$,
         'https://genai.owasp.org/llmrisk/llm01-prompt-injection/',
         ARRAY['security', 'prompt-injection', 'owasp']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A user typing an adversarial instruction directly into the chat box of the application$$, false),
  (1, $$An attacker poisoning the training data so that the model learns a hidden backdoor behaviour$$, false),
  (2, $$Malicious instructions hidden in external content the agent reads, such as a web page or file$$, true),
  (3, $$Flooding the API with requests until the agent exceeds its rate limit and starts to fail$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'routing-pattern', 'medium',
         $$A support system classifies each incoming query (refund, technical issue, general question) and then hands it to a prompt and toolset specialised for that category. Which pattern from "Building effective agents" is this?$$,
         $$Routing classifies an input and directs it to a specialised follow-up task, which separates concerns. Prompt chaining is a fixed sequence of steps, and evaluator-optimizer and orchestrator-workers do not start by sorting inputs into categories.$$,
         'https://www.anthropic.com/engineering/building-effective-agents',
         ARRAY['workflows', 'routing', 'patterns']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Prompt chaining$$, false),
  (1, $$Routing$$, true),
  (2, $$Evaluator-optimizer$$, false),
  (3, $$Orchestrator-workers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'orchestrator-vs-parallelization', 'medium',
         $$What is the key difference between the orchestrator-workers workflow and plain parallelization?$$,
         $$In orchestrator-workers a central LLM breaks the task down dynamically, delegates to workers and synthesizes their results, so the subtasks are not predefined. Parallelization runs predefined independent subtasks (sectioning) or repeats the same task (voting).$$,
         'https://www.anthropic.com/engineering/building-effective-agents',
         ARRAY['workflows', 'orchestration', 'patterns']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A central LLM chooses the subtasks for each input, whereas parallelization uses fixed subtasks or repeats one task$$, true),
  (1, $$The subtasks are fixed in code ahead of time, whereas in parallelization the model itself chooses them dynamically$$, false),
  (2, $$Orchestrator-workers is limited to coding tasks, whereas parallelization is limited to content moderation only$$, false),
  (3, $$Orchestrator-workers never combines the workers' outputs, whereas parallelization always has to synthesize them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'evaluator-optimizer-fit', 'medium',
         $$According to "Building effective agents", when is the evaluator-optimizer workflow a good fit?$$,
         $$It fits when there are clear evaluation criteria and iterative refinement gives measurable value, and an LLM can provide useful feedback. Unpredictable subtasks point to orchestrator-workers, sorting into categories to routing, and independent simultaneous subtasks to parallelization.$$,
         'https://www.anthropic.com/engineering/building-effective-agents',
         ARRAY['workflows', 'evaluator-optimizer', 'patterns']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the subtasks cannot be predicted in advance and have to be created separately for each input$$, false),
  (1, $$When every input must first be sorted into one of several distinct categories before it is handled$$, false),
  (2, $$When a task splits into independent parts that can all run at the same time as each other$$, false),
  (3, $$When criteria are clear and repeated refinement guided by LLM feedback measurably improves the result$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-result-block-order', 'medium',
         $$With the Claude API, one user message returns tool results and also adds a short text note. How must its content array be ordered?$$,
         $$The `tool_result` blocks must come first in the content array, and any text must come after all of them. Tool results must also directly follow the assistant's tool_use message, so no message can sit between them.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls',
         ARRAY['tool-use', 'api', 'tool-results']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The text first, so Claude reads the note before the results$$, false),
  (1, $$Any order works, provided each tool_result has the right tool_use_id$$, false),
  (2, $$All `tool_result` blocks first, with the text after them$$, true),
  (3, $$The note must be its own user message placed between the tool call and the results$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-failure-is-error', 'medium',
         $$A tool call that you ran on Claude's behalf fails with a network error. What should your loop send back to the Claude API?$$,
         $$Send a tool_result for that tool_use_id with `is_error: true` and an instructive message, so Claude can retry or explain; every tool_use needs a result even if the tool failed. Limit how many retries your loop allows.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/handle-tool-calls',
         ARRAY['tool-use', 'error-handling', 'api']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing for that call, leaving Claude to notice by itself that the result is missing$$, false),
  (1, $$A tool_result for that call with `is_error: true` and a message about what went wrong$$, true),
  (2, $$A plain user text message saying that the tool failed, sent with no tool_result block$$, false),
  (3, $$A tool_result with empty content and no is_error flag, so that the loop carries on as if the call had succeeded$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'search-tool-over-list-tool', 'medium',
         $$An agent with a limited context window must find one person in a very large contact book. Which tool design does Anthropic's "Writing effective tools for agents" favour?$$,
         $$The article recommends a few tools built for high-impact workflows and gives `search_contacts` over `list_contacts` as the example, since agents have limited context. Thin one-to-one endpoint wrappers are called a common error, and low-level identifiers should be avoided in results.$$,
         'https://www.anthropic.com/engineering/writing-tools-for-agents',
         ARRAY['tools', 'tool-design', 'context']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `search_contacts` tool that returns only the relevant matches$$, true),
  (1, $$A `list_contacts` tool that returns the entire contact book for the model to read through$$, false),
  (2, $$One thin tool per underlying API endpoint, each mirroring the backend exactly$$, false),
  (3, $$A tool that returns complete raw records, with every low-level field the backend stores$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'claude-md-path-scoped-rules', 'medium',
         $$In Claude Code, a CLAUDE.md file has grown long and much of it applies only to one part of the codebase. Which change reduces its context cost?$$,
         $$Instructions that matter for only part of the codebase should move into path-scoped rules, which load only when Claude works with matching files. Imports help organise a long file but do not reduce its context cost, because imported files load together with it.$$,
         'https://code.claude.com/docs/en/memory',
         ARRAY['claude-md', 'guidance-files', 'context']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Split the content into several smaller files and pull them all in with `@` imports$$, false),
  (1, $$Rename the file to CLAUDE.local.md, which is not loaded into the context$$, false),
  (2, $$Mark the most important lines with IMPORTANT so that Claude can skip the remaining text$$, false),
  (3, $$Move the part-specific instructions into path-scoped rules that load only for matching files$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subagent-separate-context', 'medium',
         $$In Claude Code, why delegate a noisy side task, such as searching through many large logs, to a subagent?$$,
         $$A subagent works in its own context window and only its final report returns to the main conversation, so the verbose intermediate output stays out of it. Its requests still count toward the same usage limits, and it has its own tool access rather than none.$$,
         'https://code.claude.com/docs/en/sub-agents',
         ARRAY['subagents', 'context', 'claude-code']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The subagent's requests do not count toward your usage limits, so the work is effectively free$$, false),
  (1, $$Everything the subagent reads is also added to the main conversation, so no detail is lost$$, false),
  (2, $$It works in its own context window and only a final summary returns to the main conversation$$, true),
  (3, $$Subagents have no tool access, so they can only reason, which keeps their context small$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-tool-results-one-message', 'medium',
         $$Claude returns three `tool_use` blocks in a single assistant turn. How should your code send the results back to the Claude API?$$,
         $$Every tool result goes back in a single user message, with one tool_result per tool_use, and the API does not prescribe an execution order, so you may run the calls concurrently or one after another. Omitting a result breaks the format, and sending each result in its own message is the documented wrong pattern that reduces parallel tool use.$$,
         'https://platform.claude.com/docs/en/agents-and-tools/tool-use/parallel-tool-use',
         ARRAY['tool-use', 'parallel-tools', 'api']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In one user message holding a tool_result per call, running the tools in any order you like$$, true),
  (1, $$Run them strictly in the order listed, because the API requires sequential execution of tools$$, false),
  (2, $$Return only the first result and let Claude request the other two calls again later$$, false),
  (3, $$Send each result in its own user message as soon as that particular tool finishes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'grade-outcomes-not-paths', 'hard',
         $$Anthropic's guidance on evaluating agents says graders should check "what the agent produced, not the path it took". Why?$$,
         $$Rigid checks of the step sequence are too brittle, because agents often find valid approaches the eval designers did not anticipate. The outcome is the final state in the environment, so grading only the chat message misses it, and transcripts should still be read to check the graders.$$,
         'https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents',
         ARRAY['evals', 'graders', 'testing']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any deviation from the reference sequence of tool calls always signals lower quality, so it should be penalised$$, false),
  (1, $$Rigid step checks are brittle, because agents often find valid approaches the designers did not anticipate$$, true),
  (2, $$The final state of the environment is hard to inspect, so only the final chat message is scored$$, false),
  (3, $$Once the outcome is graded automatically, reading transcripts adds no value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'permission-rules-deny-first', 'hard',
         $$In Claude Code permissions, `Bash(aws *)` is in the deny list and the narrower `Bash(aws s3 ls)` is in the allow list. What happens when Claude tries to run `aws s3 ls`?$$,
         $$Rules are evaluated in the order deny, then ask, then allow, and the first match decides, so the call is blocked. A more specific allow rule cannot carve an exception out of a deny rule, and file order or specificity does not change this.$$,
         'https://code.claude.com/docs/en/permissions',
         ARRAY['permissions', 'claude-code', 'human-in-the-loop']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs, because the more specific allow rule takes priority over the broader deny rule$$, false),
  (1, $$You are prompted, because conflicting rules make Claude Code fall back to asking you$$, false),
  (2, $$It runs, because rules are read from top to bottom and the last matching rule wins$$, false),
  (3, $$It is blocked, because deny is checked first and an allow rule cannot override it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hooks-for-rules-without-exceptions', 'hard',
         $$In Claude Code, a rule has no exceptions, for example never editing files under `migrations/`. Which mechanism makes sure it is applied every time?$$,
         $$A hook, deny rule or managed setting is deterministic: the harness applies it whatever the model decides. CLAUDE.md is guidance that Claude may judge not to apply, and adding emphasis or more detail to a line does not turn it into enforcement.$$,
         'https://code.claude.com/docs/en/best-practices',
         ARRAY['hooks', 'claude-code', 'guidance-files', 'permissions']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A CLAUDE.md line written in capitals with IMPORTANT, which Claude then treats as binding$$, false),
  (1, $$A much longer CLAUDE.md section that explains the rule in detail with many examples$$, false),
  (2, $$A PreToolUse hook or a deny rule, enforced by the harness whatever the model decides$$, true),
  (3, $$Restating the rule in the first prompt of every new session that is started$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'untrusted-content-in-tool-results', 'hard',
         $$Your Claude API agent reads inbound emails written by third parties. To follow Anthropic's guidance on indirect prompt injection, where should the email text be delivered in the request?$$,
         $$Third-party content belongs inside tool_result blocks, because Claude is trained to treat instructions in tool results with appropriate skepticism. Putting it in the system prompt or in plain user text blocks removes that distinction.$$,
         'https://platform.claude.com/docs/en/test-and-evaluate/strengthen-guardrails/mitigate-jailbreaks#indirect-prompt-injection',
         ARRAY['security', 'prompt-injection', 'tool-results']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Inside tool_result blocks, where Claude treats instructions with appropriate skepticism$$, true),
  (1, $$Appended to the system prompt, so that it carries the highest priority of all$$, false),
  (2, $$As a plain user text block placed right next to the user's own question$$, false),
  (3, $$In an assistant message, as though Claude had already written the email text itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'excessive-agency-read-only-tools', 'hard',
         $$An LLM agent summarises a user's mailbox, and some emails may contain injected instructions. Which design best follows OWASP's guidance on limiting excessive agency?$$,
         $$OWASP advises minimising extension functionality and permissions, for example read-only mail access for a summarizer. It also warns against open-ended extensions such as a general shell, and says downstream systems should enforce authorisation (complete mediation) instead of letting the LLM decide.$$,
         'https://genai.owasp.org/llmrisk/llm062025-excessive-agency/',
         ARRAY['security', 'least-privilege', 'owasp']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give it full mailbox access and instruct it in the system prompt never to send or delete anything$$, false),
  (1, $$Give it a read-only mail integration with only the functions and permissions summarising needs$$, true),
  (2, $$Let the model decide for each separate request whether a downstream action is authorised or not$$, false),
  (3, $$Give it a general shell tool so that it can handle any mail operation that it may need later$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'idempotency-key-retries', 'hard',
         $$An agent's tool creates a payment through an API that supports idempotency keys, such as Stripe's. The connection drops before the response arrives. How should the tool retry?$$,
         $$Repeating the request with the same idempotency key lets the server recognise the retry, so it will not create a second payment. A new key would look like a new operation. POST is not idempotent by itself, which is why Stripe asks for a key on POST requests.$$,
         'https://docs.stripe.com/api/idempotent_requests',
         ARRAY['idempotency', 'error-handling', 'tools']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Resend it with a freshly generated idempotency key on each attempt, so every try is unique$$, false),
  (1, $$Resend it without any key at all, because POST requests are idempotent by definition$$, false),
  (2, $$Resend the same request using the same idempotency key$$, true),
  (3, $$Never retry, because a request that creates something can never be retried safely$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'agent-sdk-max-turns-result', 'hard',
         $$In the Claude Agent SDK, what happens when the agent loop reaches the configured `max_turns` limit before the task is finished?$$,
         $$The SDK ends the run with a ResultMessage whose subtype is `error_max_turns`, which has no final result text, so you should check the subtype before reading `result`. The limit is a real cap on the loop, not advisory.$$,
         'https://code.claude.com/docs/en/agent-sdk/agent-loop',
         ARRAY['agent-sdk', 'stopping-conditions', 'limits']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns a success result that contains the partial answer produced so far$$, false),
  (1, $$The limit is advisory, so the loop continues for as long as Claude keeps requesting tools$$, false),
  (2, $$It compacts the context and resets the turn counter so that the task can continue$$, false),
  (3, $$It ends with a ResultMessage of subtype `error_max_turns` that has no final result text$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compaction-and-persistent-rules', 'hard',
         $$In the Claude Agent SDK, why should rules that must last the whole session live in CLAUDE.md (loaded through `settingSources`) rather than only in the initial prompt?$$,
         $$Automatic compaction replaces older messages with a summary, so specific instructions from early in the conversation may not be preserved. CLAUDE.md content is re-injected on every request, so it survives compaction.$$,
         'https://code.claude.com/docs/en/agent-sdk/agent-loop',
         ARRAY['agent-sdk', 'compaction', 'context', 'guidance-files']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Compaction replaces older messages with a summary, so early instructions can be lost, while CLAUDE.md is re-injected each request$$, true),
  (1, $$The SDK ignores the initial prompt entirely once a session has run for more than one turn$$, false),
  (2, $$The initial prompt is deleted from the history as soon as the very first tool call has finished$$, false),
  (3, $$Prompts cannot contain instructions at all, so CLAUDE.md is the only place where rules can be set$$, false)
) AS v(position, text, is_correct);
