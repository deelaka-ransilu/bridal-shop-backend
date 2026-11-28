# Quick start

Run the whole system on your own machine: Spring Boot backend, Next.js frontend and PostgreSQL.
The shop name shown inside the app ("Blanche Bridal") is a fictional boutique.

## What you need

- JDK 21
- PostgreSQL 14 or newer (developed on 18; Flyway prints a warning on 18 but the migrations run fine)
- Node.js 20 or newer
- Git
- A free Cloudinary account (product image uploads)

Optional, each switches on one feature: a Gmail app password (emails), Google OAuth credentials
(Google sign-in), a PayHere sandbox account (payments), a Google service account (Calendar sync).
Without them the rest of the app still works.

## 1. Get the code

```bash
git clone https://github.com/deelaka-ransilu/bridal-shop-backend.git
git clone https://github.com/deelaka-ransilu/bridal-shop-frontend.git
```

## 2. Create the database

```bash
psql -U postgres -c "CREATE DATABASE bridal_shop;"
```

The tables are created automatically by Flyway when the backend starts (38 migrations).

## 3. Configure the backend

```bash
cd bridal-shop-backend
# Windows PowerShell
Copy-Item src/main/resources/application-local.yml.example src/main/resources/application-local.yml
# Linux / macOS
cp src/main/resources/application-local.yml.example src/main/resources/application-local.yml
```

Edit `src/main/resources/application-local.yml`. This file is git-ignored; never commit it.

| Setting | What to put |
|---|---|
| `spring.datasource.*` | `jdbc:postgresql://localhost:5432/bridal_shop` plus your Postgres user and password |
| `jwt.secret` | A random string of 48+ characters. Git Bash / Linux / macOS: `openssl rand -base64 48`. PowerShell: `$b = New-Object byte[] 48; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b); [Convert]::ToBase64String($b)` |
| `cloudinary.*` | Cloud name, API key and secret from your Cloudinary dashboard |
| `app.frontend-url` | `http://localhost:3000` (must match the frontend exactly, or the browser blocks requests) |
| `spring.mail.*`, `google.client-id`, `payhere.*` | Real values only if you want those features. Placeholders are fine to start the app. |
| `google.calendar.enabled` | Leave `false` unless you have a service account |

## 4. Start the backend

```bash
# Windows
.\mvnw.cmd spring-boot:run
# Linux / macOS
./mvnw spring-boot:run
```

Wait for "Started BackendApplication", then open `http://localhost:8080/actuator/health`.
If you have not configured email, the overall status may show DOWN because of the mail check.
That is expected and the app still works.

## 5. Load the demo catalog (optional but recommended)

A fresh database is an empty shop. This loads 9 categories, 19 products, product and gallery images
and the appointment time slots. Run it from the `bridal-shop-backend` folder:

```bash
psql -U postgres -d bridal_shop -v ON_ERROR_STOP=1 -1 -f docs/demo-data/catalog-data.sql
```

## 6. Start the frontend

```bash
cd ../bridal-shop-frontend
npm install
# Windows PowerShell
Copy-Item env.local.example .env.local
# Linux / macOS
cp env.local.example .env.local
```

Edit `.env.local`: set `NEXTAUTH_SECRET` to a random string (32+ characters), set
`NEXT_PUBLIC_CLOUDINARY_CLOUD_NAME` to your cloud name, and fill the Google values only if you use
Google sign-in. Then:

```bash
npm run dev
```

Open `http://localhost:3000`.

## 7. Create an admin account

The database starts with no users.

1. Register at `http://localhost:3000/register`.
2. New accounts need email verification. If you have not configured email, activate and promote the
   account directly in the database:

```bash
psql -U postgres -d bridal_shop -c "UPDATE users SET role = 'ADMIN', status = 'ACTIVE' WHERE email = 'the-email-you-registered';"
```

3. Log in at `/login`. The admin area is under `/admin`. From there you can create more admin and
   employee accounts.

## Troubleshooting

- **"Please verify your email before logging in":** run the SQL in step 7.
- **Backend stops with "Could not resolve placeholder":** a setting is missing in `application-local.yml`.
  Every key in the example file needs a value.
- **Browser shows CORS errors:** `app.frontend-url` must be exactly `http://localhost:3000`, no trailing slash.
- **Port 8080 already in use:** stop the other process, or set `server.port` in `application-local.yml`.

## Known limitations

- No hosted demo. Free hosting tiers block outbound email and put the backend to sleep.
- Payments use the PayHere sandbox only.
- Google Calendar sync and email need your own credentials.