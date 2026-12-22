# Extraction review findings: zksync2

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `openzeppelin-zksync-zkchain-release-candidate-e3dd33c-2025-02` ([2025_02-openzeppelin-zkchain-release-candidate-audit-e3dd33c.md](<../../../zksync2/reports/2025_02-openzeppelin-zkchain-release-candidate-audit-e3dd33c.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `matter-labs/era-contracts` · `l1-contracts/contracts/governance/restriction/IRestriction.sol`
- Logged: 2026-12-12 at dataset commit `6a3ac49829`
- Repo says: The report's scope omits IRestriction.sol. The attribution check returns absent for its canonical path at the audited commit.
- Report says: The Scope file list on page 5 explicitly includes IRestriction.sol under governance. At the audited HEAD e3dd33ceee8f803510cbd0debb8ed55fef4007e8, GitHub's file tree places it in governance/restriction/IRestriction.sol.
- Quote:
  > governance/
  > - IRestriction.sol
- Proposed change: Add scopes[repository="matter-labs/era-contracts"].paths["l1-contracts/contracts/governance/restriction/IRestriction.sol"] with path_kind "file", kind "evm", and one version: revision kind "commit", commit "e3dd33ceee8f803510cbd0debb8ed55fef4007e8", timestamp "2025-02-10T10:07:54Z", url "https://github.com/matter-labs/era-contracts/commit/e3dd33ceee8f803510cbd0debb8ed55fef4007e8", status "partially_audited_without_major_findings", and no major_finding_ids.

## F-002 · fixed

- Report: `openzeppelin-zksync-weth-bridge-2023-03` ([2023_03-openzeppelin-zksync-weth-bridge-audit.md](<../../../zksync2/reports/2023_03-openzeppelin-zksync-weth-bridge-audit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `matter-labs/era-contracts` · `ethereum/contracts/bridge/L1WethBridge.sol`
- Logged: 2026-12-12 at dataset commit `6a3ac49829`
- Repo says: L1WethBridge.sol has the initial revision and four fix revisions, but lacks 5dc80679654e6d6fa59ac664f0e2646a25605df0. That fix revision is recorded only for L2WethBridge.sol.
- Report says: The Low Severity finding 'Funds Can Get Lost in WETH Bridge' identifies both L1WethBridge and L2WethBridge and states that it was resolved at 5dc8067. The L1 file at that revision contains the receive-function sender restriction; its blob ID 1245920082b7dd98b331ec33ab7df063fa2294a8 differs from every revision recorded for this path.
- Quote:
  > If a user or a contract sends ETH directly to either the L1 or the L2 bridge, it will be irrecoverable.
  > 
  > Since the bridge contracts are only expected to receive ETH from the WETH contracts, consider adding a check that restricts any other addresses from sending ETH to the bridge.
  > 
  > ***Update:** Resolved in [pull request #113](https://github.com/matter-labs/zksync-2-contracts/pull/113) at commit [5dc8067](https://github.com/matter-labs/zksync-2-contracts/pull/113/commits/5dc80679654e6d6fa59ac664f0e2646a25605df0).*
- Proposed change: In this report's matter-labs/era-contracts scope, append to paths['ethereum/contracts/bridge/L1WethBridge.sol'].versions the missing revision {kind:'commit', commit:'5dc80679654e6d6fa59ac664f0e2646a25605df0', timestamp:'2023-04-11T12:35:44Z', url:'https://github.com/matter-labs/era-contracts/commit/5dc80679654e6d6fa59ac664f0e2646a25605df0'} with status 'partially_audited_without_major_findings', ordered before fbc9c01c0580404e6b50a4f809d5da60dde03550.

## F-003 · fixed

- Report: `openzeppelin-zksync-zkchain-release-candidate-2025-02` ([2025_02-openzeppelin-zkchain-release-candidate-audit.md](<../../../zksync2/reports/2025_02-openzeppelin-zkchain-release-candidate-audit.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `matter-labs/era-contracts` · `l1-contracts/contracts/governance/restriction/IRestriction.sol`
- Logged: 2026-12-12 at dataset commit `6a3ac49829`
- Repo says: The report entry omits IRestriction.sol. The attribution check returns absent for its actual repository path at the audited head commit.
- Report says: The scope list on page 5 explicitly includes IRestriction.sol under governance. At audited head 91631aa5acfcd044bd71d0b6cf362ee6064f8319, the GitHub source tree locates this file in governance/restriction.
- Quote:
  > governance/
  > - IRestriction.sol
- Proposed change: Add scopes[repository="matter-labs/era-contracts"].paths["l1-contracts/contracts/governance/restriction/IRestriction.sol"] with path_kind "file", kind "evm", and one version: revision kind "commit", commit "91631aa5acfcd044bd71d0b6cf362ee6064f8319", timestamp "2025-01-24T16:57:36Z", url "https://github.com/matter-labs/era-contracts/commit/91631aa5acfcd044bd71d0b6cf362ee6064f8319", status "partially_audited_without_major_findings", and no major_finding_ids.

## F-008 · rejected

- Report: `openzeppelin-zksync-zkchain-gateway-upgrade-2024-10` ([2024_10-openzeppelin-zksync-zkchain-gateway-upgrade-audit.md](<../../../zksync2/reports/2024_10-openzeppelin-zksync-zkchain-gateway-upgrade-audit.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `matter-labs/era-contracts` · `l1-contracts/contracts/bridge/L1Nullifier.sol`
- Logged: 2026-12-14 at dataset commit `6a3ac49829`
- Repo says: The initial ef318e21bc38841d3905b090bc558662b57eacab version has no major_finding_ids; H-03 is attributed only to L2AssetRouter.sol.
- Report says: H-03 explicitly locates the incorrect message decoding in L1Nullifier.sol, linking its _parseL2WithdrawalMessage implementation and the extra 32-byte read. The initial committed source contains that read, so this path also carries H-03.
- Quote:
  > However, the message decoding for the <mark>`finalizeDeposit`</mark> function selector accounts for <u>[an](https://github.com/matter-labs/era-contracts/blob/ef318e21bc38841d3905b090bc558662b57eacab/l1-contracts/contracts/bridge/L1Nullifier.sol#L604)</u>
  > 
  > <u>[extra 32 bytes](https://github.com/matter-labs/era-contracts/blob/ef318e21bc38841d3905b090bc558662b57eacab/l1-contracts/contracts/bridge/L1Nullifier.sol#L604)</u> for <mark>`originChainId`</mark> which are not present when the message is packed on
  > 
  > <mark>`L2AssetRouter`</mark> <mark>.</mark>
- Proposed change: For scopes[repository="matter-labs/era-contracts"].paths["l1-contracts/contracts/bridge/L1Nullifier.sol"].versions at commit ef318e21bc38841d3905b090bc558662b57eacab, change status from audited_with_no_major_findings to audited_with_major_findings and add major_finding_ids=["H-03"].

## F-009 · fixed

- Report: `openzeppelin-zksync-december-diff-governance-2023-12` ([2023_12-openzeppelin-zksync-december-diff-governance-audit.md](<../../../zksync2/reports/2023_12-openzeppelin-zksync-december-diff-governance-audit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `matter-labs/era-contracts` · `ethereum/contracts/upgrades/DefaultUpgrade.sol`
- Logged: 2026-12-14 at dataset commit `6a3ac49829`
- Repo says: DefaultUpgrade.sol records the initial revision and df439112970dd8376502feab53b28a80f3b7d9e8, but omits the reviewed upgrade fix at b34ca08fc6a38a25223f0e19ebe0ff11622e07b6.
- Report says: The Low Severity finding 'Upgrade Validation and Execution Is Not Strict' explicitly requests moving calls from DefaultUpgrade.upgrade to BaseZkSyncUpgrade.upgrade and records resolution in PR #158 at b34ca08. The PR changes DefaultUpgrade.sol; its blob at that revision differs from both recorded versions.
- Quote:
  > The `DefaultUpgrade` contract extends the `BaseZkSyncUpgrade` contract to invoke its functions from the overridden [`upgrade` function](https://github.com/matter-labs/era-contracts/blob/2e0734b1ff9cbf3a88aadba6a19c4c4bc8645d33/ethereum/contracts/upgrades/DefaultUpgrade.sol#L25) using the values passed in through the `ProposedUpgrade` struct. In order to enforce that the new values will be set through this struct, and given that the `BaseZkSyncUpgrade` functions will only execute on non-zero inputs (otherwise it will be a no-op), consider moving the invoked functions from `DefaultUpgrade.upgrade` to `BaseZkSyncUpgrade.upgrade` to provide a stricter execution through the parent contract.
  > 
  > ***Update:** Resolved in [pull request #158](https://github.com/matter-labs/era-contracts/pull/158/commits/b34ca08fc6a38a25223f0e19ebe0ff11622e07b6) at commit [b34ca08](https://github.com/matter-labs/era-contracts/pull/158/commits/b34ca08fc6a38a25223f0e19ebe0ff11622e07b6). The Matter Labs team stated:*
- Proposed change: Append to scopes[repository="matter-labs/era-contracts"].paths["ethereum/contracts/upgrades/DefaultUpgrade.sol"].versions a revision with kind="commit", commit="b34ca08fc6a38a25223f0e19ebe0ff11622e07b6", timestamp="2024-01-08T12:15:33Z", url="https://github.com/matter-labs/era-contracts/commit/b34ca08fc6a38a25223f0e19ebe0ff11622e07b6", status="partially_audited_without_major_findings", and no major_finding_ids.

## F-011 · fixed

- Report: `openzeppelin-zksync-custom-asset-bridge-2024-08` ([2024_08-openzeppelin-zksync-custom-asset-bridge-audit.md](<../../../zksync2/reports/2024_08-openzeppelin-zksync-custom-asset-bridge-audit.md>))
- Type: `path_missing` (the report scopes an EVM path the repo does not record)
- Where: `matter-labs/era-contracts` · `l1-contracts/contracts/bridge/L1ERC20Bridge.sol; l1-contracts/contracts/bridge/interfaces/IL1ERC20Bridge.sol`
- Logged: 2026-12-14 at dataset commit `6a3ac49829`
- Repo says: Neither legacy L1 bridge path is explicitly recorded. Attribution returns absent for the implementation at the initial and reviewed fix revisions, and absent for the interface at the fix revisions; the initial interface is already implied.
- Report says: H-02 explicitly locates the faulty deposit in L1ERC20Bridge and records its fix at 992c85a. N-11 reviews the implementation and interface at f80c0fb, and N-03 reviews changing the legacy bridge call at f43178f; GitHub diffs confirm these changes. The implementation retains the H-02 direct transfer to the native token vault at d397b7f, f80c0fb, and f43178f, while 992c85a changes the recipient to the shared bridge.
- Quote:
  > Consider calling <mark>`bridgeBurn`</mark> on the <mark>`L1NativeTokenVault`</mark> when depositing through the
  > 
  > <mark>`L1ERC20Bridge`</mark> <mark>.</mark>
  > 
  > **_Update:_** _Resolved in_ _<u>[pull request #620](https://github.com/matter-labs/era-contracts/pull/620)</u>_ _at commit_ _<u>[992c85a. The ERC-20 tokens are deposited](https://github.com/matter-labs/era-contracts/pull/620/commits/992c85a7b5acb4f09fd8286c3c10c6ec9aa1dfb5)</u>_
  > 
  > _from the legacy bridge to the shared bridge, which gives an allowance to the native token vault._
- Proposed change: Add both paths under scopes[repository="matter-labs/era-contracts"].paths with path_kind="file" and kind="evm". For L1ERC20Bridge.sol add commit versions d397b7f0b4d608d20d403554a30e3659a326309b (2024-06-26T15:33:42Z), f80c0fb992f5780ad1aa8bb929808e45624682c4 (2024-07-22T16:50:04Z), and f43178f5154cbe61201628ed1fd52e5e596c3436 (2024-08-05T13:04:05Z), each with status partially_audited_with_major_findings and major_finding_ids=["H-02"]; also add 992c85a7b5acb4f09fd8286c3c10c6ec9aa1dfb5 (2024-07-31T11:31:08Z) with status partially_audited_without_major_findings. For IL1ERC20Bridge.sol add f80c0fb992f5780ad1aa8bb929808e45624682c4 and 992c85a7b5acb4f09fd8286c3c10c6ec9aa1dfb5 with those timestamps and status partially_audited_without_major_findings. Use kind="commit", the corresponding GitHub commit URLs, and chronological ordering.

## F-012 · fixed

- Report: `openzeppelin-zksync-zk-token-minter-distributor-2024-03` ([2024_03-openzeppelin-zk-token-capped-minter-merkle-distributor-audit.md](<../../../zksync2/reports/2024_03-openzeppelin-zk-token-capped-minter-merkle-distributor-audit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `zksync-association/zk-governance` · `src/ZkTokenV1.sol`
- Logged: 2026-12-16 at dataset commit `6a3ac49829`
- Repo says: The earliest recorded ZkTokenV1.sol revision is 08ec4e7548c83572e6f09c8344f6e3390bb1b27a. The explicitly reviewed earlier revision f37e3dcdb99600e73a13851d066b10f86e3c6427 is absent.
- Report says: The scope identifies f37e3dc as the early audit commit, and the finding 'The Domain of The Permit Functionality Is Not Initialized' directly links src/ZkTokenV1.sol at that commit. Its initialize function lacks __ERC20Permit_init("zkSync"), which the later audited snapshot includes. The earlier file differs from all six revisions recorded for this path after stripping comments and whitespace; this is an executable initializer-call difference.
- Quote:
  > The [`initialize`](https://github.com/zksync-association/zk-governance/blob/f37e3dcdb99600e73a13851d066b10f86e3c6427/src/ZkTokenV1.sol#L42-L50) function of the `ZkTokenV1` contract does not call [the initializer](https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/blob/fbdb824a735891908d5588b28e0da5852d7ed7ba/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol#L40-L42) of the `ERC20PermitUpgradeable` base contract.
- Proposed change: Prepend to this report's scopes[repository="zksync-association/zk-governance"].paths["src/ZkTokenV1.sol"].versions an entry with revision {"kind":"commit","commit":"f37e3dcdb99600e73a13851d066b10f86e3c6427","timestamp":"2024-03-14T19:35:43Z","url":"https://github.com/zksync-association/zk-governance/commit/f37e3dcdb99600e73a13851d066b10f86e3c6427"} and status "audited_with_no_major_findings". Do not add major_finding_ids: the report labels this issue Low.
