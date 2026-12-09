CREATE TABLE event (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

CREATE TABLE team (
    id SERIAL PRIMARY KEY,
    event_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    points INTEGER DEFAULT 0,

    FOREIGN KEY (event_id)
        REFERENCES event(id)
);

CREATE TABLE "user" (
    id SERIAL PRIMARY KEY,
    team_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    qr_code VARCHAR(255) UNIQUE,

    FOREIGN KEY (team_id)
        REFERENCES team(id)
);

CREATE TABLE task (
    id SERIAL PRIMARY KEY,
    event_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    answer TEXT,
    points INTEGER,
    task_type VARCHAR(50),

    FOREIGN KEY (event_id)
        REFERENCES event(id)
);

CREATE TABLE team_task (
    id SERIAL PRIMARY KEY,
    team_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    task_order INTEGER,
    status VARCHAR(20) DEFAULT 'NOT_STARTED',
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    points_awarded INTEGER,

    FOREIGN KEY (team_id)
        REFERENCES team(id),

    FOREIGN KEY (task_id)
        REFERENCES task(id)
);

CREATE TABLE submission (
    id SERIAL PRIMARY KEY,
    team_task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    answer TEXT,
    is_correct BOOLEAN,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (team_task_id)
        REFERENCES team_task(id),

    FOREIGN KEY (user_id)
        REFERENCES "user"(id)
);