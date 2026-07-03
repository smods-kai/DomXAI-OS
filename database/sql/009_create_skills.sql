-- ==================================================
-- DomXAI-OS
-- BRAIN-009
-- Skills Engine
-- ==================================================

CREATE TABLE skills.capabilities (

    id UUID PRIMARY KEY,

    name TEXT,

    category TEXT,

    proficiency SMALLINT DEFAULT 1,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);