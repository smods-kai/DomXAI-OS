-- ==================================================
-- DomXAI-OS
-- BRAIN-004
-- Workflow Cortex
-- ==================================================

CREATE TABLE workflow.praxis (

    id UUID PRIMARY KEY,

    name TEXT NOT NULL,

    description TEXT,

    category TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE workflow.archetypes (

    id UUID PRIMARY KEY,

    name TEXT NOT NULL,

    description TEXT,

    version INTEGER DEFAULT 1,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE workflow.automations (

    id UUID PRIMARY KEY,

    archetype_id UUID,

    name TEXT NOT NULL,

    implementation TEXT,

    status TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);