# Rohan Corporation — AI Property Assistant Analytics Dashboard

A real-time analytics dashboard for the Rohan Corporation AI chatbot, built to analyse user interactions, lead generation, and property enquiries across 3 properties in Mangaluru.

---

## Live Demo

> Open `index.html` in any browser — no server required.
> Or view via GitHub Pages: `https://<your-username>.github.io/rohan-analytics-dashboard`

---

## Project Structure

```
rohan-analytics-dashboard/
├── index.html     → Main analytics dashboard (frontend)
├── db.js          → Mock database (all 6 tables as JS objects)
├── schema.sql     → Full SQL schema with CREATE TABLE + sample INSERT statements
└── README.md      → This file
```

---

## Database Schema

The dashboard is powered by a mock database with **6 tables**:

| Table | Rows | Description |
|---|---|---|
| `properties` | 3 | Real estate properties listed by Rohan Corporation |
| `users` | 100 | Users who interacted with the chatbot |
| `sessions` | 259 | Individual chatbot conversation sessions |
| `leads` | 114 | Sales leads generated from sessions |
| `chat_messages` | 1813 | All messages exchanged in every session |
| `site_visits` | 70 | Property visits scheduled via chatbot |

### Entity Relationships

```
properties  ──<  sessions       (property_id)
users       ──<  sessions       (user_id)
sessions    ──<  leads          (session_id)
users       ──<  leads          (user_id)
properties  ──<  leads          (property_id)
sessions    ──<  chat_messages  (session_id)
leads       ──<  site_visits    (lead_id)
properties  ──<  site_visits    (property_id)
```

---

## Key Metrics (Calculated from DB)

| Metric | Value | Formula |
|---|---|---|
| Conversion Rate | 44% | leads.count / sessions.count × 100 |
| Avg Session Duration | 13.9 min | SUM(duration_mins) / sessions.count |
| Avg Messages/Session | 7.2 | SUM(message_count) / sessions.count |
| Marina One Lead Share | 33% | leads WHERE property='P001' / total leads |
| Visit Completion Rate | 20% | visits WHERE status='Completed' / total visits |

---

## Dashboard Sections

- **Overview KPIs** — Total users, sessions, leads, conversion rate
- **Traffic Analysis** — Sessions over time, city-wise user distribution
- **Property & Lead Performance** — Enquiries per property, lead funnel, visit outcomes
- **Chat Analysis** — Top messages, intent breakdown, conversation sample, suggestion chips
- **Database Schema Viewer** — Live clickable view of all 6 tables with columns, types, keys, and sample data
- **Live Calculations Panel** — Shows exactly how each KPI is computed from the DB

---

## Tech Stack

- **Frontend:** HTML, CSS, JavaScript (Vanilla)
- **Charts:** Chart.js 4.4.1
- **Fonts:** Syne + DM Sans (Google Fonts)
- **Database:** Mock JS object (`db.js`) — no backend required
- **Schema:** Standard SQL (`schema.sql`) — compatible with MySQL / PostgreSQL / SQLite

---

## How It Works

All data flows from `db.js` → computed via JavaScript functions → rendered into charts and tables in `index.html`. No external API calls. All KPIs are calculated live from the mock database on page load.

```
db.js (mock DB)
    ↓
CALC functions (conversion rate, avg duration, intent counts...)
    ↓
index.html (charts, KPI cards, schema viewer, calculations panel)
```

---

## Properties Covered

| ID | Name | Location |
|---|---|---|
| P001 | Rohan Marina One | Surathkal, Mangaluru |
| P002 | Mukka | Mukka, Mangaluru |
| P003 | Rohan Sea View | Mannagudda, Mangaluru |

---

*Built for Rohan Corporation internship project — Mangaluru*
