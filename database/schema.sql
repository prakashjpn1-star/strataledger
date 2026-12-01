PRAGMA foreign_keys = ON;
BEGIN;

CREATE TABLE area (area_id TEXT PRIMARY KEY, label TEXT NOT NULL);
CREATE TABLE context (context_id TEXT PRIMARY KEY, area_id TEXT NOT NULL REFERENCES area);
CREATE TABLE attachment (
  sha256 TEXT PRIMARY KEY, size_bytes INTEGER NOT NULL CHECK(size_bytes>=0), media_type TEXT NOT NULL
);
CREATE TABLE observation (
  observation_id TEXT PRIMARY KEY,
  context_id TEXT NOT NULL REFERENCES context,
  revision INTEGER NOT NULL CHECK(revision>0),
  predecessor_id TEXT UNIQUE REFERENCES observation,
  accepted_sequence INTEGER NOT NULL,
  sheet_json TEXT NOT NULL,
  attachment_sha256 TEXT REFERENCES attachment,
  UNIQUE(context_id, revision)
);
CREATE INDEX observation_asof ON observation(context_id, accepted_sequence);
CREATE TABLE find (
  find_id TEXT PRIMARY KEY, observation_id TEXT NOT NULL REFERENCES observation,
  description TEXT NOT NULL, revision INTEGER NOT NULL CHECK(revision>0)
);
CREATE TABLE find_alias (
  alias_id TEXT NOT NULL, revision INTEGER NOT NULL CHECK(revision>0),
  original_find_id TEXT NOT NULL REFERENCES find,
  canonical_find_id TEXT NOT NULL REFERENCES find,
  reviewer_id TEXT NOT NULL, reason TEXT NOT NULL, commit_sequence INTEGER NOT NULL,
  PRIMARY KEY(alias_id, revision)
);
CREATE INDEX alias_asof ON find_alias(alias_id, commit_sequence);
CREATE TABLE assertion (
  assertion_id TEXT PRIMARY KEY, author_id TEXT NOT NULL,
  left_context TEXT NOT NULL REFERENCES context, right_context TEXT NOT NULL REFERENCES context,
  relation TEXT NOT NULL CHECK(relation IN ('BEFORE','SAME_PHASE','UNKNOWN')),
  recorded_sequence INTEGER NOT NULL, rationale TEXT NOT NULL
);
CREATE TABLE assertion_evidence (
  assertion_id TEXT NOT NULL REFERENCES assertion, observation_id TEXT NOT NULL REFERENCES observation,
  PRIMARY KEY(assertion_id, observation_id)
);
CREATE TABLE branch_revision (
  branch_revision_id TEXT PRIMARY KEY, branch_id TEXT NOT NULL, revision INTEGER NOT NULL CHECK(revision>0),
  predecessor_id TEXT REFERENCES branch_revision, evidence_watermark INTEGER NOT NULL,
  state TEXT NOT NULL CHECK(state IN ('DRAFT','CHECKED','IN_REVIEW','PUBLISHED')),
  UNIQUE(branch_id, revision)
);
CREATE TABLE branch_decision (
  branch_revision_id TEXT NOT NULL REFERENCES branch_revision,
  assertion_id TEXT NOT NULL REFERENCES assertion,
  disposition TEXT NOT NULL CHECK(disposition IN ('ACCEPTED','REJECTED','UNRESOLVED')),
  reviewer_id TEXT NOT NULL, reason TEXT NOT NULL,
  PRIMARY KEY(branch_revision_id, assertion_id)
);
CREATE INDEX branch_reverse_assertion ON branch_decision(assertion_id, branch_revision_id);
CREATE TABLE dossier (
  dossier_id TEXT PRIMARY KEY, branch_revision_id TEXT NOT NULL REFERENCES branch_revision,
  manifest_sha256 TEXT NOT NULL, content_json TEXT NOT NULL,
  export_status TEXT NOT NULL CHECK(export_status IN ('PENDING','COMPLETE','FAILED'))
);
CREATE TABLE impact_notice (
  notice_id TEXT PRIMARY KEY, before_observation_id TEXT NOT NULL REFERENCES observation,
  corrected_observation_id TEXT NOT NULL REFERENCES observation,
  branch_revision_id TEXT NOT NULL REFERENCES branch_revision,
  dossier_id TEXT REFERENCES dossier, recorded_sequence INTEGER NOT NULL
);
CREATE TABLE command_receipt (
  command_id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, payload_sha256 TEXT NOT NULL,
  result_json TEXT NOT NULL, commit_sequence INTEGER NOT NULL UNIQUE
);
CREATE TABLE audit_event (
  commit_sequence INTEGER PRIMARY KEY, command_id TEXT NOT NULL UNIQUE REFERENCES command_receipt,
  recorded_ms INTEGER NOT NULL, payload_json TEXT NOT NULL
);
PRAGMA user_version = 1;
COMMIT;
