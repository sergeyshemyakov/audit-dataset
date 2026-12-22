# Extraction review findings: _libs/openzeppelin

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `contracts__audits__2023-10-v5.0` ([contracts__audits__2023-10-v5.0.md](<../../../../_libs/openzeppelin/reports/contracts__audits__2023-10-v5.0.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `OpenZeppelin/openzeppelin-contracts` · `contracts/access/manager/AccessManager.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The repo records the head of pull request #4591 (5d02a36303a7476a4ad98227dca1847ad35a11f5) for contracts/governance/extensions/GovernorTimelockAccess.sol, but not for contracts/access/manager/AccessManager.sol, whose 13 recorded versions skip that commit.
- Report says: Finding M-10 links AccessManager.sol (relay, lines 41-45) and is resolved in pull request #4591. That pull request also changes AccessManager.sol (_hashOperation becomes public hashOperation, new _checkNotScheduled). With comments and whitespace stripped, the file at 5d02a363 differs from all 13 revisions the repo records for it, and review_queue.py attributed prints it as absent. Borderline: M-10's target is GovernorTimelockAccess, and the report does not itself say the pull request touched AccessManager.
- Quote:
  > **_Update:_** _Resolved in_ _<u>[pull request #4591. The OpenZeppelin Contracts team stated:](https://github.com/OpenZeppelin/openzeppelin-contracts/pull/4591)</u>_
- Proposed change: In scopes[OpenZeppelin/openzeppelin-contracts].paths["contracts/access/manager/AccessManager.sol"].versions, insert between d83cf9f6 and 8b2a52a4: {revision: {kind: "commit", commit: "5d02a36303a7476a4ad98227dca1847ad35a11f5", timestamp: "2023-09-13T19:48:58Z", url: "https://github.com/OpenZeppelin/openzeppelin-contracts/commit/5d02a36303a7476a4ad98227dca1847ad35a11f5"}, status: "partially_audited_without_major_findings"}

## F-002 · fixed

- Report: `contracts__audits__2018-10` ([contracts__audits__2018-10.md](<../../../../_libs/openzeppelin/reports/contracts__audits__2018-10.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `OpenZeppelin/openzeppelin-contracts` · `contracts (directory) vs contracts/drafts/BreakInvariantBounty.sol, contracts/crowdsale/Crowdsale.sol, contracts/token/ERC20/SafeERC20.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: The whole directory `contracts` at dac5bccf803696d9d98d269b8c27c7aac5fa1c5c is `audited_with_major_findings` with all three Critical/High finding titles in `major_finding_ids`, so every file of the library carries them. No file-level entry exists.
- Report says: Each of the one Critical and two High findings is located in a single file: the frontrunning issue under the heading drafts/ BreakInvariantBounty.sol (code link BreakInvariantBounty.sol#L49), the buyTokens() reentrancy under crowdsale/ Crowdsale.sol, and the safeApprove issue under token/ERC20/ SafeERC20.sol. The introduction also names the file of the critical issue. No other file is named for any of them.
- Quote:
  > We found one critical issue in BreakInvariantBounty.sol that was susceptible to frontrunning by a malicious party that may lead to a loss of funds.
- Proposed change: In scopes[repository=OpenZeppelin/openzeppelin-contracts].paths: change the dac5bccf803696d9d98d269b8c27c7aac5fa1c5c version of `contracts` from `audited_with_major_findings` to `audited_with_no_major_findings` and remove its `major_finding_ids`. Add three paths (path_kind `file`, kind `evm`), each with a first version at commit dac5bccf803696d9d98d269b8c27c7aac5fa1c5c (timestamp 2018-09-18T22:22:04Z), status `audited_with_major_findings`: `contracts/drafts/BreakInvariantBounty.sol` with major_finding_ids ["Avoid frontrunning by a malicious actor or the contract owner"] (no later version: the file is removed by the fix, PR #1424, and does not exist at 6d415c50); `contracts/crowdsale/Crowdsale.sol` with ["Stop crowdsale manipulation via reentrancy by adding the nonReentrant modifier to the buyTokens() function"]; `contracts/token/ERC20/SafeERC20.sol` with ["Allow for safe changes to allowances through the SafeERC20 interface"]. Give Crowdsale.sol and SafeERC20.sol a second version at the already recorded commit 6d415c508be94ef8391ed6525df365452466da76 (timestamp 2018-10-19T20:42:20Z), status `partially_audited_without_major_findings`, so the fixed revision stays recorded for them (both fix PRs, #1438 and #1407, are merged by then).

## F-003 · fixed

- Report: `openzeppelin-uniswap-hooks-v1.0.0-rc1-2025-07` ([openzeppelin-uniswap-hooks-v1.0.0-rc1-2025-07.md](<../../../../_libs/openzeppelin/reports/openzeppelin-uniswap-hooks-v1.0.0-rc1-2025-07.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `OpenZeppelin/uniswap-hooks` · `src/base/BaseCustomAccounting.sol`
- Logged: 2026-12-22 at dataset commit `6a3ac49829`
- Repo says: H-01 is recorded as open (partially_audited_with_major_findings, major_finding_ids ["H-01"]) at the four fix-review revisions 6887feb3ed363c614c27429c34d188f60ddc8508, 315e0e40cf19269ea88d8d12b9bd0aea554eb773, 9cef4757999b5bca92967854ba25196e80e6aace and 6d1e94ba58ff11be76446f3bb4da98f785a292f0, and as closed only from 4be187035d82c3aff9ddf14ecc25a7249124553e.
- Report says: H-01 (High Severity section) is resolved by pull request #32. PR #32 ('Add support for native liquidity addition', touches src/base/BaseCustomAccounting.sol) was merged on 2025-01-28 as 8edfd62d, which is an ancestor of all four revisions (compare shows behind 0); at each of them addLiquidity is already payable with the isNative / msg.value handling, i.e. the code H-01 blames is gone. The commit 4be1870 the report cites is a later 'Remaining fixes' commit of 2025-02-04, not the commit that introduced the fix. The report's own wording does name 4be1870, so the repo followed the report literally; the contradiction is with PR #32 named in the same sentence and with the code at those commits.
- Quote:
  > **_Update:_** _[Resolved in pull request #32](https://github.com/OpenZeppelin/uniswap-hooks/pull/32)_ _[at commit 4be1870.](https://github.com/OpenZeppelin/uniswap-hooks/commit/4be187035d82c3aff9ddf14ecc25a7249124553e)_
- Proposed change: In scopes[OpenZeppelin/uniswap-hooks].paths["src/base/BaseCustomAccounting.sol"].versions, for the revisions 6887feb3ed363c614c27429c34d188f60ddc8508, 315e0e40cf19269ea88d8d12b9bd0aea554eb773, 9cef4757999b5bca92967854ba25196e80e6aace and 6d1e94ba58ff11be76446f3bb4da98f785a292f0: change status from partially_audited_with_major_findings to partially_audited_without_major_findings and remove major_finding_ids ["H-01"]. (Versions f051c147, 388fcfb, 1c1f186, 9ee7d09 and 130875c keep H-01: the fix is not in them.)
