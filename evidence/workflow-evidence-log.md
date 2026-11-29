# Workflow Evidence Log

| Item | Detail |
|---|---|
| **Project** | LIFE LINK — Blood Donation Platform |
| **Evidence cutoff** | 29 November 2026 |
| **Latest plan** | v03 |
| **Team** | Aqsa Najeeb, Bushra Chudary, Hadia Waheed |
| **Repository branch** | `main` (team-confirmed; no separate feature branches) |
| **Stack** | Node.js, Express, Prisma ORM, MySQL, React (UMD + in-browser Babel), Tailwind CSS (ADR-11) |

---

## 1. Purpose and Evidence Method

This document consolidates the available LIFE LINK project conversations and repository evidence into one Workflow Evidence Log.

### 1.1 Evidence sources

| Source | Used for |
|---|---|
| Project conversations: *Create D4 Checklist*, *Create D4 Checklist (1)*, *Create D4 Checklist (2)* and their branches | Slice discussions and decisions |
| `docs/plan-v01.md`, `docs/plan-v02.md`, `docs/plan.md` (v03) | Plan evolution, slice scope, status |
| `evidence/gap-analysis.md` | Prototype vs. requirements contradictions |
| `evidence/tests-a1.md` … `tests-c3.md` | Slice test evidence |
| `evidence/tests-a7.md` | Full test-suite output (Gate 5) |
| `evidence/e2e-checks.md` | Clean-clone check and six E2E flows |
| `evidence/known-issues.md` | Remaining limitations |
| Git commit history and team clarifications | Commit-to-owner mapping |

### 1.2 Evidence labels

| Label | Meaning |
|---|---|
| **Confirmed** | Explicitly stated in team discussions or supplied project records |
| **Implementation-supported** | Supported by commits, tests, E2E checks or project documents |
| **Reconstructed analysis** | An explanation derived from documented requirements and implementation; not a verbatim historical conversation |

---

## 2. Team Responsibilities and Repository Workflow

### 2.1 Responsibilities

| Member | Track | Slices | Responsibility |
|---|---|---|---|
| Aqsa Najeeb | A | A1, A2, A3 | Foundation, donor profile and donor search |
| Bushra Chudary | B | B1, B2, B3 | Emergency requests, donor responses and request lifecycle |
| Hadia Waheed | C | C1, C2, C3 | Notifications, pair-based chat and reporting safeguard |
| All members | Integration | A7 | Integration, regression checks and end-to-end verification |

### 2.2 Repository workflow

| Topic | Statement | Label |
|---|---|---|
| Branching | The team worked directly on `main`; no separate feature branches were used | Confirmed |
| ORM / database | Prisma ORM with MySQL | Confirmed |
| Stack | Node.js, Express, Prisma, MySQL, React UMD with in-browser Babel, Tailwind (ADR-11, plan v03) | Implementation-supported |
| A7 commits | A7 was a joint integration activity; its integration commits were pushed by Aqsa | Implementation-supported |

---

## 3. Plan Evolution

| Version | File | Date | Purpose and changes |
|---|---|---|---|
| v01 | `docs/plan-v01.md` | 23 November 2026 | Initial proposed plan. Did not assume the final prototype-based implementation or a selected stack |
| v02 | `docs/plan-v02.md` | 26 November 2026 | Re-based planning on the discovered prototype; recorded ADR-11 and D1–D9; organised the work into implementation slices |
| v03 | `docs/plan.md` | 29 November 2026 | Updated slice status, ownership, commits, test totals, Gate 5 evidence and known issues; all planned slices marked Done |

The plan moved from an initial proposal, to a plan grounded in the actual prototype, to an implementation-status record. v03 states that feature slices were complete while evidence completion, known-issue clean-up and final demo preparation remained follow-up work.

---

## 4. Architecture and Requirement Decisions

| ID | Area | Recorded rule |
|---|---|---|
| D1 | Emergency requests | Approved request fields and validation rules |
| D2 | Request lifecycle | Open/Closed with closure reasons; expiry at 11:59 PM Pakistan time, checked on read and by a periodic sweep |
| D3 | Responses | Donor response and requester decision are separate states |
| D4 | Visibility | Request visibility controlled by ownership, authentication and matching rules |
| D5 | Chat | Chat is based on a user pair, not a blood-request ID |
| D6 | Location | Preconfigured Lahore area coordinates with dynamic Haversine distance |
| D7 | Reporting | Independent reporters with the documented account-age and threshold rules |
| D8 | Account deletion | Deactivation and anonymisation, preserving safety-related records |
| D9 | Notifications / chat | 15-second polling; text-only chat limited to 1–1,000 characters |

ADR-11 records the selected architecture and technology approach. Other ADRs are referenced with the relevant slices below.

---

# 5. Slice-by-Slice Workflow Evidence

## 5.1 Slice Overview

| Slice | Name | Requirements | Lead | Commit | Iterations | Cumulative tests | Plan version | Integration status |
|---|---|---|---|---|---|---|---|---|
| A1 | Foundation, cleanup, registration, sign-in | FR-01, FR-02 | Aqsa Najeeb | `3be6908` | 2 | 36/36 | v02 → v03 | Done — integrated on `main` |
| A2 | Donor profile, availability, account deletion | FR-03, FR-04 | Aqsa Najeeb | `4a7fb53` | 1 | 45/45 | v02 → v03 | Done — integrated on `main` |
| A3 | Donor search, freshness, contact | FR-05, FR-06, FR-07 | Aqsa Najeeb | `38531e7` | 1 | 53/53 | v02 → v03 | Done — integrated on `main` |
| B1 | Emergency request creation, visibility, matching | FR-08 | Bushra Chudary | `9f8ddd6` | 1 | 60/60 | v02 → v03 | Done — integrated on `main` |
| B2 | Donor responses and requester decisions | FR-10, FR-11 | Bushra Chudary | `e621ace` | 1 | 65/65 | v02 → v03 | Done — integrated on `main` |
| B3 | Cancel, fulfil, expiry | FR-12, FR-18 | Bushra Chudary | `012a6d7` | 1 | 70/70 | v02 → v03 | Done — integrated on `main` |
| C1 | In-app notifications | FR-09 | Hadia Waheed | `2a0e64d` | 1 | 73/73 | v02 → v03 | Done — integrated on `main` |
| C2 | Pair-based chat | FR-13 | Hadia Waheed | `8c2179b` | 1 | 84/84 | v02 → v03 | Done — integrated on `main` |
| C3 | Reporting safeguard | FR-14, FR-15 | Hadia Waheed | `52dad90` | 1 | 90/90 | v02 → v03 | Done — integrated on `main` |
| A7 | Integration and final validation | All | All members (commits by Aqsa) | `eb18d0f`, `53267a2` | 1 | 90/90 + 6/6 E2E | v02 → v03 | Done — Gate 5 verified |

## 5.2 Workflow Decisions per Slice

| Slice | Mode | Reason for HITL (reconstructed analysis) | AI chat / task reference | Human decision | Major issue / change |
|---|---|---|---|---|---|
| A1 | HITL | Authentication, account structure, password handling and privacy rules require human review | *Create D4 Checklist*, *(1)* | Accept — integrated on `main` with 36/36 tests passing | Legacy `tests/api.test.js` targets the old schema and is outside `test:all` |
| A2 | HITL | Profile ownership, availability and deactivation involve user privacy and data handling | *Create D4 Checklist (1)* | Accept — integrated with 45/45 cumulative tests passing | None recorded |
| A3 | HITL | Location, donor discovery and contact disclosure need privacy and access-control review | *Create D4 Checklist (1)* | Accept — integrated with 53/53 cumulative tests passing | None recorded |
| B1 | HITL | Emergency request creation, matching and visibility are safety-sensitive | *Create D4 Checklist (2)* | Accept — integrated with 60/60 cumulative tests passing | None recorded |
| B2 | HITL | Approval state and contact disclosure need human review | *Create D4 Checklist (2)* | Accept — integrated with 65/65 cumulative tests passing | None recorded |
| B3 | HITL | Request closure and expiry affect emergency information | *Create D4 Checklist (2)* | Accept — integrated with 70/70 cumulative tests passing | None recorded |
| C1 | HITL | Notification ownership, privacy and event correctness need review | C1 notification discussion | Accept — integrated with 73/73 cumulative tests passing | None recorded |
| C2 | HITL | Messaging permissions, privacy and abuse prevention need review | C2 chat discussion | Accept — integrated with 84/84 cumulative tests passing | C2 test evidence cites pre-commit `2b74df2`; final C2 commit is `8c2179b` (see 5.3) |
| C3 | HITL | Reporting, privacy, abuse prevention and temporary restrictions need review | C3 reporting discussion | Accept — integrated with 90/90 cumulative tests passing | None recorded |
| A7 | HITL | Final acceptance covers emergency workflows, personal data, contact disclosure and real database behaviour | A7 integration and Gate 5 discussion | Accept — Gate 5 evidence (90/90 tests, 6/6 E2E) | Seed cleanup order corrected for C2/C3 schema (`eb18d0f`) |


## 5.3 Slice Details

### A1 — Foundation, cleanup, registration and sign-in

| Field | Detail |
|---|---|
| Lead | Aqsa Najeeb |
| Requirements | FR-01, FR-02 |
| Commit | `3be6908` — `[A1] Foundation, cleanup, registration, sign-in` |
| Iterations | 2 (specific rejected AI outputs or verbatim corrections are not recorded) |
| Result | 36/36 passed; smoke: 28 files, 27 SVG assets, 14 routes, 7 Postman folders; run on `lifelink_test` |
| Conversation evidence | *Create D4 Checklist*, *(1)*; A1 test evidence; commit `3be6908` |

| Design rule | Detail |
|---|---|
| Account model | Unified account model instead of separate donor and recipient roles |
| Identity data | No CNIC collected; no donor-verification claim |
| Passwords | Hashed with bcrypt |
| Login | Attempts are rate-limited |

| Test area | Checks |
|---|---|
| Password BVA | Lengths 7, 8, 128, 129 |
| Password composition | Validation of letters and digits |
| Required fields | Missing name, email, password, phone, blood group, city, area |
| Format validation | Invalid email, blood group, phone |
| Duplicates | Duplicate email rejected |
| Defaults | `isDonor=false`; legacy role values ignored |
| Privacy | No password hash or CNIC in responses |
| Blood groups | All eight supported groups accepted |
| Sign-in | Valid, wrong password, non-existent user |
| Rate limiting | Five failed logins, limited on the sixth |
| Protected routes | Missing, invalid and valid tokens |
| Utilities | Supporting utility and smoke checks |

---

### A2 — Donor profile, availability and account deletion

| Field | Detail |
|---|---|
| Lead | Aqsa Najeeb |
| Requirements | FR-03, FR-04 |
| Commit | `4a7fb53` — `[A2] Donor profile, availability, and account deletion` |
| Iterations | 1 |
| Result | 45/45 cumulative (+9) |
| Conversation evidence | *Create D4 Checklist (1)*; A2 test evidence; commit `4a7fb53` |

| Design rule | Detail |
|---|---|
| Default availability | Donor mode unavailable by default |
| Availability control | Manual |
| Blood group | User-declared and unverified |
| Deletion | Deactivation and anonymisation; safety-related records kept |

| Test area | Checks |
|---|---|
| Defaults | Donor mode defaults to unavailable |
| Validation | Required profile fields, phone validation, invalid blood group rejected |
| Ownership | Owners edit own profile; non-owners rejected |
| Timestamps | Clients cannot set `lastAvailabilityUpdate`; changes update timestamps; unchanged repeats create no update |
| Deactivation | Sets `deactivatedAt`; name becomes `Deleted user`; cannot log in; excluded from search |
| Safety records | Reports preserved |

---

### A3 — Donor search, freshness and contact

| Field | Detail |
|---|---|
| Lead | Aqsa Najeeb |
| Requirements | FR-05, FR-06, FR-07 |
| Commit | `38531e7` — `[A3] Donor search, freshness, and contact` |
| Iterations | 1 |
| Result | 53/53 cumulative (+8) |
| Conversation evidence | *Create D4 Checklist (1)*; A3 test evidence; commit `38531e7` |

| Design rule | Detail |
|---|---|
| Distance | Haversine calculation; no stored `distanceKm` as source of truth |
| Display | Availability and freshness shown |
| Contact | Protected; available only through the authorised contact flow |

| Test area | Checks |
|---|---|
| Authentication | Required for search |
| Radius | Invalid radius rejected; inclusive boundary (10 km included, 10.1 km excluded) |
| Freshness | Boundaries around seven days |
| Validation | Blood group validation |
| Ordering | Newer availability timestamp first when distance is equal |
| Privacy | No phone, email or password hash in search payload |
| Contact | Guest rejected; signed-in accepted; deactivated donor rejected |
| Performance (NFR-01) | 500 donors searched in under the 3,000 ms threshold |

---

### B1 — Emergency request creation, visibility and matching

| Field | Detail |
|---|---|
| Lead | Bushra Chudary |
| Requirement | FR-08 |
| Commit | `9f8ddd6` — `[B1] Emergency request creation, visibility, and matching` |
| Iterations | 1 |
| Result | 60/60 cumulative (+7) |
| Conversation evidence | *Create D4 Checklist (2)*; B1 test evidence; commit `9f8ddd6` |

| Design rule | Detail |
|---|---|
| Fields | Follow D1 |
| Units | 1–6 |
| Active requests | At most three per user |
| Matching | Blood group, radius, availability |
| Visibility | Restricted by authentication, ownership and matching rules |

| Test area | Checks |
|---|---|
| Dates | Required date validated in Pakistan time |
| Units BVA | 0, 1, 6, 7 |
| Validation | Radius; missing required fields |
| Request cap | Maximum active requests; new request allowed after one is closed |
| Restriction | Restriction blocks new requests; guest rejected |
| Visibility | Incompatible blood group rejected; owner and matching user can view; contact phone hidden from non-owners |
| Matching | Exact radius, outside radius, unavailable donor, owner, incompatible group |

---

### B2 — Donor responses and requester decisions

| Field | Detail |
|---|---|
| Lead | Bushra Chudary |
| Requirements | FR-10, FR-11 |
| Commit | `e621ace` — `[B2] Donor responses and requester decisions` |
| Iterations | 1 |
| Result | 65/65 cumulative (+5) |
| Conversation evidence | *Create D4 Checklist (2)*; B2 test evidence; commit `e621ace` |

| Concept | Values / rule |
|---|---|
| Donor response | Pending, Accepted, Declined |
| Requester decision | None, Approved, Rejected |
| Contact reveal | Requester contact details revealed only after approval |
| Acceptance | A donor accepting does not mean automatic approval |

| Test area | Checks |
|---|---|
| Eligibility | Un-notified donor response rejected; response to closed request rejected |
| State | Response updates and latest state persist |
| Decisions | Invalid transitions rejected; non-owner approval rejected |
| Contact | Hidden before approval; visible only to the approved donor; hidden from other donors |
| Decline | Declining resets the requester decision and hides contact |
| Multiple donors | Multiple approvals supported |
| Privacy | Donor phone numbers not exposed to unauthorised users |
| History | Responses readable after request closure |

---

### B3 — Request cancellation, fulfilment and expiry

| Field | Detail |
|---|---|
| Lead | Bushra Chudary |
| Requirements | FR-12, FR-18 |
| Commit | `012a6d7` — `[B3] Request lifecycle: cancel, fulfil, and expiry` |
| Iterations | 1 |
| Result | 70/70 cumulative (+5) |
| Conversation evidence | *Create D4 Checklist (2)*; B3 test evidence; commit `012a6d7` |

| Design rule | Detail |
|---|---|
| States | Open and Closed |
| Closure reasons | Fulfilled, Cancelled, Expired |
| Expiry | 11:59 PM Pakistan time; checked on read and by periodic sweep |
| History | Existing responses preserved after closure |

| Test area | Checks |
|---|---|
| Expiry boundary | Open before the boundary; closes at the boundary |
| Expiry notifications | To owner and relevant donors, without contact details; not duplicated on repeat processing |
| Cancellation | Non-owner rejected; owner succeeds; repeat rejected |
| After closure | Donor response after cancel/expiry rejected; responses stay readable |
| Fulfilment | Non-owner rejected; owner succeeds; repeat rejected |

---

### C1 — In-app notifications

| Field | Detail |
|---|---|
| Lead | Hadia Waheed |
| Requirement | FR-09 |
| Related decisions | ADR-08, ADR-10 |
| Commit | `2a0e64d` — `[C1] In-app notifications with 15s polling` |
| Iterations | 1 |
| Result | 73/73 cumulative (+3) |
| Conversation evidence | C1 notification discussion; C1 test evidence; commit `2a0e64d` |
| Decision evidence note | Supported by the plan and C1 tests; separate explicit team confirmation of every C1 rule is not recorded |

| Rule | Detail |
|---|---|
| Delivery | In-app only |
| Allowed types | `REQUEST_MATCH`, `RESPONSE_RECEIVED`, `RESPONSE_DECISION`, `REQUEST_CLOSED` |
| Deduplication | By user, notification type and reference |
| Retrieval | Current user's unread notifications only |
| Polling | Every 15 seconds |
| Privacy | No contact details in notifications |

| Test area | Checks |
|---|---|
| Type allow-list | Disallowed type rejected |
| Duplicates | Duplicate notification prevented |
| Scoping | Current-user unread only; cannot mark another user's notification read |
| Read state | Read notifications do not reappear |
| Event integration | B1–B3 request, response, approval and closure events notify the right users without phone numbers |

---

### C2 — Pair-based chat

| Field | Detail |
|---|---|
| Lead | Hadia Waheed |
| Requirement | FR-13 |
| Related decisions | ADR-09, D5 |
| Commit | `8c2179b` — `[C2] Pair-based chat: invitations, restriction, conversation history` |
| Iterations | 1 |
| Result | 84/84 cumulative (+11) |
| Conversation evidence | C2 chat discussion; C2 test evidence; commit `8c2179b` |
| Decision evidence note | Supported by D5, ADR-09 and C2 tests; separate explicit team confirmation of every C2 rule is not recorded |

| Rule | Detail |
|---|---|
| Chat basis | User pair, not a blood request ID |
| Invitations | One pending invitation per pair |
| Rejection | 24-hour cooldown |
| Access | Only participants can view history or send messages |
| Messages | Text-only, 1–1,000 characters |
| Restriction | Blocks new messages and invitations; history remains readable |
| Restriction removal | Only the restricting user; a new invitation and acceptance are then required |
| Notifications | Chat generates none |

| Test area | Checks |
|---|---|
| Invitations | Authorisation; duplicates in both directions |
| Cooldown | 23 h 59 min vs 24 h |
| Access | Non-participant history and message access rejected |
| Message length BVA | 0, 1, 1,000, 1,001; whitespace validation |
| Restriction | Blocks messages and invitations; removal permissions; re-invitation and acceptance after removal |

**Evidence note — commit discrepancy.** The C2 test evidence cites pre-commit `2b74df2`, while the supplied commit history shows C1 as `2a0e64d` and C2 as `8c2179b`. The confirmed C2 implementation commit is `8c2179b`; the pre-commit reference is kept as it appears in the test evidence.

---

### C3 — Reporting safeguard and precautionary restriction

| Field | Detail |
|---|---|
| Lead | Hadia Waheed |
| Requirements | FR-14, FR-15 |
| Related decisions | ADR-05, D7 |
| Commit | `52dad90` — `[C3] Reporting safeguard: 3 independent reports, 7-day precautionary restriction` |
| Iterations | 1 |
| Result | 90/90 cumulative (+6) |
| Conversation evidence | C3 reporting discussion; C3 test evidence; commit `52dad90` |
| Decision evidence note | Supported by ADR-05, D7 and C3 tests; separate explicit team confirmation of every C3 rule is not recorded |

| Rule | Detail |
|---|---|
| Trigger | Three independent reports trigger a precautionary restriction |
| Reporter eligibility | Account older than 24 hours; no self-reporting |
| Duplicates | Same reporter–target pair rejected |
| Duration | Seven days |
| Effect | Blocks creation of new emergency requests at all urgency levels |
| Privacy | Reporter identity private |
| Administration | No admin interface |
| Other features | Remain available under the tested rules |

| Test area | Checks |
|---|---|
| Threshold | Two reports: no restriction; three: restriction; fourth does not extend expiry |
| Reporter rules | Duplicate rejected; account under 24 h rejected; self-report rejected |
| Tampering | Client-supplied reporter ID, report count and expiry rejected |
| Privacy | Reporter identity not returned |
| Effect | STANDARD, URGENT and EMERGENCY requests blocked |
| Expiry | Restriction expiry boundary checked |
| Allowed actions | Restricted users can still search, respond, chat and edit their profile |

---

### A7 — Integration and final validation

| Field | Detail |
|---|---|
| Responsibility | All three members (integration commits pushed by Aqsa Najeeb) |
| Commits | `eb18d0f` — `[A7] Fix prisma/seed.js cleanup order for C2/C3 schema`; `53267a2` — `[A7] Gate 5 integration check, E2E evidence, and known issues` |
| Iterations | 1 |
| Final automated result | 90/90 passed |
| E2E result | 6/6 passed |
| Conversation evidence | A7 integration and Gate 5 discussion; `e2e-checks.md`; `known-issues.md`; full test-suite output |

**Purpose.** A7 integrated A1–C3, checked the application against the project requirements and verified the main workflows against a real MySQL database.

**Integration correction.** Commit `eb18d0f` fixed the Prisma seed cleanup order for the C2/C3 schema. This is a concrete correction supported by a commit rather than an assumed AI conversation.

#### Clean-clone verification (from `e2e-checks.md`)

| Step | Action | Result |
|---|---|---|
| 1 | Fresh `git clone` into a clean temporary directory | Done |
| 2 | Copy `.env.example` to `.env` | Done |
| 3 | `npm install` | 206 packages installed |
| 4 | `npx prisma db push` | Schema synchronised; Prisma Client generated |
| 5 | `npm run db:seed` | Eight seeded users created |
| 6 | Start the server | Started |
| 7 | `GET /api/health` | OK; MySQL connected (timestamp `2026-11-27T14:24:04.463Z`) |

#### Full test-suite verification

| Measure | Result |
|---|---|
| Command | `npm run test:all` (smoke checks + A1–C3 test files, run sequentially) |
| Tests passed | 90 |
| Suites | 32 |
| Failures | 0 |
| Skipped | 0 |
| Exit code | 0 |
| Smoke checks | 28 files, 27 SVG assets, 14 routes, 7 Postman folders |

#### Six end-to-end workflows

| Flow | Verification | What was done | Result |
|---|---|---|---|
| A | Registration, donor mode, availability, search, contact | Two O+ Lahore users registered (HTTP 201). One enabled donor mode and availability; the other searched and contacted the donor (HTTP 200) | Pass |
| B | Emergency request lifecycle | O+ request for 2 units, URGENT. Donor got `REQUEST_MATCH`, accepted; requester approved; contact revealed; requester fulfilled; donor received closure and decision notifications | Pass |
| C | Chat and restriction | Invitation sent and accepted; both users messaged; after the second user restricted the first, a message attempt returned HTTP 409 | Pass |
| D | Reporting safeguard | Three distinct eligible accounts reported one user; reports 1–2 did not restrict, report 3 did. A STANDARD request was blocked (HTTP 403) with a precautionary message; search stayed available | Pass |
| E | Blood-group visibility | An A+ user could not access an O+ request and the request was absent from the list | Pass |
| F | Request expiry | Clock moved past 11:59 PM Pakistan time; the request read as CLOSED with closure reason EXPIRED | Pass |

**Human review.** HITL: Yes (see 5.2). The supplied evidence supports 90/90 automated tests and 6/6 E2E workflows. It does not include a separate signed approval sheet for each gate.

---

# 6. Commit-to-Owner-to-Test Mapping

| Slice | Commit | Lead / author attribution in supplied history | Cumulative tests |
|---|---|---|---|
| A1 | `3be6908` | Aqsa Najeeb | 36/36 |
| A2 | `4a7fb53` | Aqsa Najeeb | 45/45 |
| A3 | `38531e7` | Aqsa Najeeb | 53/53 |
| B1 | `9f8ddd6` | Bushra Chudary | 60/60 |
| B2 | `e621ace` | Bushra Chudary | 65/65 |
| B3 | `012a6d7` | Bushra Chudary | 70/70 |
| C1 | `2a0e64d` | Hadia Waheed | 73/73 |
| C2 | `8c2179b` | Hadia Waheed | 84/84 |
| C3 | `52dad90` | Hadia Waheed | 90/90 |
| A7 | `eb18d0f` | Aqsa Najeeb; joint integration | 90/90 + 6/6 E2E |
| A7 | `53267a2` | Aqsa Najeeb; joint integration | 90/90 + 6/6 E2E |

The v03 plan and the supplied commit history agree on slice hashes and track ownership. The C2 pre-commit discrepancy is documented in section 5.3.

---

# 7. Prototype Gap Analysis and Resulting Alignment

The 26 November 2026 `gap-analysis.md` compared the prototype (`backend/`, `prisma/`, `src/`) against the PRD, architecture and project decisions, and identified nine contradictions.

| # | Prototype behaviour identified | Required alignment | Addressed in (plan v02) |
|---|---|---|---|
| 1 | Separate DONOR, RECIPIENT and COORDINATOR roles | Unified user account; no admin role | A1 |
| 2 | CNIC, verified flags, verified-donor labels | No CNIC; no unsupported verification claim; user-declared blood group | A1 |
| 3 | Donor availability defaulted to true | Defaults to unavailable | A2 |
| 4 | Prototype request fields and sequential standby behaviour | Approved D1 fields and broadcast matching | B1 |
| 5 | Prototype request and response states | Open/Closed lifecycle, closure reason, donor response and requester decision | B2, B3 |
| 6 | Request-specific chat | Pair-based chat | C2 |
| 7 | Lifetime report count and emergency-only restriction | Independent reporters, account maturity and documented restriction rules | C3 |
| 8 | Fabricated statistics and seed values | Real counts instead of fake availability or response scores | A3 |
| 9 | Stored `User.distanceKm` | Static area coordinates and dynamic Haversine | A3 |

The gap analysis shows these differences were identified. Individual resolution is credited only where supported by the slice commits and tests in this log.

---

# 8. Post-A7 Additions 

| Addition | Recorded functionality | Test evidence | Owner |
|---|---|---|---|
| Registration policies | 18+ age gate from date of birth, user agreement, username login, public policy pages | `tests/policies.test.js` — 7 tests | Bushra Chudary |
| Security hardening | JWT revocation, deactivated-token blocking, contact rate limit, 32 KB JSON limit, XSS stripping, concurrency-safe request cap, report de-duplication | `tests/security.test.js` — 7 tests | Hadia Waheed |
| Demo Mode and deployment | Isolated in-memory demo store, disabled in production, fail-closed real mode | `tests/demo.test.js` — 10 tests; `tests/deployment-verification.test.js` — 8 tests | Aqsa Najeeb |


---

# 9. AI Collaboration and Human-in-the-Loop Record

AI-assisted development was used for requirements clarification, design discussion, implementation support and documentation. The available records support the decisions and resulting implementation described here.

### 9.1 Evidence-backed collaboration pattern

| Step | Activity | Evidence |
|---|---|---|
| 1 | Requirements and design constraints discussed and recorded | Session decisions, PRD, ADRs |
| 2 | Existing prototype examined against requirements | `gap-analysis.md` |
| 3 | Plan revised from v01 to v02 after prototype discovery | `plan-v01.md`, `plan-v02.md` |
| 4 | Architecture and implementation decisions recorded | ADR-11, D1–D9 |
| 5 | Work organised into A, B and C tracks | Plan v03, commit history |
| 6 | Slice-level test evidence accumulated A1 → C3 | `tests-a1.md` … `tests-c3.md` |
| 7 | A7 integrated the work: clean clone, real MySQL, six E2E workflows | `e2e-checks.md`, `tests-a7.md` |
| 8 | Known issues documented instead of presented as complete | `known-issues.md` |

### 9.2 Why human review mattered

| Area | Reason |
|---|---|
| Personal account information | Registration and profile data |
| Passwords and authentication | Hashing, login limits, tokens |
| Donor availability and location | Approximate location and discovery |
| Emergency request visibility | Only matching users and the owner may see a request |
| Contact details | Phone numbers revealed only through authorised actions |
| Messaging and restrictions | Permissions and abuse prevention |
| Reporting and restrictions | Precautionary restrictions affect users |
| Account deactivation | Anonymisation while preserving safety records |

HITL is recorded for each slice where these decisions affect privacy, safety or access. This describes the need for review and the evidence of it; it does not claim a signed approval where none was supplied.

### 9.3 Iteration and correction evidence

| Evidence | What it establishes |
|---|---|
| Plan v01 → v02 | Planning was revised after the prototype was examined |
| `gap-analysis.md` | Prototype conflicts with requirements were identified |
| ADR-11 | Architecture and technology choices were formalised |
| D1–D9 | Major functional and architectural decisions were recorded |
| A1–C3 test progression | Behaviour was checked incrementally |
| Commit `eb18d0f` | Prisma seed cleanup order corrected for the C2/C3 schema |
| Commit `53267a2` | Gate 5 integration evidence and known issues recorded |
| `known-issues.md` | Remaining limitations documented |

### 9.4 Evidence not available in the supplied material

| Item | Status | Action for the team |
|---|---|---|
| Verbatim AI prompts and responses per slice | Not supplied | Attach or link the real chat exports where they exist |
| Rejected or revised AI outputs | None documented | Add only genuine examples; the demo requires at least one |
| Signed or explicit Accept/Revise/Reject messages | Not supplied | Add the actual message or chat reference if one exists |
| Specific iteration details (A1 has 2 recorded) | Count only | Describe from the real chat where available |
| C2 pre-commit `2b74df2` | Discrepancy kept as recorded | Confirm with `git log` |

---

# 10. Gate 1–5 Evidence Matrix

### 10.1 Gate evidence

| Gate | Purpose | Available evidence | Status supported by supplied records |
|---|---|---|---|
| Gate 1 | Slice readiness and planning | Plan versions, slice breakdown, owners, requirements, D1–D9 | Planning evidence recorded |
| Gate 2 | Functional verification | Slice-specific A1–C3 test evidence | 90/90 cumulative tests passed |
| Gate 3 | Architecture and constraints | ADR-11, D1–D9, gap analysis, implementation constraints | Evidence recorded in project artefacts |
| Gate 4 | Regression verification | Cumulative test progression A1 → C3 | 36/36 to 90/90, all passing |
| Gate 5 | Integration and end-to-end verification | Clean clone, MySQL health check, full suite, six E2E flows, known issues | 90/90 tests and 6/6 E2E flows passed |

### 10.2 Per-slice gate summary

| Slice | Gate 1: readiness | Gate 2: functional | Gate 4: regression |
|---|---|---|---|
| A1 | Planned in v02 | 36 tests pass | Baseline |
| A2 | Planned in v02 | +9 pass | 45/45 |
| A3 | Planned in v02 | +8 pass | 53/53 |
| B1 | Planned in v02 | +7 pass | 60/60 |
| B2 | Planned in v02 | +5 pass | 65/65 |
| B3 | Planned in v02 | +5 pass | 70/70 |
| C1 | Planned in v02 | +3 pass | 73/73 |
| C2 | Planned in v02 | +11 pass | 84/84 |
| C3 | Planned in v02 | +6 pass | 90/90 |

Gate 5 applies to the whole product (section 5.3, A7). The supplied v03 plan says Gate 5 was verified; no separate signed gate approval form was supplied.

---

# 11. Known Issues and Limitations

From `known-issues.md` (27 November 2026):

| # | Known issue | Evidence and impact |
|---|---|---|
| 1 | Legacy `tests/api.test.js` is outdated | Targets the original prototype schema (`role`, `newsletter`, `BloodRequest.patientName`/`stage`, `ChatThread.requestId`). `npm run test:api` is outside `npm run test:all` |
| 2 | Some legacy UI routes still use prototype components | `/donor-dashboard`, `/recipient-dashboard`, `/donor-profile`, `/request-track` use prototype components and `INITIAL_*` fallback arrays. Core routes (`/find-donors`, `/request-blood`, `/privacy-settings`, `/profile`, `/chat`) use the API-backed pages |
| 3 | Postman collection outdated | `LifeLink-API.postman_collection.json` is still the prototype collection and does not cover B1–B3, C1–C3. Smoke checks verify JSON validity and folder count only |
| 4 | No headless-browser UI tests | Automated tests cover static checks, API, database and business rules, but not interactive React rendering |
| 5 | Location table is limited | `backend/data/locations.js` supports 11 preconfigured Lahore areas (D6); other cities and areas return HTTP 400 |

These are documented limitations. They do not change the 90/90 and 6/6 results but matter for final demo preparation and clean-up.

---

# 12. Final Status and Consistency Review

### 12.1 Slice status

| Slice | Status in v03 | Commit recorded | Test evidence |
|---|---|---|---|
| A1 | Done | `3be6908` | 36/36 |
| A2 | Done | `4a7fb53` | 45/45 cumulative |
| A3 | Done | `38531e7` | 53/53 cumulative |
| B1 | Done | `9f8ddd6` | 60/60 cumulative |
| B2 | Done | `e621ace` | 65/65 cumulative |
| B3 | Done | `012a6d7` | 70/70 cumulative |
| C1 | Done | `2a0e64d` | 73/73 cumulative |
| C2 | Done | `8c2179b` | 84/84 cumulative |
| C3 | Done | `52dad90` | 90/90 cumulative |
| A7 | Done | `eb18d0f`, `53267a2` | 90/90 + 6/6 E2E |

### 12.2 Consistency findings

| Check | Finding |
|---|---|
| Track ownership | Aligns with the plan and commit authorship |
| Branching | All work pushed directly to `main` (team-confirmed) |
| Stack | Prisma and MySQL consistent with plan and integration evidence |
| Plan history | v01 → v02 → v03 |
| Slice status | v03 marks all ten planned slices Done |
| Test progression | 36 → 90 |
| A7 | Full 90-test suite and six E2E flows |
| Known issues | Five documented |
| Post-A7 tests | Reported separately; not included in the 90-test total |
| C2 pre-commit reference | Documented discrepancy; final C2 commit is `8c2179b` |

## Final Conclusion

The available evidence supports that LIFE LINK's planned A1–C3 slices were implemented and integrated through A7. The Gate 5 evidence records 90/90 automated tests and 6/6 end-to-end workflows passing against a real MySQL database. The project also records its architecture decisions, prototype gap analysis, plan evolution, team ownership, integration commits and five known limitations.

This log distinguishes confirmed team decisions from implementation-supported conclusions and reconstructed analysis. 
