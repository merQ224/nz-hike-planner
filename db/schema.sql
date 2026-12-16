CREATE TABLE hikes (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT UNIQUE NOT NULL,
    region TEXT NOT NULL,
    distance_km  NUMERIC(5, 1) NOT NULL CHECK (distance_km > 0),
    duration_min_hours NUMERIC(4, 1) NOT NULL,
    duration_max_hours NUMERIC(4, 1) NOT NULL,
    difficulty TEXT NOT NULL CHECK (difficulty IN ('easy', 'moderate', 'hard')),
    track_type TEXT NOT NULL CHECK (track_type IN ('loop', 'return', 'one-way')),
    status TEXT NOT NULL DEFAULT 'wishlist' CHECK (status IN ('done', 'wishlist')),
    description TEXT NOT NULL,
    my_notes TEXT,
    source_url TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT duration_min_not_above_max CHECK (duration_max_hours >= duration_min_hours)
);

-- \dt lists all tables
-- \dx lists installed extensions (you'd see vector there)
-- \q quits psql