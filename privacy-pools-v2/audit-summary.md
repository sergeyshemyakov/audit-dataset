# Audit source summary: privacy-pools-v2

Generated from [audit-summary.json](audit-summary.json). Do not edit manually.
Commit dates use Git committer timestamps (UTC). Paths are EVM contracts unless marked zk, cairo or other.

## Privacy Pools v2 — Code Security Review

- Report: [auditware-privacy-pools-v2-code-security-review-2026-08.md](<reports/auditware-privacy-pools-v2-code-security-review-2026-08.md>)
- Auditor: Auditware
- Date: 2026-08-25
- Description: Auditware re-audit of the Privacy Pools v2 contracts focused on the changes since its previous review: the Aave yield wrapper, batch transactions, proof-context binding of the relayer, cold-start relayed registration and stealth addresses. Findings are located in the core contracts, the deployment scripts, the relayer and the SDK, with a retest of the fixes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/0xbow-io/v2-monorepo"><code>0xbow-io/v2-monorepo</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/0xbow-io/v2-monorepo/blob/71263ca8acdca0ebd66b4a428733ed90857265cc/packages/contracts/script/Deploy.s.sol"><code>71263ca8acdca0ebd66b4a428733ed90857265cc</code></a> | July 14, 2026 | <code>packages/contracts/script/Deploy.s.sol</code> (other)<br><code>packages/contracts/script/helpers/DeploymentVerifier.sol</code> (other)<br><code>packages/contracts/script/registries/ChainConfigRegistry.sol</code> (other)<br><code>packages/relayer/relayer/src/chain.service/evm.chain.service.ts</code> (other)<br><code>packages/sdk/src/services/poolSessions/PoolSessionBatchWithdraw.ts</code> (other)<br><code>packages/contracts/src/contracts/PrivacyPoolRelay.sol</code><br><code>packages/contracts/src/contracts/Keystore.sol</code><br><code>packages/contracts/src/contracts/PoolVault.sol</code><br><code>packages/contracts/src/contracts/PPRouter.sol</code><br><code>packages/contracts/src/contracts/PPYieldTokenZap.sol</code> |
| <a href="https://github.com/0xbow-io/v2-monorepo/blob/38c16e7b2a6417f7aad584ac0413002e4e7e80a3/packages/contracts/script/Deploy.s.sol"><code>38c16e7b2a6417f7aad584ac0413002e4e7e80a3</code></a> | August 19, 2026 | <code>packages/contracts/script/Deploy.s.sol</code> (other)<br><code>packages/contracts/script/DeployStaging.s.sol</code> (other)<br><code>packages/contracts/script/helpers/DeploymentVerifier.sol</code> (other)<br><code>packages/contracts/script/registries/ChainConfigRegistry.sol</code> (other)<br><code>packages/relayer/relayer/src/chain.service/evm.chain.service.ts</code> (other)<br><code>packages/sdk/src/services/poolSessions/PoolSessionBatchWithdraw.ts</code> (other)<br><code>packages/contracts/src/contracts/PrivacyPoolRelay.sol</code><br><code>packages/contracts/src/contracts/Keystore.sol</code><br><code>packages/contracts/src/contracts/PoolVault.sol</code><br><code>packages/contracts/src/contracts/PPRouter.sol</code><br><code>packages/contracts/src/contracts/PPYieldTokenZap.sol</code> |

## Privacy Pools v2 — security review findings

- Report: [consensys-diligence-privacy-pools-v2-security-review-2026-09.md](<reports/consensys-diligence-privacy-pools-v2-security-review-2026-09.md>)
- Auditor: Consensys Diligence
- Date: 2026-09-14
- Description: Consensys Diligence vulnerability-mining review of the Privacy Pools v2 monorepo at the tip of its v2.0 branch, covering the core and swap contracts, the circuits, the relayer services and the SDK. Reports 32 open findings, one of them High, in the RelaySwaps contract.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/0xbow-io/v2-monorepo"><code>0xbow-io/v2-monorepo</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/0xbow-io/v2-monorepo/blob/638bf8f4a0f4ef26761e439a338c8db6667dc30b/packages/swaps/contracts/src/IRelaySwaps.sol"><code>638bf8f4a0f4ef26761e439a338c8db6667dc30b</code></a> | September 8, 2026 | <code>packages/swaps/contracts/src/IRelaySwaps.sol</code><br><code>packages/swaps/contracts/src/RelaySwaps.sol</code><br><code>packages/relayer</code> (recursive directory) (other)<br><code>packages/sdk</code> (recursive directory) (other)<br><code>packages/circuits/circuits/templates/Ragequit.circom</code> (zk)<br><code>packages/circuits/circuits/templates/Transact.circom</code> (zk)<br><code>packages/circuits/circuits/templates/helpers/ValueConservation.circom</code> (zk)<br><code>packages/contracts/script/helpers/DeploymentVerifier.sol</code> (other)<br><code>packages/contracts/script/registries/ChainAssetRegistry.sol</code> (other)<br><code>packages/contracts/script/registries/ChainConfigRegistry.sol</code> (other)<br><code>packages/contracts/src/abstracts/FeeCalculator.sol</code><br><code>packages/contracts/src/abstracts/Permissioned.sol</code><br><code>packages/contracts/src/abstracts/RootBufferUpgradeable.sol</code><br><code>packages/contracts/src/contracts/ASPRegistry.sol</code><br><code>packages/contracts/src/contracts/Entrypoint.sol</code><br><code>packages/contracts/src/contracts/Keystore.sol</code><br><code>packages/contracts/src/contracts/PPRouter.sol</code><br><code>packages/contracts/src/contracts/PPRouterFactory.sol</code><br><code>packages/contracts/src/contracts/PoolVault.sol</code><br><code>packages/contracts/src/contracts/PrivacyPoolRelay.sol</code><br><code>packages/contracts/src/interfaces/IASPRegistry.sol</code><br><code>packages/contracts/src/interfaces/IKeystore.sol</code><br><code>packages/contracts/src/interfaces/IPPRouter.sol</code><br><code>packages/contracts/src/interfaces/IPPRouterFactory.sol</code><br><code>packages/contracts/src/interfaces/IPermissioned.sol</code><br><code>packages/contracts/src/interfaces/IWETH9.sol</code> |
