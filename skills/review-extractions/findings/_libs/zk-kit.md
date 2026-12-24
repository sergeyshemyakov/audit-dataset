# Extraction review findings: _libs/zk-kit

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `pse-semaphore-4-0-0-audit-2024-03` ([PSE - Semaphore 4.0.0 Audit.md](<../../../../_libs/zk-kit/reports/PSE - Semaphore 4.0.0 Audit.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `semaphore-protocol/semaphore` · `packages/contracts`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The version at commit b12dd0fd984fa3d5de9f2c2bd17f1e470cd6f4d1 (head of PR 703) has status partially_audited_without_major_findings and no major_finding_ids.
- Report says: Critical finding 1 "Missing admin access check" (SemaphoreGroups.sol#L83, the _addMembers function) is fixed by PR 702, while PR 703 is only the fix for High finding 1 "createGroup() can be frontrun". The head of PR 703 (b12dd0fd) diverges from the head of PR 702 (baa18c88: 6 ahead, 4 behind) and does not contain it: at b12dd0fd packages/contracts/contracts/base/SemaphoreGroups.sol still declares `function _addMembers(uint256 groupId, uint256[] calldata identityCommitments) internal virtual returns (uint256 merkleTreeRoot)` without onlyGroupAdmin, exactly as at the audited commit 8eb19e83, whereas at baa18c88 the modifier is present. So the Critical finding is still open at b12dd0fd; only the frontrun finding is fixed there (createGroup no longer takes groupId).
- Quote:
  > **Implemted fix:** [PR 702.](https://github.com/semaphore-protocol/semaphore/pull/702)
- Proposed change: In scopes[semaphore-protocol/semaphore].paths["packages/contracts"].versions, the version with commit b12dd0fd984fa3d5de9f2c2bd17f1e470cd6f4d1: change status from "partially_audited_without_major_findings" to "partially_audited_with_major_findings" and add major_finding_ids: ["Missing admin access check"].
