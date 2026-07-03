-- ==================================================
-- DomXAI-OS
-- BRAIN-010
-- Agent Engine
-- ==================================================

CREATE TABLE agent.instances (

    id UUID PRIMARY KEY,

    name TEXT,

    role TEXT,

    status TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);