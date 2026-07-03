-- ==================================================
-- DomXAI-OS
-- BRAIN-007
-- Experience Engine
-- ==================================================

CREATE TABLE experience.records (

    id UUID PRIMARY KEY,

    title TEXT,

    outcome TEXT,

    lesson TEXT,

    success BOOLEAN,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);