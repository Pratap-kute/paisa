# CHANGELOG

### 0.9.5 (2026-11-28) - [@Pratap-kute](https://github.com/Pratap-kute)

#### Security
- Adding or renaming a user without a password is now rejected. Before, such accounts were silently saved with an empty password ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- Gin trusted proxies are disabled, so clients can no longer spoof `X-Forwarded-For` to get around the IP-based login rate limit ([#31](https://github.com/Pratap-kute/paisa/pull/31)).

#### Bug fixes and reliability
- Unexpected beancount stderr (for example a Python traceback or blank lines) no longer crashes the error parser ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- Yahoo `null` close prices on market holidays and trading halts are skipped instead of being recorded as 0. Negative prices are kept ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- An unknown price provider on one commodity records an error for that commodity instead of stopping the whole sync ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- Price provider cache clearing and autocomplete return 400 Bad Request for an unknown provider instead of crashing ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- The allocation target no longer divides by zero when a total balance is zero ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- Sync always clears the query cache, even when a later step such as fetching prices fails ([#31](https://github.com/Pratap-kute/paisa/pull/31)).
- Ledger virtual postings (`[Account]`, `(Account)`) are skipped, so they no longer show up as fake accounts in lists and editor autocomplete ([#31](https://github.com/Pratap-kute/paisa/pull/31)).

#### Performance
- Verified credentials are cached for 5 minutes (up to 256 entries), so the Argon2 password check no longer runs on every request. The entry is dropped as soon as the password changes ([#31](https://github.com/Pratap-kute/paisa/pull/31)).

#### Docker
- The image runs `apk upgrade` on top of `alpine:latest`. This fixes a critical zlib vulnerability (CVE-2026-4738) and four high severity openssl vulnerabilities reported by Docker Scout.
- Upgraded `golang.org/x/net` to `v0.62.0` (with related `golang.org/x` modules) in `backend` and `desktop`. govulncheck shows our code didn't reach the affected functions.
- The container now runs as the non-root `paisa` user (UID/GID `1000`) with working directory `/home/paisa`, and so do the `-hledger`, `-beancount` and `-all` variants. If an older image created your data directory as root, run `sudo chown -R 1000:1000 <data dir>` once, or start the container with `--user "$(id -u):$(id -g)"`.

#### UI
- The expense category breakdown tooltip shows postings again: the 8 largest, with date, payee and amount, plus a "+N more" row. It is no longer clipped by the chart, and the longest bar's value label fits ([#31](https://github.com/Pratap-kute/paisa/pull/31)).

### 0.9.4 (2026-11-08) - [@Pratap-kute](https://github.com/Pratap-kute)

#### Accounting and calculation fixes
- Capital gains tax: grandfathering now applies to long term equity only and uses the higher of the actual cost and the lower of the 31 Jan 2018 price and the sale price, so it can no longer create or inflate a loss. A missing price keeps the actual cost ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Capital gains tax: long term equity gains are exempt only for sales before 1 Apr 2018, equity rates follow the sale date (20% short term and 12.5% long term from 23 Jul 2024), and debt units bought on or after 1 Apr 2023 are no longer indexed ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Capital Gains yearly totals add up all accounts. A year with a net loss owes no tax ([#23](https://github.com/Pratap-kute/paisa/pull/23), [#25](https://github.com/Pratap-kute/paisa/pull/25)).
- Asset Balance, Gain and Net Worth use one event based accounting. Cash (checking) accounts report their balance but no gain or XIRR, and a group's gain covers its investment accounts only ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Asset Balance labels the gain column "Investment Change" and adds a Cash column (`cashAmount` computed in the backend), so a group's market value splits into investments plus cash ([#29](https://github.com/Pratap-kute/paisa/pull/29)).
- Asset Balance, Allocation and Goals count postings up to today. Future-dated postings are no longer included ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- The backend now calculates per-posting unrealized gain, holding days and compound annualized return (shown only for lots held a year or more), goal analysis (required contribution, projected completion, schedule status) and the dashboard expense pace. The frontend no longer recomputes them ([#23](https://github.com/Pratap-kute/paisa/pull/23), [#25](https://github.com/Pratap-kute/paisa/pull/25)).
- Demo data: the last home loan payment is capped at the balance owed ([#23](https://github.com/Pratap-kute/paisa/pull/23)).

#### UI and UX
- Added a collapsible desktop sidebar that collapses to a `4rem` icon rail with tooltips, expands group menus on click, persists state in `localStorage`, and dynamically adjusts wide-screen analysis layouts ([#30](https://github.com/Pratap-kute/paisa/pull/30)).
- Transactions show debits and credits in two columns, with account icons rendered correctly. Postings render as one record per row on phones ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Returns (XIRR, APR, annualized) are percentages, shares and progress use one decimal, and the default currency has no suffix ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Financial year pickers default to the latest year with data, so yearly pages no longer open blank ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Loading and empty states explain the reason and the next step. An in-app confirmation dialog replaces browser `confirm()` for refresh, template deletion, config reset and unsaved changes ([#23](https://github.com/Pratap-kute/paisa/pull/23)).
- Commodities & Prices show the provider's commodity type and ID instead of `"unknown"` when the newest price comes from a ledger `P` directive ([#29](https://github.com/Pratap-kute/paisa/pull/29)).
- Command Palette filters out tax navigation when the default currency is not INR and hides the Import action in read-only mode ([#29](https://github.com/Pratap-kute/paisa/pull/29)).
- Standardized browser tab `<title>` tags across Dashboard, Editor, Sheets, Insights, and Scenarios pages, and aligned `svelte-select` dropdown and Font Awesome 7 icon sizing with design tokens ([#23](https://github.com/Pratap-kute/paisa/pull/23), [#30](https://github.com/Pratap-kute/paisa/pull/30)).
- Touch targets are 44px on touch screens, and animations are disabled under reduced motion ([#23](https://github.com/Pratap-kute/paisa/pull/23)).

#### Security and dependency upgrades
- Upgraded `golang.org/x/net` to `v0.60.0` (and related `golang.org/x` modules) in `backend` and `desktop` to resolve five reachable HTTP/2 vulnerabilities reported by `govulncheck` ([#27](https://github.com/Pratap-kute/paisa/pull/27)).
- Upgraded to SvelteKit 3, `@sveltejs/adapter-static` 4, TypeScript 6, `@iconify/tools` 5, and `svgtofont` 6; migrated `$lib` to `#lib` subpath imports and `$app/stores` to `$app/state`, clearing 40 frontend dependency audit findings ([#26](https://github.com/Pratap-kute/paisa/pull/26)).
- Completed Svelte 5 runes migration by replacing `svelte/store`, `createEventDispatcher`, and `on:` component listeners with rune-based `Ref<T>`, `PersistedState`, `$state`, `$effect`, and callback props ([#30](https://github.com/Pratap-kute/paisa/pull/30)).
- Upgraded frontend packages to latest major releases including Vitest 5, Biome 2, PDF.js 6, `svelte-select` 6, `svelte-tiny-virtual-list` 4, `bignumber.js` 11, Font Awesome 7, and Playwright 1.65 ([#30](https://github.com/Pratap-kute/paisa/pull/30)).

#### Platform, documentation and developer experience
- Migrated the frontend toolchain from Deno to Bun (`package.json`, `bun.lock`, Biome lint, native `bun fmt`), including CI, Dockerfiles, Dev Container, and dev scripts ([#19](https://github.com/Pratap-kute/paisa/pull/19)).
- Migrated the documentation build pipeline to Zensical with a custom Pygments lexer plugin (`paisa_lexers`), added `CONTRIBUTING.md` and contributor guides, and enforced automated documentation validation (`scripts/check_docs.py`) in CI ([#20](https://github.com/Pratap-kute/paisa/pull/20), [#21](https://github.com/Pratap-kute/paisa/pull/21), [#22](https://github.com/Pratap-kute/paisa/pull/22)).
- Added `make modern` (`go fix`) and `make audit` (`bun audit` and `govulncheck`) targets across frontend, backend, and desktop modules ([#28](https://github.com/Pratap-kute/paisa/pull/28)).
- Hardened CI binary downloads with `gh release download` retries and binary caching, and updated the macOS/Windows desktop smoke test workflow ([#24](https://github.com/Pratap-kute/paisa/pull/24), [#30](https://github.com/Pratap-kute/paisa/pull/30)).

### 0.9.3 (2026-10-30) - [@Pratap-kute](https://github.com/Pratap-kute), [@netmaxt3r](https://github.com/netmaxt3r)

#### Bug Fixes & Reliability
- Fixed logic flow bug in `BooleanConditionAST` when parsing Binary expressions ([#18](https://github.com/Pratap-kute/paisa/pull/18)) - [@netmaxt3r](https://github.com/netmaxt3r)
- Pinned `beancount<3` in CI setup and Dev Container to restore missing `bean-query` and `bean-report` CLI binaries - [@Pratap-kute](https://github.com/Pratap-kute)

#### Platform & Developer Experience
- Completely replaced Nix with lean Ubuntu 24.04 Dev Container configuration (`.devcontainer/Dockerfile`) and standard composite GitHub Actions workflows - [@Pratap-kute](https://github.com/Pratap-kute)
- Added Docker-based Alpine static Ledger build pipeline (`packaging/ledger/Dockerfile`) for standalone Linux releases - [@Pratap-kute](https://github.com/Pratap-kute)
- Configured CGO and SQLite build environments across GitHub Actions workflows - [@Pratap-kute](https://github.com/Pratap-kute)

#### Documentation & Showcase
- Reconciled documentation feature coverage and reference guides with current application state - [@Pratap-kute](https://github.com/Pratap-kute)
- Added reproducible feature showcase screenshots and refreshed discoverability metadata - [@Pratap-kute](https://github.com/Pratap-kute)

### 0.9.2 (2026-09-12) - [@Pratap-kute](https://github.com/Pratap-kute)

#### Reliability and accounting fixes

- Fixed interest and interest-repayment matching across transaction boundaries.
- Fixed repeated budget rollover deductions and omitted final future cash-flow months.
- Fixed split balanced-posting export and dividend treatment in investment XIRR.
- Fixed bulk account renaming for cleared and pending postings.
- Fixed hledger unit and total cost parsing for modern JSON output while retaining
  compatibility with older versions. Sync journals to refresh previously imported amounts.
- Upgraded the development and CI hledger pin to 1.52.4.

#### Financial planning and analysis

- Added investment-performance reporting with contribution, income, gain, benchmark,
  and timeline breakdowns.
- Added scenario planning with baseline comparisons and projected outcomes.
- Added goal intelligence for savings and retirement goals, including health,
  projections, contributions, and recent activity.
- Added period-aware investment and insight drilldowns with historical filtering.
- Added financial insights, savings summaries, category-spike detection, and
  rolling-median anomaly analysis.
- Added budget projections, budget health indicators, and clearer forecast labels.

#### Workflow improvements

- Added recurring-transaction analysis, schedules, upcoming entries, and recurring
  confirmation workflows.
- Added prediction review workflows with confidence scores and merchant rules.
- Added batch ledger-editor operations and improved account-renaming behavior.
- Added richer diagnosis and data-quality checks with actionable status displays.
- Improved mobile layouts, dashboard metrics, investment drilldowns, and period
  selection across the application.

#### Platform and developer experience

- Expanded API coverage and regenerated API documentation for goals, insights,
  scenarios, investment performance, diagnosis, and editor batch operations.
- Improved CI setup and caching, added broader regression coverage, and refreshed
  the product showcase and documentation.


### 0.9.1 (2026-08-27) - [@Pratap-kute](https://github.com/Pratap-kute)

#### Security

- **Safer file operations:** Added path-traversal protection to ledger editor
  and sheet endpoints so requests cannot escape their configured directories.
- **Modern password storage:** Added Argon2id password hashing for user
  accounts, including transparent migration of existing legacy SHA-256
  password hashes after a successful login.
- **HTTP hardening:** Added request-size limits, server timeouts, panic recovery,
  safer SPA routing, and graceful shutdown behavior.
- **Bounded external data:** Added response-size limits and context-aware
  cancellation to HTTP requests and external command execution.

#### Reliability and data integrity

- **Automatic database upgrades:** Replaced runtime `AutoMigrate` calls with
  serialized, checksummed SQLite migrations. Existing v0.9.0 and v0.9.1
  databases are adopted without rebuilding or changing financial data, while
  incompatible newer schemas and read-only storage now produce actionable
  startup errors.
- **Atomic configuration writes:** Configuration updates now use atomic file
  replacement and return actionable errors instead of terminating the process.
- **Graceful backend errors:** Removed fatal exits from persistence and domain
  packages so failures propagate through the service and API layers correctly.
- **Concurrency safety:** Protected shared accounting, configuration,
  transaction, prediction, and cache state with synchronization, backed by new
  concurrency regression tests.
- **Deterministic accounting:** Stabilized equivalent postings and balances
  across ledger implementations while avoiding unnecessary large value copies.
- **Resilient synchronization:** Improved model synchronization and save flows
  so partial failures do not silently leave inconsistent state.

#### Performance

- **Faster database writes:** Added indexes for postings and prices and replaced
  row-by-row persistence with batch inserts where appropriate.
- **Lean lookup paths:** Replaced the B-tree-backed lookup path with sorted
  slices and binary search, and simplified cache hashing and invalidation.
- **Runtime safeguards:** Added large-journal, database benchmark, scraper
  safety, and runtime resilience coverage to prevent regressions.

#### API and backend architecture

- **Typed service boundary:** Introduced service, DTO, and mapper layers so HTTP
  handlers no longer expose persistence models directly.
- **Documented API:** Added generated Swagger/OpenAPI documentation, stable
  operation IDs, handler contract tests, and generated frontend API types.
- **Native Fetch client:** Replaced Axios calls with a centralized typed Fetch
  client, including consistent error responses and automatic ISO date parsing.
- **Clear dependency rules:** Added architecture tests that enforce package
  boundaries and prevent fatal logging from returning to reusable packages.

#### Frontend architecture and experience

- **Feature-oriented modules:** Reorganized the frontend into `domain`,
  `features`, `shared`, and `generated` subsystems with automated dependency
  checks and updated parser-generation paths.
- **Centralized state and APIs:** Consolidated global state under
  `shared/state`, moved financial logic into domain modules, and routed feature
  API calls through the generated client.
- **Accessible UI primitives:** Improved Dialog, Dropdown, Tabs, Tooltip,
  Command Palette, and related component behavior with expanded accessibility
  and component tests.
- **Authentication flow:** Improved token lifecycle handling, login errors, and
  account-save feedback.
- **Correct rendering and calculations:** Fixed font asset paths, optional
  posting notes, responsive chart options, overview running totals, commodity
  repricing, and JSON-schema default item handling.

#### Testing and CI

- Expanded backend security, API contract, financial, concurrency, and
  persistence regression suites.
- Expanded frontend core and component coverage for charts, authentication,
  imports, navigation, state, and accessible UI behavior.
- Fixed Go lint findings in posting stabilization and stabilized Vitest thread
  teardown under Deno-based CI.

### 0.9.0 (2026-08-24) - [@Pratap-kute](https://github.com/Pratap-kute)

- **UI & Design Modernization**: Complete migration to a pure Tailwind CSS design system with curated HSL color tokens, rich glassmorphic styling, enhanced card ergonomics, and zero legacy Bulma/SCSS footprint.
- **Unified ECharts Architecture**: Standardized, responsive ECharts surface component with declarative data adapters, custom canvas theme integration, and resilient resize observers across all financial dashboards.
- **Svelte 5 Runes**: Full state reactivity upgrade (`$state`, `$derived`, `$props`, `$effect`) across all route layouts, components, and interactive drawers.
- **Refined Navigation & Workflows**: Segmented boxed tabs, responsive filter toolbars, unified metric strips, sticky action footers, and full keyboard accessibility.
- **CI & Stability**: Streamlined GitHub Actions test pipelines, stabilized Playwright E2E browser tests, and upgraded Deno/Go type diagnostics.

### 0.8.1 (2026-08-18) - [@Pratap-kute](https://github.com/Pratap-kute), [@Hasnep](https://github.com/Hasnep)

- **Transaction prediction:** Smart account suggestions in journal templates based on posting history
- **Frontend modernization:** Svelte 5 runes migration, Bulma 1.x, unified UI component library, improved chart lifecycle and layout
- **CI & testing:** Parallelized test jobs, Nix cache warmup, stabilized Playwright visual/e2e suite, goal-page chart resize fixes
- **Backend:** Unified asset performance calculation (checking accounts no longer excluded)
- **Build:** golangci-lint updated to unstable nix package

### 0.8.0 (2026-08-14) - [@ananthakumaran](https://github.com/ananthakumaran), [@Pratap-kute](https://github.com/Pratap-kute), [@labellson](https://github.com/labellson), [@mbeutelspacher](https://github.com/mbeutelspacher)

- **Monorepo Architecture**: Clean isolation of `frontend/` (SvelteKit/Deno), `backend/` (Go service/CLI), and `desktop/` (Wails application) with top-level workspace coordination
- **Modernized Toolchain**: Migrated frontend toolchain to native Deno and updated Go workspace to 1.26
- **Wails Desktop App**: Standalone cross-platform desktop application packaging for Linux (`.deb`), macOS (`.dmg`), and Windows (`.exe`)
- **Docker Multi-Arch Images**: Automated multi-architecture release pipeline (`linux/amd64`, `linux/arm64`) with variants for `hledger` and `beancount`
- **CI & Testing Automation**: Fully automated Playwright E2E browser tests, visual regression snapshot suite, and Go unit/regression tests

### 0.7.4 (2025-02-23)

- Update price data domain
- Fix NixOS build

### 0.7.3 (2025-02-23)

- Fix yahoo price fetcher
- Build fixes

### 0.7.1 (2024-10-20)

- Fix remote code execution
  [vulnerability](https://github.com/ananthakumaran/paisa/issues/294)

### 0.7.0 (2024-08-26)

- Add [docker image variant](https://github.com/ananthakumaran/paisa/pull/274)
  for hledger and beancount - [@azzamsa](https://github.com/azzamsa)
- Bug fixes

### 0.6.6 (2024-02-10)

- Improve tables (make it sortable)
- Show tabulated value on allocation page
- Show invested value on goals page
- Bug fixes

### 0.6.5 (2024-02-02)

- Add Liabilities > [Credit Card](https://paisa.fyi/reference/credit-cards) page
- Support password protected XLSX file
- Allow user to configure timezone
- Bug fixes

### 0.6.4 (2024-01-22)

- Add checking accounts balance to dashboard
- Improve template management UI
- Improve spinner and page transition
- Bug fixes

### 0.6.3 (2024-01-13)

- Introduce [Sheets](https://paisa.fyi/reference/sheets/): A notepad calculator
  with access to your ledger
- Remove flat option from cashflow > yearly page
- Dockerimage now installs paisa to /usr/bin
- Improve legends rendering on all pages
- Allow user to cancel pdf password prompt
- Add new warning for missing assets accounts from allocation target
- Support hledger's balance assertion
- Bug fixes

### 0.6.2 (2023-12-23)

- New logo
- Allow goals to be reordered
- Show goals on the dashboard page
- Bug fixes

### 0.6.1 (2023-12-16)

- Add new price provider:
  [Alpha Vantage](https://paisa.fyi/reference/commodities/#alpha-vantage)
- Make first day of the week configurable
- Support ledger strict mode
- Add user login support, go to `User Accounts` section in configuration page to
  enable it
- Show notes associated with a transaction/posting
- Bug fixes

### 0.6.0 (2023-12-09)

- Add individual account balance on goals page
- Add [keyboard shortcuts](https://paisa.fyi/reference/editor/) to format/save
  file on editor page
- Add ability to search posting/transaction by note
- Add option to reverse the order of generated transactions on import page
- Add option to clear price cache
- Bug fixes

### 0.5.9 (2023-11-26)

- Improve postings page
- Add income statement page (Cash Flow > Income Statement)
- Bug fixes

### 0.5.8 (2023-11-18)

- Add ability to specify rate, target date or monthly contribution to
  [savings goal](https://paisa.fyi/reference/goals/savings/)
- Improve price page
- Bug fixes

### 0.5.7 (2023-11-11)

- Add [goals](https://paisa.fyi/reference/goals)
- Remove retirement page (available under goals)
- Bug fixes

#### Breaking Changes :rotating_light:

Retirement page has been moved under goals. If you have used retirement, you
need to setup a new [retirement goal](https://paisa.fyi/reference/goals)

### 0.5.6 (2023-11-04)

- Add support for Income:CapitalGains
- Add option to control display precision
- Add new price provider for gold and silver (IBJA India)
- Add option to disable budget rollover
- Bug fixes

### 0.5.5 (2023-10-07)

- Support account icon customization
- Add beancount ledger client support

### 0.5.4 (2023-10-07)

- Add calendar view to recurring page
- Support [recurring period](https://paisa.fyi/reference/recurring/#period)
  configuration
- Support European number format
- Bug fixes

### 0.5.3 (2023-09-30)

- Add Docker Image
- Add Linux Application (deb package)
- Move import templates to configuration file
- Bug fixes

#### Breaking Changes :rotating_light:

User's custom import templates used to be stored in Database, which is a bad
idea in hindsight. It's being moved to the configuration file. With this change,
all the data in paisa.db would be transient and can be deleted and re created
from the journal and configuration files without any data loss.

If you have custom template, take a backup before you upgrade and add it again
via new version. If you have already upgraded, you can still get the data
directly from the db file using the following query
`sqlite3 paisa.db "select * from templates";`

### 0.5.2 (2023-09-22)

- Add Desktop app
- Support password protected PDF on import page
- Bug fixes

#### Breaking Changes :rotating_light:

- The structure of price code configuration has been updated to make it easier
  to add more price provider in the future. In addition to the code, the
  provider name also has to be added. Refer the
  [config](https://paisa.fyi/reference/config/) documentation for more details

```diff
     type: mutualfund
-    code: 122639
+    price:
+      provider: in-mfapi
+      code: 122639
     harvest: 365
```

### 0.5.0 (2023-09-16)

- Add config page
- Embed ledger binary inside paisa
- Bug fixes

### 0.4.9 (2023-09-09)

- Add [search query](https://paisa.fyi/reference/bulk-edit/#search) support in
  transaction page
- Spends at child accounts level would be included in the budget of parent
  account.
- Fix the windows build, which was broken by the recent changes to ledger import
- Bug fixes

### 0.4.8 (2023-09-01)

- Add budget
- Add hierarchial cash flow
- Switch from float64 to decimal
- Bug fixes

### 0.4.7 (2023-08-19)

- Add dark mode
- Add bulk transaction editor
