-- ==================================================
-- DomXAI-OS
-- BRAIN-008
-- Reflection Engine
-- ==================================================

CREATE TABLE reflection.reviews (

    id UUID PRIMARY KEY,

    workflow_archetype_id UUID,

    recommendation TEXT,

    improvement TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);