# Extraction review findings: linea

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `openzeppelin-linea-yield-manager-2025-12` ([2025_12-openzeppelin-linea-yield-manager-audit.md](<../../../linea/reports/2025_12-openzeppelin-linea-yield-manager-audit.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `LFDT-Lineth/lineth-monorepo` · `contracts/contracts/yield/libs/vendor/lido/SSZ.sol, contracts/contracts/yield/libs/vendor/lido/GIndex.sol, contracts/contracts/yield/libs/vendor/lido/BeaconTypes.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The entry records no path under contracts/contracts/yield/libs/vendor/lido at any revision, and the entry has no `unlisted` field, so nothing is implied through imports. `review_queue.py attributed` prints all three files as `absent` at 4360e31, 9e171e9, 57732a9 and (under contracts/src/yield/libs/vendor/lido) at 9c16ce3.
- Report says: In "Appendix - Fix Review Extension" the report raises fix-review notes whose targets are these vendored files at commit 9e171e9f902c5e2644be9fee3cc8cc74a8c51115: "CLZ Opcode Can be Used" (GIndex.sol#L97), "Misleading Documentation" (BeaconTypes.sol#L1), "Mark Assembly as Memory-Safe" (SSZ.sol#L155) and "Use toLittleEndian64 Where Possible" (SSZ.sol#L319, #L343, #L484). They are not in the initial scope list, but they are finding targets of the review extension, not context links.
- Quote:
  > [This assembly block](https://github.com/Consensys/linea-monorepo/blob/9e171e9f902c5e2644be9fee3cc8cc74a8c51115/contracts/contracts/yield/libs/vendor/lido/SSZ.sol#L155) respects the memory model so it can be marked as memory-safe to facilitate compiler optimizations.
- Proposed change: In scopes[0].paths (repository LFDT-Lineth/lineth-monorepo) add three `file` paths of kind `evm`: contracts/contracts/yield/libs/vendor/lido/SSZ.sol, contracts/contracts/yield/libs/vendor/lido/GIndex.sol and contracts/contracts/yield/libs/vendor/lido/BeaconTypes.sol, each with one version {kind: commit, commit: 9e171e9f902c5e2644be9fee3cc8cc74a8c51115, timestamp: 2025-12-16T07:44:09Z}, status partially_audited_without_major_findings. This is the same commit the entry already records for the other files of the fix-review extension.

## F-002 · fixed

- Report: `cyfrin-linea-yield-manager-2026-08` ([2026_08-cyfrin-linea-yield-manager-audit.md](<../../../linea/reports/2026_08-cyfrin-linea-yield-manager-audit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `LFDT-Lineth/lineth-monorepo` · `contracts/contracts/yield/YieldManager.sol, contracts/contracts/yield/LidoStVaultYieldProvider.sol, contracts/contracts/yield/YieldManagerStorageLayout.sol, contracts/contracts/LineaRollupYieldExtension.sol, contracts/contracts/LineaRollup.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: Between the audit commit 4360e31 and the final commits (25e323d / 9c16ce3) the entry records only two intermediate fix revisions: 40b3328 (H-1 fix) and 9e171e9 (head of PR1879), and only on some of the yield files.
- Report says: Section 7 gives a separate fix commit, each marked 'Cyfrin: Verified', for the Medium/Low/Informational/Gas findings, and the Executive Summary says PR1961 was reviewed. None of these are recorded. At each of them the touched in-scope file has a blob that differs from every revision the repo records for that path (checked via git trees; comment/whitespace-insensitive diff not checked individually, the comment-only I-1 commit d8f57d5 is left out). Commits and the in-scope files they change, as named by the finding: M-1 5cbe6b5e71 and 2b99f9bf08aaecf0c28cb399064b821f42340e32 (YieldManager.sol, LidoStVaultYieldProvider.sol, YieldManagerStorageLayout.sol); M-2 4fd227022a84bf8c8ae981980d3600dd5baecb42 (YieldManager.sol, YieldManagerStorageLayout.sol); M-3 becfd75633a2d46de9fa1d9b02554aef9be1cbde (LidoStVaultYieldProvider.sol); M-4/L-2 0e46ee6efe6ed79526f2a2ed55c1ca82f7e0e663 (LidoStVaultYieldProvider.sol); M-6 0c17a98aaca91a81d6fe081c23c125ad7bea5c01 (YieldManager.sol); M-7 f45bdfc74a90704f4f6320b1dc6683f2b1517338 and 55fe25aef79d9ec76b0cf8441933045b2bf86ee5 (LidoStVaultYieldProvider.sol); L-1 9722a2a048c9e0c0f0dd8bf959a37516e7590b8d and I-3 9876bc50dec4e614ad103d336361592a36a007bc (LineaRollupYieldExtension.sol); I-2/G-1 b4b8ef57cbb870d9601a3a6e1d5b725be91de8c8 (YieldManager.sol, LineaRollup.sol); I-4 f3e11c0dc8a887eb3a377d2ec14d7366809fbeb8 (YieldManagerStorageLayout.sol); I-5 9f32daf25bf053bd099314bd1db974415a98c7fe and G-2 5b5595062d4c4f37ceb8e23fc737e34239f7b232 (LidoStVaultYieldProvider.sol); I-6 e832420b45c5513d8d19adc74e0db4492917c2d5 (YieldManager.sol); PR1961 head 06ae1b46faa502eb211665334d53c477b87edc4f (YieldManager.sol, LidoStVaultYieldProvider.sol). The other reviewed PRs (1853, 1877, 1854, 1876) and the PR1965 QA commits are not included because the report does not name a file for them.
- Quote:
  > **Linea:** [Fixed in commit becfd756.](https://github.com/Consensys/linea-monorepo/commit/becfd75633a2d46de9fa1d9b02554aef9be1cbde) **Cyfrin:** Verified. `LidoStVaultYieldProvider::fundYieldProvider` now reverts if staking has been paused or if
- Proposed change: In scopes[0].paths, add to the versions[] of each listed contracts/contracts/... path one version per commit above that changes it (kind commit, status partially_audited_without_major_findings, timestamp from GitHub), inserted in chronological order between the 4360e31 and 25e323d versions. No major_finding_ids change: H-1 stays only on 4360e31 of YieldManager.sol and LidoStVaultYieldProvider.sol.

## F-003 · fixed

- Report: `consensys-diligence-linea-yield-manager-2025-12` ([2025_12-consensys-diligence-linea-yield-manager.md](<../../../linea/reports/2025_12-consensys-diligence-linea-yield-manager.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `LFDT-Lineth/lineth-monorepo` · `contracts/contracts/yield/YieldManager.sol, contracts/contracts/yield/LidoStVaultYieldProvider.sol, contracts/contracts/yield/YieldManagerStorageLayout.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: Each of the three paths has a version at commit 2b99f9bf08aaecf0c28cb399064b821f42340e32 with a full-audit status; YieldManager.sol carries 5.1, 5.2, 5.3, 6.1 there and LidoStVaultYieldProvider.sol carries 5.2, 5.3, 6.1.
- Report says: The report never mentions 2b99f9bf (no match in the .md or the .html). Section 2 Scope names only 4360e31 as the reviewed revision; the other commits it names are 25e323d, 9c16ce3, 82af194 and the fix commits/PRs. 2b99f9bf appears only in another report of the collection (2026_08-cyfrin-linea-yield-manager-audit.md). With comments and whitespace stripped, YieldManager.sol and LidoStVaultYieldProvider.sol at 2b99f9bf differ from 4360e31 and from every other recorded revision, so code this report does not name counts as fully audited by it; YieldManagerStorageLayout.sol differs in comments only.
- Quote:
  > - [Consensys/linea-monorepo](https://github.com/Consensys/linea-monorepo/tree/4360e31fa8c8259f6b6cbccdd45bb94032a792c6) @ [`4360e31fa8c8259f6b6cbccdd45bb94032a792c6`](https://github.com/Consensys/linea-monorepo/tree/4360e31fa8c8259f6b6cbccdd45bb94032a792c6)
- Proposed change: In scopes[LFDT-Lineth/lineth-monorepo].paths, remove the version whose revision.commit is 2b99f9bf08aaecf0c28cb399064b821f42340e32 from versions[] of contracts/contracts/yield/YieldManager.sol, contracts/contracts/yield/LidoStVaultYieldProvider.sol and contracts/contracts/yield/YieldManagerStorageLayout.sol.

## F-004 · fixed

- Report: `consensys-diligence-linea-yield-manager-2025-12` ([2025_12-consensys-diligence-linea-yield-manager.md](<../../../linea/reports/2025_12-consensys-diligence-linea-yield-manager.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `LFDT-Lineth/lineth-monorepo` · `contracts/contracts/messageService/lib/MessageHashing.sol, contracts/contracts/LineaRollupYieldExtension.sol, contracts/contracts/yield/LidoStVaultYieldProvider.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The entry records the heads of fix PRs 1849 and 1879 and the final fix commit 25e323d, but not the fix commits the report links for findings 5.11, 5.12 and 5.13. MessageHashing.sol and LineaRollupYieldExtension.sol have only 4360e31 and 25e323d; LidoStVaultYieldProvider.sol has 4360e31, 2b99f9bf, 51cfb1a0, 9e171e9f, 25e323d.
- Report says: The Resolution of 5.11 names commit cdfb9c3d0781dc5e3f02de8026c6063b07330838 (changes only MessageHashing.sol, which 5.11 cites), of 5.12 names 9722a2a048c9e0c0f0dd8bf959a37516e7590b8d (changes only LineaRollupYieldExtension.sol, which 5.12 cites), of 5.13 names 1b682ff4ad2cf4ccf7ff61dcc521241dcee1a13d (changes only LidoStVaultYieldProvider.sol, which 5.13 cites). The blob of each file at its fix commit differs from every revision the repo records for that path, also with comments and whitespace stripped (blobs 67a8ec22, 23424bad, 1257fe1d). Not included here: a7129325 (5.14; LineaRollupYieldExtension.sol there is identical to the recorded 25e323d), da16632b (5.16; comments only), PR 1945 and bc1523b9 (the report names no file path for those fixes).
- Quote:
  > Fixed in commit [cdfb9c3d0781dc5e3f02de8026c6063b07330838](https://github.com/Consensys/linea-monorepo/pull/1811/commits/cdfb9c3d0781dc5e3f02de8026c6063b07330838).
- Proposed change: Add partially_audited_without_major_findings versions (kind commit) between the existing ones, in chronological order: contracts/contracts/messageService/lib/MessageHashing.sol at cdfb9c3d0781dc5e3f02de8026c6063b07330838 (timestamp 2025-12-03T03:55:14Z); contracts/contracts/LineaRollupYieldExtension.sol at 9722a2a048c9e0c0f0dd8bf959a37516e7590b8d (2025-11-05T12:45:21Z); contracts/contracts/yield/LidoStVaultYieldProvider.sol at 1b682ff4ad2cf4ccf7ff61dcc521241dcee1a13d (2025-12-05T01:40:36Z). The LidoStVaultYieldProvider.sol version at 1b682ff predates the fixes of PR 1849 and PR 1879, so if added it would be partially_audited_with_major_findings with the ids the repo keeps open before those PRs (5.2, 5.3, 6.1).
