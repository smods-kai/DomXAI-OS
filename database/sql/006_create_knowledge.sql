-- ==================================================
-- DomXAI-OS
-- BRAIN-006
-- Knowledge Engine
-- ==================================================

CREATE TABLE knowledge.documents (

    id UUID PRIMARY KEY,

    title TEXT,

    category TEXT,

    source TEXT,

    content TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE knowledge.references (

    id UUID PRIMARY KEY,

    document_id UUID,

    reference TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);