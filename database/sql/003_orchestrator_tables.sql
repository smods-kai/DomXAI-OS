-- ==================================================
-- DomXAI-OS
-- BRAIN-003
-- Orchestrator Schema
-- ==================================================

CREATE TABLE orchestrator.tasks (

    id UUID PRIMARY KEY,

    title TEXT NOT NULL,

    description TEXT,

    priority SMALLINT DEFAULT 3,

    status TEXT DEFAULT 'PENDING',

    workflow_archetype_id UUID,

    assigned_agent_id UUID,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);