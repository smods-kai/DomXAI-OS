from fastapi import APIRouter

from source.modules.orchestrator.router import router as orchestrator_router

api_router = APIRouter()

api_router.include_router(orchestrator_router)