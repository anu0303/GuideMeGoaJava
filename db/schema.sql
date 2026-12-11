-- ============================================================
-- GuideMe Goa — Database Schema
-- Local Tourism Guide App | MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS guideme_goa
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE guideme_goa;

-- ------------------------------------------------------------
-- categories: Beaches, Heritage, Nightlife, Nature, Food, etc.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS categories (
  category_id   INT AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(60)  NOT NULL UNIQUE,
  icon          VARCHAR(20)  NOT NULL DEFAULT 'map-pin',
  description   VARCHAR(255)
);

-- ------------------------------------------------------------
-- places: tourist attractions, beaches, landmarks
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS places (
  place_id      INT AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(120) NOT NULL,
  category_id   INT NOT NULL,
  region        VARCHAR(60)  NOT NULL,          -- e.g. North Goa, South Goa
  latitude      DECIMAL(9,6) NOT NULL,
  longitude     DECIMAL(9,6) NOT NULL,
  description   TEXT,
  best_time     VARCHAR(120),                    -- e.g. "Oct–Mar, sunset"
  entry_fee     VARCHAR(60)  DEFAULT 'Free',
  rating        DECIMAL(2,1) DEFAULT 0.0,
  image_url     VARCHAR(255),
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ------------------------------------------------------------
-- guidelines: local do's and don'ts, can be tied to a place
-- or apply generally (place_id NULL = applies to all of Goa)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS guidelines (
  guideline_id  INT AUTO_INCREMENT PRIMARY KEY,
  place_id      INT NULL,
  type          ENUM('do','dont') NOT NULL,
  text          VARCHAR(255) NOT NULL,
  FOREIGN KEY (place_id) REFERENCES places(place_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- ------------------------------------------------------------
-- users: tourists / admin (kept minimal for the lab project)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
  user_id       INT AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(100) NOT NULL,
  email         VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('tourist','admin') NOT NULL DEFAULT 'tourist',
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- favorites: tourists bookmarking places (many-to-many)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS favorites (
  user_id       INT NOT NULL,
  place_id      INT NOT NULL,
  saved_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, place_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
  FOREIGN KEY (place_id) REFERENCES places(place_id) ON DELETE CASCADE
);

CREATE INDEX idx_places_category ON places(category_id);
CREATE INDEX idx_places_region ON places(region);
CREATE INDEX idx_guidelines_place ON guidelines(place_id);
