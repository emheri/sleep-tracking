# 💤 Sleep Record API

A simple Ruby on Rails 8 API-only app to help users track their sleep patterns. Users can clock in/out of sleep, follow other users, and view a feed of their followings' sleep records.

---

## ⚙️ Tech Stack

- Ruby 3.1.4
- Rails 8.0.2 (API only)
- PostgreSQL
- JWT Authentication
- RSpec (for testing)
- Docker & Docker Compose

---

## 🚀 Features

### ✅ Authentication
- Register new users
- Login with email and password
- Returns JWT `access_token` and `expires_in`
- All protected endpoints require `Authorization: Bearer <token>`

### 🛌 Sleep Tracking
- Clock-in: Start sleep
- Clock-out: End sleep
- Auto clock-out after 12 hours if forgotten
- Only one clock-in allowed per day
- View all your sleep records

### 👥 Social
- Follow and unfollow other users
- View past week's sleep records from followings
- Feed is sorted by sleep duration (longest first)

---

## 🧱 Setup (with Docker)

```bash
# Clone the repository
git clone https://github.com/your-username/sleep-record-api.git
cd sleep-record-api

# Build and start the services
docker-compose build
docker-compose up -d

# Set up the database
docker-compose exec app rails db:setup

# To start the app
docker-compose exec app bin/dev -b 0.0.0.0

# Running test
docker-compose exec app bundle exec rspec
