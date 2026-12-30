"""split "Agents and LLMs" into language models, AI agents, MCP, and evaluation, safety and security

Every question moves with its answers. Three that repeat another one are retired, and questions that
asked what an article or a company says now ask about the subject itself.

Revision ID: 0020
Revises: 0019
"""
import sqlalchemy as sa
from alembic import op

revision = "0020"
down_revision = "0019"
branch_labels = None
depends_on = None

AI = "Artificial Intelligence"
OLD_PATH = [AI, "Agents and LLMs"]
MODELS, AGENTS, MCP = [AI, "Language models"], [AI, "AI agents"], [AI, "MCP"]
QUALITY = [AI, "Evaluation, safety and security"]

# slug: (path, title, description) for the four topics that exist
RENAMED = {
    "ai-llm-practices": (MODELS, "Prompting and model behaviour",
        "Tokens, context windows and sampling, clear instructions, examples and structure in prompts, reasoning before answering, and why models make things up."),
    "agentic-development": (AGENTS, "Agent design and workflows",
        "When an agent is worth it, workflows such as chaining, routing and orchestration, planning, stopping conditions, human approval and recovering from errors."),
    "agentic-tooling": (AGENTS, "Designing tools for agents",
        "Tool names, descriptions and parameters, how much a tool should return, helpful errors, safe retries, and choosing how many tools to offer."),
    "mcp": (MCP, "MCP: protocol and transports",
        "The stateless 2026-07-28 revision: hosts, clients and servers, JSON-RPC messages, versions and capabilities, Streamable HTTP and stdio, notifications, extensions and deprecations."),
}
PREVIOUS = {
    "ai-llm-practices": ("AI and LLM application practices",
        "Tokens and context windows, sampling temperature, prompting techniques (roles, examples, XML tags), tool calling and structured output, prompt caching, retrieval-augmented generation, hallucination and grounding, evaluation, OWASP LLM security risks, streaming, rate limits and retries, and cost and latency trade-offs."),
    "agentic-development": ("Agentic development",
        "Workflows versus agents, the tool-use loop, designing tools and tool descriptions, context management and subagents, orchestration patterns, permissions and human-in-the-loop, stopping limits, evaluating agents, prompt injection and least privilege, idempotent tool calls, and project instruction files for coding agents."),
    "agentic-tooling": ("Agentic tooling: building tools and extensions",
        "Designing agent-friendly tools, building and testing MCP servers, extending agents with the Agent SDK and Claude Code (hooks, skills, subagents, plugins, permissions), evaluating tools, tracing agent runs with OpenTelemetry and implementing tools safely."),
    "mcp": ("Model Context Protocol (MCP)",
        "The stateless 2026-07-28 revision: per-request version and capabilities, server/discover, multi round-trip requests, subscriptions/listen, Streamable HTTP and stdio, tools, resources, elicitation, caching, extensions and tasks, deprecations, OAuth based authorization and security principles."),
}
NEW = {
    "retrieval-augmented-generation": (MODELS, "Retrieval-augmented generation",
        "Splitting and indexing documents, keyword and vector search, reranking, grounding answers in sources, and finding out whether retrieval or generation went wrong."),
    "model-apis": (MODELS, "Working with model APIs",
        "The request and response cycle, tool calls, structured output, streaming, prompt caching, batches, rate limits, retries and cost."),
    "agent-context-memory": (AGENTS, "Context, memory and multi-agent systems",
        "What to keep in a limited context window, summaries and notes, long-term memory, subagents, handing work over, and when several agents help or hurt."),
    "coding-agents": (AGENTS, "Coding agents",
        "Project instruction files, permissions and sandboxes, hooks, skills and plugins, agent SDKs, and reviewing and testing code that an agent wrote."),
    "mcp-servers-clients": (MCP, "MCP: building servers and clients",
        "Tools, resources and prompts, asking the user for input, results and errors, caching, state, testing and debugging, in the 2026-07-28 revision."),
    "mcp-security": (MCP, "MCP: authorisation and security",
        "OAuth roles and tokens, client registration, scopes, consent, common attacks and running local servers safely, in the 2026-07-28 revision."),
    "ai-evaluation": (QUALITY, "Evaluating and monitoring AI applications",
        "Test sets, graders and model judges, comparing versions, agent evaluations, tracing, and watching quality after release."),
    "llm-security": (QUALITY, "Security of LLM applications",
        "Direct and indirect prompt injection, least privilege, handling model output, leaks of private data, poisoned data and supply chains, and limits on use."),
}

MOVES = {   # (from, to): question keys
    ("ai-llm-practices", "retrieval-augmented-generation"): "rag-definition rag-embeddings-plus-bm25 api-citations-vs-prompted-quotes",
    ("ai-llm-practices", "model-apis"): "rate-limit-retry-after batch-api-fit cache-static-content-first streaming-error-after-200 "
        "itpm-counts-uncached-input spend-cap-429-no-retry json-outputs-vs-strict-tool-use",
    ("ai-llm-practices", "ai-evaluation"): "evals-volume-over-quality",
    ("ai-llm-practices", "llm-security"): "sensitive-data-mitigations improper-output-handling rag-finetune-not-injection-fix system-prompt-not-a-secret",
    ("agentic-development", "model-apis"): "client-tool-runs-in-your-app stop-reason-tool-use tool-result-matches-tool-use-id "
        "tool-result-block-order tool-failure-is-error parallel-tool-results-one-message",
    ("agentic-development", "agentic-tooling"): "detailed-tool-descriptions search-tool-over-list-tool idempotency-key-retries",
    ("agentic-development", "agent-context-memory"): "subagent-separate-context compaction-and-persistent-rules",
    ("agentic-development", "coding-agents"): "claude-md-fresh-session claude-md-path-scoped-rules permission-rules-deny-first "
        "hooks-for-rules-without-exceptions agent-sdk-max-turns-result",
    ("agentic-development", "ai-evaluation"): "grade-outcomes-not-paths",
    ("agentic-development", "llm-security"): "indirect-prompt-injection untrusted-content-in-tool-results excessive-agency-read-only-tools",
    ("agentic-tooling", "agent-context-memory"): "sdk-subagent-only-prompt-passes",
    ("agentic-tooling", "coding-agents"): "sdk-setting-sources-default plugin-package-for-second-repo sdk-tool-handler-throws "
        "sdk-readonly-hint-not-enforced hook-exit-code-1-non-blocking skill-disable-model-invocation "
        "sdk-hook-callback-throws-fails-open sdk-allowed-tools-bypass-permissions",
    ("agentic-tooling", "ai-evaluation"): "eval-tasks-realistic-multistep eval-redundant-calls-pagination otel-tool-call-args-opt-in "
        "otel-invoke-workflow-vs-agent",
    ("agentic-tooling", "llm-security"): "owasp-parameterize-model-output owasp-complete-mediation-downstream",
    ("agentic-tooling", "mcp-servers-clients"): "inspector-npx-three-clients mcp-structured-content-text-copy mcp-stateful-tools-explicit-handle "
        "mcp-aggregator-tool-name-collision otel-mcp-trace-context-in-meta",
    ("agentic-tooling", "mcp-security"): "mcp-tools-list-varies-by-authorization",
    ("mcp", "mcp-servers-clients"): "tools-model-controlled stdio-logs-to-stderr tool-api-failure-is-error resource-not-found-32602 "
        "caching-ttlms-freshness-hint mrtr-input-required-flow url-elicitation-outcome-by-retry",
    ("mcp", "mcp-security"): "client-registration-cimd request-state-integrity iss-missing-reject token-passthrough-forbidden pkce-absent-refuse",
}
REPEATS = ["client-tool-round-trip", "indirect-prompt-injection", "excessive-agency-complete-mediation"]     # all in ai-llm-practices

REWORDED = [   # (key, part of the question before, after)
    ("workflow-vs-agent", "In Anthropic's \"Building effective agents\" terminology, what separates a workflow from an agent?",
     "In LLM applications, what separates a workflow from an agent?"),
    ("start-with-simplest-solution", "What does Anthropic recommend as the starting point when building an application on top of an LLM?",
     "What is a sensible starting point when building an application on top of an LLM?"),
    ("detailed-tool-descriptions", "According to the Claude API docs on defining tools, which factor is by far the most important for tool performance?",
     "Which part of a tool's definition usually does most to help a model use the tool well?"),
    ("routing-pattern", "Which pattern from \"Building effective agents\" is this?", "Which workflow pattern is this?"),
    ("evaluator-optimizer-fit", "According to \"Building effective agents\", when is the evaluator-optimizer workflow a good fit?",
     "In an evaluator-optimizer workflow, one LLM call writes an answer and another gives feedback in a loop. When is it a good fit?"),
    ("search-tool-over-list-tool", "Which tool design does Anthropic's \"Writing effective tools for agents\" favour?", "Which tool design suits it best?"),
    ("grade-outcomes-not-paths", "Anthropic's guidance on evaluating agents says graders should check \"what the agent produced, not the path it took\". Why?",
     "When you grade an agent, why is it usually better to check what it produced than the exact steps it took?"),
    ("untrusted-content-in-tool-results", "To follow Anthropic's guidance on indirect prompt injection, where should the email text be delivered in the request?",
     "To limit indirect prompt injection, where in the request should the email text go?"),
    ("excessive-agency-read-only-tools", "Which design best follows OWASP's guidance on limiting excessive agency?", "Which design best limits the damage they can do?"),
    ("tool-namespace-by-service", "Which naming approach does Anthropic's \"Writing effective tools for agents\" recommend?",
     "Which naming approach best helps the agent pick the right one?"),
    ("tool-response-format-enum", "Which design does \"Writing effective tools for agents\" suggest?", "Which design serves both without wasting context?"),
    ("tool-error-actionable", "Which error response best follows the guidance on helpful error messages in \"Writing effective tools for agents\"?",
     "Which error response helps the agent most?"),
    ("bloated-tool-sets-failure-mode", "In Anthropic's \"Effective context engineering for AI agents\", which problem with an agent's tools is called one of the most common failure modes?",
     "Which problem with an agent's set of tools commonly makes it choose the wrong one?"),
    ("sdk-setting-sources-default", "According to the Claude Code docs for the Agent SDK, what does", "In the Claude Agent SDK, what does"),
    ("eval-tasks-realistic-multistep", "According to \"Writing effective tools for agents\", which kind of evaluation task", "Which kind of evaluation task"),
    ("owasp-parameterize-model-output", "Which mitigation does OWASP's guidance on improper output handling (LLM05:2025) call for?", "Which mitigation prevents SQL injection here?"),
    ("eval-redundant-calls-pagination", "According to \"Writing effective tools for agents\", what does that pattern suggest you adjust?", "What does that pattern suggest you adjust?"),
    ("owasp-complete-mediation-downstream", "Which approach follows OWASP's \"complete mediation\" guidance on excessive agency (LLM06:2025)?",
     "Where should you enforce what each user may read or change?"),
    ("hallucination-allow-unknown", "Which prompting change does Anthropic recommend to reduce fabricated answers?", "Which prompting change helps to reduce fabricated answers?"),
    ("sensitive-data-mitigations", "Which approach reflects OWASP's mitigations for sensitive information disclosure in an LLM application?",
     "Which approach best limits the disclosure of sensitive information by an LLM application?"),
    ("evals-volume-over-quality", "When you must trade off, what does Anthropic's guidance on designing evals say is generally better?",
     "When you cannot have both many test cases and careful hand grading, which is generally the better trade for an LLM evaluation?"),
    ("improper-output-handling", "What does OWASP recommend for handling that output?", "How should it handle that output?"),
    ("rag-finetune-not-injection-fix", "What does OWASP LLM01 say about this?", "What is the best reply?"),
    ("system-prompt-not-a-secret", "What does OWASP's guidance on system prompt leakage say?", "What is the best judgement of this design?"),
]


def _one(statement: str, **values) -> None:
    """Runs a statement that must change exactly one row, so that a mistyped key cannot pass unnoticed."""
    changed = op.get_bind().execute(sa.text(statement), values).rowcount
    if changed != 1:
        raise RuntimeError(f"expected to change one row, changed {changed}: {values}")


def _move(key: str, source: str, target: str) -> None:
    _one("""UPDATE mc_questions SET topic_id = (SELECT id FROM topics WHERE slug = :target)
            WHERE key = :key AND topic_id = (SELECT id FROM topics WHERE slug = :source)""", key=key, source=source, target=target)


def _reword(key: str, before: str, after: str) -> None:
    _one("UPDATE mc_questions SET front = replace(front, :before, :after) WHERE key = :key AND strpos(front, :before) > 0",
         key=key, before=before, after=after)


def _set_topic(slug: str, path: list[str], title: str, description: str) -> None:
    _one("UPDATE topics SET path = CAST(:path AS text[]), title = :title, description = :description WHERE slug = :slug",
         slug=slug, path=path, title=title, description=description)


def _retire(retired: bool) -> None:
    for key in REPEATS:
        _one("UPDATE mc_questions SET retired = :retired WHERE key = :key AND topic_id = (SELECT id FROM topics WHERE slug = 'ai-llm-practices')",
             key=key, retired=retired)


def upgrade() -> None:
    for slug, (path, title, description) in RENAMED.items():
        _set_topic(slug, path, title, description)
    for slug, (path, title, description) in NEW.items():
        _one("INSERT INTO topics (slug, title, path, description) VALUES (:slug, :title, CAST(:path AS text[]), :description)",
             slug=slug, title=title, path=path, description=description)
    for (source, target), keys in MOVES.items():
        for key in keys.split():
            _move(key, source, target)
    _retire(True)
    for key, before, after in REWORDED:
        _reword(key, before, after)


def downgrade() -> None:
    for key, before, after in REWORDED:
        _reword(key, after, before)
    _retire(False)
    for (source, target), keys in MOVES.items():
        for key in keys.split():
            _move(key, target, source)
    for slug in NEW:
        _one("DELETE FROM topics WHERE slug = :slug", slug=slug)
    for slug, (title, description) in PREVIOUS.items():
        _set_topic(slug, OLD_PATH, title, description)
