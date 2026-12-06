from fastapi import APIRouter

from app.api.deps import NowDep, SessionDep, SettingsDep
from app.schemas import StatsOut
from app.services import stats as service

router = APIRouter(prefix="/api", tags=["stats"])


@router.get("/stats")
def stats(session: SessionDep, now: NowDep, settings: SettingsDep) -> StatsOut:
    return service.build(session, now, settings.timezone)
