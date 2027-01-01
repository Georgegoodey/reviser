from collections.abc import AsyncIterator
from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api import decks, feedback, health, notes, quizzes, stats, study
from app.api.errors import register_error_handlers
from app.core.config import Settings, get_settings
from app.db import migrate
from app.db.database import Database
from app.services import seed


def create_app(settings: Settings | None = None) -> FastAPI:
    """Build the app. Tests pass their own settings; normal runs read the environment."""
    settings = settings or get_settings()
    db = Database(settings.database_url)

    @asynccontextmanager
    async def lifespan(_: FastAPI) -> AsyncIterator[None]:
        migrate.upgrade(settings.database_url)      # schema and question bank, via Alembic
        with db.session() as session:
            seed.sync_content(session, settings.content_dir)
        yield
        db.close()

    production = settings.environment == "production"
    app = FastAPI(title="Reviser API", lifespan=lifespan,
                  docs_url=None if production else "/docs", redoc_url=None, openapi_url=None if production else "/openapi.json")
    app.state.db = db
    app.state.settings = settings
    app.add_middleware(CORSMiddleware, allow_origins=settings.cors_origins, allow_methods=["*"], allow_headers=["*"])
    register_error_handlers(app)
    for module in (health, decks, study, quizzes, notes, feedback, stats):
        app.include_router(module.router)
    return app


app = create_app()
