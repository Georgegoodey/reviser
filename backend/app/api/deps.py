"""Dependencies shared by the routers."""
from collections.abc import Iterator
from datetime import UTC, datetime
from typing import Annotated

from fastapi import Depends, Request
from sqlalchemy.orm import Session

from app.core.config import Settings
from app.db.database import Database


def get_db(request: Request) -> Database:
    db: Database = request.app.state.db
    return db


def get_settings_from_app(request: Request) -> Settings:
    settings: Settings = request.app.state.settings
    return settings


def get_session(db: Annotated[Database, Depends(get_db)]) -> Iterator[Session]:
    """One session per request, committed when the endpoint returns and rolled back if it raises."""
    with db.session() as session:
        yield session


def get_now() -> datetime:
    """The current time. A dependency so tests can freeze it."""
    return datetime.now(UTC)


# scope="function": the dependency exits (and commits) before the response is sent, so a client never sees a 201 for
# a write that then fails to commit.
SessionDep = Annotated[Session, Depends(get_session, scope="function")]
SettingsDep = Annotated[Settings, Depends(get_settings_from_app)]
NowDep = Annotated[datetime, Depends(get_now)]
