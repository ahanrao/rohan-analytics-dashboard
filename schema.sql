-- ============================================================
-- schema.sql — Rohan Corporation Analytics Database
-- Mock database schema for AI Property Assistant Dashboard
-- Covers: Properties · Users · Sessions · Leads · Chat · Visits
-- ============================================================

-- ── TABLE 1: properties ──────────────────────────────────────
-- Stores all real estate properties listed by Rohan Corporation

CREATE TABLE properties (
    id            VARCHAR(10)   NOT NULL,
    name          VARCHAR(100)  NOT NULL,
    location      VARCHAR(150)  NOT NULL,
    type          VARCHAR(50)   NOT NULL,   -- e.g. '2BHK/3BHK/4BHK'
    price_start   BIGINT        NOT NULL,   -- Starting price in INR
    status        VARCHAR(20)   NOT NULL DEFAULT 'Active',

    PRIMARY KEY (id)
);

-- Sample data
INSERT INTO properties VALUES
    ('P001', 'Rohan Marina One', 'Surathkal, Mangaluru',  '2BHK/3BHK/4BHK', 8500000, 'Active'),
    ('P002', 'Mukka',            'Mukka, Mangaluru',       '2BHK/3BHK',      6500000, 'Active'),
    ('P003', 'Rohan Sea View',   'Mannagudda, Mangaluru',  '2BHK/3BHK',      7200000, 'Active');


-- ── TABLE 2: users ────────────────────────────────────────────
-- Registered users who interacted with the chatbot

CREATE TABLE users (
    id            VARCHAR(10)   NOT NULL,
    name          VARCHAR(100)  NOT NULL,
    city          VARCHAR(50)   NOT NULL,
    phone         VARCHAR(20)   NULL,
    created_at    DATE          NOT NULL DEFAULT CURRENT_DATE,

    PRIMARY KEY (id)
);

-- Sample data (5 of 100 rows)
INSERT INTO users VALUES
    ('U001', 'Arjun Sharma',  'Mumbai',    '+91 9000001000001', '2024-10-01'),
    ('U002', 'Priya Nair',    'Chennai',   '+91 9000002000002', '2024-10-02'),
    ('U003', 'Rohan Hegde',   'Mysuru',    '+91 9000003000003', '2024-10-03'),
    ('U004', 'Sneha Bhat',    'Mangaluru', '+91 9000004000004', '2024-10-04'),
    ('U005', 'Kiran Shetty',  'Hyderabad', '+91 9000005000005', '2024-10-05');


-- ── TABLE 3: sessions ─────────────────────────────────────────
-- Each chatbot conversation session initiated by a user

CREATE TABLE sessions (
    id                  VARCHAR(10)   NOT NULL,
    user_id             VARCHAR(10)   NOT NULL,
    property_id         VARCHAR(10)   NULL,
    started_at          DATE          NOT NULL,
    duration_mins       INT           NOT NULL,
    message_count       INT           NOT NULL DEFAULT 0,
    converted_to_lead   BOOLEAN       NOT NULL DEFAULT FALSE,

    PRIMARY KEY (id),
    FOREIGN KEY (user_id)     REFERENCES users(id),
    FOREIGN KEY (property_id) REFERENCES properties(id)
);

-- Sample data (5 of 259 rows)
INSERT INTO sessions VALUES
    ('S0001', 'U001', 'P001', '2024-10-01', 14, 7,  TRUE),
    ('S0002', 'U002', 'P002', '2024-10-01', 11, 6,  TRUE),
    ('S0003', 'U003', 'P003', '2024-10-01', 13, 8,  TRUE),
    ('S0004', 'U004', 'P001', '2024-10-02',  9, 5,  FALSE),
    ('S0005', 'U005', 'P002', '2024-10-02', 16, 10, FALSE);


-- ── TABLE 4: leads ────────────────────────────────────────────
-- Leads generated from chatbot sessions (main sales pipeline)

CREATE TABLE leads (
    id            VARCHAR(10)   NOT NULL,
    session_id    VARCHAR(10)   NOT NULL,
    user_id       VARCHAR(10)   NOT NULL,
    property_id   VARCHAR(10)   NOT NULL,
    status        VARCHAR(30)   NOT NULL DEFAULT 'Pending',
    created_at    DATE          NOT NULL DEFAULT CURRENT_DATE,

    PRIMARY KEY (id),
    FOREIGN KEY (session_id)   REFERENCES sessions(id),
    FOREIGN KEY (user_id)      REFERENCES users(id),
    FOREIGN KEY (property_id)  REFERENCES properties(id),

    -- Allowed status values
    CONSTRAINT chk_lead_status CHECK (
        status IN ('Pending','Called','Negotiation','Visit Scheduled','Converted','Not Interested')
    )
);

-- Sample data (5 of 114 rows)
INSERT INTO leads VALUES
    ('L001', 'S0001', 'U001', 'P001', 'Pending',          '2024-10-01'),
    ('L002', 'S0002', 'U002', 'P002', 'Not Interested',   '2024-10-01'),
    ('L003', 'S0003', 'U003', 'P003', 'Negotiation',      '2024-10-01'),
    ('L004', 'S0004', 'U004', 'P001', 'Called',           '2024-10-02'),
    ('L005', 'S0005', 'U005', 'P002', 'Converted',        '2024-10-02');


-- ── TABLE 5: chat_messages ────────────────────────────────────
-- All individual messages exchanged in every session

CREATE TABLE chat_messages (
    id          VARCHAR(10)   NOT NULL,
    session_id  VARCHAR(10)   NOT NULL,
    role        VARCHAR(10)   NOT NULL,     -- 'user' or 'bot'
    text        TEXT          NOT NULL,
    intent      VARCHAR(30)   NULL,         -- detected intent category
    timestamp   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    FOREIGN KEY (session_id) REFERENCES sessions(id),

    CONSTRAINT chk_role CHECK (role IN ('user', 'bot'))
);

-- Sample data (5 of 1813 rows)
INSERT INTO chat_messages VALUES
    ('M00001', 'S0001', 'user', 'What is the price of Rohan Marina One?',          'Pricing',    '2024-10-01 09:00:00'),
    ('M00002', 'S0001', 'bot',  'Rohan Marina One starts from ₹85L. 2/3/4BHK.',    NULL,         '2024-10-01 09:00:05'),
    ('M00003', 'S0001', 'user', 'What amenities does Rohan Marina One have?',       'Amenities',  '2024-10-01 09:01:10'),
    ('M00004', 'S0001', 'bot',  'It has pool, gym, clubhouse, 24/7 security.',      NULL,         '2024-10-01 09:01:15'),
    ('M00005', 'S0001', 'user', 'How do I schedule a site visit?',                  'Booking',    '2024-10-01 09:02:00');


-- ── TABLE 6: site_visits ──────────────────────────────────────
-- Property site visits scheduled through the chatbot

CREATE TABLE site_visits (
    id              VARCHAR(10)   NOT NULL,
    lead_id         VARCHAR(10)   NOT NULL,
    property_id     VARCHAR(10)   NOT NULL,
    status          VARCHAR(20)   NOT NULL DEFAULT 'Pending',
    scheduled_date  DATE          NOT NULL,

    PRIMARY KEY (id),
    FOREIGN KEY (lead_id)      REFERENCES leads(id),
    FOREIGN KEY (property_id)  REFERENCES properties(id),

    CONSTRAINT chk_visit_status CHECK (
        status IN ('Completed','Confirmed','Pending','Cancelled','Rescheduled')
    )
);

-- Sample data (5 of 70 rows)
INSERT INTO site_visits VALUES
    ('V001', 'L001', 'P001', 'Completed',   '2024-10-06'),
    ('V002', 'L002', 'P002', 'Confirmed',   '2024-10-07'),
    ('V003', 'L003', 'P003', 'Pending',     '2024-10-08'),
    ('V004', 'L004', 'P001', 'Cancelled',   '2024-10-09'),
    ('V005', 'L005', 'P002', 'Rescheduled', '2024-10-10');


-- ============================================================
-- ENTITY RELATIONSHIPS SUMMARY
-- ============================================================
--
--   properties  ──<  sessions       sessions.property_id  → properties.id
--   users       ──<  sessions       sessions.user_id      → users.id
--   sessions    ──<  leads          leads.session_id      → sessions.id
--   users       ──<  leads          leads.user_id         → users.id
--   properties  ──<  leads          leads.property_id     → properties.id
--   sessions    ──<  chat_messages  chat_messages.session_id → sessions.id
--   leads       ──<  site_visits    site_visits.lead_id   → leads.id
--   properties  ──<  site_visits    site_visits.property_id → properties.id
--
-- ============================================================
-- KEY QUERIES USED IN DASHBOARD
-- ============================================================

-- Total users, sessions, leads
-- SELECT COUNT(*) FROM users;
-- SELECT COUNT(*) FROM sessions;
-- SELECT COUNT(*) FROM leads;

-- Conversion rate
-- SELECT ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sessions), 2) AS conversion_rate
-- FROM leads;

-- Sessions per property
-- SELECT p.name, COUNT(s.id) AS session_count
-- FROM properties p
-- LEFT JOIN sessions s ON s.property_id = p.id
-- GROUP BY p.name;

-- Lead funnel breakdown
-- SELECT status, COUNT(*) AS count
-- FROM leads
-- GROUP BY status
-- ORDER BY count DESC;

-- Top user messages by intent
-- SELECT intent, COUNT(*) AS count
-- FROM chat_messages
-- WHERE role = 'user'
-- GROUP BY intent
-- ORDER BY count DESC;

-- Average session duration
-- SELECT ROUND(AVG(duration_mins), 1) AS avg_duration FROM sessions;

-- City-wise user distribution
-- SELECT city, COUNT(*) AS user_count
-- FROM users
-- GROUP BY city
-- ORDER BY user_count DESC;
