# Extraction review findings: compound

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `trailofbits-compound-protocol-2019-08` ([trail-of-bits-compound-protocol-security-assessment-2019-08.md](<../../../compound/reports/trail-of-bits-compound-protocol-security-assessment-2019-08.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `compound-finance/compound-protocol` · `contracts (directory) / contracts/Comptroller.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The only recorded path is the directory `contracts` at f385d71983ae5c5799faae9b2dfea43e5cf75262 with status audited_with_major_findings and major_finding_ids ["18", "22", "Compound-TOB-026"], so every file of the directory carries all three findings.
- Report says: Finding 26 (High) has the single target Comptroller.sol (its commented-out isPriceOracle check in _setPriceOracle, which I confirmed is still present in contracts/Comptroller.sol at f385d71). The table 'April 2019 review of Compound 2.0' locates the still-open High finding 22 in the Comptroller as well (adminOrInitializing(), also present in that file at the commit). Only finding 18 (High, not addressed) is given no file by this report. The report does not locate 22 or 26 in any other contract of the directory (CEther, CErc20, CToken, Unitroller, oracles, etc.).
- Quote:
  > Severity: High Difficulty: Medium Type: Data Validation Finding ID: Compound-TOB-026 Target: Comptroller.sol
- Proposed change: In scopes[compound-finance/compound-protocol].paths add `contracts/Comptroller.sol` (path_kind file, kind evm) with one version at commit f385d71983ae5c5799faae9b2dfea43e5cf75262, status audited_with_major_findings, major_finding_ids ["22", "Compound-TOB-026"]; and on the `contracts` directory version change major_finding_ids from ["18", "22", "Compound-TOB-026"] to ["18"] (the report names no file for 18; if 18 is not to be kept at directory level, the directory becomes audited_with_no_major_findings with no major_finding_ids).
