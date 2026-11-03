-- audit_logs table - DapoerDjawa
-- Run this in Supabase SQL Editor

CREATE TABLE IF NOT EXISTS audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  user_email TEXT NOT NULL,
  user_role TEXT NOT NULL CHECK (user_role IN ('admin', 'owner')),
  action TEXT NOT NULL,
  entity_type TEXT NOT NULL,
  entity_id TEXT,
  details JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Index for fast queries by time (dashboard shows recent first)
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at DESC);

-- Index for filtering by user
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);

-- Index for filtering by entity
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id);

-- Enable RLS
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;

-- Only service role (backend) has access
CREATE POLICY "Service role full access" ON audit_logs
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- Revoke direct access from anon and authenticated roles
REVOKE ALL ON audit_logs FROM anon, authenticated;

-- Grant access only to service_role (backend uses this)
GRANT ALL ON audit_logs TO service_role;
