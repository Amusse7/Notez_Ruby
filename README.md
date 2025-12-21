# 📒 Notez – Client Notes + CRM App (Ruby on Rails)

Notez is a lightweight CRM-style application that lets users manage clients, record notes, review activity history, and search through client information. Built with **Ruby on Rails**, **PostgreSQL**, and **Tailwind CSS**, it delivers a clean, modern UI and a fast backend — perfect for real client tracking or portfolio demonstration.

---

## 🚀 Features

### 👤 Authentication

- Secure login + registration using Devise
- User-specific data isolation

### 🧾 Client Management

- Create, edit, delete, and view clients
- Track status: Lead / Active / Archived
- Contact info fields (email, phone, company)

### 📝 Notes per Client

- Add notes directly to client pages
- Categorize: call / meeting / email / other
- Notes timeline with timestamp + sorting
- Edit + delete notes

### 📊 Activity Dashboard

- Global notes feed across all clients
- Reverse chronological timeline

### 🎨 Modern UI

- Fully styled using Tailwind CSS
- Responsive + elegant design

### 🧪 Demo Mode Included

- Auto-generated demo user
- Fake clients + notes for testing
- Login: `demo@example.com` / `password`

---

## 🛠️ Tech Stack

| Layer    | Technology         |
| -------- | ------------------ |
| Backend  | Ruby on Rails      |
| Frontend | ERB + Tailwind CSS |
| Database | PostgreSQL         |
| Auth     | Devise             |
| Styling  | Tailwind           |
| Seeds    | Faker              |

---

## 📂 Project Structure

notez/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb
│   │   ├── clients_controller.rb
│   │   ├── notes_controller.rb
│   │   └── activity_controller.rb
│   │
│   ├── models/
│   │   ├── user.rb
│   │   ├── client.rb
│   │   ├── note.rb
│   │   ├── tag.rb
│   │   └── client_tag.rb
│   │
│   ├── views/
│   │   ├── layouts/
│   │   ├── clients/
│   │   ├── notes/
│   │   ├── activity/
│   │   └── home/
│   │
│   └── assets/
│       ├── builds/                  # compiled Tailwind output
│       └── stylesheets/
│           └── application.tailwind.css
│
├── config/
│   ├── routes.rb
│   ├── database.yml
│   └── environments/
│
├── db/
│   ├── migrate/
│   └── seeds.rb
│
├── Gemfile
├── Rakefile
└── README.md


---

## 📦 Getting Started

### 1️⃣ Install dependencies

```bash
bundle install
```

### 2️⃣ Setup database

```bash
rails db:create
rails db:migrate
```

### 3️⃣ Seed database (optional demo data)

```bash
rails db:seed
```

### 4️⃣ Start the server

```bash
bin/rails server
```

### Visit:

```bash
http://localhost:3000
```

### 🔐 Demo Login

```bash
Email: demo@example.com
Password: password
```

### 🧭 Roadmap (optional future upgrades)

- Advanced full-text search using pg_search

- Client tagging + tag filters

- File uploads for documents

- API endpoints + mobile app

### 🧑‍💻 Author

- Abdulkadir Musse © 2025
