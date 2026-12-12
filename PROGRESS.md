# TableOS build progress

Branch: `claude-build` (feature branches merge here; owner merges to dev/main).
Plan: `build-kit/plan/dag.json`. Locked tests: `tests/acceptance/`.

| Task | Branch | Status | Acceptance |
|---|---|---|---|
| skeleton | dev | done | - |
| schema-seed | feat/schema-seed | next | - |
| escpos | feat/escpos | next | - |
| go-live | feat/go-live | next | - |
| auth-roles | | waiting on schema-seed | - |
| menu-tables | | waiting | - |
| control-center | | waiting | - |
| orders-kot | | waiting | - |
| qr-ordering | | waiting | - |
| billing-payments | | waiting | - |
| print-jobs | | waiting | - |
| shifts-reports | | waiting | - |
| hub | | waiting | - |
| hub-sync | | waiting | - |

## Notes
- Acceptance fixtures `api.ts` and `hub.ts`: path resolution only (from file folder, not cwd); no assertion changes.

## Open questions
- none yet
