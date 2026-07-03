from sqlalchemy.orm import Session

from .models import Task
from .repository import (
    create_task,
    get_tasks,
)


def list_tasks(db: Session):
    return get_tasks(db)


def add_task(
    db: Session,
    title: str,
    description: str | None,
):
    task = Task(
        title=title,
        description=description,
    )

    return create_task(db, task)