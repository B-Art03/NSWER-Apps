CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    nswer_since smallint DEFAULT 0, -- year when user became nswer
    birth_year smallint DEFAULT 0, -- year of birth for korean app
    permission_level smallint DEFAULT 0, -- 0 = regular user, 1 = korean admin, 2 = global admin
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    profile_picture VARCHAR(255) DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS content (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    publish_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT REFERENCES users(id),
    source_url VARCHAR(255),
    content_type VARCHAR(50) DEFAULT 'article', -- e.g., article, video, image
    status VARCHAR(50) DEFAULT 'draft' -- e.g., draft, published, archived
);