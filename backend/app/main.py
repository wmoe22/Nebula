from contextlib import asynccontextmanager

from fastapi import Depends, FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware

from app.config import Settings, get_settings
from app.routers.account import router as account_router
from app.routers.content import router as content_router
from app.routers.mock_tests import router as mock_tests_router
from app.routers.progress_sync import router as progress_sync_router
from app.routers.readiness import router as readiness_router
from app.routers.reports import router as reports_router
from app.routers.study_hub import router as study_hub_router
from app.routers.supabase_proxy import router as supabase_proxy_router
from app.schemas import HealthResponse


def create_app() -> FastAPI:
    settings = get_settings()
    production = settings.app_env == "production"

    @asynccontextmanager
    async def lifespan(_: FastAPI):
        if production and (errors := settings.production_configuration_errors()):
            raise RuntimeError("Invalid production configuration: " + ", ".join(errors))
        yield

    app = FastAPI(
        title="JLPT N5 Burmese Prep API",
        version="0.1.0",
        docs_url=None if production else "/docs",
        redoc_url=None if production else "/redoc",
        openapi_url=None if production else "/openapi.json",
        lifespan=lifespan,
    )

    app.add_middleware(
        CORSMiddleware,
        allow_origins=settings.cors_origins_list,
        allow_origin_regex=(
            None if production else r"^https?://(localhost|127\.0\.0\.1)(:\d+)?$"
        ),
        allow_credentials=False,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    @app.get("/health", response_model=HealthResponse, tags=["system"])
    async def health() -> HealthResponse:
        return HealthResponse()

    @app.get("/ready", response_model=HealthResponse, tags=["system"])
    async def ready(config: Settings = Depends(get_settings)) -> HealthResponse:
        if config.production_configuration_errors():
            raise HTTPException(status_code=503, detail="Backend configuration is incomplete")
        return HealthResponse()

    app.include_router(account_router)
    app.include_router(content_router)
    app.include_router(readiness_router)
    app.include_router(mock_tests_router)
    app.include_router(progress_sync_router)
    app.include_router(reports_router)
    app.include_router(study_hub_router)
    app.include_router(supabase_proxy_router)
    return app


app = create_app()
