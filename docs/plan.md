# LIFE LINK — D4 Implementation Plan

**Plan version:** v03  
**Date:** 28 November 2026  
**Status:** All planned slices (A1–A3, B1–B3, C1–C3, A7) implemented, integrated and Gate-5 verified. Remaining work is evidence completion, clean-up of known issues and final demo preparation.  
**Baseline Stack:** Node.js Express REST API, Prisma ORM, MySQL, React (UMD + in-browser Babel), Tailwind CSS (ADR-11)  
**Team:** Aqsa Najeeb (Member 1), Bushra Chudary (Member 2), Hadia Waheed (Member 3)

---

## 0. Plan Version History

| Version | File | Date | What changed |
|---|---|---|---|
| v01 | `docs/plan-v01.md` | 23 Nov 2026 | Initial proposed plan. No code was assumed; stack not selected; open issues blocked several slices. |
| v02 | `docs/plan-v02.md` | 26 Nov 2026 | Re-based on the discovered prototype (`evidence/gap-analysis.md`) and ADR-11 (stack approved). Slices re-defined as "align and complete" with D1–D9 decisions. All slices Planned. |
| v03 (this file) | `docs/plan.md` | 28 Nov 2026 | Slice statuses updated to match delivered work; commit references and test results added; owners aligned to actual commit authorship; Gate-5 outcome and known issues recorded; post-A7 additions and remaining actions added. |

Each version is preserved as a separate file and is also retrievable from Git history (commit list in section 3).

---

## 1. Objective and Prototype Reality

LIFE LINK is a community blood-donor coordination platform for Lahore: users search for donors by blood group and approximate location, raise blood requests, receive and answer in-app alerts, chat by invitation, and report suspicious accounts. A single account can act as both donor and requester.

An Express + Prisma + MySQL + React prototype existed at the start of D4. `evidence/gap-analysis.md` found it contradicted the PRD and session decisions (three user roles including COORDINATOR, stored CNIC and "verified" flags, availability defaulting to true, clinical simulation fields, divergent request statuses, request-coupled chat, no reporting safeguard, fabricated platform statistics, stored distance column). Every slice therefore **aligned and completed** that prototype rather than building greenfield.

---

## 2. Assumptions, Constraints and Decisions in Force

- **Architecture:** Modular monolith (ADR-01), eight logical modules (ADR-02), REST (ADR-03), one shared database with logical ownership (ADR-04), shared authorization rules (ADR-05).
- **Stack:** ADR-11 — Express, Prisma, MySQL, React via UMD + in-browser Babel, Tailwind CSS.
- **Scope limits:** In-app only; no SMS/email providers, no OTP, no CNIC verification, no admin dashboard (ADR-10). English only; local demonstration deployment.
- **Data integrity:** Real data only; synthetic statistics and simulated hospital milestones removed.
- **Session decisions D1–D9 (26 Nov 2026):** D1 request fields; D2 `status = Open | Closed` with `closureReason = FULFILLED | CANCELLED | EXPIRED`, expiry 11:59 PM PKT (read-time check + 60 s sweep); D3 donor response (`Pending | Accepted | Declined`) separate from requester decision (`None | Approved | Rejected`); D4 request visible to owner and users with matching declared blood group; D5 one chat conversation per user pair with invitations; D6 static Lahore coordinate table + Haversine; D7 independent-reporter rules; D8 deactivation with anonymisation; D9 15 s notification polling and 1–1000 character chat messages.
- **Blood group** is user-declared and unverified; the UI must not imply medical verification.

---

## 3. Slice Backlog, Order, Dependencies and Status

Slices are ordered by dependency. Priority 1 = foundation, 2 = core request flow, 3 = supporting flows, 4 = integration.

| Priority | Slice | Requirements | Owner | Depends on | Status | Commit | Tests at integration (cumulative on `lifelink_test`) |
|---|---|---|---|---|---|---|---|
| 1 | A1 Foundation, cleanup, registration, sign-in | FR-01, FR-02 | Aqsa Najeeb | ADR-11 | **Done — integrated** | `3be6908` | 36/36 |
| 1 | A2 Donor profile, availability, account deletion | FR-03, FR-04 | Aqsa Najeeb | A1 | **Done — integrated** | `4a7fb53` | 45/45 (+9) |
| 1 | A3 Donor search, freshness, contact | FR-05, FR-06, FR-07 | Aqsa Najeeb | A1, A2 | **Done — integrated** | `38531e7` | 53/53 (+8) |
| 2 | B1 Emergency request creation, visibility, matching | FR-08 | Bushra Chudary | A1–A3 | **Done — integrated** | `9f8ddd6` | 60/60 (+7) |
| 2 | B2 Donor responses and requester decisions | FR-10, FR-11 | Bushra Chudary | B1 | **Done — integrated** | `e621ace` | 65/65 (+5) |
| 2 | B3 Request lifecycle: cancel, fulfil, expiry | FR-12, FR-18 | Bushra Chudary | B1, B2 | **Done — integrated** | `012a6d7` | 70/70 (+5) |
| 3 | C1 In-app notifications (15 s polling) | FR-09 | Hadia Waheed | B1–B3 | **Done — integrated** | `2a0e64d` | 73/73 (+3) |
| 3 | C2 Pair-based chat: invitations, restriction, history | FR-13 | Hadia Waheed | A1, A2 | **Done — integrated** | `8c2179b` | 84/84 (+11) |
| 3 | C3 Reporting safeguard | FR-14, FR-15 | Hadia Waheed | A1, B1, C2 | **Done — integrated** | `52dad90` | 90/90 (+6) |
| 4 | A7 Integration and final validation (Gate 5) | All PRD criteria, ASRs | All members (commits pushed by Aqsa Najeeb) | A1–C3 | **Done — Gate 5 verified** | `eb18d0f`, `53267a2` | 90/90; 6/6 E2E flows on `lifelink_db` |

Owner change from v02: v02 rotated owners (Member 1/2/3 per slice). Delivered work followed three tracks, so v03 records owners according to actual commit authorship (A = Aqsa, B = Bushra, C = Hadia). Each member owns three of the nine feature slices.

---

## 4. Slice Acceptance Criteria (unchanged from v02, with outcome)

Full scope text for each slice is preserved in `docs/plan-v02.md`. Outcomes below are taken from `evidence/tests-*.md` and `evidence/e2e-checks.md`.

| Slice | Acceptance criteria (summary) | Outcome |
|---|---|---|
| A1 | Register without CNIC; one account both searches and requests; no coordinator role; no verification badges; bcrypt + JWT; auth rate limiting | Met. Password BVA (7/8/128/129), required-field, email/phone/blood-group EP, duplicate email, role-injection and 5-failure lockout checks pass |
| A2 | New donors Unavailable; manual availability toggle; editable unverified blood group; deactivation with anonymisation | Met |
| A3 | Haversine search within 5/10/25/50 km (inclusive); both availability states shown with freshness label; no synthetic statistics; phone shielded | Met. NFR-01: 500 donors searched in 6.22 ms against a 3 s target |
| B1 | D1 fields; units 1–6; max 3 active requests; blood-group visibility; donor targeting | Met |
| B2 | Accept/decline editable while Open; approve/reject accepted donors; multiple approvals; requester phone revealed only on approval | Met |
| B3 | Cancel, fulfil, expire at 11:59 PM PKT; closed requests lock responses | Met (expiry verified in E2E flow f) |
| C1 | In-app only; type allow-list; de-duplication; unread-only GET; 15 s polling; no contact details; no chat notifications | Met |
| C2 | Pair-based conversation; one pending invitation; 24 h reject cooldown; restrict/unrestrict; 1–1000 characters text-only | Met |
| C3 | 3 independent reports (account >24 h, one per pair, no self-report) → 7-day restriction on new requests only; reporter identity private | Met (E2E flow d) |
| A7 | End-to-end flows a–f on real MySQL; clean-clone README check; `test:all` passes; known issues documented | Met (Gate 5) |

---

## 5. Quality Gate Summary

| Gate | Outcome |
|---|---|
| Gate 1 Slice readiness | Each slice had scope, linked requirements and criteria in v02 before implementation |
| Gate 2 Functional verification | Per-slice test evidence in `evidence/tests-a1.md` … `tests-c3.md` (negative, EP and BVA cases included) |
| Gate 3 Architecture / constraint check | Slices were scoped against ADR-01…ADR-11 and AGENTS.md; the per-slice check result is being recorded in the Workflow Evidence Log (remaining action 1) |
| Gate 4 Regression / integration | Cumulative `npm run test:all` after every slice (36 → 90 passing) |
| Gate 5 Final product check | `evidence/e2e-checks.md` (6/6 flows) and `evidence/tests-a7.md` (90/90); gaps in `evidence/known-issues.md` |

---

## 6. Post-A7 Additions (implemented; slice evidence being completed)

The repository also contains the following work added after the nine feature slices. They are covered by tests in the repository but were not planned as slices in v01/v02. They were completed jointly by Aqsa Najeeb, Bushra Chudary and Hadia Waheed:

| Addition | Where | Tests |
|---|---|---|
| Registration policies: 18+ age gate from date of birth, user agreement acceptance, username login, public policy pages | `backend/config/policies.js`, `src/js/pages-policies.js` | `tests/policies.test.js` (7 cases) |
| Security hardening: JWT revocation on logout, deactivated-token blocking, contact rate limit, 32 KB JSON limit, XSS stripping, concurrency-safe 3-request cap and report de-duplication | `backend/middleware/`, route modules | `tests/security.test.js` (7 cases) |
| Demo Mode and Vercel deployment: isolated in-memory demo store, hard-disabled in production, fail-closed real mode | `backend/config/demoMode.js`, `backend/modules/demoStore.js`, `docs/vercel-deployment.md` | `tests/demo.test.js` (10), `tests/deployment-verification.test.js` (8) |

Status: Implemented. Owners: all members (joint, equal).

---

## 7. Open Issues and Known Gaps (from `evidence/known-issues.md`, 27 Nov 2026)

1. Legacy `tests/api.test.js` targets the pre-slice prototype schema and is excluded from `npm run test:all`.
2. Legacy routes (`/donor-dashboard`, `/recipient-dashboard`, `/donor-profile`, `/request-track`) still render prototype components backed by `INITIAL_*` fallback data.
3. Postman collection not updated for B1–B3 and C1–C3.
4. No headless-browser UI test suite; React rendering is not executed in automated tests.
5. Location matching is limited to the static Lahore table (12 entries, 11 distinct areas); other areas are rejected with HTTP 400.

---

## 8. Current Slice Status Summary

| Status | Slices |
|---|---|
| Done — integrated | A1, A2, A3, B1, B2, B3, C1, C2, C3 |
| Done — Gate 5 verified | A7 |
| Planned | None |
| In progress | Evidence completion and clean-up (section 8) |