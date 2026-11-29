# LIFE LINK — Group Contribution Log

**Project:** LIFE LINK — Blood Donation Management System  
**Course:** SE-1001 Introduction to Software Engineering — Deliverable 4  
**Date:** 29 November 2026  
**Sources:** GitHub commit history , `docs/plan.md` v03, `evidence/workflow-evidence-log.md`, `evidence/tests-*.md`, `evidence/e2e-checks.md`

## 1. Members

| Member | Name | GitHub account |
|---|---|---|
| Member 1 | Aqsa Najeeb | Aqsa-Najeeb |
| Member 2 | Bushra Chudary | bushrachudary |
| Member 3 | Hadia Waheed | Hadia-Hash91 |

## 2. Distribution Summary

The nine feature slices were divided into three tracks of three slices. Each member owned one complete track from database to UI, covering a balanced mix of core flows and supporting flows.

| Member | Track | Slices owned | Share of feature slices | Requirements covered |
|---|---|---|---|---|
| Aqsa Najeeb | A — Accounts and discovery | A1, A2, A3 | 3 of 9 (33.3%) | FR-01, FR-02, FR-03, FR-04, FR-05, FR-06, FR-07 |
| Bushra Chudary | B — Emergency request flow | B1, B2, B3 | 3 of 9 (33.3%) | FR-08, FR-10, FR-11, FR-12, FR-18 |
| Hadia Waheed | C — Notifications, chat and safety | C1, C2, C3 | 3 of 9 (33.3%) | FR-09, FR-13, FR-14, FR-15 |

All three members share responsibility for integration and final validation (A7), the Final Project Report, the CCP Analysis and the final demo. Every member is expected to explain the whole product, not only their own track.

## 3. Slice-Level Contributions (from commit history)

Dates are approximate (taken from the commit history relative to 29 Nov 2026) and should be confirmed with `git log` before submission.

| Slice | Responsible member | Commit | Approx. date | Commit message | Tests added | Cumulative |
|---|---|---|---|---|---|---|
| A1 | Aqsa Najeeb | `3be6908` | ≈ 26 Nov | [A1] Foundation, cleanup, registration, sign-in | 36 | 36 |
| A2 | Aqsa Najeeb | `4a7fb53` | ≈ 26 Nov | [A2] Donor profile, availability, and account deletion | 9 | 45 |
| A3 | Aqsa Najeeb | `38531e7` | ≈ 26 Nov | [A3] Donor search, freshness, and contact | 8 | 53 |
| B1 | Bushra Chudary | `9f8ddd6` | ≈ 26 Nov | [B1] Emergency request creation, visibility, and matching | 7 | 60 |
| B2 | Bushra Chudary | `e621ace` | ≈ 26 Nov | [B2] Donor responses and requester decisions | 5 | 65 |
| B3 | Bushra Chudary | `012a6d7` | ≈ 26 Nov | [B3] Request lifecycle: cancel, fulfil, and expiry | 5 | 70 |
| C1 | Hadia Waheed | `2a0e64d` | ≈ 27 Nov | [C1] In-app notifications with 15s polling | 3 | 73 |
| C2 | Hadia Waheed | `8c2179b` | ≈ 27 Nov | [C2] Pair-based chat: invitations, restriction, conversation history | 11 | 84 |
| C3 | Hadia Waheed | `52dad90` | ≈ 27 Nov | [C3] Reporting safeguard: 3 independent reports, 7-day precautionary restriction | 6 | 90 |
| A7 (fix) | Aqsa Najeeb | `eb18d0f` | ≈ 27 Nov | [A7] Fix prisma/seed.js cleanup order for C2/C3 schema | — | 90 |
| A7 (Gate 5) | All members (commit pushed by Aqsa Najeeb) | `53267a2` | ≈ 27 Nov | [A7] Gate 5 integration check, E2E evidence, and known issues | — | 90 |

## 4. Individual Contribution Details

### 4.1 Aqsa Najeeb — Track A: Accounts and discovery

| Area | Contribution |
|---|---|
| Slices | A1, A2, A3 |
| Implementation | Removed the COORDINATOR role, CNIC and "verified" fields; single unified account model; bcrypt hashing, JWT, auth rate limiting and login lockout; donor profile and manual availability (default Unavailable); account deactivation with anonymisation (D8); static Lahore coordinate table and Haversine search (D6) with radius 5/10/25/50 km, freshness labels and privacy-shielded contact |
| Decisions | Single-account model (no roles); unverified blood group; no stored distance column; removal of fabricated statistics |
| Fixes | Corrected `prisma/seed.js` cleanup order for the C2/C3 tables (`eb18d0f`) |
| Integration | Pushed the A7 Gate 5 integration commit (`53267a2`) with E2E evidence and known issues |
| Tests | 53 test cases (36 + 9 + 8), including password BVA (7/8/128/129), required-field and format EP cases, 5-failure lockout, and NFR-01 timing (500 donors in 6.22 ms against a 3 s target) |
| AI interactions | See the Workflow Evidence Log rows A1, A2, A3 for chat references |

### 4.2 Bushra Chudary — Track B: Emergency request flow

| Area | Contribution |
|---|---|
| Slices | B1, B2, B3 |
| Implementation | Request creation with the approved D1 fields and units 1–6; maximum 3 active requests; blood-group visibility rule (D4); donor targeting by blood group, availability and inclusive radius; donor responses (Pending/Accepted/Declined) and requester decisions (None/Approved/Rejected) (D3); requester phone revealed only after approval; cancel, fulfil and expiry with Open/Closed status and closure reasons (D2); expiry at 11:59 PM PKT on every read plus a 60-second sweep |
| Decisions | Multiple donors may be accepted and approved with no auto-closure; clinical simulation fields removed |
| Tests | 17 test cases (7 + 5 + 5), including the request cap, visibility isolation and expiry boundary |
| AI interactions | See the Workflow Evidence Log rows B1, B2, B3 for chat references |

### 4.3 Hadia Waheed — Track C: Notifications, chat and safety

| Area | Contribution |
|---|---|
| Slices | C1, C2, C3 |
| Implementation | In-app notifications with type allow-list, de-duplication, unread-only retrieval and 15-second polling, with no contact details and no chat notifications (D9); pair-based chat with invitations, one pending invitation per pair, 24-hour reject cooldown, restrict/unrestrict, 1–1000 character text messages (D5); reporting safeguard with independent-reporter rules and a 7-day precautionary restriction on new emergency requests only (D7), private reporter identity |
| Decisions | Chat decoupled from requests; precautionary (not punitive) wording for the restriction; no admin review or appeal |
| Tests | 20 test cases (3 + 11 + 6), including the reject-cooldown, restricted-chat blocking and report-independence cases |
| AI interactions | See the Workflow Evidence Log rows C1, C2, C3 for chat references |

## 5. Shared Responsibilities

| Activity | Members |
|---|---|
| Gate 5 integration check, E2E flows a–f on real MySQL, clean-clone README verification (A7) | Aqsa Najeeb, Bushra Chudary, Hadia Waheed |
| Group decisions D1–D9 and stack decision ADR-11 (recorded as group decisions in `SESSION_DECISIONS.md` and `OPEN_ISSUES_AND_CONSISTENCY.md`) | Aqsa Najeeb, Bushra Chudary, Hadia Waheed |
| Final Project Report and CCP Analysis | Aqsa Najeeb, Bushra Chudary, Hadia Waheed |
| Final demo and ability to defend the complete project | Aqsa Najeeb, Bushra Chudary, Hadia Waheed |

## 6. Additional Work After the Feature Slices

The repository also contains registration policies (age gate, user agreement, username login), security hardening, and Demo Mode with a Vercel deployment guide (see `docs/plan.md` section 6). 

| Addition | Contribution |
|---|---|
| Registration policies and age gate | Bushra Chudary |
| Security hardening | Hadia Waheed |
| Demo Mode and Vercel deployment | Aqsa Najeeb |
