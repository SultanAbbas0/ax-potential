# Axenda Potential

> Browse and share university study plans: filter by university and major, fuzzy-search titles, and hand a plan to a friend with a QR code.

<p>
  <img src="screenshots/3.png" width="30%" alt="Explore plans screen with search and plans from several universities">
  <img src="screenshots/5.png" width="30%" alt="Opening a shared plan by entering its plan code">
  <img src="screenshots/6.png" width="30%" alt="QR scanner for opening a shared plan">
</p>

**Stack:** Flutter, Riverpod, Supabase, go_router, Melos

A cross-platform Flutter application for discovering and sharing university degree/study plans — browse by university and major, fuzzy-search by title, and scan/generate QR codes to hand a plan off instantly. Backed by a real-time Supabase (Postgres) backend and structured as a Melos monorepo with a shared, publishable UI package.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-%3E%3D2.18-0175C2?logo=dart)
![Supabase](https://img.shields.io/badge/Supabase-Auth%20%2B%20Postgres-3ECF8E?logo=supabase)
![Riverpod](https://img.shields.io/badge/Riverpod-2.x-00B0FF)
![Melos](https://img.shields.io/badge/Monorepo-Melos-6E56CF)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-lightgrey)

---

## Overview

Students log in, explore study plans filtered by university and/or major, and refine results with fuzzy title search. Any plan can be shared as a QR code — scanning one (via camera or a picked gallery image) takes another user straight to that plan, with a dedicated "not found" state if the code is invalid. Everything is gated behind Supabase Auth, with unauthenticated users routed to `/Login` automatically.

---

## Features

### Authentication
- Supabase email/password sign-in
- `go_router` `redirect` callback checks `Supabase.instance.client.auth.currentSession` on every navigation — unauthenticated users are bounced to `/Login`, logged-in users skip past it

### Explore Plans
- Filter by university, major, or both, via relational Supabase queries (`plans` joined to `universities`/`majors`)
- Uses Postgres `!inner` joins to switch between unfiltered and filtered queries depending on which filters are active
- Client-side fuzzy search (`fuzzy` package) layered on top of the filtered server results, so search-as-you-type doesn't require a round trip per keystroke

### QR Scan-to-View
- Live camera scanning via `mobile_scanner`, plus "pick from gallery" fallback via `image_picker`
- Detected code is checked against Supabase (`checkPlanExist`) before navigating — invalid codes route to a `PlanNotFound` screen instead of crashing on a missing plan

### Share via QR
- Dedicated `UserQRcodeScreen` renders a shareable QR code (`qr_flutter`) for the current plan/user

---

## Architecture

The codebase is a **Melos monorepo** with the app and a reusable UI package following the same layered structure — `repositories → providers → view_models → screens/widgets`:

```
.
├── melos.yaml                  # monorepo config, runs commands across packages
├── apps/
│   └── ax_potential/            # the Flutter application
│       └── lib/
│           ├── models/          # freezed data models (Plan, University, Major)
│           ├── repositories/    # Supabase access — one class per domain
│           │   ├── auth_repository.dart
│           │   ├── database_repository.dart
│           │   └── plans_repository.dart
│           ├── providers/       # Riverpod FutureProviders + StateProviders
│           ├── view_models/     # go_router config, screen-level state
│           ├── screens/         # top-level pages
│           └── widgets/         # screen-scoped composable widgets
└── packages/
    └── ax_ui/                   # shared design-system package (same layering)
        └── lib/src/
            ├── models/, providers/, repositories/, view_models/
            └── plan_card/       # reusable plan-card component
```

**Data flow:**

```
Screen ──► ref.watch(provider) ──► Repository ──► Supabase (Postgres)
              │
              └──► StateProvider changes (filter/search input)
                          │
                          └──► dependent FutureProvider re-runs ──► Screen re-renders
```

Example: `filteredServerPlansProvider` watches `universityFilterProvider`/`majorFilterProvider` and re-queries Supabase whenever either changes; `searchedPlansProvider` then watches *that* provider plus `searchPlanProvider` and re-runs a client-side fuzzy search — so a filter change or a keystroke both cascade through the provider graph automatically, with no manual refresh calls in the UI.

---

## Monorepo & Melos

The repo is a **Melos monorepo**, not a single flat Flutter project. [melos.yaml](melos.yaml) declares the workspace:

```yaml
name: axenda_potential
packages:
  - "packages/*"
  - "apps/*"
```

Melos scans these globs for any directory containing a `pubspec.yaml` and treats it as a workspace package. Two are found:

- **`apps/ax_potential`** — the Flutter application (screens, routing, composition)
- **`packages/ax_ui`** — a standalone, independently versioned Dart package (own `pubspec.yaml`, `CHANGELOG.md`, `LICENSE`, `version: 0.0.1`) — a real shared UI/domain library, not just a folder of shared widgets

The app consumes `ax_ui` via a **path dependency**, not a pub.dev version:

```yaml
# apps/ax_potential/pubspec.yaml
dependencies:
  ax_ui:
    path: ../../packages/ax_ui
```

Local edits to `ax_ui` are picked up by the app immediately — no publish/version-bump cycle required during development, while the package still stays publishable and independently versioned.

**What Melos adds on top of plain path deps:**

- `melos bootstrap` — runs `pub get` and links path dependencies across every package in one command, instead of `cd`-ing into each one individually.
- `melos exec` — runs an arbitrary command against every package. Used here to define a repo-wide `metrics` script:

  ```yaml
  metrics:
    run: |
      melos exec -c 1 --ignore="*example*" -- \
        flutter pub run dart_code_metrics:metrics analyze lib
  ```

  `-c 1` caps concurrency at 1 so output from each package doesn't interleave. `melos run metrics` then lints/analyzes both `apps/ax_potential` and `packages/ax_ui` from the repo root in a single call.

**Structural mirroring across packages** — both `apps/ax_potential` and `packages/ax_ui` independently follow the same `models/ → repositories/ → providers/ → view_models/` layering, so the package boundary is a real domain boundary rather than an arbitrary code split. `ax_ui` isn't just presentational — it owns its own `plan_card/` component along with the model, provider, and repository code that back it, so it can be pulled into another app largely as-is.

---

## Tech Stack

| Layer | Technology |
|---|---|
| UI framework | Flutter 3.x |
| State management | Riverpod (`hooks_riverpod`) + `flutter_hooks` |
| Backend | Supabase (Auth + Postgres) |
| Navigation | `go_router` (shell route + auth-aware redirect) |
| Code generation | `freezed`, `json_serializable`, `build_runner` |
| Responsive layout | `flutter_screenutil` |
| Fonts / vector assets | `google_fonts`, `flutter_svg` |
| QR | `mobile_scanner` (scan), `qr_flutter` (generate) |
| Search | `fuzzy` |
| Lint / metrics | `flutter_lints`, `dart_code_metrics` |
| Monorepo tooling | Melos |

---

## Key Design Decisions

**Provider chaining instead of manual refresh** — `searchedPlansProvider` depends on `filteredServerPlansProvider.future`, which itself depends on two `StateProvider`s. Riverpod's `.autoDispose` + dependency tracking means changing a filter or typing a search query invalidates exactly the right providers, with no `setState`, no polling, and no stale UI.

**Server-side filtering, client-side search** — university/major filtering happens in Postgres (cheap, indexable, reduces payload), while fuzzy title matching happens in Dart against the already-filtered result set. Keeps the query surface simple (three query shapes based on which filters are `'Any'`) while still getting instant fuzzy-match feedback as the user types.

**Scan result validated before navigation** — `ScannerScreen._onDetect` explicitly calls `PlansRepository.checkPlanExist(code)` before routing, so an invalid or garbage QR code lands on a `PlanNotFound` screen rather than a broken plan view. A `_isProcessing` guard also prevents the scanner firing multiple detections for the same frame burst.

**Shared package for UI + domain logic** — `packages/ax_ui` mirrors the app's `models/providers/repositories/view_models` structure and is a standalone, independently versioned Dart package (own `pubspec.yaml`, `CHANGELOG.md`, `LICENSE`). This keeps reusable widgets (like `plan_card`) and their backing logic decoupled from the app shell, and demonstrates a monorepo package boundary rather than a single flat `lib/`.

---

## Getting Started

### Prerequisites

- Flutter SDK `>=2.18.6`
- A Supabase project with **Authentication** (Email/Password) and a Postgres schema exposing `plans`, `universities`, and `majors` tables
- Melos: `dart pub global activate melos`

### Setup

```bash
# 1. Clone the repo
git clone https://github.com/SultanAbbas0/ax-potential.git
cd ax-potential

# 2. Bootstrap the monorepo (links packages, installs deps for all)
melos bootstrap

# 3. Run the app, passing Supabase credentials at build time
cd apps/ax_potential
flutter run \
  --dart-define=SUPABASE_URL=<your-supabase-url> \
  --dart-define=SUPABASE_ANON_KEY=<your-anon-key>
```

Run static analysis across every package in one command:

```bash
melos run metrics
```

### Supabase Tables

The app expects these tables:

| Table | Purpose |
|---|---|
| `plans` | Study plan records — `title`, `code`, foreign keys to `universities`/`majors` |
| `universities` | University catalog, joined into `plans` |
| `majors` | Major catalog, joined into `plans` |

---

## Project Structure Highlights

- **Zero direct Supabase calls in screens/widgets** — all database access goes through `*Repository` classes; screens read from providers only
- **Auth-gated routing at the router level** — the redirect logic lives once, in `RoutesViewModel`, rather than being repeated per-screen
- **Responsive sizing** via `flutter_screenutil` throughout — `.w` / `.h` / `.sp` extensions on all dimensions
- **freezed models everywhere** — `Plan`, `PlanDetails`, `University`, `Major`, and UI option models are all immutable, `==`-comparable, and JSON-serializable via code generation

---

## Screenshots

<img src="screenshots/1.png" alt="Login screen" width="25%">
<img src="screenshots/2.png" alt="Plans home with goals, grades and sharing shortcuts" width="25%">
<img src="screenshots/3.png" alt="Explore plans with search" width="25%">
<img src="screenshots/4.png" alt="Add a new plan from a template, from scratch, by QR or by code" width="25%">
<img src="screenshots/5.png" alt="Open a shared plan by its code" width="25%">
<img src="screenshots/6.png" alt="QR scanner" width="25%">
