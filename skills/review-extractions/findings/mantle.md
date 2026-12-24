# Extraction review findings: mantle

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `secure3-mantle-v1-contest-2023-07` ([2023_07-secure3-mantle-v1-competitive-security-assessment.md](<../../../mantle/reports/2023_07-secure3-mantle-v1-competitive-security-assessment.md>))
- Type: `kind` (a path kind that flips to or from evm)
- Where: `mantlenetworkio/mantle` · `l2geth`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: The directory `l2geth` (directory_recursive, commits 3e2b6dbc and c4a8fd85) is recorded with kind `evm`, while its own files `l2geth/core/vm/runtime/env.go` and `runtime.go` are recorded as `other`.
- Report says: The Audit Scope table lists the l2geth directory as one of eight scoped directories of a 'Solidity and Go' codebase; it is the Go execution client (a geth fork: 937 of its 1433 files at the audit commit are .go, only 3 are .sol: contracts/checkpointoracle/contract/oracle.sol and two under tests/solidity). The only major finding located there, MTL-5, cites Go files. Node/client software is kind `other` by the extraction rules; as `evm` the directory's stray Solidity files are exported as audited EVM code.
- Quote:
  > code/l2geth/core/vm/runtime/env.go#L25-L41
- Proposed change: scopes[mantlenetworkio/mantle].paths["l2geth"].kind: from "evm" to "other"

## F-002 · fixed

- Report: `sigmaprime-mantle-l2-rollup-2023-07` ([2023_07-sigmaprime-mantle-l2-rollup-security-assessment.md](<../../../mantle/reports/2023_07-sigmaprime-mantle-l2-rollup-security-assessment.md>))
- Type: `kind` (a path kind that flips to or from evm)
- Where: `mantlenetworkio/mantle` · `l2geth`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: The directory `l2geth` is recorded as `directory_recursive` with `kind: "evm"` at commit 3e2b6dbcac7df08353d81d53ee41405211305432, status `audited_with_major_findings`, `major_finding_ids: ["MNT-06"]`.
- Report says: The report treats l2geth as the Golang client, and locates MNT-06 in a Go file (Asset field of MNT-06: `l2geth/contracts/tssreward/contract/tssreward.go`), which the repo already records separately as `other` with MNT-06. At that commit the directory holds 937 .go files out of 1245 and only 3 .sol files (`contracts/checkpointoracle/contract/oracle.sol`, already recorded separately as `evm`, and two under `tests/solidity/contracts`), so as an `evm` directory it attaches the High finding MNT-06 to Solidity files the report does not locate it in.
- Quote:
  > The precompiled contract `tssreward.go` in L2geth, scheduled for implementation at chain genesis, exhibits inconsis
- Proposed change: In scopes[repository=mantlenetworkio/mantle].paths["l2geth"], change `kind` from "evm" to "other" (status and major_finding_ids unchanged; `l2geth/contracts/checkpointoracle/contract/oracle.sol` stays as its own `evm` file entry).

## F-003 · fixed

- Report: `secure3-mantle-v2-tectonic-2024-03` ([2024_03-secure3-mantle-v2-tectonic-competitive-security-assessment.md](<../../../mantle/reports/2024_03-secure3-mantle-v2-tectonic-competitive-security-assessment.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `mantle-xyz/mantle-v2` · `packages/contracts-bedrock/contracts/L2`
- Logged: 2026-12-22 at dataset commit `c4cb2dfd47`
- Repo says: The L2 directory at audit commit 00ce7b04bef0b4866200b9fcf98633d475290792 has major_finding_ids ["MNT-1"] only. MNT-5 is recorded only on packages/contracts-bedrock/contracts/L1 (at 00ce7b04 and fcea7feb).
- Report says: The Critical finding MNT-5 (client response: Fixed, via mantle-v2 pull 98) lists an L2 file among its Code References, and its description says the same theft works against BVM_ETH held by L2CrossDomainMessenger. The fix PR 98 (head 365f02ae77246e61524182a156861048d1b0bcb6) also changes the L2 directory (L2/L2ToL1MessagePasser.sol), and the repo already records that commit as an L2 version.
- Quote:
  > code/mantle-v2/packages/contracts-bedrock/contracts/L2/L2CrossDomainMessenger.sol#L255
- Proposed change: In scopes[mantle-xyz/mantle-v2].paths["packages/contracts-bedrock/contracts/L2"].versions[0] (commit 00ce7b04bef0b4866200b9fcf98633d475290792), change major_finding_ids from ["MNT-1"] to ["MNT-1", "MNT-5"]. Later L2 versions (365f02ae onward, after the PR 98 fix) stay without MNT-5.
