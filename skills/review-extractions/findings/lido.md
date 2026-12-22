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
