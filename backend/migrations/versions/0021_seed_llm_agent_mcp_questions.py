"""seed questions on language models, agents, MCP, evaluation and security, for the twelve topics that 0020 split

Revision ID: 0021
Revises: 0020
"""
import re
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0021"
down_revision = "0020"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
ADDITIONS = {
    "ai-llm-practices": "48_prompting.sql",
    "retrieval-augmented-generation": "49_rag.sql",
    "model-apis": "50_model_apis.sql",
    "agentic-development": "51_agent_design.sql",
    "agentic-tooling": "52_agent_tools.sql",
    "agent-context-memory": "53_agent_context_memory.sql",
    "coding-agents": "54_coding_agents.sql",
    "mcp": "55_mcp_protocol.sql",
    "mcp-servers-clients": "56_mcp_servers_clients.sql",
    "mcp-security": "57_mcp_security.sql",
    "ai-evaluation": "58_ai_evaluation.sql",
    "llm-security": "59_llm_security.sql",
}


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in ADDITIONS.values():
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    conn = op.get_bind()                                   # refused if a test used any of these questions
    for slug, name in ADDITIONS.items():
        keys = re.findall(r"SELECT id, '([^']+)'", (SEED_DIR / name).read_text(encoding="utf-8"))
        conn.execute(sa.text("DELETE FROM mc_questions WHERE key = ANY(:keys) AND topic_id = (SELECT id FROM topics WHERE slug = :slug)"),
                     {"keys": keys, "slug": slug})
