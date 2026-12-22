# Extraction review findings: aztecnetwork

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `cantina-rollup-contracts-2025-11-12` ([Cantina - Rollup Contracts.md](<../../../aztecnetwork/reports/Cantina - Rollup Contracts.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `AztecProtocol/aztec-packages` · `l1-contracts/src/core/libraries/crypto/MerkleLib.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: MerkleLib.sol at 270e2a58ae2a378472f9be791900bbd4342c7881 is partially_audited_without_major_findings; the critical finding 3.1.1 is attached only to l1-contracts/src/core/messagebridge/Outbox.sol.
- Report says: Finding 3.1.1 (Critical) names MerkleLib.verifyMembership in its title, quotes the body of that function as the blamed code, recommends adding the bound there, and states that the fix was made there in PR 16585. That PR (head 6eb1316b86eca5aa7b6c0b5b2a308a4a2282cbd9, already recorded as the next revision of the file) adds `require(indexAtHeight == 0, ...)` to MerkleLib.verifyMembership, so the blamed code is in MerkleLib.sol at 270e2a58 and changed in the fixed revision.
- Quote:
  > **Aztec Labs:** The `verifyMembership` [was fixed as part of PR 16585, but the extra check in the consume was](https://github.com/AztecProtocol/aztec-packages/pull/16585) [added in PR 17299](https://github.com/AztecProtocol/aztec-packages/pull/17299)
- Proposed change: In scopes[AztecProtocol/aztec-packages].paths["l1-contracts/src/core/libraries/crypto/MerkleLib.sol"].versions[0] (commit 270e2a58ae2a378472f9be791900bbd4342c7881): change status from partially_audited_without_major_findings to partially_audited_with_major_findings and add major_finding_ids: ["3.1.1"]. Later versions (6eb1316b, e87438b3) stay without major findings.
