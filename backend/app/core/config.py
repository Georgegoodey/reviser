"""Settings, read from the environment (prefix REVISER_) and `backend/.env`.

The database is Postgres, set by one connection string. The default matches `docker-compose.yml`, so a fresh clone works after
`docker compose up -d db`. In production the string must be set and must not be the development one.
"""
from functools import lru_cache
from pathlib import Path
from typing import Annotated, Literal
from zoneinfo import ZoneInfo

from pydantic import field_validator, model_validator
from pydantic_settings import BaseSettings, NoDecode, SettingsConfigDict

BACKEND_DIR = Path(__file__).resolve().parents[2]
CONTENT_DIR = BACKEND_DIR / "app" / "content"

# Development only. 127.0.0.1, not localhost: Docker Desktop maps IPv4 only, and localhost tries IPv6 first and stalls.
DEV_DATABASE_URL = "postgresql+psycopg://reviser:reviser@127.0.0.1:5433/reviser"


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_prefix="REVISER_", env_file=BACKEND_DIR / ".env", extra="ignore")

    environment: Literal["development", "production"] = "development"
    database_url: str = DEV_DATABASE_URL
    content_dir: Path = CONTENT_DIR
    timezone: str = "Europe/London"      # the user's day: streaks and "reviewed today" roll over at its midnight
    cors_origins: Annotated[list[str], NoDecode] = ["http://localhost:5173"]     # comma separated in the environment

    @field_validator("cors_origins", mode="before")
    @classmethod
    def _split_origins(cls, value: object) -> object:
        if isinstance(value, str):
            return [o.strip() for o in value.split(",") if o.strip()]
        return value

    @field_validator("timezone")
    @classmethod
    def _known_timezone(cls, value: str) -> str:
        ZoneInfo(value)      # raises for an unknown name
        return value

    @model_validator(mode="after")
    def _production_needs_its_own_database(self) -> "Settings":
        if self.environment == "production" and self.database_url == DEV_DATABASE_URL:
            raise ValueError("REVISER_DATABASE_URL must be set when REVISER_ENVIRONMENT=production")
        return self


@lru_cache(maxsize=1)
def get_settings() -> Settings:
    return Settings()
