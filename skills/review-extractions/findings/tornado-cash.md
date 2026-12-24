# Extraction review findings: tornado-cash

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `zeropool-tornado-pool-audit-2021-08-01` ([irrelevant/Zeropool-Tornado.pool-audit.md](<../../../tornado-cash/reports/irrelevant/Zeropool-Tornado.pool-audit.md>))
- Type: `relevance` (report wrongly marked relevant or irrelevant)
- Where: `tornadocash/tornado-pool` · `contracts, circuits`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The entry has isRelevant: false, scopes: [] and the report file sits under reports/irrelevant, although its own description says the audit covers the tornado-pool zkSNARK circuits and Solidity contracts.
- Report says: The Scope section states that the audit covers the zkSNARK circuits and Solidity contracts of the public repository tornadocash/tornado-pool at commit a976b9b383d5b7110a1d513a21953d3c317377a2, including the OVM pull request; findings target contracts/TornadoPool.sol and circuits/*.circom. The Issues section names b085ab398eaeefff98771f5dad893cb804d98e70 and 9931fdebefa6de3a0e4f8884406f593b354d3ddf (OVM) as safe versions. This is onchain protocol logic plus the project's own circuits, so none of the irrelevance grounds apply. The repository is public on GitHub (now renamed tornadocash/tornado-nova, archived, not private) and all three commits resolve.
- Quote:
  > zkSNARKs & Solidity contracts from <u>[tornado-pool, including](https://github.com/tornadocash/tornado-pool/tree/a976b9b383d5b7110a1d513a21953d3c317377a2)</u> <u>[PR](https://github.com/tornadocash/tornado-pool/pull/10/files)</u> with OVM support.
- Proposed change: Set isRelevant from false to true, move the report out of reports/irrelevant (report_file from "irrelevant/Zeropool-Tornado.pool-audit.md" to "Zeropool-Tornado.pool-audit.md"), add unlisted: "not_mentioned", and replace scopes: [] with one scope on the repository holding `contracts` (directory_recursive, kind evm) and `circuits` (directory_recursive, kind zk), each with versions at commits a976b9b383d5b7110a1d513a21953d3c317377a2 (2021-07-06T21:10:18Z), 9931fdebefa6de3a0e4f8884406f593b354d3ddf (2021-08-19T16:51:47Z) and b085ab398eaeefff98771f5dad893cb804d98e70 (2021-08-25T10:21:08Z), status audited_with_no_major_findings and no major_finding_ids (the report says "We found no critical or major issues."). At these commits `contracts` holds TornadoPool.sol, Verifier2.sol and Verifier16.sol, plus CrossChainUpgradeableProxy.sol and Mocks/ at 9931fde.
