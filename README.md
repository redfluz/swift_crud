# Swift CRUD

A small server-rendered HTML CRUD application using Swift, Vapor, Leaf, Fluent and MySQL.

## Requirements

- Swift 6
- MySQL
- macOS 13 or later

## Database

Create the database and table using the supplied SQL:

```bash
mysql -u root -p < schema.sql
```

The table contains exactly these columns:

- `id`
- `name`
- `age`

There are no timestamp columns.

The application expects the `users` table to exist. It does not run migrations or modify the database schema automatically.

## Environment

Copy the sample file:

```bash
cp .env.sample .env
```

Update the database credentials in `.env`.

Vapor automatically reads `.env` from the project working directory.

## Run

```bash
swift run
```

Open:

```text
http://127.0.0.1:3000
```

## Routes

| Method | Path | Purpose |
|---|---|---|
| GET | `/` | List users |
| GET | `/users/new` | Show create form |
| POST | `/users` | Create user |
| GET | `/users/:id/edit` | Show edit form |
| POST | `/users/:id` | Update user |
| POST | `/users/:id/delete` | Delete user |

## Project layout

```text
Resources/Views/
├── layout.leaf
└── users/
    ├── index.leaf
    └── form.leaf
Sources/SwiftCRUD/
├── Controllers/
│   └── UserController.swift
├── Models/
│   └── User.swift
├── Repositories/
│   └── UserRepository.swift
├── Services/
│   └── UserService.swift
├── Views/
│   └── ViewContexts.swift
├── configure.swift
├── entrypoint.swift
└── routes.swift
```

HTML is rendered with Leaf templates from `Resources/Views`. No JavaScript frontend framework or separate frontend application is used.
