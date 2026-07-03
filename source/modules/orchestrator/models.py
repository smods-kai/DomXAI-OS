import uuid

from sqlalchemy import Text, SmallInteger, DateTime
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column
from sqlalchemy.sql import func
from source.database.base import Base

class Task(Base):
    __tablename__ = "tasks"
    __table_args__ = {"schema": "orchestrator"}

    id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        primary_key=True,
        default=uuid.uuid4
    )

    title: Mapped[str] = mapped_column(Text)

    description: Mapped[str | None] = mapped_column(Text)

    priority: Mapped[int] = mapped_column(
        SmallInteger,
        default=3
    )

    status: Mapped[str] = mapped_column(
        Text,
        default="PENDING"
    )

    created_at: Mapped[DateTime] = mapped_column(
        DateTime(timezone=True),
        server_default=func.now()
    )