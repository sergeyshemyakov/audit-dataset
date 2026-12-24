# Extraction review findings: roninnetwork

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `certik-axie-infinity-ronin-bridge-2022-06` ([CertiK - Axie Infinity Ronin Bridge v8 (2022-06).md](<../../../roninnetwork/reports/CertiK - Axie Infinity Ronin Bridge v8 (2022-06).md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `axieinfinity/ronin-smart-contracts` · `contracts/v0.8/library/Token.sol, contracts/v0.8/common/GovernanceAdmin.sol`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: The fix revision of both files is an unresolved pull request (`kind: pull_request`, value `#23`, `commit: null`, url in the 404 repository ronin-smart-contracts-v2), so no fixed code is recorded for them. The same entry records the same fix as commit 431406749aa480fe427b8d163788a77e685db2ac for GatewayV2.sol, MinimumWithdrawal.sol and WithdrawalLimitation.sol.
- Report says: The alleviations of TCK-02 (library/Token.sol) and of GAC-01 and GAC-02 (common/GovernanceAdmin.sol) say the fix is in PR 23 and link it pinned to a specific commit: https://github.com/axieinfinity/ronin-smart-contracts-v2/pull/23/commits/431406749aa480fe427b8d163788a77e685db2ac. That commit exists in axieinfinity/ronin-smart-contracts (2022-06-21T04:57:36Z) and both files differ there in code from abe18fe (Token.sol blob 829fa578 vs 23cc84ef: added `else { revert(...) }` branches; GovernanceAdmin.sol blob e0c2e61f vs 0b2e47c4: added `code.length > 0` requires). Caveat: the commit appears in the report only inside the link, the text says 'PR 23'; the 90dad8a revision recorded for these paths is not served by GitHub, so it could not be compared.
- Quote:
  > The team resolved this issue by adding a `else` [branch in the PR 23.](https://github.com/axieinfinity/ronin-smart-contracts-v2/pull/23/commits/431406749aa480fe427b8d163788a77e685db2ac)
- Proposed change: In scopes[axieinfinity/ronin-smart-contracts].paths, for `contracts/v0.8/library/Token.sol` and `contracts/v0.8/common/GovernanceAdmin.sol`, replace the version whose revision is `{kind: pull_request, value: '#23', commit: null, timestamp: null}` with `{kind: commit, commit: '431406749aa480fe427b8d163788a77e685db2ac', timestamp: '2022-06-21T04:57:36Z', url: 'https://github.com/axieinfinity/ronin-smart-contracts/commit/431406749aa480fe427b8d163788a77e685db2ac'}`, keeping each version's status and major_finding_ids (none for Token.sol; GLOBAL-01, GLOBAL-04 for GovernanceAdmin.sol).
