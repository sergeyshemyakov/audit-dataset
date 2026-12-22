# Extraction review findings: optimism

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · rejected

- Report: `cantina-upgrade21-2026-11` ([cantina-optimism-upgrade-21-2026-11.md](<../../../optimism/reports/cantina-optimism-upgrade-21-2026-11.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `ethereum-optimism/optimism` · `packages/contracts-bedrock/src/L2/L2CrossDomainMessenger.sol`
- Logged: 2026-12-21 at dataset commit `6a3ac49829`
- Repo says: The entry omits L2CrossDomainMessenger.sol. The export marks it absent at 8fdb2775612f23a7d51bde6c1f4961faf7e0dd7b.
- Report says: Finding 3.1.10 links lines 80–96 and analyzes how the messenger estimates gas and initiates a withdrawal. The audited file implements a baseGas override that passes remote relay costs to _baseGas, absent from every stored revision of this contract.
- Quote:
  > [L2CrossDomainMessenger.sol#L80-L96,](https://cantina.xyz/code/adead1f7-8dc8-4b68-9a34-3c3625a67495/packages/contracts-bedrock/src/L2/L2CrossDomainMessenger.sol#L80-L96)
- Proposed change: Add scopes[0].paths["packages/contracts-bedrock/src/L2/L2CrossDomainMessenger.sol"] with path_kind file, kind evm and one partially_audited_without_major_findings version using the existing commit revision 8fdb2775612f23a7d51bde6c1f4961faf7e0dd7b.

## F-002 · fixed

- Report: `code4rena-base-2023-08` ([2023_08-OP-Stack-Base-Code4rena.md](<../../../optimism/reports/2023_08-OP-Stack-Base-Code4rena.md>))
- Type: `not_audited` (an exclusion the repo misses, or records without support)
- Where: `ethereum-optimism/optimism` · `packages/contracts-bedrock/contracts/legacy/AddressManager.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The entry records no not_audited path. Because ProxyAdmin.sol and SystemDictator.sol are fully audited and import it, the export attributes legacy/AddressManager.sol at 382d38b7d45bcbf73cb5e1e3f28cbd45d24e8a59 to this report as `implied` (checked with review_queue.py attributed).
- Report says: The report body gives no scope list and only points to the C4 BASE contest repository; the repo's entry already takes its commit 382d38b and its 14 files from that repository's README. The same README has an 'Out of scope' section, 'Legacy and deprecated contracts', that lists AddressManager (with DeployerWhitelist and L1BlockNumber, which are `absent` in the export and so change nothing). Note: the quote is from the contest README the report links to, not from the report text itself.
- Quote:
  > ## Out of scope ### Legacy and deprecated contracts | [`AddressManager`](https://github.com/ethereum-optimism/optimism/blob/382d38b7d45bcbf73cb5e1e3f28cbd45d24e8a59/packages/contracts-bedrock/contracts/legacy/AddressManager.sol) | L1 | - | Legacy upgrade mechanism (unused in Bedrock) |
- Proposed change: In scopes[repository=ethereum-optimism/optimism].paths add "packages/contracts-bedrock/contracts/legacy/AddressManager.sol": {path_kind: "file", kind: "evm", versions: [{revision: commit 382d38b7d45bcbf73cb5e1e3f28cbd45d24e8a59 (timestamp 2023-05-15T22:36:46Z), status: "not_audited"}]}. Optionally add legacy/DeployerWhitelist.sol and legacy/L1BlockNumber.sol the same way; they do not change attribution.

## F-003 · fixed

- Report: `openzeppelin-ovm-rollup-2021-03` ([2021_03-OVM_and_Rollup-OpenZeppelin.md](<../../../optimism/reports/2021_03-OVM_and_Rollup-OpenZeppelin.md>))
- Type: `path_wrong` (an EVM path is recorded under the wrong path or repository)
- Where: `ethereum-optimism/contracts` · `contracts/optimistic-ethereum/OVM/verification/OVM_StateTransitioner.sol -> contracts/optimistic-ethereum/OVM/chain/OVM_CanonicalTransactionChain.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The H01 fix commit 8da1c24bb08b8a10b56747add78c414e58ebadf4 is recorded as a partially_audited_without_major_findings version of contracts/optimistic-ethereum/OVM/verification/OVM_StateTransitioner.sol; OVM_CanonicalTransactionChain.sol has no fix revision.
- Report says: H01 is located in the enqueue function and MAX_ROLLUP_TX_SIZE of OVM_CanonicalTransactionChain.sol (both code links point to OVM/chain/OVM_CanonicalTransactionChain.sol), and its Update links commit 8da1c24 of pull request #361 as the fix. The report never names OVM_StateTransitioner.sol for H01. PR #361 changes only OVM_CanonicalTransactionChain.sol (plus a test); 8da1c24 is a 'Merge branch master' commit whose own diff happens to touch OVM_StateTransitioner.sol, and that file's blob there (05bf801c) is identical to the one already recorded through the ben-chain/contracts-v2 a935e27 directory scope. OVM_CanonicalTransactionChain.sol at 8da1c24 (blob 6c75bb67) differs in code from both recorded revisions: versus 18e1283 it adds the require(txDataLength <= MAX_ROLLUP_TX_SIZE) check in appendSequencerBatch, versus a935e27 it has MAX_ROLLUP_TX_SIZE = 10000 instead of 50000. review_queue.py attributed prints 'absent' for OVM_CanonicalTransactionChain.sol at 8da1c24.
- Quote:
  > When transactions are enqueued in the OVM_CanonicalTransactionChain contract via its public [enqueue function, they are explicitly limited](https://github.com/ethereum-optimism/contracts/blob/18e128343731b9bde23812ce932e24d81440b6b7/contracts/optimistic-ethereum/OVM/chain/OVM_CanonicalTransactionChain.sol#L256) ... **_Update_** _[: Fixed in pull request #361 of the archived ethereum-optimism repository.](https://github.com/ethereum-optimism/contracts/pull/361/commits/8da1c24bb08b8a10b56747add78c414e58ebadf4)_
- Proposed change: In scopes[repository=ethereum-optimism/contracts].paths, rename the key contracts/optimistic-ethereum/OVM/verification/OVM_StateTransitioner.sol to contracts/optimistic-ethereum/OVM/chain/OVM_CanonicalTransactionChain.sol, keeping its single version (commit 8da1c24bb08b8a10b56747add78c414e58ebadf4, partially_audited_without_major_findings) unchanged.

## F-004 · fixed

- Report: `trailofbits-ovm-rollup-2020-10` ([2020_10-Rollup-TrailOfBits.md](<../../../optimism/reports/2020_10-Rollup-TrailOfBits.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `ethereum-optimism/contracts-v2` · `contracts/optimistic-ethereum/OVM/chain/OVM_StateCommitmentChain.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The version at f6f5f3a63bc99b4e9ab26b51db7206d22213c406 carries major_finding_ids TOB-OVM-003, TOB-OVM-007, TOB-OVM-008.
- Report says: TOB-OVM-003 (finding 3, Figure 3.2) blames an appendStateBatch that takes only `_batch`, has no caller check, and starts with the `_batch.length > 0` require; it also targets OVM_BaseChain.sol, which does not exist at f6f5f3a. The report gives no fix status per finding. At f6f5f3a the function reads differently: `appendStateBatch(bytes32[] memory _batch, uint256 _shouldStartAtElement)` first requires `_shouldStartAtElement == getTotalElements()` and `ovmBondManager.isCollateralized(msg.sender)` ("Proposer does not have enough collateral posted"). So the blamed code is not in the recorded revision and the finding was made on an earlier, unidentified revision (same situation as TOB-OVM-010, which the repo already leaves out).
- Quote:
  > This code will read the `batches` list to validate the existence of an element. However, this state variable can be modified by any user using the `appendStateBatch` function:
- Proposed change: In scopes[ethereum-optimism/contracts-v2].paths["contracts/optimistic-ethereum/OVM/chain/OVM_StateCommitmentChain.sol"].versions[0].major_finding_ids: from ["TOB-OVM-003","TOB-OVM-007","TOB-OVM-008"] to ["TOB-OVM-007","TOB-OVM-008"] (status stays audited_with_major_findings).

## F-005 · fixed

- Report: `trailofbits-opnode-fix-review-2022-07` ([2022_05-OpNode-TrailOfBits.md](<../../../optimism/reports/2022_05-OpNode-TrailOfBits.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `ethereum-optimism/optimistic-specs` · `packages/contracts/contracts`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: TOB-OPT-6 is listed in major_finding_ids of all three versions of the directory (05136a32, e398ba7a, bbefaa80), so the last recorded revision bbefaa80 still has status partially_audited_with_major_findings with TOB-OPT-6 open.
- Report says: Finding 6 (TOB-OPT-6, High) has status Resolved, and its Fix Analysis places the fix in the Go rollup node (the From field of the DepositTx built in opnode/rollup/derive/payload_attributes.go, PR 386), not in the Solidity contract. PR 386 changes no file under packages/contracts/contracts, and L1Block.sol has the same blob (0b593463) at 05136a32, bbefaa80 and the PR 386 head cc7c5ce8, so the Solidity code the finding quotes was never the code at fault and the dataset never clears the finding.
- Quote:
  > This issue has been resolved . The Optimism team has changed the `From` parameter of the `DepositTx` to reference the hard-coded address expected by receiving the smart contract.
- Proposed change: In scopes[ethereum-optimism/optimistic-specs].paths["packages/contracts/contracts"].versions: remove "TOB-OPT-6" from major_finding_ids of all three versions. 05136a32 becomes ["TOB-OPT-1","TOB-OPT-3"], e398ba7a becomes ["TOB-OPT-3"], and bbefaa80 loses major_finding_ids entirely with status changed from partially_audited_with_major_findings to partially_audited_without_major_findings.

## F-006 · fixed

- Report: `zachobront-agora-governor-v5-2023-05` ([2023_05-Governor-ZachObront.md](<../../../optimism/reports/2023_05-Governor-ZachObront.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `voteagora/optimism-gov` · `src/lib/v2/GovernorUpgradeableV2.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The entry records only src/OptimismGovernorV5.sol, src/modules/ApprovalVotingModule.sol and src/modules/VotingModule.sol. src/lib/v2/GovernorUpgradeableV2.sol is not recorded; the export attributes it as `implied` at the audit commit 35f4417 but `absent` at the fix commit cf1a0ded.
- Report says: Finding G-02 targets GovernorUpgradeableV2.sol (its execute() and _cancel() checks) and its Review section states the fix was verified at commit cf1a0ded961f6c617642bb00ed14e3ca87a7a715. That commit changes the code of this file (+2 -7: the two require statements lose the Queued and Expired checks), so its content differs from the only revision the dataset holds for it.
- Quote:
  > In `GovernorUpgradeableV2.sol#execute()`, we can remove the check for `Queued`: ... Fixed as recommended in [cf1a0ded961f6c617642bb00ed14e3ca87a7a715](https://github.com/voteagora/optimism-gov/commit/cf1a0ded961f6c617642bb00ed14e3ca87a7a715).
- Proposed change: In scopes[repository=voteagora/optimism-gov].paths add key "src/lib/v2/GovernorUpgradeableV2.sol": {path_kind: "file", kind: "evm", versions: [{revision: {kind: "commit", commit: "cf1a0ded961f6c617642bb00ed14e3ca87a7a715", timestamp: "2023-06-21T17:49:45Z", url: "https://github.com/voteagora/optimism-gov/commit/cf1a0ded961f6c617642bb00ed14e3ca87a7a715"}, status: "partially_audited_without_major_findings"}]}. From: path not present. To: one partial fix-review version.

## F-007 · fixed

- Report: `spearbit-interop-contracts-2025-03` ([2025_03-Interop-Contracts-Spearbit.md](<../../../optimism/reports/2025_03-Interop-Contracts-Spearbit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `defi-wonderland/optimism` · `packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The file is recorded only at the audited commit 6c80f23ab3074b5c66ff06e390ae2448bd4d2240 in ethereum-optimism/optimism (blob f7580ae1); the report's only repository is ethereum-optimism/optimism.
- Report says: Finding 5.5.2 (Message revert reason not bubbled up on relay failure) names a fix commit 440077189818cd31a101b274984cf6f77170c4fd in defi-wonderland/optimism (link .../defi-wonderland/optimism/pull/308/commits/4400771...) and the reviewer confirms the fix. That commit changes code in this file (revert TargetCallFailed() replaced by an assembly revert that bubbles returnData_; blob 95c23bb3, differs from f7580ae1).
- Quote:
  > **Cantina Managed:** The fix now bubbles up the revert reason as recommended.
- Proposed change: Add repository {id: "defi-wonderland/optimism", url: "https://github.com/defi-wonderland/optimism"} to repositories, and add a scope for it with path packages/contracts-bedrock/src/L2/L2ToL2CrossDomainMessenger.sol (path_kind file, kind evm) holding one version: revision {kind: commit, commit: 440077189818cd31a101b274984cf6f77170c4fd, timestamp: 2025-03-07T17:44:36Z, url: https://github.com/defi-wonderland/optimism/commit/440077189818cd31a101b274984cf6f77170c4fd}, status partially_audited_without_major_findings.
