# Blanche Bridal — Backend

The Spring Boot API powering **Blanche Bridal**, a Smart Bridal Assistance
system for a Sri Lankan bridal boutique. It handles authentication and
role-based access (Admin / Employee / Customer), the product catalog,
orders and a 7-stage custom production pipeline, rentals, appointments
(with Google Calendar sync), PayHere payments, PDF receipts, refunds, and
reporting.

This is the backend half of the system. The frontend (Next.js) lives in a
sibling repo, [`blanche-bridal-frontend`](https://github.com/deelaka-ransilu/blanche-bridal-frontend).

## Tech stack

- **Framework:** Spring Boot 3.5, Java 21, Maven (via the included wrapper)
- **Security:** Spring Security 6, stateless JWT authentication + Google OAuth
- **Database:** PostgreSQL, schema managed by Flyway (versioned migrations)
- **Integrations:** Cloudinary (images/PDFs), PayHere (payments), Google
  Calendar (appointments), Spring Mail (transactional email), iText 7 (PDF
  receipts)

## Prerequisites

- JDK 21
- PostgreSQL 14+, running locally or reachable remotely
- Git

A separate Maven install is **not** required — `./mvnw` / `mvnw.cmd`
downloads the correct Maven version automatically.

## 1. Clone

```bash
git clone https://github.com/deelaka-ransilu/blanche-bridal-backend.git
cd blanche-bridal-backend
```

## 2. Third-party accounts needed first

Before configuring the app, create accounts / credentials for:

| Service | What you need |
|---|---|
| [Cloudinary](https://cloudinary.com) | Cloud Name, API Key, API Secret |
| [PayHere](https://www.payhere.lk) (sandbox) | Merchant ID, Merchant Secret |
| Google Cloud Console | OAuth 2.0 Client ID/Secret, Calendar API-enabled Service Account (Base64 JSON key), Calendar ID |
| Gmail | App Password (requires 2-Step Verification enabled) |

## 3. Database

Create an empty PostgreSQL database, e.g.:

```sql
CREATE DATABASE blanche_bridal;
```

No manual schema work is needed — Flyway runs all versioned migrations
(`V1` → `V38`) automatically on first startup.

## 4. Configure `application-local.yml`

The committed `application.yml` reads secrets from a second file that is
**intentionally excluded from Git** (see `.gitignore`). Create it at:

```
src/main/resources/application-local.yml
```

using this shape (values are yours to fill in from Step 2):

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/blanche_bridal
    username: REMOVED
    password: REMOVED
  mail:
    username: REMOVED
    password: REMOVED

jwt:
  secret: <a long random string, 256-bit or more>

google:
  client-id: <oauth-client-id>
  calendar-id: <calendar-id>
  service-account-key: <base64-encoded-service-account-json>
  calendar:
    enabled: true

cloudinary:
  cloud-name: <cloud-name>
  api-key: <api-key>
  api-secret: <api-secret>
  folder: blanche-bridal

payhere:
  merchant-id: <merchant-id>
  secret: <merchant-secret>
  sandbox: true
  return-url: http://localhost:3000/checkout/success
  cancel-url: http://localhost:3000/checkout/cancel
  notify-url: http://localhost:8080/api/payments/notify   # see note below

app:
  frontend-url: http://localhost:3000
```

> **Never commit this file.** It's already in `.gitignore`.

> **PayHere webhook, local testing only:** PayHere calls `notify-url` from
> its own servers, so `localhost` can't receive it directly. Use a tunnel
> (e.g. `ngrok http 8080`) and point `notify-url` at the public tunnel URL
> plus `/api/payments/notify`. Not needed once deployed with a public
> backend URL.

## 5. Run

```bash
./mvnw spring-boot:run

# Windows:
mvnw.cmd spring-boot:run
```

The API starts on `http://localhost:8080`. Confirm it's healthy:

```
GET http://localhost:8080/actuator/health   →  {"status":"UP"}
```

## Project structure

```
src/main/java/com/blanchebridal/backend/
├── auth/          Authentication, JWT, refresh tokens
├── user/           Users, customer profiles, measurements, admin
├── product/         Catalog, categories, reviews
├── order/            Orders, custom quotes, production stage tracking
├── rental/            Rental bookings and scheduler
├── appointment/        Appointments, custom design requests, Google Calendar
├── payment/             PayHere integration, receipts (iText 7)
├── refund/                Refunds and bank-transfer details
├── report/                 Revenue/discount/refund reporting
├── gallery/                Gallery images
├── inquiry/                Customer inquiries
├── shared/                 Cross-cutting services (email)
└── config/                 Security, CORS, Cloudinary, Google Calendar config
```

Each feature module follows the same layout: `controller` → `service` (+
`impl`) → `repository` → `entity`, with request/response DTOs under `dto`.

## Testing

```bash
./mvnw test
```

JUnit 5 + Mockito tests cover authentication, order management, and
payment controllers (`src/test/java`).

## Troubleshooting

- **`ECONNREFUSED` from the frontend** — this backend isn't running yet.
- **Flyway checksum mismatch** — a migration file was edited after being
  applied; never edit an already-run migration.
- **Google Calendar silently not syncing** — check
  `google.calendar.enabled: true` and that the service account key is
  valid Base64.
- **Payments stuck "pending"** — the PayHere webhook can't reach
  `notify-url`; see the note in Step 4.
- **Emails not sending** — confirm you're using a Gmail **App Password**,
  not the account's normal login password.

## Deploy

Any host supporting Java 21 with a managed PostgreSQL instance (e.g. a VPS,
Render, Railway, AWS Elastic Beanstalk). Set `payhere.sandbox: false` only
once a live, approved PayHere merchant account is in place.
