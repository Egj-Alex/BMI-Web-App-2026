-- Schema für die Datenbank bmi_app (auch manuell in pgAdmin ausführbar).
-- Docker führt diese Datei nur bei einer neuen, leeren Datenbank aus.
BEGIN;

CREATE TABLE IF NOT EXISTS app_settings (
    id integer PRIMARY KEY CHECK (id = 1),
    data jsonb NOT NULL
);

CREATE TABLE IF NOT EXISTS bmi_entries (
    id serial PRIMARY KEY,
    name varchar(100),
    weight_kg numeric(6,2) NOT NULL,
    height_cm numeric(6,2) NOT NULL,
    bmi numeric(5,2) NOT NULL,
    category varchar(50) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now()
);

COMMIT;
