# Extraction review findings: scroll

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `openzeppelin-scroll-layer1-audit-2023-07` ([openzeppelin-scroll-layer1-audit-2023-07.md](<../../../scroll/reports/openzeppelin-scroll-layer1-audit-2023-07.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `scroll-tech/scroll` · `contracts/src/libraries/ScrollMessengerBase.sol, contracts/src/libraries/gateway/ScrollGatewayBase.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The M-02 fix commit 23958838c51170ca7e680ff405f3c68dfee4e7b9 is recorded only for contracts/src/L1/gateways/L1ERC20Gateway.sol. ScrollGatewayBase.sol has only 3bc8a3f; ScrollMessengerBase.sol has 3bc8a3f and c89704c.
- Report says: M-02 (Lack of Upgradeability Storage Gaps) names three base contracts, ScrollMessengerBase, ScrollGatewayBase and L1ERC20Gateway, and its update says it was resolved in pull request #618 at commit 2395883. PR #618 changes all three files, and at 2395883 both files differ in code from every revision the repo records for them: ScrollGatewayBase.sol gains `uint256[46] private __gap` (blob 296c4c1d against bd144d29 at 3bc8a3f); ScrollMessengerBase.sol gains `_lock_status`, `__gap` and a `nonReentrant` modifier (blob 63a47bb1 against 714c5cd1 at 3bc8a3f and 6c6cfa5c at c89704c).
- Quote:
  > **_Update:_** _Resolved in_ _<u>[pull request #618](https://github.com/scroll-tech/scroll/pull/618)</u>_ _at commit_ _<u>[2395883.](https://github.com/scroll-tech/scroll/pull/618/commits/23958838c51170ca7e680ff405f3c68dfee4e7b9)</u>_
- Proposed change: In scopes[scroll-tech/scroll].paths, add a version with revision {kind: commit, commit: 23958838c51170ca7e680ff405f3c68dfee4e7b9, timestamp: 2023-07-10T05:25:06Z} and status partially_audited_without_major_findings to contracts/src/libraries/gateway/ScrollGatewayBase.sol (after 3bc8a3f) and to contracts/src/libraries/ScrollMessengerBase.sol (between 3bc8a3f and c89704c). If the H-06 finding below is accepted, the new ScrollGatewayBase.sol version is partially_audited_with_major_findings with major_finding_ids ["H-06"] instead.

## F-002 · rejected

- Report: `openzeppelin-scroll-layer1-audit-2023-07` ([openzeppelin-scroll-layer1-audit-2023-07.md](<../../../scroll/reports/openzeppelin-scroll-layer1-audit-2023-07.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `scroll-tech/scroll` · `contracts/src/libraries/gateway/ScrollGatewayBase.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: ScrollGatewayBase.sol at 3bc8a3f is audited_with_no_major_findings, while H-06 is attached to L1ScrollMessenger.sol and to every L1 gateway file, including ones the finding does not link (L1ERC20Gateway, L1CustomERC20Gateway, L1WETHGateway).
- Report says: H-06 (Lack of Refunds), which is acknowledged and not resolved, links the callback call in ScrollGatewayBase.sol#L97 (`_doCallback`, which calls `onScrollGatewayCallback`) as the code whose revert leaves funds stuck. This is a weaker case than the revision finding: the finding describes a missing refund mechanism across gateways and messenger, and the base contract is only deployed as part of the gateways that already carry H-06.
- Quote:
  > <u>`[onScrollGatewayCallback](https://github.com/scroll-tech/scroll/blob/3bc8a3f5c6ac816ddffadca41024331dcf4d3064/contracts/src/libraries/gateway/ScrollGatewayBase.sol#L97)`</u> call is made to the target contract as the last step of the
- Proposed change: In scopes[scroll-tech/scroll].paths["contracts/src/libraries/gateway/ScrollGatewayBase.sol"], change the 3bc8a3f version's status from audited_with_no_major_findings to audited_with_major_findings and add major_finding_ids ["H-06"].

## F-003 · fixed

- Report: `openzeppelin-scroll-bridge-gas-optimizations-audit-2024-02` ([openzeppelin-scroll-bridge-gas-optimizations-audit-2024-02.md](<../../../scroll/reports/openzeppelin-scroll-bridge-gas-optimizations-audit-2024-02.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `scroll-tech/scroll` · `contracts/src/L1/gateways/L1GatewayRouter.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The version at commit 223538de478e26415fe57682254cdfb9469a5d79 (the L-01 fix, pull request #1094) has status partially_audited_without_major_findings and no major_finding_ids. H-01 is recorded only on 45e1305.
- Report says: H-01 is resolved only in pull request #1093 at commit 888c3d2 (Update under H-01, High Severity section); 223538d is named only as the L-01 fix. The file at 223538d still holds the statement H-01 blames: depositETHAndCall calls IL1ScrollMessenger(messenger).sendMessage{value: msg.value}(_to, _amount, _data, _gasLimit, _msgSender()) directly, identical to 45e1305, and only 888c3d2 routes it through the ETH gateway again. 223538d is not an ancestor of 888c3d2 (the branches diverged), so it does not contain the fix.
- Quote:
  > Resolved in pull request #1093 at commit 888c3d2. The respective contracts have been rolled back to a previous state in which the bypass previously done over the respective ETH gateways is no longer there
- Proposed change: In scopes[scroll-tech/scroll].paths["contracts/src/L1/gateways/L1GatewayRouter.sol"].versions, for the version with commit 223538de478e26415fe57682254cdfb9469a5d79: change status from partially_audited_without_major_findings to partially_audited_with_major_findings and add major_finding_ids: ["H-01"].

## F-004 · fixed

- Report: `zellic-scroll-private-transfer-usx-2026-03` ([Zellic - Private Transfer With USX.md](<../../../scroll/reports/Zellic - Private Transfer With USX.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `scroll-tech/usx-contracts` · `src/cloak`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: src/cloak has two versions: the audited commit d69433e75e37cab22defbf80b1fd89c4d6a526cc (major findings 3.1, 3.2) and the fix commit 27a4597ee0d1848dd18a840079e7bad091f7029b (partially audited, no major findings). The second fix commit c303fda6 is not recorded.
- Report says: The remediation of finding 3.1 (section 3.1, Remediation) names two fix commits, 27a4597e and c303fda6. c303fda6de3ec79bc92d7f0a78a121acde5a63e8 is the child of 27a4597e and changes code in src/cloak/USXRebalancer.sol (adds expectedUSXReceiver, updateExpectedUSXReceiver and a receiver check that reverts with ErrorInvalidUSXReceiver); the blob differs (243066b5 at c303fda6 against 16791003 at 27a4597e), so this content is in no recorded revision.
- Quote:
  > This issue has been acknowledged by Scroll Foundation, and fixes were implemented in the following commits: _•_ <u>[27a4597e ↗](https://github.com/scroll-tech/usx-contracts/commit/27a4597ee0d1848dd18a840079e7bad091f7029b)</u> [...] _•_ <u>[c303fda6 ↗](https://github.com/scroll-tech/usx-contracts/commit/c303fda6de3ec79bc92d7f0a78a121acde5a63e8)</u>
- Proposed change: In scopes[scroll-tech/usx-contracts].paths["src/cloak"].versions, append a third version after 27a4597e: revision {kind: "commit", commit: "c303fda6de3ec79bc92d7f0a78a121acde5a63e8", timestamp: "2026-03-20T04:43:35Z", url: "https://github.com/scroll-tech/usx-contracts/blob/c303fda6de3ec79bc92d7f0a78a121acde5a63e8/src/cloak"}, status "partially_audited_without_major_findings".
