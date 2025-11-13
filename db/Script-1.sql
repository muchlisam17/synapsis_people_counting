CREATE TABLE areas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    description TEXT,
    polygon_coords TEXT NOT NULL,
    created_at TEXT DEFAULT (CURRENT_TIMESTAMP),
    updated_at TEXT DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE detections (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    track_id TEXT,
    timestamp TEXT NOT NULL,
    frame_index INTEGER,
    bbox_x1 REAL,
    bbox_y1 REAL,
    bbox_x2 REAL,
    bbox_y2 REAL,
    area_id INTEGER,
    is_inside BOOLEAN,
    FOREIGN KEY (area_id) REFERENCES areas(id)
);

CREATE TABLE events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    track_id TEXT NOT NULL,
    area_id INTEGER NOT NULL,
    timestamp TEXT NOT NULL,
    event_type TEXT NOT NULL,
    FOREIGN KEY (area_id) REFERENCES areas(id)
);
