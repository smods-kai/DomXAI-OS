-- ==================================================
-- DomXAI-OS
-- BRAIN-005
-- Memory Engine
-- ==================================================

CREATE TABLE memory.memories (

    id UUID PRIMARY KEY,

    title TEXT,

    content TEXT NOT NULL,

    memory_type TEXT,

    importance SMALLINT DEFAULT 3,

    source TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE memory.preferences (

    id UUID PRIMARY KEY,

    key TEXT UNIQUE,

    value TEXT,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE memory.sessions (

    id UUID PRIMARY KEY,

    started_at TIMESTAMP,

    ended_at TIMESTAMP,

    summary TEXT

);