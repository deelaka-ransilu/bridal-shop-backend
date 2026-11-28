# Bridal Shop Management System — Backend

> **New here?** Start with [docs/QUICKSTART.md](docs/QUICKSTART.md) for a step-by-step local setup.

The Spring Boot 3 enterprise REST API powering **Blanche Bridal**, a Smart Bridal Assistance and Boutique Management System engineered for a premier bridal boutique in Sri Lanka. It orchestrates authentication and role-based access control (Admin, Employee, Customer), ready-to-wear e-commerce orders, bespoke gown custom design with a 7-stage production tracking pipeline, bridal gown rentals with two-stage split payments, appointment scheduling synchronized with Google Calendar, multi-gateway payments (PayHere, Bank Transfer, Cash), automated iText 7 PDF receipt generation, refund processing, and financial reporting.

This repository represents the backend service. The frontend web application (Next.js 16 App Router) is located in the sibling repository: [`blanche-bridal-frontend`](https://github.com/deelaka-ransilu/blanche-bridal-frontend).

---

## Table of Contents

- [Key Business Capabilities](#key-business-capabilities)
- [System Architecture](#system-architecture)
- [Tech Stack & Dependencies](#tech-stack--dependencies)
- [Prerequisites](#prerequisites)
- [Third-Party Accounts & Credentials](#third-party-accounts--credentials)
- [Database Setup & Migrations](#database-setup--migrations)
- [Configuration Guide (`application-local.yml`)](#configuration-guide-application-localyml)
- [Running the Application](#running-the-application)
- [Initial Admin Account Creation](#initial-admin-account-creation)
- [REST API Reference](#rest-api-reference)
- [Automated Production Pipeline & Workflows](#automated-production-pipeline--workflows)
- [Testing & Quality Assurance](#testing--quality-assurance)
- [Troubleshooting & FAQs](#troubleshooting--faqs)
- [Production Deployment](#production-deployment)

---

## Key Business Capabilities

1. **Role-Based Access Control (RBAC):**
   - Three distinct authority roles: `ADMIN`, `EMPLOYEE`, and `CUSTOMER`.
   - Stateless JWT authentication (15-minute access tokens) paired with rotating, database-persisted single-use refresh tokens stored in HttpOnly cookies.
   - Google OAuth 2.0 token verification for seamless single sign-on.
   - Account email verification and password reset workflows via Gmail SMTP.

2. **Catalog & Inventory Management:**
   - Soft-deletable categories categorized by `PURCHASE`, `RENTAL`, or `BOTH`.
   - Rich product models with multi-image Cloudinary gallery integration, category linking, available sizes, purchase price, rental price per day, and dress value (replacement value).

3. **Ready-to-Wear Purchase & Cart Orders:**
   - Full checkout lifecycle: `PENDING`, `CONFIRMED`, `PROCESSING`, `SHIPPED`, `DELIVERED`, `CANCELLED`, `REFUNDED`.
   - Automatic inventory deduction upon successful payment.
   - Support for customer-initiated order cancellation and refund requests with bank account details.

4. **Bespoke Custom Dress Pipeline:**
   - Online custom design submission with reference photos, silhouette, fabric choices, and customer body measurements.
   - Admin quote drafting with itemized pricing and expiration timestamps.
   - Customer quote acceptance/rejection flow.
   - **Two-Stage Split Payment Model:** Advance/booking deposit payment to commence production, followed by final balance payment prior to collection.
   - **7-Stage Production Tracking Pipeline:**
     1. `CONSULTATION`
     2. `FABRIC_SOURCING`
     3. `PATTERN_MAKING`
     4. `CUTTING_SEWING`
     5. `EMBROIDERY_BEADING`
     6. `FITTINGS`
     7. `FINAL_FINISHING`
   - Stage assignment to boutique employees, employee progress submissions with image proof, and admin review approval/rejection gates.

5. **Bridal Gown Rental Engine:**
   - Real-time date-blocking calendar algorithm preventing double-booking across rental periods and turnaround buffers.
   - **Two-Stage Rental Payment Model:** Advance booking payment followed by remaining rental fee and dress value security deposit upon fitting/handover.
   - Direct linkage between rental records and fitting appointments (`appointment_id`).
   - Formal handover confirmation and return condition inspection.

6. **Appointment Scheduling & Google Calendar Sync:**
   - Multi-purpose booking: `CONSULTATION`, `FITTING`, `CUSTOM_CONSULTATION`, `CUSTOM_FITTING`.
   - Dynamic time-slot configuration respecting boutique business hours and booking capacity.
   - Bidirectional integration with Google Calendar API using a Google Service Account to create and maintain calendar events automatically.

7. **Multi-Channel Payment Processing:**
   - **PayHere Online Payment Gateway:** MD5 signature hashing, client checkout integration, and asynchronous IPN webhook (`/api/payments/notify`) handling.
   - **Bank Transfer:** Customer bank payment slip upload with admin verification and confirmation.
   - **In-Store Cash Payment:** Instant payment recording by staff for walk-in boutique sales.

8. **Automated PDF Receipt Engine:**
   - High-fidelity PDF generation using iText 7.
   - Receipts stored securely in PostgreSQL as binary (`bytea`) and streamed directly via REST endpoints.
   - Supports purchase receipts, rental split receipts, and refund transaction receipts.

9. **In-Store Walk-in Sales (POS):**
   - Streamlined walk-in workflows enabling staff to rapidly create walk-in customer accounts, record immediate purchases or rental bookings, register on-site fittings, and capture cash payments.

10. **Customer Engagement & Business Intelligence:**
    - Customer product reviews with admin moderation and approval.
    - Public inquiry submissions with admin email reply capabilities.
    - Financial reporting endpoints delivering real-time revenue breakdowns, discount aggregations, and refund summaries.

---

## System Architecture

The application adopts an enterprise-grade layered architecture:

```
src/main/java/com/blanchebridal/backend/
├── appointment/      # Appointments, custom design requests, Google Calendar sync
│   ├── controller/
│   ├── dto/
│   ├── entity/
│   ├── repository/
│   ├── scheduler/
│   └── service/
├── auth/             # JWT filter, OAuth, refresh tokens, token entities
├── config/           # Spring Security, CORS, Cloudinary, Google Calendar beans
├── exception/        # Global exception handling and custom domain errors
├── gallery/          # Boutique showcase photo gallery
├── inquiry/          # Customer inquiries and admin messaging
├── order/            # Purchase orders, custom orders, quotes, production stages
├── payment/          # PayHere integration, IPN webhook, iText 7 PDF receipts
├── product/          # Categories, products, inventory, customer reviews
├── refund/           # Order refunds, customer bank details, payout proofs
├── rental/           # Rental booking engine, date-blocking, handover/returns
├── report/           # Business intelligence, revenue and financial analytics
├── shared/           # Cross-cutting concerns (email sender service)
└── user/             # Users, customer profiles, body measurements, employee/admin management
```

Each domain module maintains strict separation of concerns:
- **`controller/`**: Exposes REST endpoints, validates DTOs, enforces Spring Security role constraints.
- **`service/` & `service/impl/`**: Encapsulates transactional business logic and third-party integrations.
- **`repository/`**: Spring Data JPA repositories querying PostgreSQL.
- **`entity/`**: JPA entities mapped to database tables with audit timestamps.
- **`dto/`**: Request records (`req/`) and response projections (`res/`).

---

## Tech Stack & Dependencies

| Layer / Component | Technology | Version | Description |
|---|---|---|---|
| **Runtime & Language** | Java (JDK) | 21 | Modern LTS Java runtime |
| **Framework** | Spring Boot | 3.5.13 | Core enterprise microframework |
| **Security** | Spring Security | 6.x | Stateless JWT filter + RBAC |
| **JWT** | JJWT (io.jsonwebtoken) | 0.12.3 | HMAC-SHA256 token signing and parsing |
| **Database** | PostgreSQL | 14+ | Relational persistence |
| **Schema Migration** | Flyway | Core + Postgres | Automated versioned migrations (`V1`..`V38`) |
| **ORM** | Spring Data JPA / Hibernate | 6.x | Entity mapping, repositories, transactions |
| **PDF Generation** | iText 7 (kernel, layout, io) | 7.2.5 | High-resolution PDF receipt generation |
| **Image Storage** | Cloudinary Java SDK | 1.36.0 | Media upload, transformation, and storage |
| **Calendar Sync** | Google Calendar API v3 | rev20220715-2.0.0 | Calendar event scheduling with Service Account |
| **Google Auth** | Google API Client / Auth | 2.2.0 / 1.19.0 | Google OAuth2 token verification |
| **Payment Gateway** | PayHere + Commons Codec | Managed | MD5 payment hash signature and IPN webhook |
| **Transactional Email** | Spring Mail (JavaMail) | Managed | SMTP transactional emails via Gmail |
| **Monitoring** | Spring Boot Actuator | Managed | Health and readiness probes (`/actuator/health`) |
| **Testing** | JUnit 5, Mockito, Spring Security Test | Managed | Unit and slice integration tests |

---

## Prerequisites

- **Java Development Kit (JDK):** Version 21 (Eclipse Temurin, Oracle, or Amazon Corretto). Verify with:
  ```bash
  java -version
  ```
- **PostgreSQL:** Version 14 or higher running locally or in a container. Verify with:
  ```bash
  psql --version
  ```
- **Git:** Version 2.x+
- **Maven:** A standalone Maven installation is **not** required — the included Maven Wrapper (`./mvnw` or `mvnw.cmd`) downloads the exact Maven version automatically.

---

## Third-Party Accounts & Credentials

Before running the application, ensure you have credentials for the following services:

| Provider | Purpose | Required Keys / Environment Values |
|---|---|---|
| **PostgreSQL** | Primary Database | Database URL, username, password |
| **Gmail** | Transactional Emails | Gmail address, 16-character App Password (requires 2FA enabled on Google Account) |
| **Cloudinary** | Product & Proof Images | Cloud Name, API Key, API Secret |
| **PayHere** | Payment Gateway | Merchant ID, Merchant Secret (Sandbox or Live) |
| **Google Cloud Console** | Google Sign-In & Calendar | OAuth 2.0 Client ID, Service Account Key (Base64 JSON), Calendar ID |

---

## Database Setup & Migrations

1. Ensure your PostgreSQL server is active.
2. Create an empty database for the boutique:
   ```sql
   CREATE DATABASE bridal_shop;
   ```
3. **No manual DDL execution is needed.** Flyway executes all versioned migrations sequentially upon application startup:
   - `V1` — Initial users and roles (`ADMIN`, `EMPLOYEE`, `CUSTOMER`)
   - `V2` — Authentication and refresh token store (`auth_tokens`)
   - `V3` — Product catalog and categories
   - `V4` — Customer reviews table
   - `V5` — Customer profiles and body measurements tables
   - `V6` — Orders and order items tables
   - `V7` — Production stage records table
   - `V8` — Public ID added to product images
   - `V9` — Customer inquiries table
   - `V10` — Rental bookings table
   - `V11` — Appointments and dynamic time slot configuration
   - `V12` — Payments table and order payment methods
   - `V13` — Rental status widening and deposit flags
   - `V14` — Unique constraint on rental order reference
   - `V15` — Receipts table
   - `V16` — Order discount tracking and refunds table
   - `V17` — Payment status widening and refund uniqueness
   - `V18` — Custom consultation appointment type
   - `V19` — Custom design requests table
   - `V20` — Product rental price per day
   - `V21`–`V22` — Receipt storage keys and database PDF bytea persistence
   - `V23` — Category type field (`PURCHASE`, `RENTAL`, `BOTH`)
   - `V24` — Purchase and rental exclusivity validation
   - `V25` — Boutique photo gallery table
   - `V26` — Refund bank details and payout proof storage
   - `V27` — Fitting appointment ID linkage in rentals
   - `V28` — Rental fitting split-payment workflow
   - `V29` — Custom quotes table
   - `V30` — Custom design request payment orders
   - `V31` — Custom order flag on orders
   - `V32` — Bank transfer slip support
   - `V33` — Custom fitting appointment type
   - `V34`–`V35` — Dress value security deposit model for rentals
   - `V36` — Unique constraint on time slot configurations
   - `V37` — Refund reference fields on receipts
   - `V38` — Nullable phone constraint on users

---

## Configuration Guide (`application-local.yml`)

The repository includes a template file:
```
src/main/resources/application-local.yml.example
```

Create your active local configuration by copying this file:

```bash
# On Linux / macOS / Git Bash:
cp src/main/resources/application-local.yml.example src/main/resources/application-local.yml

# On Windows PowerShell:
Copy-Item src/main/resources/application-local.yml.example src/main/resources/application-local.yml
```

> **Security Note:** `application-local.yml` is listed in `.gitignore` and must **never** be committed to version control.

Populate your configuration values in `src/main/resources/application-local.yml`:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/bridal_shop
    username: postgres
    password: your-postgres-password
  mail:
    username: your-boutique-email@gmail.com
    password: your-16-char-gmail-app-password

jwt:
  secret: a-secure-random-256-bit-minimum-secret-key-for-signing-jwt-tokens

google:
  client-id: your-google-oauth-client-id.apps.googleusercontent.com
  calendar-id: your-boutique-calendar-id@group.calendar.google.com
  service-account-key: <base64-encoded-google-service-account-json>
  calendar:
    enabled: true

cloudinary:
  cloud-name: your-cloudinary-cloud-name
  api-key: your-cloudinary-api-key
  api-secret: your-cloudinary-api-secret
  folder: blanche-bridal

payhere:
  merchant-id: your-payhere-merchant-id
  secret: your-payhere-merchant-secret
  sandbox: true
  return-url: http://localhost:3000/checkout/success
  cancel-url: http://localhost:3000/checkout/cancel
  notify-url: http://localhost:8080/api/payments/notify

app:
  frontend-url: http://localhost:3000
```

### Configuration Property Reference

| Property Key | Type | Description |
|---|---|---|
| `spring.datasource.url` | String | JDBC connection string pointing to PostgreSQL database |
| `spring.datasource.username` | String | PostgreSQL database username |
| `spring.datasource.password` | String | PostgreSQL database password |
| `spring.mail.username` | String | Gmail address used for outbound transactional emails |
| `spring.mail.password` | String | Gmail 16-character App Password (not your Google account password) |
| `jwt.secret` | String | Base64 or plain string key with at least 256 bits of entropy |
| `jwt.expiration` | Number | Access token lifetime in milliseconds (default: `900000` = 15 minutes) |
| `google.client-id` | String | OAuth 2.0 Web Client ID from Google Cloud Console |
| `google.calendar-id` | String | Target Google Calendar ID where appointments are written |
| `google.service-account-key` | String | Base64-encoded contents of the Google Service Account JSON keyfile |
| `google.calendar.enabled` | Boolean | Set to `true` to enable real-time sync with Google Calendar |
| `cloudinary.cloud-name` | String | Cloudinary cloud identifier |
| `cloudinary.api-key` | String | Cloudinary API Key |
| `cloudinary.api-secret` | String | Cloudinary API Secret |
| `cloudinary.folder` | String | Cloudinary destination folder (e.g. `blanche-bridal`) |
| `payhere.merchant-id` | String | PayHere Merchant ID |
| `payhere.secret` | String | PayHere Merchant Secret used to calculate MD5 hashes |
| `payhere.sandbox` | Boolean | `true` for PayHere Sandbox testing; `false` in production |
| `payhere.return-url` | String | Frontend URL redirected to after successful payment |
| `payhere.cancel-url` | String | Frontend URL redirected to if payment is cancelled |
| `payhere.notify-url` | String | Webhook callback URL invoked by PayHere IPN servers |
| `app.frontend-url` | String | Base URL of the frontend application (for CORS and email links) |

#### Local PayHere Webhook Testing
When testing PayHere locally, PayHere servers cannot post to `http://localhost:8080`. Start a local tunnel (e.g. using ngrok or Cloudflare Tunnel):
```bash
ngrok http 8080
```
Update `payhere.notify-url` in `application-local.yml` with the public HTTPS URL:
```yaml
payhere:
  notify-url: https://your-tunnel-id.ngrok-free.app/api/payments/notify
```

---

## Running the Application

### Using the Maven Wrapper

From the project root:

```bash
# On Linux / macOS / Git Bash:
./mvnw spring-boot:run

# On Windows Command Prompt / PowerShell:
mvnw.cmd spring-boot:run
```

The server initializes on port `8080`. Verify system health:

```bash
curl http://localhost:8080/actuator/health
```

Expected response:
```json
{"status":"UP"}
```

---

## Initial Admin Account Creation

The database initializes without seeded user credentials to ensure production security. Follow this procedure to create your initial `ADMIN` user:

1. Start both the backend and frontend services.
2. Register a new account via the frontend registration page (`http://localhost:3000/register`) or directly via the REST API:
   ```bash
   curl -X POST http://localhost:8080/api/auth/register \
     -H "Content-Type: application/json" \
     -d '{
       "email": "admin@example.com",
       "password": "YourStrongPassword123!",
       "firstName": "Super",
       "lastName": "Admin",
       "phone": "+94771234567"
     }'
   ```
3. Open your PostgreSQL terminal / pgAdmin and elevate the user to `ADMIN`:
   ```sql
   UPDATE users SET role = 'ADMIN', status = 'ACTIVE' WHERE email = 'admin@example.com';
   ```
4. You can now log into the frontend with full administrative privileges at `/login`. Once logged in as an Admin, you can provision additional Admin and Employee accounts directly from the Admin Portal (`/admin/users`).

---

## REST API Reference

All protected endpoints require an `Authorization: Bearer <access-token>` header unless marked Public.

### Authentication (`/api/auth`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `POST` | `/api/auth/register` | Public | Register customer account |
| `POST` | `/api/auth/login` | Public | Authenticate with credentials; returns JWT and sets refresh cookie |
| `POST` | `/api/auth/google` | Public | Authenticate with Google ID token |
| `GET` | `/api/auth/verify?token=...` | Public | Verify customer email address |
| `POST` | `/api/auth/resend-verification` | Public | Resend email verification link |
| `POST` | `/api/auth/forgot-password` | Public | Request password reset token via email |
| `POST` | `/api/auth/reset-password` | Public | Reset password using token |
| `POST` | `/api/auth/refresh` | Public | Exchange refresh token cookie for fresh access token |
| `POST` | `/api/auth/logout` | Public | Revoke current refresh token and clear cookie |

### Product Catalog & Categories (`/api/products`, `/api/categories`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `GET` | `/api/products` | Public | List products (filterable by category, search, type) |
| `GET` | `/api/products/{id}` | Public | Get product details by ID |
| `GET` | `/api/products/slug/{slug}` | Public | Get product details by SEO slug |
| `POST` | `/api/products` | `ADMIN` | Create new product |
| `PUT` | `/api/products/{id}` | `ADMIN` | Update existing product details |
| `DELETE` | `/api/products/{id}` | `ADMIN` | Soft-delete product |
| `PUT` | `/api/products/{id}/stock` | `ADMIN` | Adjust product inventory stock |
| `GET` | `/api/products/deleted` | `ADMIN` | List soft-deleted products |
| `PUT` | `/api/products/{id}/restore` | `ADMIN` | Restore soft-deleted product |
| `DELETE` | `/api/products/{id}/images/{imageId}` | `ADMIN` | Delete specific product image |
| `GET` | `/api/products/upload-signature` | `ADMIN` | Generate Cloudinary signed upload parameters |
| `GET` | `/api/categories` | Public | List all active categories |
| `GET` | `/api/categories/{id}` | Public | Get category by ID |
| `POST` | `/api/categories` | `ADMIN` | Create new category |
| `PUT` | `/api/categories/{id}` | `ADMIN` | Update category |
| `DELETE` | `/api/categories/{id}` | `ADMIN` | Soft-delete category |
| `GET` | `/api/categories/deleted` | `ADMIN` | List soft-deleted categories |
| `PUT` | `/api/categories/{id}/restore` | `ADMIN` | Restore soft-deleted category |

### Orders & Custom Orders (`/api/orders`, `/api/custom-design-requests`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `POST` | `/api/orders` | `CUSTOMER` | Place ready-to-wear order from cart |
| `GET` | `/api/orders/my` | `CUSTOMER` | List orders belonging to current user |
| `GET` | `/api/orders/{id}` | Authenticated | View order details |
| `GET` | `/api/orders` | `ADMIN` | List all orders with status filtering |
| `PUT` | `/api/orders/{id}/status` | `ADMIN` | Update order fulfillment status |
| `POST` | `/api/orders/{id}/cancel` | Authenticated | Cancel pending order |
| `PUT` | `/api/orders/{id}/payment-method` | Authenticated | Switch order payment method |
| `POST` | `/api/custom-design-requests/{id}/quotes` | `ADMIN` | Issue official quote for custom design |
| `GET` | `/api/custom-design-requests/{id}/quotes` | Authenticated | List quotes for custom design request |
| `GET` | `/api/custom-design-requests/{id}/quotes/latest` | Authenticated | Get latest active quote |
| `POST` | `/api/quotes/{quoteId}/approve` | `CUSTOMER` | Accept quote and generate advance order |
| `POST` | `/api/quotes/{quoteId}/reject` | `CUSTOMER` | Decline quote |
| `POST` | `/api/custom-design-requests/{id}/confirm-second-payment` | `ADMIN` | Confirm final balance payment on custom gown |

### Production Pipeline Management
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `POST` | `/api/admin/production/{orderId}` | `ADMIN` | Initialize 7-stage production pipeline for order |
| `PUT` | `/api/admin/production/{orderId}/stage` | `ADMIN` | Advance or update production stage |
| `PUT` | `/api/admin/production/{orderId}/assign` | `ADMIN` | Assign employee to production order |
| `GET` | `/api/orders/{orderId}/production` | Authenticated | Retrieve production history and milestones |
| `GET` | `/api/admin/production/pending-approvals` | `ADMIN` | List employee stage submissions awaiting review |
| `POST` | `/api/admin/production/{orderId}/approve` | `ADMIN` | Approve employee stage completion submission |
| `POST` | `/api/admin/production/{orderId}/reject` | `ADMIN` | Reject stage submission with feedback notes |
| `POST` | `/api/employee/production/{orderId}/propose` | `EMPLOYEE` | Submit stage completion proposal with proof photo |
| `GET` | `/api/employee/production/my` | `EMPLOYEE` | List orders assigned to current employee |

### Bridal Rentals (`/api/rentals`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `GET` | `/api/rentals/blocked-dates?productId=...` | Public | Query blocked dates for rental gown |
| `POST` | `/api/rentals/book` | `CUSTOMER` | Book rental gown with initial advance payment |
| `GET` | `/api/rentals/my` | `CUSTOMER` | List rental bookings for current customer |
| `GET` | `/api/rentals/{id}` | Authenticated | View rental details |
| `GET` | `/api/rentals` | `ADMIN` | List and search all rental bookings |
| `POST` | `/api/rentals/{id}/cancel` | Authenticated | Cancel rental booking |
| `POST` | `/api/rentals/{id}/handover` | `ADMIN` | Record gown handover, fitting notes, and balance payment |
| `PUT` | `/api/rentals/{id}/return` | `ADMIN` | Record gown return inspection and security deposit return |
| `POST` | `/api/rentals/walk-in` | `ADMIN` | Process in-store walk-in rental booking |
| `PUT` | `/api/rentals/{id}/notes` | `ADMIN` | Update staff rental notes |

### Appointments & Calendar (`/api/appointments`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `GET` | `/api/appointments/slots?date=...&type=...` | Public | Get available appointment time slots |
| `POST` | `/api/appointments` | `CUSTOMER` | Schedule appointment (syncs to Google Calendar) |
| `GET` | `/api/appointments/my` | `CUSTOMER` | List customer appointments |
| `GET` | `/api/appointments/{id}` | Authenticated | View appointment details |
| `GET` | `/api/appointments` | `ADMIN` | List all appointments across calendar view |
| `PUT` | `/api/appointments/{id}/confirm` | `ADMIN` | Confirm appointment |
| `PUT` | `/api/appointments/{id}/reschedule` | Authenticated | Reschedule appointment to new date/time |
| `PUT` | `/api/appointments/{id}/cancel` | Authenticated | Cancel appointment (removes from Google Calendar) |
| `PUT` | `/api/appointments/{id}/complete` | `ADMIN` | Mark appointment attended/completed |
| `POST` | `/api/appointments/walk-in` | `ADMIN` | Book walk-in consultation/fitting |

### Payments, Receipts & Refunds
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `POST` | `/api/payments/initiate` | Authenticated | Generate PayHere checkout parameters and MD5 hash |
| `POST` | `/api/payments/notify` | Public | PayHere asynchronous IPN webhook endpoint |
| `GET` | `/api/payments/status/{orderId}` | Authenticated | Check live payment status |
| `POST` | `/api/payments/{orderId}/confirm-cash` | `ADMIN` | Manually confirm cash payment |
| `POST` | `/api/payments/{orderId}/bank-transfer-proof` | Authenticated | Upload bank transfer slip proof |
| `POST` | `/api/payments/{orderId}/confirm-bank-transfer` | `ADMIN` | Verify and approve bank transfer payment |
| `GET` | `/api/receipts/my` | `CUSTOMER` | List customer receipts |
| `GET` | `/api/receipts/by-order/{orderId}` | Authenticated | Get receipt by associated order ID |
| `GET` | `/api/receipts/by-rental/{rentalId}` | Authenticated | Get receipt by associated rental ID |
| `GET` | `/api/receipts/{id}/pdf` | Authenticated | Stream iText 7 generated receipt PDF |
| `GET` | `/api/receipts/{id}/download` | Authenticated | Download receipt PDF with attachment header |
| `POST` | `/api/orders/{id}/refund` | `ADMIN` | Process refund transaction |
| `POST` | `/api/orders/{id}/bank-details` | `CUSTOMER` | Submit customer bank details for refund payout |
| `GET` | `/api/orders/{id}/bank-details` | `ADMIN` | Retrieve bank details for refund processing |

### Administration & User Management (`/api/admin`, `/api/users`, `/api/employee`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `GET` | `/api/users/me` | Authenticated | Get current authenticated user profile |
| `PUT` | `/api/users/me` | Authenticated | Update user profile and contact details |
| `GET` | `/api/users/me/measurements` | `CUSTOMER` | Retrieve current customer body measurements |
| `GET` | `/api/admin/employees` | `ADMIN` | List all boutique employees |
| `POST` | `/api/admin/employees` | `ADMIN` | Create new boutique employee account |
| `PUT` | `/api/admin/employees/{id}/activate` | `ADMIN` | Activate employee account |
| `PUT` | `/api/admin/employees/{id}/deactivate` | `ADMIN` | Deactivate employee account |
| `GET` | `/api/admin/customers` | `ADMIN` | List all registered and walk-in customers |
| `GET` | `/api/admin/customers/{id}/detail` | `ADMIN` | Get customer profile, measurements, and history |
| `POST` | `/api/admin/customers` | `ADMIN` | Create walk-in customer record |
| `PUT` | `/api/admin/customers/{id}/profile` | `ADMIN` | Update customer profile details |
| `GET` | `/api/admin/customers/{id}/measurements` | `ADMIN` | List measurement history for customer |
| `POST` | `/api/admin/customers/{id}/measurements` | `ADMIN` | Record new set of customer body measurements |
| `GET` | `/api/employee/customers/{id}/measurements`| `EMPLOYEE` | View customer measurements for dress alterations |
| `GET` | `/api/admin/admins` | `ADMIN` | List administrative users |
| `POST` | `/api/admin/admins` | `ADMIN` | Provision new admin user |
| `PUT` | `/api/admin/admins/{id}/deactivate` | `ADMIN` | Deactivate admin account |
| `PUT` | `/api/admin/admins/{id}/activate` | `ADMIN` | Re-activate admin account |

### Reports & Analytics (`/api/admin/reports`)
| Method | Endpoint | Role | Description |
|---|---|---|---|
| `GET` | `/api/admin/reports/summary` | `ADMIN` | Executive KPI metrics (revenue, orders, rentals, pending) |
| `GET` | `/api/admin/reports/revenue` | `ADMIN` | Periodic revenue timeseries data for charts |
| `GET` | `/api/admin/reports/discounts` | `ADMIN` | Discount allocations and coupon analytics |
| `GET` | `/api/admin/reports/refunds` | `ADMIN` | Refund volume and value tracking |

---

## Testing & Quality Assurance

The backend repository includes comprehensive JUnit 5 and Mockito test suites covering authentication, order management, payment signature verification, and controllers:

```bash
# Run all unit and integration tests:
./mvnw test

# Windows Command Prompt / PowerShell:
mvnw.cmd test
```

### Packaging for Release
To package the application into a standalone executable JAR:

```bash
./mvnw clean package

# Windows:
mvnw.cmd clean package
```

The resulting artifact is placed at:
```
target/backend-0.0.1-SNAPSHOT.jar
```

Execute the packaged application:
```bash
java -jar target/backend-0.0.1-SNAPSHOT.jar
```

---

## Troubleshooting & FAQs

- **`FlywayException: Validate failed: Migrations have failed validation`**
  - **Cause:** An already-executed migration SQL file was modified in `src/main/resources/db/migration/`.
  - **Resolution:** Never edit applied Flyway migrations. Revert changes, or if working in a clean local development environment, drop and recreate the `bridal_shop` database.

- **Google Calendar events not appearing:**
  - Verify `google.calendar.enabled: true` in `application-local.yml`.
  - Ensure the target Google Calendar is shared with the Service Account email (`xxx@xxx.iam.gserviceaccount.com`) with **"Make changes to events"** permissions.
  - Verify that `google.service-account-key` contains the valid Base64-encoded string of the entire Service Account JSON file.

- **PayHere payments remaining in `PENDING` status:**
  - PayHere IPN calls cannot hit `localhost`. Use a public tunnel (`ngrok http 8080`) and ensure `payhere.notify-url` is publicly accessible.
  - Verify that `payhere.merchant-id` and `payhere.secret` match your PayHere Sandbox portal credentials.

- **Emails failing to send (`AuthenticationFailedException`):**
  - You must use a dedicated **16-character Google App Password**, not your ordinary Google account login password. App Passwords require 2-Step Verification to be turned ON in your Google Account security settings.

- **`ECONNREFUSED 127.0.0.1:8080` from frontend:**
  - The backend server is not running or crashed during startup. Check terminal logs for datasource connection failures or missing configuration keys.

---

## Production Deployment

1. **Database:** Provision a managed PostgreSQL instance (AWS RDS, Supabase, Neon, or Railway).
2. **Environment Configuration:** In production, supply secrets via system environment variables rather than a committed file:
   - `SPRING_DATASOURCE_URL`, `SPRING_DATASOURCE_USERNAME`, `SPRING_DATASOURCE_PASSWORD`
   - `JWT_SECRET`
   - `PAYHERE_MERCHANT_ID`, `PAYHERE_SECRET`, `PAYHERE_NOTIFY_URL`
   - `PAYHERE_SANDBOX=false` (only after live merchant verification)
   - `GOOGLE_CLIENT_ID`, `GOOGLE_CALENDAR_ID`, `GOOGLE_SERVICE_ACCOUNT_KEY`
   - `CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, `CLOUDINARY_API_SECRET`
   - `MAIL_USERNAME`, `MAIL_PASSWORD`
3. Run containerized or on a Java 21-compatible platform (Render, AWS Elastic Beanstalk, Docker container, or VPS).
