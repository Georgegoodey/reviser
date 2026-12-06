"""Turn errors into HTTP responses."""
import logging

from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse
from sqlalchemy.exc import IntegrityError

from app.core.errors import DomainError

log = logging.getLogger("api")


def register_error_handlers(app: FastAPI) -> None:
    @app.exception_handler(DomainError)
    async def _domain(_: Request, exc: DomainError) -> JSONResponse:
        return JSONResponse({"detail": exc.message}, status_code=exc.status_code)

    @app.exception_handler(IntegrityError)
    async def _integrity(_: Request, exc: IntegrityError) -> JSONResponse:
        # A database constraint refused the write (a duplicate, or a reference that no longer exists). The services check
        # the common cases first, so this is the backstop for races. The details are logged, not sent.
        log.warning("constraint violation: %s", exc.orig)
        return JSONResponse({"detail": "That conflicts with data that already exists"}, status_code=409)
