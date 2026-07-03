from sqlalchemy.orm import Session

from .models import Task

def get_tasks(db: Session):
    return db.query(Task).all()


def create_task(db: Session, task: Task):
    try:
        print(">>> Adding task")
        db.add(task)

        print(">>> Committing")
        db.commit()

        print(">>> Refreshing")
        db.refresh(task)

        print(">>> Success")
        return task

    except Exception as e:
        db.rollback()

        print("=" * 60)
        print("DATABASE ERROR")
        print(type(e))
        print(e)
        print("=" * 60)

        raise