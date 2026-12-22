# Extraction review findings: safe

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `ackee-safe-1-5-0` ([safe-core__docs__Safe_Audit_Report_1_5_0_Ackee.md](<../../../safe/reports/safe-core__docs__Safe_Audit_Report_1_5_0_Ackee.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `safe-fndn/safe-smart-account` · `contracts (only contracts/handler/CompatibilityFallbackHandler.sol differs in code)`
- Logged: 2026-12-18 at dataset commit `6a3ac49829`
- Repo says: The `contracts` directory has two versions: b115c4c5fe23dca6aefeeccc73d312ddd23322c2 (audited) and the fix-review commit 5d26505388e9ee014ad9ac497aa48e3a13426eb1 (partial). Commit d89d1569fdacdd1d8a2788c2d5db50e873d30560 is not recorded.
- Report says: Executive Summary, Revision 1.0, names d89d156 (footnote [2] gives the full hash d89d1569fdacdd1d8a2788c2d5db50e873d30560) as the initial target commit of the audit, later replaced by b115c4c to include changes to CompatibilityFallbackHandler. Between the two commits the only file under `contracts` that changed is contracts/handler/CompatibilityFallbackHandler.sol, and its code differs beyond comments: the `simulate` assembly was rewritten (return-data length check `if or(success, lt(returndatasize(), 0x40)) { revert(0, 0) }` added, response size computation changed, `SIMULATE_SELECTOR` constant removed). `review_queue.py attributed` prints `absent` for this file and for `contracts` at d89d156.
- Quote:
  > [2] was initially used as the target commit, but it was later updated to include changes in the `CompatibilityFallbackHandler` contract. An additional 0.5 engineering day was used to review the changes.
- Proposed change: In scopes[safe-fndn/safe-smart-account].paths["contracts"].versions, insert as the first version a commit revision d89d1569fdacdd1d8a2788c2d5db50e873d30560 (timestamp 2025-04-10T11:30:43Z) with status audited_with_no_major_findings, before b115c4c. Alternatively, to limit it to the code that actually differs, add the path contracts/handler/CompatibilityFallbackHandler.sol (file, evm) with that single version.

## F-002 · fixed

- Report: `runtime-verification-safe-1-0-0` ([safe-verification__docs__Gnosis_Safe_Formal_Verification_Report_1_0_0.md](<../../../safe/reports/safe-verification__docs__Gnosis_Safe_Formal_Verification_Report_1_0_0.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `safe-fndn/safe-smart-account` · `contracts/base/Executor.sol`
- Logged: 2026-12-21 at dataset commit `6a3ac49829`
- Repo says: The report omits contracts/base/Executor.sol. The export reports it as absent at 427d6f7e779431333c54bcb4d4cde31e4d57ce96.
- Report says: Finding 10, Lazy enum type check, directly examines the range check in Executor.sol and links its implementation at v0.1.0. Goal & Scope identifies that version as 427d6f7e779431333c54bcb4d4cde31e4d57ce96. Its executeCreate branch and CREATE implementation are absent from every stored Executor.sol revision.
- Quote:
  > The range check does not appear in the​ ​execTransaction​ function,
  > [but appears only inside the ​execute​ function. We have not yet discovered an exploit of](https://github.com/gnosis/safe-contracts/blob/v0.1.0/contracts/base/Executor.sol#L12-L25)
  > this missing range check.
- Proposed change: Add scopes[0].paths["contracts/base/Executor.sol"] with path_kind file, kind evm and one partially_audited_without_major_findings version using the existing commit revision 427d6f7e779431333c54bcb4d4cde31e4d57ce96.

## F-003 · fixed

- Report: `runtime-verification-safe-gnosissafe-security-audit-2019-02` ([runtime-verification-safe-gnosissafe-security-audit-2019-02.md](<../../../safe/reports/runtime-verification-safe-gnosissafe-security-audit-2019-02.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `safe-fndn/safe-smart-account` · `contracts/base/Executor.sol`
- Logged: 2026-12-21 at dataset commit `6a3ac49829`
- Repo says: Executor.sol is absent from both this report's scope and its exported coverage at 427d6f7e779431333c54bcb4d4cde31e4d57ce96.
- Report says: Finding 10, Lazy enum type check, explicitly examines the range check inside Executor.execute and links its implementation at v0.1.0, which resolves to the scoped commit. Finding 4 also traces the CALL through Executor.sol lines 17 and 33. This revision includes executeCreate logic absent from every recorded revision of this path.
- Quote:
  > The range check does not appear in the​ ​execTransaction​ function,
  > [but appears only inside the ​execute​ function. We have not yet discovered an exploit of](https://github.com/gnosis/safe-contracts/blob/v0.1.0/contracts/base/Executor.sol#L12-L25)
- Proposed change: Add scopes[0].paths["contracts/base/Executor.sol"] with path_kind "file", kind "evm" and one version using the report's existing commit 427d6f7e779431333c54bcb4d4cde31e4d57ce96 and status "partially_audited_without_major_findings".
