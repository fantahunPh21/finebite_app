## Finebite Clone – Restaurant Booking App (50% Deals) 🇪🇹

Amharic-localized mobile app to discover restaurants, view real-time table availability, and book discounted time slots with a small fee. Includes anonymous reviews, user preferences, and a future admin dashboard.

### Key Features
- **Geo-search** with map & list view
- **Real-time table availability** via WebSocket
- **Secure bookings** with small fee (~12 PLN equivalent)
- **Anonymous review system**
- **User preferences** (cuisine, dietary, radius)
- **Admin dashboard** (future)
- **Full Amharic localization (am-ET)**

---

## Stack Overview

- **Mobile App**: Flutter (Dart)
  - State: Riverpod (hooks_riverpod)
  - Networking: Dio
  - Maps: `flutter_map` (OpenStreetMap tiles)
  - i18n: Flutter `gen-l10n` (ARB files)
  - Realtime: `web_socket_channel`

- Backend will be added later (Spring Boot).

---

## Project Structure

```
finebite_app/
├─ apps/
│  ├─ mobile_flutter/        # Flutter app (Amharic-first) ✅
├─ infra/                    # (optional) local tooling
└─ README.md
```

---

## Domain Model (High Level)

- `User`
  - id, phone/email (optional for anonymous browsing), preferences, createdAt
- `Restaurant`
  - id, name, location (Point), cuisines[], dietaryOptions[], ratingAggregate, openingHours
- `DealSlot`
  - id, restaurantId, startTime, endTime, discountPercent (e.g., 50%), tableCount, status
- `TableAvailability`
  - id, dealSlotId, remainingTables (realtime), updatedAt
- `Booking`
  - id, userId, restaurantId, dealSlotId, partySize, status (pending/confirmed/cancelled), feePaymentId
- `Payment`
  - id, provider (stripe), amount, currency, status, intentId
- `Review`
  - id, restaurantId, bookingId, rating, text, isAnonymous, createdAt

Notes:
- Geospatial queries use PostGIS (`geography(Point, 4326)`).
- Availability updates are cached and broadcast via WebSocket channels per `restaurantId`/`dealSlotId`.

---

## Planned API (to be implemented later with Spring Boot)

- Geo restaurants search, real-time availability, bookings with payment confirmation, anonymous reviews, user preferences.
  Detailed endpoints will be defined alongside the backend implementation.
 
---

## Realtime Strategy

- Join rooms by `dealSlotId` and `restaurantId`
- Server invalidates on booking create/cancel and on periodic reconciliation with DB
- Optimistic UI: decrement availability locally on optimistic booking, reconcile on server ack

---

## Payments

- Provider: Stripe
- Flow:
  1) Client calls `POST /bookings` → server creates Booking (pending) + Stripe PaymentIntent (fee)
  2) Client confirms payment via Stripe SDK
  3) Stripe webhook verifies success → server marks Booking confirmed, broadcasts availability update
  4) If payment fails/timeout → Booking cancelled, seat released

---

## Security & Privacy

- Rate limiting with Redis
- HMAC verification for webhooks
- JWT rotation and short-lived access tokens
- PII minimization; reviews can be anonymous; bookings reference user but mask in UI

---

## Localization (Amharic-first)

- Default locale: `am-ET` with number/date/currency formatting for Ethiopia.
- Flutter: `flutter_localizations` + `gen-l10n` with `lib/l10n/*.arb`
- Content strategy:
  - All UI strings come from `AppLocalizations` getters
  - RTL note: Amharic uses Geʽez script and is LTR; ensure fonts support ፊደል
  - Currency display: booking fee displayed in PLN equivalent and local ETB when needed
- Example keys (Flutter `arb`):
  - `homeTitle`: መነሻ
  - `book`: ቦታ ይያዙ
  - `availableTables`: የቀሩ ጠረጴዛዎች

---

## Mobile App Screens (MVP)

1) Onboarding + Permissions (location)
2) Home: Map + List toggle, filters (cuisine, dietary, radius)
3) Restaurant Detail: photos, menu highlights, reviews, upcoming 50% deals
4) Deal Slot Picker: time windows, remaining tables (realtime)
5) Booking + Payment: confirm party size → fee payment → success
6) My Bookings: upcoming/past
7) Add Review (anonymous default)
8) Settings: language, preferences

---

## Admin Dashboard (Future)

- Manage restaurants, deal slots, inventory, photos, menus
- Moderation for reviews
- Analytics: conversion, occupancy, heatmaps

---

## Development Setup (Flutter only)

Prereqs:
- Flutter SDK 3.3+ (Dart 3), Xcode/Android Studio

Suggested setup:

```bash
# Create Flutter app (already scaffolded in this repo)
flutter create apps/mobile_flutter
```

---

## Running the Flutter App

```bash
cd apps/mobile_flutter
flutter pub get
# Generate localizations from ARB
flutter gen-l10n
# Run
flutter run
```

The app defaults to Amharic (`am_ET`). Update locale behavior in `lib/main.dart` as needed.

---

## Roadmap (MVP → v1)

- MVP
  - Geo list + map, restaurants, deals
  - Realtime availability (subscribe by dealSlotId)
  - Booking with fee (Stripe) + webhook confirm
  - Anonymous reviews
  - Preferences + Amharic localization

- v1 Enhancements
  - Push notifications (booking reminders, deal alerts)
  - Advanced filters (price range, open now, distance buckets)
  - Waitlist and overbooking guardrails
  - Photo galleries and menus
  - Admin dashboard

---

## Scripts

- Flutter build/test scripts will be added as the app grows.

---

## Notes

- Maps: use OpenStreetMap via `flutter_map`. Respect tile server usage policies; consider a custom tile server or a provider like MapTiler/Mapbox OSM tiles for production.
- Use PostGIS `ST_DWithin` for radius search; add composite GIST indexes on `location`.
- Cache hot availability in Redis with short TTL and push invalidations on confirmed bookings.

---

## License

Private for now. All rights reserved.


