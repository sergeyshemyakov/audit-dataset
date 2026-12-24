# Extraction review findings: starknet

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · rejected

- Report: `cryptoexperts-evm-stark-verifier-v4-2022-07` ([2022_07-cryptoexperts-evm-stark-verifier-v4.0-audit.md](<../../../starknet/reports/2022_07-cryptoexperts-evm-stark-verifier-v4.0-audit.md>))
- Type: `path_extra` (the repo records an EVM path the report does not scope)
- Where: `starkware-libs/starkex-contracts` · `evm-verifier/solidity/contracts/interfaces/IStarkVerifier.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: Records 15 files as audited_with_no_major_findings at 0efa9ce324b04226de5dcd7a0139b109bca8f074: the 14 files directly in evm-verifier/solidity/contracts plus interfaces/IStarkVerifier.sol.
- Report says: Section 1.1 scopes 14 source files from evm-verifier/solidity/contracts; at that commit exactly 14 files lie directly in that directory (Fri.sol.ref, FriLayer.sol, FriStatementContract.sol, FriStatementVerifier.sol.ref, HornerEvaluator.sol, IMerkleVerifier.sol, MemoryAccessUtils.sol.ref, MerkleStatementContract.sol, MerkleStatementVerifier.sol, MerkleVerifier.sol, PrimeFieldElement0.sol, Prng.sol, StarkVerifier.sol.ref, VerifierChannel.sol), all already recorded. IStarkVerifier is in the interfaces subdirectory and is never named anywhere in the report (no section, finding or code reference).
- Quote:
  > It is composed of the 14 source files from the following GitHub repository: https://github .co m/starkware-libs/starkex-contracts/tree/ 0efa9ce324b04226de5dcd7a0139b109bca8f074/evm-verifier/solidity/contracts
- Proposed change: In scopes[0].paths (repository starkware-libs/starkex-contracts), remove the key "evm-verifier/solidity/contracts/interfaces/IStarkVerifier.sol" (currently one version at commit 0efa9ce324b04226de5dcd7a0139b109bca8f074 with status audited_with_no_major_findings), leaving the 14 audited files.
