# Extraction review findings: _libs/safe

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `ackee-safe-4337-v0-1-0` ([safe-modules__modules__4337__docs__v0.1.0__audit-report-v1.1.md](<../../../../_libs/safe/reports/safe-modules__modules__4337__docs__v0.1.0__audit-report-v1.1.md>))
- Type: `unlisted` (a different value of unlisted)
- Where: `safe-fndn/safe-modules` · `4337/contracts/interfaces/Safe.sol (imported by the fully audited 4337/contracts/EIP4337Module.sol at 53211cc3dc12a0f5ffadb2bdce9089403fdc8bdd; `attributed` prints it as `absent`)`
- Logged: 2026-12-18 at dataset commit `6a3ac49829`
- Repo says: The entry has no `unlisted` field at all (and no `dependencies`), so nothing is derived from the imports of the two fully audited files. 25 of the 43 relevant reports in this collection's summary lack the field in the same way.
- Report says: The report names its two files and a commit and says nothing about the rest of the repository: no sentence limits the review to the listed files and none excludes imports or third-party code (Executive Summary, Revision 1.0; the Disclaimer 2.5 is a liability disclaimer only). By the extraction rules that is `unlisted: "not_mentioned"`, with `dependencies` absent.
- Quote:
  > The audit has been performed on the commit `53211cc` [1] and the scope was the following: - Safe4337Module.sol - AddModulesLib.sol (the report has no statement about unlisted code or dependencies)
- Proposed change: Add the key `unlisted` with the value `"not_mentioned"` to this report's entry (from absent to `"not_mentioned"`); leave `dependencies` absent.

## F-002 · fixed

- Report: `openzeppelin-safe-4337-v0-2-0` ([safe-modules__modules__4337__docs__v0.2.0__audit-report-openzeppelin.md](<../../../../_libs/safe/reports/safe-modules__modules__4337__docs__v0.2.0__audit-report-openzeppelin.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `safe-fndn/safe-modules` · `modules/4337/contracts/Safe4337Module.sol, modules/4337/contracts/AddModulesLib.sol`
- Logged: 2026-12-18 at dataset commit `6a3ac49829`
- Repo says: Both files carry a single version, the audited commit 3853f34f31837e0a0aee47a4452564278f8c62ba. No fix-review revision is recorded.
- Report says: The report names fix commits for findings located in these two files. Two of them change code, not only comments: df64c63de3cb9417cb02b4ec290f01f1a40a246e (L-01, head of PR #239) replaces `pragma solidity >=0.8.0 <0.9.0;` with `pragma solidity 0.8.23;` in both files, and b2ff7241b2806d827e73f9922ffa56247ad5d5e2 (N-06, head of PR #242) rewrites `domainSeparator()` in Safe4337Module.sol to a named return. Both paths at df64c63 are `absent` per `review_queue.py attributed`. The other fix commits on Safe4337Module.sol (cd14438, d6d057f) change comments only and are left out; the AddModulesLib fixes of PR #241 land in the renamed file SafeModuleSetup.sol, which the report does not name, and are left out too.
- Quote:
  > **_Update:_** _Resolved in_ _<u>[pull request #239](https://github.com/safe-global/safe-modules/pull/239)</u>_ _at commit_ _<u>[df64c63.](https://github.com/safe-global/safe-modules/pull/239/commits/df64c63de3cb9417cb02b4ec290f01f1a40a246e)</u>_
- Proposed change: In scopes[0].paths, append to `modules/4337/contracts/Safe4337Module.sol`.versions, after the 3853f34 version: commit df64c63de3cb9417cb02b4ec290f01f1a40a246e (timestamp 2024-01-26T14:50:50Z) and commit b2ff7241b2806d827e73f9922ffa56247ad5d5e2 (timestamp 2024-01-29T12:06:49Z), each with status `partially_audited_without_major_findings`. Append to `modules/4337/contracts/AddModulesLib.sol`.versions: commit df64c63de3cb9417cb02b4ec290f01f1a40a246e (2024-01-26T14:50:50Z), status `partially_audited_without_major_findings`.

## F-003 · fixed

- Report: `openzeppelin-safe-4337-v0-2-0` ([safe-modules__modules__4337__docs__v0.2.0__audit-report-openzeppelin.md](<../../../../_libs/safe/reports/safe-modules__modules__4337__docs__v0.2.0__audit-report-openzeppelin.md>))
- Type: `unlisted` (a different value of unlisted)
- Logged: 2026-12-18 at dataset commit `6a3ac49829`
- Repo says: The entry has no `unlisted` field (and no `dependencies`), so nothing is derived from the imports of the two fully audited files, for example `modules/4337/contracts/interfaces/Safe.sol`, which both import. This is the same gap as F-001 of this collection: 25 of its 43 relevant reports lack the field.
- Report says: The Scope section names a commit and two files and says nothing about the rest of the repository or about third-party code. No sentence limits the review to the listed files. By the extraction rules that is `unlisted: "not_mentioned"` with `dependencies` absent.
- Quote:
  > In scope were the following files: (the report has no statement about unlisted code or dependencies)
- Proposed change: Add the key `unlisted` with the value `"not_mentioned"` to this report's entry (from absent to `"not_mentioned"`); leave `dependencies` absent.

## F-004 · fixed

- Report: `certora-safe-4337-v0-3-0` ([safe-modules__modules__4337__docs__v0.3.0__audit-report-certora-v3.0.md](<../../../../_libs/safe/reports/safe-modules__modules__4337__docs__v0.3.0__audit-report-certora-v3.0.md>))
- Type: `unlisted` (a different value of unlisted)
- Where: `safe-fndn/safe-modules`
- Logged: 2026-12-18 at dataset commit `6a3ac49829`
- Repo says: The entry has no `unlisted` field at all (and no `dependencies`), so nothing is derived from the imports of the two fully audited files; for example `modules/4337/contracts/interfaces/Safe.sol` at 5931a275c9f8638cb8c62b366744f4c9fd72533d is `absent` for this report.
- Report says: The report lists its two contracts and a commit (Project Summary, Project Overview) and says nothing about the rest of the repository: no sentence limits the review to the listed files and none excludes imports or third-party code; the Disclaimer is a liability disclaimer only. By the extraction rules that is `unlisted: "not_mentioned"`, with `dependencies` absent.
- Quote:
  > The following contract list is included in our scope: safe-modules/modules/4337/contracts/Safe4337Module.sol safe-modules/modules/4337/contracts/SafeModuleSetup.sol (the report has no statement about unlisted code or dependencies)
- Proposed change: Add the key `unlisted` with the value `"not_mentioned"` to this report's entry (from absent to `"not_mentioned"`); leave `dependencies` absent.

## F-005 · fixed

- Report: `hats-safe-passkey-v0-2-1` ([safe-modules__modules__passkey__docs__v0.2.1__audit-competition-report-hats.md](<../../../../_libs/safe/reports/safe-modules__modules__passkey__docs__v0.2.1__audit-competition-report-hats.md>))
- Type: `unlisted` (a different value of unlisted)
- Where: `hats-finance/Safe-0x2909fdefd24a1ced675cb1444918fa766d76bdac`
- Logged: 2026-12-18 at dataset commit `6a3ac49829`
- Repo says: The entry has no `unlisted` field at all (25 of the 43 relevant reports of `_libs/safe` lack it), so nothing is derived from the imports of the 12 fully audited evm files. `review_queue.py attributed` prints `modules/passkey/contracts/vendor/FCL/FCL_ecdsa.sol` and `modules/passkey/contracts/vendor/FCL/FCL_elliptic.sol` (the code behind the scoped `verifiers/FCLP256Verifier.sol`) as `absent` at 2c03e35cd1f93de704136ab6e54ae42971a69465.
- Report says: The report gives a file tree under 'Scope' and says nothing about the code it does not list (the `vendor` and `test` directories are simply missing from the tree; there is no out-of-scope sentence and no statement on dependencies). By the audit-extract rules that is `unlisted: "not_mentioned"` with no `dependencies`; the field may be omitted only when the report was not read for this.
- Quote:
  > The report has no sentence about unlisted code or dependencies; the only scope statement is the tree under '### Scope' starting with 'modules/passkey/contracts/'.
- Proposed change: Add key `unlisted` to this report's entry: from absent to "not_mentioned". Do not add `dependencies`.
