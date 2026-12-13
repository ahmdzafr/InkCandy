PRAGMA defer_foreign_keys=TRUE;
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  username TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  password_salt TEXT NOT NULL,
  created_at INTEGER NOT NULL
);
CREATE TABLE sessions (
  token_hash TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  expires_at INTEGER NOT NULL
);
CREATE TABLE auth_limits (
  key TEXT PRIMARY KEY,
  attempts INTEGER NOT NULL,
  reset_at INTEGER NOT NULL
);
INSERT INTO "auth_limits" ("key","attempts","reset_at") VALUES('305b2bc8203cf81d4807cb715d072e50e330d789d110d55b7a15f23ecd1bd2d8',3,1795917109053);
CREATE UNIQUE INDEX users_username_unique ON users (username COLLATE NOCASE);
CREATE INDEX sessions_user_id ON sessions(user_id);
