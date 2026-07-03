from fastapi import FastAPI

from source.modules.orchestrator.router import router as orchestrator_router

app = FastAPI(
    title="DomXAI",
    version="0.1.0"
)

app.include_router(orchestrator_router)


@app.get("/")
def home():
    return {
        "project": "DomXAI-OS",
        "status": "Running",
        "brain": "Online"
    }