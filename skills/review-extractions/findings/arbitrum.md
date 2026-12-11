# Extraction review findings: arbitrum

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `trailofbits-governance-token-bridge-2023-06` ([2023_06_23_trail_of_bits_security_audit_governance_report_governance_token_bridge.md](<../../../arbitrum/reports/2023_06_23_trail_of_bits_security_audit_governance_report_governance_token_bridge.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `OffchainLabs/token-bridge-contracts` · `contracts/tokenbridge/arbitrum (directory) vs contracts/tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol`
- Logged: 2026-12-11 at dataset commit `e8369d0aed`
- Repo says: The whole directory `contracts/tokenbridge/arbitrum` at b30dfcda019a5756061638677dae9b28384c7275 is `partially_audited_with_major_findings` with `major_finding_ids: ["TOB-ARBGOV-11"]`, so every file under it (IArbToken, StandardArbERC20, L2CustomGateway, L2ERC20Gateway, L2GatewayRouter, L2WethGateway, ...) carries the High finding. No file-level entry exists.
- Report says: The only High finding, TOB-ARBGOV-11 (Detailed Findings, finding 11), is located by its Target field in a single file, L2ArbitrumGateway.sol; the blamed statement `require(IArbToken(l2Token).l1Address() == _l1Token, "NOT_EXPECTED_L1_TOKEN")` is present in that file at the recorded commit (line 166). No other file of the directory is named as the target.
- Quote:
  > Target: `tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol`
- Proposed change: In scopes[repository=OffchainLabs/token-bridge-contracts].paths: add `contracts/tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol` (path_kind `file`, kind `evm`) with one version at commit b30dfcda019a5756061638677dae9b28384c7275 (timestamp 2022-11-13T13:47:33Z), status `partially_audited_with_major_findings`, major_finding_ids ["TOB-ARBGOV-11"]; and change the version of `contracts/tokenbridge/arbitrum` from status `partially_audited_with_major_findings` with major_finding_ids ["TOB-ARBGOV-11"] to status `partially_audited_without_major_findings` with major_finding_ids removed.
