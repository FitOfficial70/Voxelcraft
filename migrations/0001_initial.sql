CREATE TABLE IF NOT EXISTS voxelcraft_users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    open_id TEXT NOT NULL UNIQUE,
    email TEXT,
    display_name TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS voxelcraft_worlds (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    world_id TEXT NOT NULL,
    world_name TEXT NOT NULL,
    payload TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    updated_at TEXT NOT NULL DEFAULT (datetime('now')),
    UNIQUE (user_id, world_id),
    FOREIGN KEY (user_id) REFERENCES voxelcraft_users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS voxelcraft_worlds_user_updated_idx
    ON voxelcraft_worlds (user_id, updated_at DESC);
