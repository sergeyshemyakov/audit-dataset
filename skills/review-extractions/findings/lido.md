# Extraction review findings: lido

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `verilog-lido-mantle-l2-erc20-token-bridge-2023-09` ([verilog-lido-mantle-l2-erc20-token-bridge-2023-09.md](<../../../lido/reports/verilog-lido-mantle-l2-erc20-token-bridge-2023-09.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `mantlenetworkio/lido-l2` · `contracts/token/ERC20BridgedPermit.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: Only the directory `contracts` is recorded, at 0ab4478fddaa013fade5b748d84499d565769de7 (full) and at the final commit cdd513cd3d25699a8757f8e730b443a495d0240e (partial). No version at c02d936 exists for ERC20BridgedPermit.sol.
- Report says: Finding 4.2.3 (source contracts/token/ERC20BridgedPermit.sol#L12) names commit c02d936 as its fix. That commit (c02d936ff4f33dfb7292e66a9ff460e5678c5376, committer date 2023-09-27T07:23:06Z, parent 0ab4478) changes this file, and its blob there (e115baa2) differs in code from the blob at 0ab4478 (509f2747) and from the blob at cdd513c (ee45c3d1): it has the nonce helper but not yet the cached domain separator that d5d8cd5 adds. The other fix commit the report names, d5d8cd5, has the same blob as cdd513c, so it is already covered.
- Quote:
  > Resolved in commit c02d936.
- Proposed change: In scopes[0].paths add the key "contracts/token/ERC20BridgedPermit.sol" with path_kind "file", kind "evm" and one version: revision {kind: "commit", commit: "c02d936ff4f33dfb7292e66a9ff460e5678c5376", timestamp: "2023-09-27T07:23:06Z", url: "https://github.com/mantlenetworkio/lido-l2/commit/c02d936ff4f33dfb7292e66a9ff460e5678c5376"}, status "partially_audited_without_major_findings".

## F-002 · fixed

- Report: `consensys-diligence-lido-v3-2025-08` ([consensys-diligence-lido-v3-2025-08.md](<../../../lido/reports/consensys-diligence-lido-v3-2025-08.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `lidofinance/core` · `contracts/0.8.25/utils/AccessControlConfirmable.sol, contracts/0.8.25/utils/Confirmations.sol, contracts/0.8.25/utils/Confirmable2Addresses.sol`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: The only scoped path is the directory contracts/0.8.25/vaults, with unlisted: "excluded". `review_queue.py attributed` at 22cab0f0372015f2d2fce8bede64e98beae28571 prints all three utils files as `excluded`, so they count as not audited by this report.
- Report says: The report has no scope file list (section 2 names only the repository and commits), but its findings target these three files directly with code references at the initial commit: 7.21 cites AccessControlConfirmable.sol L7-L16, 7.37 cites Confirmations.sol L52-L54, 7.42 cites Confirmable2Addresses.sol L12. They were therefore reviewed, not excluded.
- Quote:
  > contracts/0.8.25/utils/AccessControlCon�irmable.sol꞉L7‑L16 (finding 7.21, Examples); contracts/0.8.25/utils/Con�irmations.sol꞉L52‑L54 (finding 7.37); contracts/0.8.25/utils/Con�irmable2Addresses.sol꞉L12 (finding 7.42)
- Proposed change: In scopes[repository=lidofinance/core].paths add three entries, each path_kind "file", kind "evm", with one version at commit 22cab0f0372015f2d2fce8bede64e98beae28571 (timestamp 2025-06-17T09:08:09Z), status audited_with_no_major_findings: contracts/0.8.25/utils/AccessControlConfirmable.sol, contracts/0.8.25/utils/Confirmations.sol, contracts/0.8.25/utils/Confirmable2Addresses.sol.

## F-003 · fixed

- Report: `certora-lido-v3-formal-verification-2025-12` ([certora-lido-v3-formal-verification-2025-12.md](<../../../lido/reports/certora-lido-v3-formal-verification-2025-12.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `lidofinance/core` · `contracts/0.4.24/StETH.sol`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: The entry records eight files (Lido.sol, NodeOperatorsRegistry.sol, LazyOracle.sol, OperatorGrid.sol, VaultHub.sol, PredepositGuarantee.sol, Accounting.sol, Burner.sol), each partially audited at the eleven commits of the report. StETH.sol is not recorded; `review_queue.py attributed` prints it as `absent` at 22cab0f0 and at b9837148.
- Report says: The report has no file-level scope list; the repo's files come from the findings' "Files:" fields and the property modules. Finding L-02 names StETH.sol as its target file in the same way and quotes its code with line numbers ("StETH.sol (lines 388-396)", "StETH.sol (lines 462-468)"; the quoted transferSharesFrom is at lines 388-396 of the file at commit 22cab0f0). The munging section also lists a patch applied to StETH.sol for the verification.
- Quote:
  > Files: StETH.sol Status: Acknowledged Violated Property:
- Proposed change: In scopes[repository=lidofinance/core].paths add "contracts/0.4.24/StETH.sol": path_kind "file", kind "evm", with the same eleven commit versions as contracts/0.4.24/Lido.sol (22cab0f0372015f2d2fce8bede64e98beae28571 through b98371488eb9479cf072bd6c2b682a59c5dd71d8), each with status partially_audited_without_major_findings (L-02 is Low, so no major_finding_ids). The file has three distinct contents across these commits (blob 3dbc8e1d at 22cab0f0; 0c67a896 at de33222e, 4af82f0d, d50d4657; b8c8d47f from 88ce9647 onward).

## F-004 · fixed

- Report: `cyfrin-lido-circuit-breaker-2026-05` ([cyfrin-lido-circuit-breaker-2026-05.md](<../../../lido/reports/cyfrin-lido-circuit-breaker-2026-05.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `lidofinance/circuit-breaker` · `src/CircuitBreaker.sol`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: src/CircuitBreaker.sol has two versions: a9e4d1e30fafaaa4162029fe819833b35b21da0c (audited) and b4b2fbc921b3191560a3fc62d502d4bb98ad99e1 (partially audited).
- Report says: Finding 7.2.1 (G-1) names a further fix commit, 11aea85, that Cyfrin verified. It changes code in src/CircuitBreaker.sol (_setPauseDuration and _setHeartbeatInterval emit before the state change). The file's blob there (a9b811f06043efaccd2b1f977b24fe95fc013226) differs from the blob at a9e4d1e (04acf71a5ecb2a09a6df6f6868b4e34d88c79f8e) and at b4b2fbc (c461eab4de32893e7e362ec4d1e27c82d73538bf); the difference to b4b2fbc is code (registerPauser, heartbeat, pause), not only comments.
- Quote:
  > **Lido:** [Fixed in commit 11aea85.](https://github.com/lidofinance/circuit-breaker/commit/11aea853b83408c4f7902ee2289e77034aa87638)
- Proposed change: In scopes[lidofinance/circuit-breaker].paths["src/CircuitBreaker.sol"].versions, insert between the a9e4d1e and b4b2fbc versions: {"revision": {"kind": "commit", "commit": "11aea853b83408c4f7902ee2289e77034aa87638", "timestamp": "2026-04-08T08:04:05Z", "url": "https://github.com/lidofinance/circuit-breaker/commit/11aea853b83408c4f7902ee2289e77034aa87638"}, "status": "partially_audited_without_major_findings"}
