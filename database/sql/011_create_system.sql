-- ==================================================
-- DomXAI-OS
-- BRAIN-011
-- System Engine
-- ==================================================

CREATE TABLE system.settings (

    id UUID PRIMARY KEY,

    setting_key TEXT UNIQUE,

    setting_value TEXT,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);