from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from source.database.dependencies import get_db
from .schemas import TaskCreate, TaskResponse
from .service import add_task, list_tasks

router = APIRouter(
    prefix="/tasks",
    tags=["Orchestrator"],
)


@router.get("/", response_model=list[TaskResponse])
def read_tasks(db: Session = Depends(get_db)):
    return list_tasks(db)


@router.post("/", response_model=TaskResponse)
def create_new_task(
    task: TaskCreate,
    db: Session = Depends(get_db),
):
    return add_task(
        db,
        task.title,
        task.description,
    )