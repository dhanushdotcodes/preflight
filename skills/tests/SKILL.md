---
name: tests
description: Keep the user in charge of what gets tested, via a plain-English test ledger (tests/LEDGER.md). Propose mode agrees Given/When/Then behaviours before any test is written; ledger mode records what a section tested; audit mode maps an existing test suite into the ledger and flags duplicates and low-value tests. Use for "test ledger", "audit my tests", "what do my tests cover", or as part of preflight:plan and preflight:debrief.
---

# Tests

Tests are only useful if the user knows what they check. No test gets written unless the user agreed on the behaviour it checks.

## Propose mode (before writing tests)
Used by `preflight:plan`.
1. Read the spec's acceptance criteria and the existing ledger entries for the feature.
2. Propose behaviours as one line each, tied to a criterion:
   `B1 (AC1): Given a timed-out ADO call, when sync runs, then it retries twice and then marks the sync failed.`
3. For each one, say which level it belongs at (unit / integration / e2e) and whether an existing test already covers it (cite the file). Don't propose a test for something already covered.
4. Prefer behaviour over implementation: test what a caller sees, not private functions or mock call counts.
5. The user approves, cuts or adds behaviours, in plain text. Only the approved list goes into the plan.

## Ledger mode (after a section)
Used by `preflight:debrief`. Update `tests/LEDGER.md`:

```markdown
# Test ledger

## <Feature or area>
| ID | Behaviour (plain English) | Level | Test file | Added |
|----|---------------------------|-------|-----------|-------|
| sync-01 | Timed-out ADO call retries twice, then marks sync failed | integration | tests/sync/retry.test.ts | 2026-12-15 |
```

One row per behaviour, not per test function. Keep features grouped; add a feature heading when it's new.

## Audit mode (one-off, for an existing suite)
`/preflight:tests audit [folder]`. Big suites (hundreds or thousands of tests) are audited **one area per session**, like roadmap sections.

1. Count tests per folder/feature and show the user the map. Agree on which area to audit first. Suggest the user run `/preflight:breakdown` for the whole audit if there are more than ~5 areas.
2. For the chosen area, read the tests and group them into behaviours. For each behaviour, write a ledger row.
3. Flag, with file:line:
   - **duplicates**: several tests checking the same behaviour
   - **implementation-only**: tests that check internals, mock call counts or snapshots nobody reads
   - **dead**: skipped, always-passing, or testing removed code
   - **gaps**: acceptance criteria from `docs/preflight/` specs with no test
4. Show the flags and let the user decide what to delete, merge or keep. Don't delete anything without an explicit yes per group.
5. Write the area's rows to `tests/LEDGER.md` and a summary to `docs/preflight/test-audit/<area>.md`, then end the session.
