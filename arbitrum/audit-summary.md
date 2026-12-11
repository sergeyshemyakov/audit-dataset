# Audit source summary: arbitrum

Generated from [audit-summary.json](audit-summary.json). Do not edit manually.
Commit dates use Git committer timestamps (UTC). Paths are EVM contracts unless marked zk, cairo or other.

## Arbitrum Smart Contracts (November 2021)

- Report: [2021_11_05_consensys_diligence_security_audit_core_contracts_token_bridge.md](<reports/2021_11_05_consensys_diligence_security_audit_core_contracts_token_bridge.md>)
- Auditor: ConsenSys Diligence
- Date: 2021-11-05
- Description: Four-week ConsenSys Diligence review of the Arbitrum classic L1 and L2 smart contracts in the arb-bridge-eth and arb-bridge-peripherals packages (rollup, nodes, challenges, inbox/outbox and the token bridge routers and gateways) at one commit. The arch folder and offchain components were out of scope.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/arbitrum-classic"><code>OffchainLabs/arbitrum-classic</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/arbitrum-classic/commit/d730bc40932c24e239577d16b1737455ab75ee26"><code>d730bc40932c24e239577d16b1737455ab75ee26</code></a> | October 3, 2021 | <code>packages/arb-bridge-eth/contracts/bridge/Bridge.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/BridgeUtils.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/Inbox.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/interfaces/IBridge.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/interfaces/IInbox.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/interfaces/IMessageProvider.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/interfaces/IOutbox.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/interfaces/ISequencerInbox.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/Messages.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/Old_Outbox/OldOutbox.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/Old_Outbox/OutboxEntry.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/Outbox.sol</code><br><code>packages/arb-bridge-eth/contracts/bridge/SequencerInbox.sol</code><br><code>packages/arb-bridge-eth/contracts/challenge/Challenge.sol</code><br><code>packages/arb-bridge-eth/contracts/challenge/ChallengeFactory.sol</code><br><code>packages/arb-bridge-eth/contracts/challenge/ChallengeLib.sol</code><br><code>packages/arb-bridge-eth/contracts/challenge/IChallenge.sol</code><br><code>packages/arb-bridge-eth/contracts/challenge/IChallengeFactory.sol</code><br><code>packages/arb-bridge-eth/contracts/interfaces/IERC20.sol</code><br><code>packages/arb-bridge-eth/contracts/interfaces/IERC721.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/AddressAliasHelper.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/BytesLib.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/Cloneable.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/DebugPrint.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/ICloneable.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/MerkleLib.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/Precompiles.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/ProxyUtil.sol</code><br><code>packages/arb-bridge-eth/contracts/libraries/Whitelist.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/BridgeCreator.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/facets/IRollupFacets.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/facets/RollupAdmin.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/facets/RollupUser.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/INode.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/INodeFactory.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/IRollupCore.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/Node.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/NodeFactory.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/Rollup.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/RollupCore.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/RollupCreator.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/RollupEventBridge.sol</code><br><code>packages/arb-bridge-eth/contracts/rollup/RollupLib.sol</code><br><code>packages/arb-bridge-eth/contracts/validator/GasRefunder.sol</code><br><code>packages/arb-bridge-eth/contracts/validator/IGasRefunder.sol</code><br><code>packages/arb-bridge-eth/contracts/validator/Validator.sol</code><br><code>packages/arb-bridge-eth/contracts/validator/ValidatorUtils.sol</code><br><code>packages/arb-bridge-eth/contracts/validator/ValidatorWalletCreator.sol</code><br><code>packages/arb-bridge-peripherals/contracts/rpc-utils/NodeInterface.sol</code><br><code>packages/arb-bridge-peripherals/contracts/rpc-utils/RetryableTicketCreator.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/gateway/L2CustomGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/gateway/L2ERC20Gateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/gateway/L2GatewayRouter.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/gateway/L2WethGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/IArbToken.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/L2ArbitrumMessenger.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/arbitrum/StandardArbERC20.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/gateway/L1ArbitrumExtendedGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/gateway/L1ArbitrumGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/gateway/L1CustomGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/gateway/L1ERC20Gateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/gateway/L1GatewayRouter.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/gateway/L1WethGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/ICustomToken.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/ethereum/L1ArbitrumMessenger.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/aeERC20.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/aeWETH.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/BytesParser.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/ClonableBeaconProxy.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/gateway/GatewayMessageHandler.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/gateway/GatewayRouter.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/gateway/ICustomGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/gateway/ITokenGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/gateway/TokenGateway.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/ITransferAndCall.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/IWETH9.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/L2GatewayToken.sol</code><br><code>packages/arb-bridge-peripherals/contracts/tokenbridge/libraries/TransferAndCallToken.sol</code><br><code>packages/arb-bridge-eth/contracts/arch</code> (recursive directory) (explicitly not audited) |

## Offchain Nitro Security Assessment (first Nitro review, 2022)

- Report: [2022_03_14_trail_of_bits_security_audit_nitro_1_of_2.md](<reports/2022_03_14_trail_of_bits_security_audit_nitro_1_of_2.md>)
- Auditor: Trail of Bits
- Date: 2022-05-25
- Description: Sixteen person-week Trail of Bits review of the Arbitrum Nitro repository covering the Rust arbitrator and WAVM, the Go ArbOS (including its go-ethereum modifications), the L1 Solidity contracts in solgen and a partial look at ArbNode, at several commits reviewed during the engagement. External libraries, most node directories and the system economics were out of scope.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/c41f610b86317386d3aaf3ba6093d421f8bfe8c2"><code>c41f610b86317386d3aaf3ba6093d421f8bfe8c2</code></a> | January 10, 2022 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbitrator/wasm-libraries/soft-float</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/nitro/commit/5366994adb2f35e6cab5caba44d667823c22fb9f"><code>5366994adb2f35e6cab5caba44d667823c22fb9f</code></a> | January 25, 2022 | <code>arbos</code> (recursive directory) (other)<br><code>arbos/merkleAccumulator</code> (recursive directory) (other) (explicitly not audited)<br><code>arbos/storage</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/nitro/commit/d8ab8da84c40f6ef65d5fbf1eb240fec400202b0"><code>d8ab8da84c40f6ef65d5fbf1eb240fec400202b0</code></a> | February 15, 2022 | <code>arbos</code> (recursive directory) (other)<br><code>arbos/merkleAccumulator</code> (recursive directory) (other) (explicitly not audited)<br><code>arbos/storage</code> (recursive directory) (other) (explicitly not audited)<br><code>arbnode</code> (recursive directory) (other)<br><code>arbstate</code> (recursive directory) (other)<br><code>blsSignatures</code> (recursive directory) (other) (explicitly not audited)<br><code>broadcastclient</code> (recursive directory) (other) (explicitly not audited)<br><code>cmd</code> (recursive directory) (other) (explicitly not audited)<br><code>fastcache</code> (recursive directory) (other) (explicitly not audited)<br><code>reproducible-wasm</code> (recursive directory) (other) (explicitly not audited)<br><code>statetransfer</code> (recursive directory) (other) (explicitly not audited)<br><code>system_tests</code> (recursive directory) (other) (explicitly not audited)<br><code>util</code> (recursive directory) (other) (explicitly not audited)<br><code>validator</code> (recursive directory) (other) (explicitly not audited)<br><code>wavmio</code> (recursive directory) (other) (explicitly not audited)<br><code>wsbroadcastserver</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/nitro/commit/77a0422b8ccb8c4406cbccc4c2336d3362f0113f"><code>77a0422b8ccb8c4406cbccc4c2336d3362f0113f</code></a> | February 23, 2022 | <code>solgen</code> (recursive directory)<br><code>arbutil</code> (recursive directory) (other) (explicitly not audited) |

## Arbitrum Nitro Smart Contracts (June 2022)

- Report: [2022_06_24_consensys_diligence_security_audit_nitro_contracts.md](<reports/2022_06_24_consensys_diligence_security_audit_nitro_contracts.md>)
- Auditor: ConsenSys Diligence
- Date: 2022-06-24
- Description: Seven-week ConsenSys Diligence review of the Nitro L1 contracts in contracts/src (bridge, challenge, osp, state, rollup, libraries) at one commit, with the one-step-proof contracts reviewed only for determinism and the mocks, test helpers, node-interface and precompile interfaces left out. Offchain Rust/Go components were out of scope, although incidental findings in them are reported separately in Section 6.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/ae5c3ba600e6bd41b0e3a5090179f5f63cae6bb0"><code>ae5c3ba600e6bd41b0e3a5090179f5f63cae6bb0</code></a> | April 22, 2022 | <code>contracts/src/bridge</code> (recursive directory)<br><code>contracts/src/rollup</code> (recursive directory)<br><code>contracts/src/challenge</code> (recursive directory)<br><code>contracts/src/osp</code> (recursive directory)<br><code>contracts/src/state</code> (recursive directory)<br><code>contracts/src/libraries</code> (recursive directory)<br><code>contracts/src/mocks</code> (recursive directory) (explicitly not audited)<br><code>contracts/src/test-helpers</code> (recursive directory) (explicitly not audited)<br><code>contracts/src/node-interface</code> (recursive directory) (explicitly not audited)<br><code>contracts/src/precompiles</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/nitro/commit/2f2fb30d49568003a114110a45bc1cbcd3addc52"><code>2f2fb30d49568003a114110a45bc1cbcd3addc52</code></a> | May 2, 2022 | <code>contracts/src/libraries</code> (recursive directory) |

## Arbitrum Nitro Security Assessment (second Nitro review, 2022)

- Report: [2022_10_22_trail_of_bits_security_audit_nitro_2_of_2.md](<reports/2022_10_22_trail_of_bits_security_audit_nitro_2_of_2.md>)
- Auditor: Trail of Bits
- Date: 2022-10-10
- Description: Sixteen person-week review of Arbitrum Nitro before the mainnet migration, covering the Go ArbOS (message parsing, pricing, gas, migration, AnyTrust certificate validation), the Inbox, SequencerInbox, Bridge and HashProofHelper contracts in nitro/contracts, and the NitroMigrator contract of Arbitrum Classic. Validator, arbitrator/prover, Data Availability Server, compression and cryptographic code were not covered.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/861ba3ca52b112eb545d23a4c3332c8df7d192ee"><code>861ba3ca52b112eb545d23a4c3332c8df7d192ee</code></a> | June 29, 2022 | <code>arbos</code> (recursive directory) (other)<br><code>arbstate/inbox.go</code> (other)<br><code>validator</code> (recursive directory) (other) (explicitly not audited)<br><code>zeroheavy</code> (recursive directory) (other) (explicitly not audited)<br><code>das</code> (recursive directory) (other) (explicitly not audited)<br><code>cmd/daserver</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/.gitignore</code> (other) (explicitly not audited)<br><code>arbitrator/Cargo.lock</code> (other) (explicitly not audited)<br><code>arbitrator/Cargo.toml</code> (other) (explicitly not audited)<br><code>arbitrator/cbindgen.toml</code> (other) (explicitly not audited)<br><code>arbitrator/prover</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/Cargo.lock</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/Cargo.toml</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/brotli</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/go-abi</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/go-stub</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/host-io</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/soft-float/bindings32.c</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/soft-float/bindings64.c</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-libraries/wasi-stub</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/wasm-testsuite/.gitignore</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-testsuite/Cargo.lock</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-testsuite/Cargo.toml</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-testsuite/check.sh</code> (other) (explicitly not audited)<br><code>arbitrator/wasm-testsuite/src</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/nitro/commit/cc7bd52a5ba27087a86161073f272d1f79fefa0b"><code>cc7bd52a5ba27087a86161073f272d1f79fefa0b</code></a> | July 4, 2022 | <code>contracts/src/bridge</code> (recursive directory)<br><code>contracts/src/osp/HashProofHelper.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/arbitrum-classic"><code>OffchainLabs/arbitrum-classic</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/arbitrum-classic/commit/9b0b581a97c15daa51fe6b3587c216dedc99d406"><code>9b0b581a97c15daa51fe6b3587c216dedc99d406</code></a> | August 2, 2022 | <code>packages/arb-bridge-eth/contracts/bridge/NitroMigrator.sol</code> |

## Arbitrum Governance Security Assessment (governance and token bridge, 2022)

- Report: [2023_06_23_trail_of_bits_security_audit_governance_report_governance_token_bridge.md](<reports/2023_06_23_trail_of_bits_security_audit_governance_report_governance_token_bridge.md>)
- Auditor: Trail of Bits
- Date: 2023-01-06
- Description: Twenty-two person-week review (October to December 2022) of the Arbitrum DAO governance contracts (tokens, distributor, timelocks, governor, vesting wallets, upgrade executor and factories) at three commits, and of the token bridge contracts with a focus on the new reverse gateway. The token bridge was not reviewed integrally and the Nitro core contracts were not covered.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/e4562df1fd165042f6fc5400063dd4a23d10e855"><code>e4562df1fd165042f6fc5400063dd4a23d10e855</code></a> | November 7, 2022 | <code>src</code> (recursive directory) |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/6bd1a880df96b36508b55a10c8f29327711f3750"><code>6bd1a880df96b36508b55a10c8f29327711f3750</code></a> | November 14, 2022 | <code>src</code> (recursive directory) |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/cf6762d45678847cd901544f90989d852dfdd6ea"><code>cf6762d45678847cd901544f90989d852dfdd6ea</code></a> | December 5, 2022 | <code>src</code> (recursive directory) |

### Repository: <a href="https://github.com/OffchainLabs/token-bridge-contracts"><code>OffchainLabs/token-bridge-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/b30dfcda019a5756061638677dae9b28384c7275"><code>b30dfcda019a5756061638677dae9b28384c7275</code></a> | November 13, 2022 | <code>contracts/tokenbridge/arbitrum</code> (recursive directory)<br><code>contracts/tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/ethereum</code> (recursive directory)<br><code>contracts/tokenbridge/libraries</code> (recursive directory) |

## Offchain Labs AIP 1.1 and 1.2 Security Assessment Summary Report (May 2023)

- Report: [2023_05_02_trail_of_bits_aips_1.1_and_1.2.md](<reports/2023_05_02_trail_of_bits_aips_1.1_and_1.2.md>)
- Auditor: Trail of Bits
- Date: 2023-05-04
- Description: One-week Trail of Bits review of the governance code implementing AIP 1.1 and AIP 1.2: the ArbitrumFoundationVestingWallet, the L2AddressRegistry and the AIP1Point2Action action contract with their deployment scripts, followed by a fix review of PRs #50 and #52. One Low and two Informational findings were reported.
- Code the report does not list: not mentioned by the report
- Third-party dependencies: the report says they were not reviewed

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/a2a9c8d01024a9888036eac167116a92a2d595f2"><code>a2a9c8d01024a9888036eac167116a92a2d595f2</code></a> | April 20, 2023 | <code>src/ArbitrumFoundationVestingWallet.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/07d3e88c71c3fde922721837f947cef2868e6d67"><code>07d3e88c71c3fde922721837f947cef2868e6d67</code></a> | April 20, 2023 | <code>src/gov-action-contracts/address-registries/L2AddressRegistry.sol</code><br><code>src/gov-action-contracts/AIPs/AIP1Point2Action.sol</code><br><code>scripts/proposals/AIP12</code> (recursive directory) (other) |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/9fd2c0b05ad09e8a87523b4acc14bf86d1167f76"><code>9fd2c0b05ad09e8a87523b4acc14bf86d1167f76</code></a> | May 3, 2023 | <code>src/ArbitrumFoundationVestingWallet.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/1e46875a31d5cf95758d32b43e997863e7e6cce4"><code>1e46875a31d5cf95758d32b43e997863e7e6cce4</code></a> | May 4, 2023 | <code>scripts/proposals/AIP12</code> (recursive directory) (other) |

## Arbitrum Chains Challenge Protocol v2 Security Assessment (2023)

- Report: [2023-8-offchain-challenge-protocol-V2-securityreview.md](<reports/2023-8-offchain-challenge-protocol-V2-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2023-08-02
- Description: Twenty engineer-week review of the in-development challenge protocol v2 (BoLD): the Solidity challenge edge libraries, edge challenge manager and rollup assertion chain contracts, the Go prefix/inclusion proof utilities, and the offchain validator edge tracker and challenge watcher, with a fix review. All eight High findings are in the Go proof utilities and validator code and were resolved.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/bold"><code>OffchainLabs/bold</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/bold/commit/a55f3547f3ef7ebe051b4ed5881f9928a8b4fb73"><code>a55f3547f3ef7ebe051b4ed5881f9928a8b4fb73</code></a> | March 27, 2023 | <code>contracts/src/challengeV2/libraries/MerkleTreeLib.sol</code><br><code>contracts/src/challengeV2/libraries/ArrayUtilsLib.sol</code><br><code>util/prefix-proofs/prefix_proofs.go</code> (other)<br><code>util/commitments.go</code> (other)<br><code>util/inclusion-proofs/inclusion_proofs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/compare/a55f3547f3ef7ebe051b4ed5881f9928a8b4fb73...c2cc7813cdc3b8d6be73d3dbc32f9afc9ed536e6"><code>a55f3547f3ef7ebe051b4ed5881f9928a8b4fb73…c2cc7813cdc3b8d6be73d3dbc32f9afc9ed536e6</code></a> (commit range) | March 27, 2023 – June 12, 2023 | <code>contracts/src/rollup</code> (recursive directory)<br><code>contracts/src/rollup/RollupProxy.sol</code> (explicitly not audited)<br><code>contracts/src/libraries/AdminFallbackProxy.sol</code> (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/bold/commit/f0fbbca304090715d6155de960286347c798a5c6"><code>f0fbbca304090715d6155de960286347c798a5c6</code></a> | March 29, 2023 | <code>util/prefix-proofs/prefix_proofs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/36e3009b2f9f584850cf9afe44341998bf3b2ef4"><code>36e3009b2f9f584850cf9afe44341998bf3b2ef4</code></a> | April 3, 2023 | <code>util/prefix-proofs/prefix_proofs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/8c644f7272307f4784cb5fcf8770cbe55bb5b685"><code>8c644f7272307f4784cb5fcf8770cbe55bb5b685</code></a> | April 5, 2023 | <code>util/inclusion-proofs/inclusion_proofs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/a55262291fcafdf817ff03cf4b2848b35e296584"><code>a55262291fcafdf817ff03cf4b2848b35e296584</code></a> | April 7, 2023 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code><br><code>contracts/src/challengeV2/libraries/ChallengeEdgeLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/4c8e7e96d159c7b9d8de283e18238678e2503b56"><code>4c8e7e96d159c7b9d8de283e18238678e2503b56</code></a> | April 11, 2023 | <code>contracts/src/challengeV2/libraries/MerkleTreeLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/416799681f20f68d40f809ef8cbc728a35985f2a"><code>416799681f20f68d40f809ef8cbc728a35985f2a</code></a> | April 11, 2023 | <code>util/prefix-proofs/prefix_proofs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/e181de74916e70002b2fac4a283132aaaa344676"><code>e181de74916e70002b2fac4a283132aaaa344676</code></a> | April 17, 2023 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/9690b91c793cbe61a8399831ce09532c8732e1f9"><code>9690b91c793cbe61a8399831ce09532c8732e1f9</code></a> | April 17, 2023 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/7620dd814a70e14ba4ff206063c99db27f0c0b59"><code>7620dd814a70e14ba4ff206063c99db27f0c0b59</code></a> | April 17, 2023 | <code>util/prefix-proofs/prefix_proofs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/59003322f6527ada1b2ef6ee1d6527fc8e01738b"><code>59003322f6527ada1b2ef6ee1d6527fc8e01738b</code></a> | April 19, 2023 | <code>validator/edge_tracker.go</code> (other)<br><code>validator/edge_tracker_transition_table.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/45af73ab267985a34417812760a76695ca95095d"><code>45af73ab267985a34417812760a76695ca95095d</code></a> | April 28, 2023 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code><br><code>contracts/src/challengeV2/libraries/ChallengeEdgeLib.sol</code><br><code>contracts/src/challengeV2/EdgeChallengeManager.sol</code><br><code>validator/edge_tracker.go</code> (other)<br><code>validator/edge_tracker_transition_table.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/193cc8cb6630e26941e6abcad30aafe0a2fe619b"><code>193cc8cb6630e26941e6abcad30aafe0a2fe619b</code></a> | May 13, 2023 | <code>validator/challenge-tree/path_timer.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/56ad6d01077b963042ef6a5b7d1807ba9296565f"><code>56ad6d01077b963042ef6a5b7d1807ba9296565f</code></a> | May 18, 2023 | <code>validator/challenge-tree/ancestors.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/57f67e2f57daa1876c080678aa07b8d8e9c51aee"><code>57f67e2f57daa1876c080678aa07b8d8e9c51aee</code></a> | May 19, 2023 | <code>validator/challenge-tree/tree.go</code> (other)<br><code>validator/challenge-tree/ancestors.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/6a3906b599139f914982d03b7374cc003a710381"><code>6a3906b599139f914982d03b7374cc003a710381</code></a> | May 22, 2023 | <code>validator/challenge-tree/tree.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/28770065aeaeba40f72f8ef8158e9dcf72aa6678"><code>28770065aeaeba40f72f8ef8158e9dcf72aa6678</code></a> | May 23, 2023 | <code>validator/challenge-tree/tree.go</code> (other)<br><code>validator/challenge-tree/path_timer.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/aefb72f1a90b7ca313f6fb29930ae57da5b21a65"><code>aefb72f1a90b7ca313f6fb29930ae57da5b21a65</code></a> | May 26, 2023 | <code>contracts/src/challengeV2/EdgeChallengeManager.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/cad398e6e37a93ea9654fa1e1f7fa70478ca4da5"><code>cad398e6e37a93ea9654fa1e1f7fa70478ca4da5</code></a> | May 26, 2023 | <code>validator/edge_tracker.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/f9cdf8dc8eaec8782e71f43d603d4798a1d63d2d"><code>f9cdf8dc8eaec8782e71f43d603d4798a1d63d2d</code></a> | May 30, 2023 | <code>validator/chain-watcher/watcher.go</code> (other)<br><code>protocol/sol-implementation/assertion_chain.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/f8853e2b27cb882d89a2e8102838d143d63bf1cc"><code>f8853e2b27cb882d89a2e8102838d143d63bf1cc</code></a> | May 30, 2023 | <code>validator/chain-watcher/watcher.go</code> (other)<br><code>protocol/sol-implementation/assertion_chain.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/e1779b78ae4ece47af5c57e733ac223ad4302720"><code>e1779b78ae4ece47af5c57e733ac223ad4302720</code></a> | June 9, 2023 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/dc037b657f33d1c25d8d50a5f27510a3c1fd4bbf"><code>dc037b657f33d1c25d8d50a5f27510a3c1fd4bbf</code></a> | June 10, 2023 | <code>contracts/src/challengeV2/EdgeChallengeManager.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/83e73f3f4c003098cf335c451546a76a9a5a0409"><code>83e73f3f4c003098cf335c451546a76a9a5a0409</code></a> | June 11, 2023 | <code>challenge-manager/challenge-tree/path_timer.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/0735b4d08ef0ad8fcdc085bdc9f7f3e2adacde00"><code>0735b4d08ef0ad8fcdc085bdc9f7f3e2adacde00</code></a> | June 13, 2023 | <code>contracts/src/rollup</code> (recursive directory) |
| <a href="https://github.com/OffchainLabs/bold/commit/2471fa193ccf5df6ec7766bf8c09cf2728e9d69b"><code>2471fa193ccf5df6ec7766bf8c09cf2728e9d69b</code></a> | June 16, 2023 | <code>challenge-manager/edge_tracker.go</code> (other)<br><code>challenge-manager/edge_tracker_transition_table.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/b1c5b83476fa62b16e0a73dff9a9223a482d17c6"><code>b1c5b83476fa62b16e0a73dff9a9223a482d17c6</code></a> | June 16, 2023 | <code>challenge-manager/edge_tracker.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/79d4d09198b60654b276561524d60725411045de"><code>79d4d09198b60654b276561524d60725411045de</code></a> | June 22, 2023 | <code>challenge-manager/challenge-tree/ancestors.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/21ee7e8f0807c58da4d995205c602f28efe5c390"><code>21ee7e8f0807c58da4d995205c602f28efe5c390</code></a> | June 26, 2023 | <code>state-commitments/prefix-proofs/prefix_proofs.go</code> (other)<br><code>state-commitments/history/commitments.go</code> (other)<br><code>challenge-manager/challenge-tree/path_timer.go</code> (other) |
| <a href="https://github.com/OffchainLabs/bold/commit/e422f9cbd5986dd05ecccbcaaa6d5ddb0a3d3973"><code>e422f9cbd5986dd05ecccbcaaa6d5ddb0a3d3973</code></a> | June 27, 2023 | <code>contracts/src/rollup</code> (recursive directory) |

## Offchain Labs Security Council Elections Security Assessment Summary Report (August 2023)

- Report: [2023_08_09_trail_of_bits_security_council_elections.md](<reports/2023_08_09_trail_of_bits_security_council_elections.md>)
- Auditor: Trail of Bits
- Date: 2023-08-09
- Description: One-week Trail of Bits review of the Security Council election contracts (nominee and member election governors, member removal governor and SecurityCouncilManager) in the governance repository at two commits plus the PR #150 ordering changes. One Medium, one Low and three Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/a2b308f241991c71940672c71277429c79af47ee"><code>a2b308f241991c71940672c71277429c79af47ee</code></a> | July 22, 2023 | <code>src/security-council-mgmt</code> (recursive directory)<br><code>src/security-council-mgmt/factories</code> (recursive directory) |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/27e66586af4e56d9ced3d7f06c3bbeb2bb2e89ce"><code>27e66586af4e56d9ced3d7f06c3bbeb2bb2e89ce</code></a> | July 24, 2023 | <code>src/security-council-mgmt</code> (recursive directory)<br><code>src/security-council-mgmt/factories</code> (recursive directory) |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/f34fac19f4ca3b8813111ecce2a688a30d3a0e7f"><code>f34fac19f4ca3b8813111ecce2a688a30d3a0e7f</code></a> | July 27, 2023 | <code>src/security-council-mgmt</code> (recursive directory) |

## Offchain Labs Governance Actions Security Assessment Summary Report (August 2023)

- Report: [2023_08_21_trail_of_bits_governance_actions_summary_report.md](<reports/2023_08_21_trail_of_bits_governance_actions_summary_report.md>)
- Auditor: Trail of Bits
- Date: 2023-08-21
- Description: Two engineer-week review of miscellaneous governance action contracts (L1 pricing fix, new sweep receiver, L1 timelock scheduleBatch fix), small changes to the Security Council election contracts and their activation action, the ArbOS upgrade action contracts, and the Nitro contract changes between v1.0.2 and v1.0.3-beta.0. One Low and two Informational findings were reported.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/governance"><code>OffchainLabs/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/governance/commit/29358c27b0f58e26700dc99a9ae9ae8b206cdd51"><code>29358c27b0f58e26700dc99a9ae9ae8b206cdd51</code></a> | July 31, 2023 | <code>src/gov-action-contracts/AIPs/MiscAIP</code> (recursive directory)<br><code>src/L1ArbitrumTimelock.sol</code> |
| <a href="https://github.com/OffchainLabs/governance/commit/cc36c78f95beeb5d4a7de1500e812f2831c31452"><code>cc36c78f95beeb5d4a7de1500e812f2831c31452</code></a> | August 1, 2023 | <code>src/gov-action-contracts/AIPs/UpgradeArbOS</code> (recursive directory) |
| <a href="https://github.com/OffchainLabs/governance/commit/05acd8c80c4232cee70de8784754e51102d2e170"><code>05acd8c80c4232cee70de8784754e51102d2e170</code></a> | August 10, 2023 | <code>src/security-council-mgmt</code> (recursive directory)<br><code>src/gov-action-contracts/AIPs/SecurityCouncilMgmt</code> (recursive directory) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/compare/a68783436b5105a64f54efe5fbd55174704a7618...2ba206505edd15ad1e177392c454e89479959ca5"><code>a68783436b5105a64f54efe5fbd55174704a7618…2ba206505edd15ad1e177392c454e89479959ca5</code></a> (commit range) | May 10, 2023 – June 22, 2023 | <code>src</code> (recursive directory) |

## Arbitrum Security Council Election System (August 2023)

- Report: [2023_09_20_code4rena_security_council_election_system.md](<reports/2023_09_20_code4rena_security_council_election_system.md>)
- Auditor: Code4rena
- Date: 2023-09-20
- Description: Code4rena contest (3 to 10 August 2023) on the 20 Security Council election contracts of the governance repository frozen at one commit: governors, manager, factory, route builder, member sync and activation actions, and execution record. One High finding (signature replay in vote-by-signature) was reported, for which the sponsor named an unreviewed fix commit.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/c18de53820c505fc459f766c1b224810eaeaabc5"><code>c18de53820c505fc459f766c1b224810eaeaabc5</code></a> | August 1, 2023 | <code>src/security-council-mgmt/SecurityCouncilManager.sol</code><br><code>src/security-council-mgmt/governors/SecurityCouncilNomineeElectionGovernor.sol</code><br><code>src/security-council-mgmt/governors/modules/SecurityCouncilNomineeElectionGovernorCountingUpgradeable.sol</code><br><code>src/security-council-mgmt/governors/modules/SecurityCouncilNomineeElectionGovernorTiming.sol</code><br><code>src/security-council-mgmt/governors/SecurityCouncilMemberElectionGovernor.sol</code><br><code>src/security-council-mgmt/governors/modules/SecurityCouncilMemberElectionGovernorCountingUpgradeable.sol</code><br><code>src/security-council-mgmt/governors/SecurityCouncilMemberRemovalGovernor.sol</code><br><code>src/security-council-mgmt/governors/modules/ArbitrumGovernorVotesQuorumFractionUpgradeable.sol</code><br><code>src/security-council-mgmt/governors/modules/ElectionGovernor.sol</code><br><code>src/UpgradeExecRouteBuilder.sol</code><br><code>src/security-council-mgmt/SecurityCouncilMemberSyncAction.sol</code><br><code>src/security-council-mgmt/SecurityCouncilMgmtUtils.sol</code><br><code>src/security-council-mgmt/Common.sol</code><br><code>src/security-council-mgmt/factories/L2SecurityCouncilMgmtFactory.sol</code><br><code>src/gov-action-contracts/AIPs/SecurityCouncilMgmt/GovernanceChainSCMgmtActivationAction.sol</code><br><code>src/gov-action-contracts/AIPs/SecurityCouncilMgmt/L1SCMgmtActivationAction.sol</code><br><code>src/gov-action-contracts/AIPs/SecurityCouncilMgmt/NonGovernanceChainSCMgmtActivationAction.sol</code><br><code>src/gov-action-contracts/AIPs/SecurityCouncilMgmt/SecurityCouncilMgmtUpgradeLib.sol</code><br><code>src/gov-action-contracts/execution-record/KeyValueStore.sol</code><br><code>src/gov-action-contracts/execution-record/ActionExecutionRecord.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/40c7d528a35dd5e23883fd9d997c32e3ff34db79"><code>40c7d528a35dd5e23883fd9d997c32e3ff34db79</code></a> | August 14, 2023 | <code>src/security-council-mgmt/governors/SecurityCouncilNomineeElectionGovernor.sol</code> (explicitly not audited)<br><code>src/security-council-mgmt/governors/SecurityCouncilMemberElectionGovernor.sol</code> (explicitly not audited)<br><code>src/security-council-mgmt/governors/modules/ElectionGovernor.sol</code> (explicitly not audited) |

## Offchain Labs Security Council Elections Upgrade and Sequencer Settings Review (January 2024)

- Report: [2024-01-offchainarbitrum-securityreview.md](<reports/2024-01-offchainarbitrum-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-01-16
- Description: One-week review of two governance pull requests: the Security Council nominee election governor upgrade (PR #231) and the action contracts that update the sequencer inbox maximum time variation (PR #233). Three Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/5be7268ebb1d4553775f1407969486442aa31c62"><code>5be7268ebb1d4553775f1407969486442aa31c62</code></a> | December 29, 2023 | <code>src/gov-action-contracts/AIPs/NomineeGovernorV2UpgradeAction.sol</code><br><code>src/security-council-mgmt/governors/SecurityCouncilNomineeElectionGovernor.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/242bc721cdacaee5affb008e3e1300c6143ba89e"><code>242bc721cdacaee5affb008e3e1300c6143ba89e</code></a> | January 2, 2024 | <code>src/gov-action-contracts/AIPs/SetSeqMaxTimeVariation/AIPSetSequencerInboxMaxTimeVariationArbOneAction.sol</code><br><code>src/gov-action-contracts/AIPs/SetSeqMaxTimeVariation/AIPSetSequencerInboxMaxTimeVariationNovaAction.sol</code><br><code>src/gov-action-contracts/sequencer/SetSequencerInboxMaxTimeVariationAction.sol</code> |

## Offchain Labs ArbOS 20 Security Assessment Summary Report (February 2024)

- Report: [2024-02-offchainlabsarbos-securityreview.md](<reports/2024-02-offchainlabsarbos-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-02-13
- Description: Two-week Trail of Bits review of the ArbOS 20 (EIP-4844) upgrade covering the Nitro node changes since consensus-v11, the nitro-contracts changes from six pull requests, and the three AIP-4844 governance action contracts. One High consensus finding (TOB-ARBOS20-2, a missing ArbOS 20 gate in the precompiles) was found in week 1 and its fix was reviewed in week 2.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/ab13ede45ce77cc7a08ef958ee7bfe0f2602590c"><code>ab13ede45ce77cc7a08ef958ee7bfe0f2602590c</code></a> | January 30, 2024 | <code>precompiles/precompile.go</code> (other)<br><code>arbitrator/prover/src/machine.rs</code> (other)<br><code>execution/gethexec/sequencer.go</code> (other)<br><code>execution/gethexec/tx_pre_checker.go</code> (other)<br><code>arbos/parse_l2.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/cf2eadfcc1039eca9594c4f71477a50f550d7749"><code>cf2eadfcc1039eca9594c4f71477a50f550d7749</code></a> | February 2, 2024 | <code>precompiles/precompile.go</code> (other)<br><code>arbitrator/prover/src/machine.rs</code> (other)<br><code>execution/gethexec/sequencer.go</code> (other)<br><code>execution/gethexec/tx_pre_checker.go</code> (other)<br><code>arbos/parse_l2.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/5ebb128a8fe6053d618ab2081d7c7ccfc68a35c4"><code>5ebb128a8fe6053d618ab2081d7c7ccfc68a35c4</code></a> | February 9, 2024 | <code>src/bridge/IBridge.sol</code><br><code>src/bridge/ISequencerInbox.sol</code><br><code>src/bridge/SequencerInbox.sol</code><br><code>src/challenge/ChallengeManager.sol</code><br><code>src/libraries/Error.sol</code><br><code>src/libraries/GasRefundEnabled.sol</code><br><code>src/libraries/IGasRefunder.sol</code><br><code>src/libraries/IReader4844.sol</code><br><code>src/osp/OneStepProver0.sol</code><br><code>src/osp/OneStepProverHostIo.sol</code><br><code>src/rollup/BridgeCreator.sol</code><br><code>src/rollup/RollupCreator.sol</code><br><code>src/rollup/ValidatorWallet.sol</code><br><code>yul/Reader4844.yul</code> |

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/50027863bb14f20b39686329a2d1d7c40df9f10b"><code>50027863bb14f20b39686329a2d1d7c40df9f10b</code></a> | January 25, 2024 | <code>src/gov-action-contracts/AIPs/AIP4844/AIP4844Action.sol</code><br><code>src/gov-action-contracts/AIPs/AIP4844/SetArbOS20VersionAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIP4844/SetBatchPosterManager.sol</code> |

## Offchain Labs L1-L3 Teleporter Security Assessment Summary Report (March 2024)

- Report: [2024-04-offchain-l1-l3-teleporter-securityreview.md](<reports/2024-04-offchain-l1-l3-teleporter-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-03-18
- Description: One-week review of the L1-L3 Teleporter contracts, which transfer ERC20 tokens from Ethereum to Orbit chains through Arbitrum, focused on theft or trapping of funds and incorrect fees. Five Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/l1-l3-teleport-contracts"><code>OffchainLabs/l1-l3-teleport-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/l1-l3-teleport-contracts/commit/6a764526843965ace519c6e066fc8d90e9d43fbe"><code>6a764526843965ace519c6e066fc8d90e9d43fbe</code></a> | February 9, 2024 | <code>contracts</code> (recursive directory) |

## Code Assessment of the Fund Distribution Smart Contracts (March 2024)

- Report: [2024_03_20_chainsecurity_offchain_fund_distribution_nova_fee_router.md](<reports/2024_03_20_chainsecurity_offchain_fund_distribution_nova_fee_router.md>)
- Auditor: ChainSecurity
- Date: 2024-03-20
- Description: ChainSecurity assessment of the Offchain Labs fee router contracts (ChildToParentRewardRouter, ParentToChildRewardRouter, DistributionInterval) that route funds from Nova and Orbit chains to the Arbitrum DAO treasury, at an initial and a final version. Only two Informational findings were reported and both were corrected.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/fund-distribution-contracts"><code>OffchainLabs/fund-distribution-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/fund-distribution-contracts/commit/5d945cf8d2d100928117e1b523257ebd7146fef1"><code>5d945cf8d2d100928117e1b523257ebd7146fef1</code></a> | March 1, 2024 | <code>src/FeeRouter/ChildToParentRewardRouter.sol</code><br><code>src/FeeRouter/DistributionInterval.sol</code><br><code>src/FeeRouter/ParentToChildRewardRouter.sol</code> |
| <a href="https://github.com/OffchainLabs/fund-distribution-contracts/commit/61f4f60384e2ecba8250287dfb2778ce30bd82b0"><code>61f4f60384e2ecba8250287dfb2778ce30bd82b0</code></a> | March 19, 2024 | <code>src/FeeRouter/ChildToParentRewardRouter.sol</code><br><code>src/FeeRouter/DistributionInterval.sol</code><br><code>src/FeeRouter/ParentToChildRewardRouter.sol</code> |

## Offchain Labs BOLD and Delay Buffer Security Assessment (Summary Report)

- Report: [2024-04-offchainbold-securityreview.md](<reports/2024-04-offchainbold-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-05-02
- Description: Review of the updates to the BOLD challenge protocol contracts (multiple big-step levels, per-level mini stakes, bottom-up edge timers), the new assertion staking pool contract, and the sequencer inbox delay buffer feature of nitro-contracts PR #160. One Low and five Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/bold"><code>OffchainLabs/bold</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/bold/commit/c4e068b568ff662f49ed191c5c3188ea7b6138b2"><code>c4e068b568ff662f49ed191c5c3188ea7b6138b2</code></a> | April 5, 2024 | <code>contracts/src/challengeV2</code> (recursive directory)<br><code>contracts/src/rollup</code> (recursive directory)<br><code>contracts/src/assertionStakingPool/AssertionStakingPool.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/3f8e71106a5be82f6a9ab033165a0cb8ae7e51aa"><code>3f8e71106a5be82f6a9ab033165a0cb8ae7e51aa</code></a> | April 16, 2024 | <code>src/bridge/AbsInbox.sol</code><br><code>src/bridge/DelayBuffer.sol</code><br><code>src/bridge/DelayBufferTypes.sol</code><br><code>src/bridge/IInboxBase.sol</code><br><code>src/bridge/ISequencerInbox.sol</code><br><code>src/bridge/Messages.sol</code><br><code>src/bridge/SequencerInbox.sol</code><br><code>src/libraries/Error.sol</code><br><code>src/rollup/BridgeCreator.sol</code><br><code>src/rollup/Config.sol</code><br><code>src/rollup/RollupCreator.sol</code> |

## Arbitrum Stylus Security Assessment

- Report: [2024-05-offchain-arbitrumstylus-securityreview.md](<reports/2024-05-offchain-arbitrumstylus-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-06-10
- Description: 47 engineer-week review of Arbitrum Stylus: the WASM VM, program activation, the native, JIT and prover execution modes, host I/O, the memory model and co-threads in the arbitrator and ArbOS, plus a limited review of the one-step-proof and cache manager contracts, the Wasmer fork modifications and the Stylus go-ethereum changes. Two High findings (TOB-STYLUS-24, TOB-STYLUS-34) were reported; most upstream Wasmer code and the Stylus SDK were out of scope.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/stylus"><code>OffchainLabs/stylus</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/stylus/commit/fc0a69d9a9e9fecfa7ae7ed028d16fc84b4ee62a"><code>fc0a69d9a9e9fecfa7ae7ed028d16fc84b4ee62a</code></a> | September 14, 2023 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbitrator/langs/rust</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/langs/c</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/stylus/commit/0509a98f4ec88d34b4ae2d65ec74ed490a414388"><code>0509a98f4ec88d34b4ae2d65ec74ed490a414388</code></a> | October 16, 2023 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbitrator/langs/rust</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/langs/c</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/stylus/commit/3d3cc662da5ed9124c3195f08f913216412e3f0c"><code>3d3cc662da5ed9124c3195f08f913216412e3f0c</code></a> | December 14, 2023 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbitrator/langs/rust</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/langs/c</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/stylus/commit/233660e55f05bc0e2dca8cd18b460180624876a5"><code>233660e55f05bc0e2dca8cd18b460180624876a5</code></a> | January 11, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbitrator/langs/rust</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/langs/c</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/stylus/commit/1d507c37afa113a8329297be18844780ab515f67"><code>1d507c37afa113a8329297be18844780ab515f67</code></a> | January 13, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbitrator/langs/rust</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/langs/c</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/stylus/commit/4d47f3cfb3feb257c503b87a30ec583aa23fa6d0"><code>4d47f3cfb3feb257c503b87a30ec583aa23fa6d0</code></a> | March 8, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbitrator/langs/rust</code> (recursive directory) (other) (explicitly not audited)<br><code>arbitrator/langs/c</code> (recursive directory) (other) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/stylus/commit/1184535295ded992cf4fd4a29b05c1065e1d61f8"><code>1184535295ded992cf4fd4a29b05c1065e1d61f8</code></a> | March 12, 2024 | <code>arbitrator</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/35aeb1742ae7cdb025efb71a871b692f0675a2da"><code>35aeb1742ae7cdb025efb71a871b692f0675a2da</code></a> | March 14, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/1e48f0383d4b2bebda3686d543bb8ab0d100c58e"><code>1e48f0383d4b2bebda3686d543bb8ab0d100c58e</code></a> | March 21, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/2a1ff21fd4257c2a3e044e81ddd6a8ce39b7bbdc"><code>2a1ff21fd4257c2a3e044e81ddd6a8ce39b7bbdc</code></a> | March 26, 2024 | <code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/377c89cac7260d57e5febb1d610fbf1f5e4ef698"><code>377c89cac7260d57e5febb1d610fbf1f5e4ef698</code></a> | March 28, 2024 | <code>arbos/programs</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/800ffc3f35b9cd11c68f11b38d433e991c6ef77d"><code>800ffc3f35b9cd11c68f11b38d433e991c6ef77d</code></a> | March 29, 2024 | <code>arbitrator</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/92a25ce1b44f3ca727d93fda6b4ef5b76892b7cb"><code>92a25ce1b44f3ca727d93fda6b4ef5b76892b7cb</code></a> | April 4, 2024 | <code>arbitrator</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/c07f375dbf8e612124c590c29c7b8e5db31fa6b0"><code>c07f375dbf8e612124c590c29c7b8e5db31fa6b0</code></a> | April 12, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/a57ba66c79afdd37d3f18ad52bb99a7c0b074c87"><code>a57ba66c79afdd37d3f18ad52bb99a7c0b074c87</code></a> | April 12, 2024 | <code>arbitrator</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/f368397152d27116ace200a4ac5d64b2c1ae4e14"><code>f368397152d27116ace200a4ac5d64b2c1ae4e14</code></a> | April 15, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/113a50147c04b696ca42e71d6f159e8df8ec3397"><code>113a50147c04b696ca42e71d6f159e8df8ec3397</code></a> | April 15, 2024 | <code>arbitrator</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/b41bbdfc43986b2aa23d8c4ff3178d1d5d292ffc"><code>b41bbdfc43986b2aa23d8c4ff3178d1d5d292ffc</code></a> | April 16, 2024 | <code>arbitrator</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/0f5d87534e1372aa2095f636fc28a09115b9d09b"><code>0f5d87534e1372aa2095f636fc28a09115b9d09b</code></a> | May 2, 2024 | <code>arbitrator</code> (recursive directory) (other)<br><code>arbos/programs</code> (recursive directory) (other)<br><code>precompiles/ArbWasm.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other) |
| <a href="https://github.com/OffchainLabs/stylus/commit/19739210dc74bd69594e32dff492046d37b853e8"><code>19739210dc74bd69594e32dff492046d37b853e8</code></a> | May 3, 2024 | <code>arbitrator</code> (recursive directory) (other) |

### Repository: <a href="https://github.com/OffchainLabs/stylus-contracts"><code>OffchainLabs/stylus-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/stylus-contracts/commit/bb98714f2deb1ea3d20b898531fef0de28ecd622"><code>bb98714f2deb1ea3d20b898531fef0de28ecd622</code></a> | December 13, 2023 | <code>src/osp</code> (recursive directory)<br><code>src/state</code> (recursive directory) |
| <a href="https://github.com/OffchainLabs/stylus-contracts/commit/1e64e2ad4aeb5b4f37476f6df5843d336cf3b9aa"><code>1e64e2ad4aeb5b4f37476f6df5843d336cf3b9aa</code></a> | April 17, 2024 | <code>src/chain/CacheManager.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/wasmer"><code>OffchainLabs/wasmer</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/wasmer/commit/80125b5627040db0b0ec4b94ba687e1f7a491f0c"><code>80125b5627040db0b0ec4b94ba687e1f7a491f0c</code></a> | August 14, 2023 | <code>lib/types/src/vmoffsets.rs</code> (other)<br><code>lib/vm/src/libcalls.rs</code> (other)<br><code>lib/vm/src/vmcontext.rs</code> (other)<br><code>lib/vm/src/trap/traphandlers.rs</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/stylus-geth"><code>OffchainLabs/stylus-geth</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/stylus-geth/commit/27113b8c17690a445e8d66b5988d5e34b42a574f"><code>27113b8c17690a445e8d66b5988d5e34b42a574f</code></a> | September 14, 2023 | <code>core/vm/operations_acl_arbitrum.go</code> (other)<br><code>core/state/statedb_arbitrum.go</code> (other) |
| <a href="https://github.com/OffchainLabs/stylus-geth/commit/991e082187b708436123cd46cef846e6cb08d8a2"><code>991e082187b708436123cd46cef846e6cb08d8a2</code></a> | October 16, 2023 | <code>core/vm/operations_acl_arbitrum.go</code> (other)<br><code>core/state/statedb_arbitrum.go</code> (other) |

## Arbitrum BoLD Findings and Analysis Report (May 2024)

- Report: [2024_06_17_code4rena_security_audit_bold.md](<reports/2024_06_17_code4rena_security_audit_bold.md>)
- Auditor: Code4rena
- Date: 2024-06-17
- Description: Code4rena contest (May 10-27, 2024) on the BoLD dispute protocol contracts (challenge manager and libraries, rollup logic, BOLD upgrade action, staking pools, sequencer inbox delay buffer) at one commit of the contest repository, whose scope files list 39 files in scope and 130 out of scope. Two High and two Medium findings were reported, with sponsor-named fix pull requests in the bold repository that the contest did not review.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/code-423n4/2024-05-arbitrum-foundation"><code>code-423n4/2024-05-arbitrum-foundation</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/code-423n4/2024-05-arbitrum-foundation/commit/6f861c85b281a29f04daacfe17a2099d7dad5f8f"><code>6f861c85b281a29f04daacfe17a2099d7dad5f8f</code></a> | May 11, 2024 | <code>src/libraries/Error.sol</code><br><code>src/challengeV2/IAssertionChain.sol</code><br><code>src/challengeV2/EdgeChallengeManager.sol</code><br><code>src/bridge/SequencerInbox.sol</code><br><code>src/bridge/ISequencerInbox.sol</code><br><code>src/bridge/DelayBufferTypes.sol</code><br><code>src/bridge/DelayBuffer.sol</code><br><code>src/assertionStakingPool/StakingPoolCreatorUtils.sol</code><br><code>src/assertionStakingPool/EdgeStakingPoolCreator.sol</code><br><code>src/assertionStakingPool/EdgeStakingPool.sol</code><br><code>src/assertionStakingPool/AssertionStakingPoolCreator.sol</code><br><code>src/assertionStakingPool/AssertionStakingPool.sol</code><br><code>src/assertionStakingPool/AbsBoldStakingPool.sol</code><br><code>src/rollup/RollupUserLogic.sol</code><br><code>src/rollup/RollupProxy.sol</code><br><code>src/rollup/RollupLib.sol</code><br><code>src/rollup/RollupCreator.sol</code><br><code>src/rollup/RollupCore.sol</code><br><code>src/rollup/RollupAdminLogic.sol</code><br><code>src/rollup/IRollupLogic.sol</code><br><code>src/rollup/IRollupCore.sol</code><br><code>src/rollup/IRollupAdmin.sol</code><br><code>src/rollup/Config.sol</code><br><code>src/rollup/BridgeCreator.sol</code><br><code>src/rollup/BOLDUpgradeAction.sol</code><br><code>src/rollup/AssertionState.sol</code><br><code>src/rollup/Assertion.sol</code><br><code>src/challengeV2/libraries/UintUtilsLib.sol</code><br><code>src/challengeV2/libraries/MerkleTreeLib.sol</code><br><code>src/challengeV2/libraries/Enums.sol</code><br><code>src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code><br><code>src/challengeV2/libraries/ChallengeErrors.sol</code><br><code>src/challengeV2/libraries/ChallengeEdgeLib.sol</code><br><code>src/challengeV2/libraries/ArrayUtilsLib.sol</code><br><code>src/assertionStakingPool/interfaces/IEdgeStakingPoolCreator.sol</code><br><code>src/assertionStakingPool/interfaces/IEdgeStakingPool.sol</code><br><code>src/assertionStakingPool/interfaces/IAssertionStakingPoolCreator.sol</code><br><code>src/assertionStakingPool/interfaces/IAssertionStakingPool.sol</code><br><code>src/assertionStakingPool/interfaces/IAbsBoldStakingPool.sol</code><br><code>src/bridge/IEthBridge.sol</code> (explicitly not audited)<br><code>src/state/Value.sol</code> (explicitly not audited)<br><code>test/foundry/DelayBuffer.t.sol</code> (explicitly not audited)<br><code>src/osp/OneStepProver0.sol</code> (explicitly not audited)<br><code>test/foundry/Inbox.t.sol</code> (explicitly not audited)<br><code>src/bridge/IERC20Inbox.sol</code> (explicitly not audited)<br><code>src/bridge/ERC20Inbox.sol</code> (explicitly not audited)<br><code>src/mocks/SimpleProxy.sol</code> (explicitly not audited)<br><code>src/mocks/UpgradeExecutorMock.sol</code> (explicitly not audited)<br><code>test/foundry/SequencerInbox.t.sol</code> (explicitly not audited)<br><code>src/state/GlobalState.sol</code> (explicitly not audited)<br><code>src/osp/OneStepProverHostIo.sol</code> (explicitly not audited)<br><code>src/test-helpers/ValueArrayTester.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbSys.sol</code> (explicitly not audited)<br><code>test/stakingPool/EdgeStakingPool.t.sol</code> (explicitly not audited)<br><code>src/libraries/IReader4844.sol</code> (explicitly not audited)<br><code>src/mocks/MerkleTreeAccess.sol</code> (explicitly not audited)<br><code>src/mocks/TestWETH9.sol</code> (explicitly not audited)<br><code>src/test-helpers/BridgeTester.sol</code> (explicitly not audited)<br><code>src/mocks/SimpleOneStepProofEntry.sol</code> (explicitly not audited)<br><code>src/test-helpers/MessageTester.sol</code> (explicitly not audited)<br><code>src/rollup/ERC20RollupEventInbox.sol</code> (explicitly not audited)<br><code>src/mocks/SequencerInboxBlobMock.sol</code> (explicitly not audited)<br><code>src/libraries/CryptographyPrimitives.sol</code> (explicitly not audited)<br><code>src/bridge/Outbox.sol</code> (explicitly not audited)<br><code>src/bridge/AbsBridge.sol</code> (explicitly not audited)<br><code>test/challengeV2/EdgeChallengeManager.t.sol</code> (explicitly not audited)<br><code>src/state/Machine.sol</code> (explicitly not audited)<br><code>src/bridge/AbsInbox.sol</code> (explicitly not audited)<br><code>src/mocks/ProxyAdminForBinding.sol</code> (explicitly not audited)<br><code>src/bridge/IOwnable.sol</code> (explicitly not audited)<br><code>src/state/ValueStack.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbOwner.sol</code> (explicitly not audited)<br><code>src/state/ModuleMemory.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbosActs.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbAddressTable.sol</code> (explicitly not audited)<br><code>src/test-helpers/InterfaceCompatibilityTester.sol</code> (explicitly not audited)<br><code>test/challengeV2/UintUtilsLib.t.sol</code> (explicitly not audited)<br><code>src/state/MerkleProof.sol</code> (explicitly not audited)<br><code>src/libraries/MessageTypes.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbOwnerPublic.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbBLS.sol</code> (explicitly not audited)<br><code>src/test-helpers/RollupMock.sol</code> (explicitly not audited)<br><code>src/libraries/DelegateCallAware.sol</code> (explicitly not audited)<br><code>test/challengeV2/ArrayUtilsLib.t.sol</code> (explicitly not audited)<br><code>test/challengeV2/StateTools.sol</code> (explicitly not audited)<br><code>test/foundry/Bridge.t.sol</code> (explicitly not audited)<br><code>src/state/Instructions.sol</code> (explicitly not audited)<br><code>src/bridge/GasRefunder.sol</code> (explicitly not audited)<br><code>src/osp/IOneStepProofEntry.sol</code> (explicitly not audited)<br><code>src/test-helpers/EthVault.sol</code> (explicitly not audited)<br><code>src/test-helpers/CryptographyPrimitivesTester.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbWasm.sol</code> (explicitly not audited)<br><code>src/osp/IOneStepProver.sol</code> (explicitly not audited)<br><code>src/rollup/ValidatorWalletCreator.sol</code> (explicitly not audited)<br><code>test/foundry/ERC20Bridge.t.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbosTest.sol</code> (explicitly not audited)<br><code>test/foundry/ERC20Inbox.t.sol</code> (explicitly not audited)<br><code>src/osp/OneStepProverMath.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbFunctionTable.sol</code> (explicitly not audited)<br><code>src/rollup/DeployHelper.sol</code> (explicitly not audited)<br><code>test/challengeV2/ChallengeEdgeLib.t.sol</code> (explicitly not audited)<br><code>src/osp/OneStepProofEntry.sol</code> (explicitly not audited)<br><code>src/state/Module.sol</code> (explicitly not audited)<br><code>src/libraries/UUPSNotUpgradeable.sol</code> (explicitly not audited)<br><code>test/foundry/AbsOutbox.t.sol</code> (explicitly not audited)<br><code>test/stakingPool/AbsBoldStakingPool.t.sol</code> (explicitly not audited)<br><code>src/rollup/ValidatorWallet.sol</code> (explicitly not audited)<br><code>src/bridge/AbsOutbox.sol</code> (explicitly not audited)<br><code>src/libraries/AddressAliasHelper.sol</code> (explicitly not audited)<br><code>src/mocks/BridgeStub.sol</code> (explicitly not audited)<br><code>src/bridge/IInboxBase.sol</code> (explicitly not audited)<br><code>src/rollup/IRollupEventInbox.sol</code> (explicitly not audited)<br><code>src/bridge/ERC20Outbox.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbRetryableTx.sol</code> (explicitly not audited)<br><code>test/foundry/AbsInbox.t.sol</code> (explicitly not audited)<br><code>test/foundry/ERC20Outbox.t.sol</code> (explicitly not audited)<br><code>test/Rollup.t.sol</code> (explicitly not audited)<br><code>src/mocks/SequencerInboxStub.sol</code> (explicitly not audited)<br><code>test/challengeV2/Utils.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbInfo.sol</code> (explicitly not audited)<br><code>src/bridge/ERC20Bridge.sol</code> (explicitly not audited)<br><code>src/bridge/IDelayedMessageProvider.sol</code> (explicitly not audited)<br><code>src/rollup/ValidatorUtils.sol</code> (explicitly not audited)<br><code>src/state/PcArray.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbDebug.sol</code> (explicitly not audited)<br><code>src/libraries/GasRefundEnabled.sol</code> (explicitly not audited)<br><code>src/rollup/RollupEventInbox.sol</code> (explicitly not audited)<br><code>src/rollup/AbsRollupEventInbox.sol</code> (explicitly not audited)<br><code>src/node-interface/NodeInterface.sol</code> (explicitly not audited)<br><code>test/foundry/BridgeCreator.t.sol</code> (explicitly not audited)<br><code>test/ERC20Mock.sol</code> (explicitly not audited)<br><code>src/state/ModuleMemoryCompact.sol</code> (explicitly not audited)<br><code>src/osp/OneStepProverMemory.sol</code> (explicitly not audited)<br><code>test/MockAssertionChain.sol</code> (explicitly not audited)<br><code>src/libraries/AdminFallbackProxy.sol</code> (explicitly not audited)<br><code>src/osp/HashProofHelper.sol</code> (explicitly not audited)<br><code>src/libraries/Constants.sol</code> (explicitly not audited)<br><code>src/libraries/DoubleLogicUUPSUpgradeable.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbAggregator.sol</code> (explicitly not audited)<br><code>src/bridge/Inbox.sol</code> (explicitly not audited)<br><code>src/mocks/InboxStub.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbStatistics.sol</code> (explicitly not audited)<br><code>test/stakingPool/AssertionStakingPool.t.sol</code> (explicitly not audited)<br><code>src/mocks/MockRollupEventInbox.sol</code> (explicitly not audited)<br><code>src/test-helpers/TestToken.sol</code> (explicitly not audited)<br><code>src/state/MultiStack.sol</code> (explicitly not audited)<br><code>src/bridge/IERC20Bridge.sol</code> (explicitly not audited)<br><code>test/challengeV2/EdgeChallengeManagerLib.t.sol</code> (explicitly not audited)<br><code>src/bridge/IBridge.sol</code> (explicitly not audited)<br><code>src/libraries/IGasRefunder.sol</code> (explicitly not audited)<br><code>src/mocks/Simple.sol</code> (explicitly not audited)<br><code>src/bridge/IOutbox.sol</code> (explicitly not audited)<br><code>src/state/ValueArray.sol</code> (explicitly not audited)<br><code>test/challengeV2/MerkleTreeLib.t.sol</code> (explicitly not audited)<br><code>src/libraries/ArbitrumChecker.sol</code> (explicitly not audited)<br><code>src/state/StackFrame.sol</code> (explicitly not audited)<br><code>src/bridge/IInbox.sol</code> (explicitly not audited)<br><code>test/foundry/Outbox.t.sol</code> (explicitly not audited)<br><code>src/bridge/Bridge.sol</code> (explicitly not audited)<br><code>src/bridge/Messages.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbGasInfo.sol</code> (explicitly not audited)<br><code>src/test-helpers/OutboxWithoutOptTester.sol</code> (explicitly not audited)<br><code>src/libraries/MerkleLib.sol</code> (explicitly not audited)<br><code>src/node-interface/NodeInterfaceDebug.sol</code> (explicitly not audited)<br><code>test/foundry/AbsBridge.t.sol</code> (explicitly not audited)<br><code>test/foundry/util/TestUtil.sol</code> (explicitly not audited)<br><code>src/state/Deserialize.sol</code> (explicitly not audited)<br><code>src/precompiles/ArbWasmCache.sol</code> (explicitly not audited)<br><code>src/mocks/BridgeUnproxied.sol</code> (explicitly not audited) |

### Repository: <a href="https://github.com/OffchainLabs/bold"><code>OffchainLabs/bold</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/bold/commit/c50a27e9943e5e6fe074e2d88ac553ed219c5b13"><code>c50a27e9943e5e6fe074e2d88ac553ed219c5b13</code></a> | June 3, 2024 | <code>contracts/src/rollup/RollupAdminLogic.sol</code> (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/bold/commit/4e1d401ba5db398213a0a975e3e963f712743da5"><code>4e1d401ba5db398213a0a975e3e963f712743da5</code></a> | June 3, 2024 | <code>contracts/src/rollup/BOLDUpgradeAction.sol</code> (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/bold/commit/50cf6de1697def69e8b78bdff219fc80661d358d"><code>50cf6de1697def69e8b78bdff219fc80661d358d</code></a> | June 4, 2024 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> (explicitly not audited) |

## Offchain Labs ArbOS 30 Nitro Upgrade Security Assessment (May 2024)

- Report: [2024-04-offchain-arbos-30-nitro-upgrade-securityreview.md](<reports/2024-04-offchain-arbos-30-nitro-upgrade-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-07-26
- Description: Six engineer-week review of the ArbOS 30 upgrade: the changes to 20 state-transition files in nitro between consensus-v20 and the ArbOS 30 commit, the go-ethereum fork upgrade diff, the ArbOS 30 and Nova fee routing governance actions, and three nitro-contracts pull requests. Stylus itself was not reviewed; one Medium and four Informational findings were reported.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/compare/cf2eadfcc1039eca9594c4f71477a50f550d7749...b8a9479f77aa358d53e10e2944257a8483ff64a8"><code>cf2eadfcc1039eca9594c4f71477a50f550d7749…b8a9479f77aa358d53e10e2944257a8483ff64a8</code></a> (commit range) | February 2, 2024 – May 7, 2024 | <code>arbos/arbosState/arbosstate.go</code> (other)<br><code>arbos/arbosState/initialize.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/l1pricing/l1PricingOldVersions.go</code> (other)<br><code>arbos/l1pricing/l1pricing.go</code> (other)<br><code>arbos/retryables/retryable.go</code> (other)<br><code>arbos/tx_processor.go</code> (other)<br><code>arbos/util/tracing.go</code> (other)<br><code>arbos/util/transfer.go</code> (other)<br><code>arbstate/das_reader.go</code> (other)<br><code>arbstate/inbox.go</code> (other)<br><code>arbutil/wait_for_l1.go</code> (other)<br><code>cmd/replay/main.go</code> (other)<br><code>gethhook/geth-hook.go</code> (other)<br><code>precompiles/ArbGasInfo.go</code> (other)<br><code>precompiles/ArbInfo.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>precompiles/precompile.go</code> (other)<br><code>util/arbmath/bips.go</code> (other)<br><code>util/blobs/blobs.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/b8a9479f77aa358d53e10e2944257a8483ff64a8"><code>b8a9479f77aa358d53e10e2944257a8483ff64a8</code></a> | May 7, 2024 | <code>util/arbmath/math.go</code> (other)<br><code>wavmio/raw.go</code> (other)<br><code>arbitrator/wasm-libraries/host-io/src/lib.rs</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/1acd9c64ac5804729475ef60aa578b4ec52fa0e6"><code>1acd9c64ac5804729475ef60aa578b4ec52fa0e6</code></a> | January 28, 2024 | <code>core/rawdb/databases_64bit.go</code> (other)<br><code>crypto/blake2b/blake2b_f_fuzz.go</code> (other)<br><code>log/doc.go</code> (other)<br><code>log/syslog.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/compare/1acd9c64ac5804729475ef60aa578b4ec52fa0e6...92b91d3fac58e7aed688f685aa8d27665f4cd47c"><code>1acd9c64ac5804729475ef60aa578b4ec52fa0e6…92b91d3fac58e7aed688f685aa8d27665f4cd47c</code></a> (commit range) | January 28, 2024 – May 2, 2024 | <code>accounts/abi/abi.go</code> (other)<br><code>accounts/abi/argument.go</code> (other)<br><code>accounts/abi/bind/auth.go</code> (other)<br><code>accounts/abi/bind/backend.go</code> (other)<br><code>accounts/abi/bind/base.go</code> (other)<br><code>accounts/abi/bind/bind.go</code> (other)<br><code>accounts/abi/error.go</code> (other)<br><code>accounts/abi/method.go</code> (other)<br><code>accounts/abi/pack.go</code> (other)<br><code>accounts/abi/reflect.go</code> (other)<br><code>accounts/abi/topics.go</code> (other)<br><code>accounts/keystore/passphrase.go</code> (other)<br><code>accounts/keystore/watch.go</code> (other)<br><code>accounts/manager.go</code> (other)<br><code>common/big.go</code> (other)<br><code>common/hexutil/json.go</code> (other)<br><code>common/types.go</code> (other)<br><code>consensus/misc/dao.go</code> (other)<br><code>core/arbitrum_hooks.go</code> (other)<br><code>core/blockchain.go</code> (other)<br><code>core/blockchain_arbitrum.go</code> (other)<br><code>core/blockchain_reader.go</code> (other)<br><code>core/chain_makers.go</code> (other)<br><code>core/error.go</code> (other)<br><code>core/evm.go</code> (other)<br><code>core/genesis.go</code> (other)<br><code>core/rawdb/accessors_chain.go</code> (other)<br><code>core/rawdb/accessors_trie.go</code> (other)<br><code>core/rawdb/ancient_scheme.go</code> (other)<br><code>core/rawdb/ancient_utils.go</code> (other)<br><code>core/rawdb/chain_freezer.go</code> (other)<br><code>core/rawdb/chain_iterator.go</code> (other)<br><code>core/rawdb/database.go</code> (other)<br><code>core/rawdb/freezer_batch.go</code> (other)<br><code>core/rawdb/freezer_resettable.go</code> (other)<br><code>core/rawdb/freezer_table.go</code> (other)<br><code>core/rawdb/freezer_utils.go</code> (other)<br><code>core/rawdb/schema.go</code> (other)<br><code>core/state/database.go</code> (other)<br><code>core/state/dump.go</code> (other)<br><code>core/state/iterator.go</code> (other)<br><code>core/state/journal.go</code> (other)<br><code>core/state/snapshot/conversion.go</code> (other)<br><code>core/state/snapshot/difflayer.go</code> (other)<br><code>core/state/snapshot/disklayer.go</code> (other)<br><code>core/state/snapshot/generate.go</code> (other)<br><code>core/state/snapshot/snapshot.go</code> (other)<br><code>core/state/state_object.go</code> (other)<br><code>core/state/statedb.go</code> (other)<br><code>core/state/statedb_arbitrum.go</code> (other)<br><code>core/state/trie_prefetcher.go</code> (other)<br><code>core/state_processor.go</code> (other)<br><code>core/state_transition.go</code> (other)<br><code>core/types/arbitrum_legacy_tx.go</code> (other)<br><code>core/types/gen_account_rlp.go</code> (other)<br><code>core/types/hashes.go</code> (other)<br><code>core/types/state_account.go</code> (other)<br><code>core/types/transaction.go</code> (other)<br><code>core/types/transaction_marshalling.go</code> (other)<br><code>core/types/tx_blob.go</code> (other)<br><code>core/vm/contract.go</code> (other)<br><code>core/vm/contracts.go</code> (other)<br><code>core/vm/contracts_arbitrum.go</code> (other)<br><code>core/vm/eips.go</code> (other)<br><code>core/vm/evm.go</code> (other)<br><code>core/vm/instructions.go</code> (other)<br><code>core/vm/interface.go</code> (other)<br><code>core/vm/jump_table.go</code> (other)<br><code>core/vm/opcodes.go</code> (other)<br><code>core/vm/operations_acl.go</code> (other)<br><code>crypto/kzg4844/kzg4844.go</code> (other)<br><code>ethdb/memorydb/memorydb.go</code> (other)<br><code>ethdb/pebble/pebble.go</code> (other)<br><code>event/subscription.go</code> (other)<br><code>log/format.go</code> (other)<br><code>log/handler.go</code> (other)<br><code>log/handler_glog.go</code> (other)<br><code>log/logger.go</code> (other)<br><code>log/root.go</code> (other)<br><code>metrics/disk_nop.go</code> (other)<br><code>metrics/timer.go</code> (other)<br><code>params/bootnodes.go</code> (other)<br><code>params/config.go</code> (other)<br><code>params/protocol_params.go</code> (other)<br><code>params/version.go</code> (other)<br><code>rpc/json.go</code> (other)<br><code>rpc/metrics.go</code> (other)<br><code>rpc/service.go</code> (other)<br><code>rpc/subscription.go</code> (other)<br><code>rpc/types.go</code> (other)<br><code>signer/core/apitypes/types.go</code> (other)<br><code>trie/database.go</code> (other)<br><code>trie/hasher.go</code> (other)<br><code>trie/iterator.go</code> (other)<br><code>trie/proof.go</code> (other)<br><code>trie/stacktrie.go</code> (other)<br><code>trie/sync.go</code> (other)<br><code>trie/triedb/hashdb/database.go</code> (other)<br><code>trie/triedb/pathdb/database.go</code> (other)<br><code>trie/triedb/pathdb/disklayer.go</code> (other)<br><code>trie/triedb/pathdb/history.go</code> (other)<br><code>trie/trienode/node.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/92b91d3fac58e7aed688f685aa8d27665f4cd47c"><code>92b91d3fac58e7aed688f685aa8d27665f4cd47c</code></a> | May 2, 2024 | <code>core/txindexer.go</code> (other)<br><code>crypto/secp256r1/pubkey.go</code> (other)<br><code>crypto/secp256r1/verifier.go</code> (other)<br><code>ethdb/pebble/pebble_non64bit.go</code> (other)<br><code>params/forks/forks.go</code> (other)<br><code>trie/utils/verkle.go</code> (other)<br><code>trie/verkle.go</code> (other) |

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/be8a171dfd6e342de99e4f5394dc4c901eec4ad0"><code>be8a171dfd6e342de99e4f5394dc4c901eec4ad0</code></a> | May 3, 2024 | <code>src/gov-action-contracts/AIPs/AIPNovaFeeRoutingAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/2ccc8394190f57112448bc5e8ad4d1ebe6f3bcf2"><code>2ccc8394190f57112448bc5e8ad4d1ebe6f3bcf2</code></a> | June 17, 2024 | <code>src/gov-action-contracts/AIPs/AIPArbOS30/ArbOneAIPArbOS30AddWasmCacheManagerAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIPArbOS30/ArbOneAIPArbOS30UpgradeChallengeManagerAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIPArbOS30/NovaAIPArbOS30AddWasmCacheManagerAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIPArbOS30/NovaAIPArbOS30UpgradeChallengeManagerAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIPArbOS30/SetArbOS30VersionAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIPArbOS30/parent_contracts/AIPArbOS30AddWasmCacheManagerAction.sol</code><br><code>src/gov-action-contracts/AIPs/AIPArbOS30/parent_contracts/AIPArbOS30UpgradeChallengeManagerAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/78da6ad8dca593aaa7267a4b6521b95c629d4704"><code>78da6ad8dca593aaa7267a4b6521b95c629d4704</code></a> | July 9, 2024 | <code>src/gov-action-contracts/AIPs/AIPNovaFeeRoutingAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/163d7fa771ce2f7cf383ac43eaf11b23b23eb6d2"><code>163d7fa771ce2f7cf383ac43eaf11b23b23eb6d2</code></a> | July 12, 2024 | <code>src/gov-action-contracts/arbos-upgrade/UpgradeArbOSVersionAtTimestampAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/9e5c54bbf7dce36eee89410139be1b94f4352db6"><code>9e5c54bbf7dce36eee89410139be1b94f4352db6</code></a> | July 24, 2024 | <code>src/gov-action-contracts/AIPs/AIPNovaFeeRoutingAction.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/026578eab8c2dc92b0e90efc48bf9242a12f20f4"><code>026578eab8c2dc92b0e90efc48bf9242a12f20f4</code></a> | April 26, 2024 | <code>src/challenge/ChallengeLib.sol</code><br><code>src/osp/IOneStepProofEntry.sol</code><br><code>src/osp/OneStepProofEntry.sol</code><br><code>src/challenge/ChallengeManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/09ff1db5fee0023eef2935bd236518f338cdd09c"><code>09ff1db5fee0023eef2935bd236518f338cdd09c</code></a> | April 30, 2024 | <code>src/challenge/ChallengeManager.sol</code><br><code>src/challenge/IChallengeManager.sol</code><br><code>src/chain/CacheManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/de1852c9a825cfed87aae581db318637a2b8fb8c"><code>de1852c9a825cfed87aae581db318637a2b8fb8c</code></a> | July 3, 2024 | <code>src/rollup/AbsRollupEventInbox.sol</code><br><code>src/rollup/ERC20RollupEventInbox.sol</code><br><code>src/rollup/RollupEventInbox.sol</code> |

## Offchain Labs ArbOS 31 Security Assessment (Summary Report)

- Report: [2024-04-offchain-arbos-31-securityreview.md](<reports/2024-04-offchain-arbos-31-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-07-26
- Description: One-week review of Nitro pull requests for ArbOS 31 (Stylus program caching by address, return-data cost, Stylus v2, cached versus init cost) and of nitro-contracts pull requests adding AnyTrust fast confirmation and BoLD Sepolia deployment configuration. Only the provided diffs were reviewed; one Medium and one Low finding were reported and their fixes reviewed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/dd8cf656831ecb25c9e9001fc65148c362cb5c5d"><code>dd8cf656831ecb25c9e9001fc65148c362cb5c5d</code></a> | June 26, 2024 | <code>arbitrator/prover/src/binary.rs</code> (other)<br><code>arbitrator/prover/src/programs/config.rs</code> (other)<br><code>arbos/arbosState/arbosstate.go</code> (other)<br><code>arbos/programs/params.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/tx_processor.go</code> (other)<br><code>precompiles/ArbWasmCache.go</code> (other)<br><code>precompiles/precompile.go</code> (other)<br><code>solgen/gen.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/ec065286c6ff04d3854f3c1d4483e17527dca845"><code>ec065286c6ff04d3854f3c1d4483e17527dca845</code></a> | June 21, 2024 | <code>scripts/files/configs/sepolia.ts</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/c60647e83c34bf9955275026807cb1dbf741da6b"><code>c60647e83c34bf9955275026807cb1dbf741da6b</code></a> | June 21, 2024 | <code>scripts/boldUpgradeFunctions.ts</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/d6e62dfb7473ecea69a2faecf3e50eccad84efbe"><code>d6e62dfb7473ecea69a2faecf3e50eccad84efbe</code></a> | June 25, 2024 | <code>scripts/files/sepoliaDeployedContracts.json</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/7142dd860341edb3b25f1cf8bbd082ce226e31b3"><code>7142dd860341edb3b25f1cf8bbd082ce226e31b3</code></a> | July 1, 2024 | <code>src/chain/CacheManager.sol</code><br><code>src/precompiles/ArbWasmCache.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/5cf93d20ebffade9ba6de90b998e4b181bcf58ac"><code>5cf93d20ebffade9ba6de90b998e4b181bcf58ac</code></a> | July 3, 2024 | <code>src/rollup/IRollupLogic.sol</code><br><code>src/rollup/RollupAdminLogic.sol</code><br><code>src/rollup/RollupCore.sol</code><br><code>src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/e586d8e1fe146aaf2daced8aa88be582552d7456"><code>e586d8e1fe146aaf2daced8aa88be582552d7456</code></a> | July 29, 2024 | <code>src/rollup/IRollupLogic.sol</code><br><code>src/rollup/RollupUserLogic.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/e35bf9cdd3d02034ac1be34a479d101f12012ba6"><code>e35bf9cdd3d02034ac1be34a479d101f12012ba6</code></a> | July 8, 2024 | <code>params/config_arbitrum.go</code> (other) |

## Offchain Labs Arbitrum Token Bridge Creator Security Assessment Summary Report (December 2023)

- Report: [2024-07-offchain-labs-arbitrum-token-bridge-creator-securityreview.md](<reports/2024-07-offchain-labs-arbitrum-token-bridge-creator-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-07-29
- Description: Two-week Trail of Bits review of the atomic Token Bridge Creator contracts (token-bridge-contracts-private PRs #16 and #21, whose commits are also served by the public token-bridge-contracts repository) and of nitro-contracts PR #100 (native token decimals), with a fix review. The one High finding (griefing of the L2 token bridge deployment) was resolved during the fix review.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/token-bridge-contracts-private"><code>OffchainLabs/token-bridge-contracts-private</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/OffchainLabs/token-bridge-contracts"><code>OffchainLabs/token-bridge-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/ed24e1e4535f8eb32b0564052be411645ee431b3"><code>ed24e1e4535f8eb32b0564052be411645ee431b3</code></a> | November 28, 2023 | <code>contracts/tokenbridge/arbitrum/L2AtomicTokenBridgeFactory.sol</code><br><code>contracts/tokenbridge/ethereum/L1AtomicTokenBridgeCreator.sol</code><br><code>contracts/tokenbridge/libraries/CreationCodeHelper.sol</code> |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/3c90260961b5fcbee0cc79268e55ccc33701219b"><code>3c90260961b5fcbee0cc79268e55ccc33701219b</code></a> | December 4, 2023 | <code>contracts/tokenbridge/arbitrum/L2AtomicTokenBridgeFactory.sol</code><br><code>contracts/tokenbridge/ethereum/L1AtomicTokenBridgeCreator.sol</code><br><code>contracts/tokenbridge/ethereum/L1TokenBridgeRetryableSender.sol</code><br><code>contracts/tokenbridge/libraries/CreationCodeHelper.sol</code> |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts-private/pull/26"><code>#26</code></a> (unresolved pull request) | — | <code>contracts/tokenbridge/arbitrum/L2AtomicTokenBridgeFactory.sol</code> |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts-private/pull/28"><code>#28</code></a> (unresolved pull request) | — | <code>contracts/tokenbridge/arbitrum/L2AtomicTokenBridgeFactory.sol</code> |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts-private/pull/27"><code>#27</code></a> (unresolved pull request) | — | <code>contracts/tokenbridge/ethereum/L1AtomicTokenBridgeCreator.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/645e51d17509eaa9294d4b42fdcdf0527f954d42"><code>645e51d17509eaa9294d4b42fdcdf0527f954d42</code></a> | December 13, 2023 | <code>src/bridge/AbsInbox.sol</code><br><code>src/bridge/AbsOutbox.sol</code><br><code>src/bridge/ERC20Bridge.sol</code><br><code>src/bridge/ERC20Inbox.sol</code><br><code>src/bridge/ERC20Outbox.sol</code><br><code>src/bridge/IERC20Bridge.sol</code><br><code>src/bridge/Inbox.sol</code><br><code>src/bridge/Outbox.sol</code><br><code>src/libraries/Constants.sol</code><br><code>src/libraries/DecimalsConverterHelper.sol</code><br><code>src/libraries/Error.sol</code><br><code>src/rollup/DeployHelper.sol</code><br><code>src/rollup/RollupCreator.sol</code> |

## Custom Fee Token Security Assessment (Summary Report)

- Report: [2024-08-offchain-labs-custom-fee-token-securityreview.md](<reports/2024-08-offchain-labs-custom-fee-token-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-08-01
- Description: Three engineer-week review of the pull requests adding ERC20 custom fee token support for rollups: nitro-contracts PR #19 and token-bridge-contracts PRs #33 and #34, focused on the changes in each PR rather than the full repositories. Two High findings were reported (TOB-ARB-CFT-001 in ERC20Bridge and TOB-ARB-CFT-002 in L1OrbitERC20Gateway).
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/7dc1aa43829d9f4afe7251ad28d96a5d0e1d48c7"><code>7dc1aa43829d9f4afe7251ad28d96a5d0e1d48c7</code></a> | September 14, 2023 | <code>src/bridge/AbsBridge.sol</code><br><code>src/bridge/AbsInbox.sol</code><br><code>src/bridge/AbsOutbox.sol</code><br><code>src/bridge/Bridge.sol</code><br><code>src/bridge/ERC20Bridge.sol</code><br><code>src/bridge/ERC20Inbox.sol</code><br><code>src/bridge/ERC20Outbox.sol</code><br><code>src/bridge/IBridge.sol</code><br><code>src/bridge/IERC20Bridge.sol</code><br><code>src/bridge/IERC20Inbox.sol</code><br><code>src/bridge/IEthBridge.sol</code><br><code>src/bridge/IInbox.sol</code><br><code>src/bridge/IInboxBase.sol</code><br><code>src/bridge/Inbox.sol</code><br><code>src/bridge/Outbox.sol</code><br><code>src/bridge/SequencerInbox.sol</code><br><code>src/libraries/Error.sol</code><br><code>src/rollup/AbsRollupEventInbox.sol</code><br><code>src/rollup/BridgeCreator.sol</code><br><code>src/rollup/Config.sol</code><br><code>src/rollup/DeployHelper.sol</code><br><code>src/rollup/ERC20RollupEventInbox.sol</code><br><code>src/rollup/IBridgeCreator.sol</code><br><code>src/rollup/IRollupCore.sol</code><br><code>src/rollup/RollupAdminLogic.sol</code><br><code>src/rollup/RollupCore.sol</code><br><code>src/rollup/RollupCreator.sol</code><br><code>src/rollup/RollupEventInbox.sol</code><br><code>src/rollup/RollupLib.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/token-bridge-contracts"><code>OffchainLabs/token-bridge-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/6396a178e001da2b86509bb21c775488530fd541"><code>6396a178e001da2b86509bb21c775488530fd541</code></a> | September 7, 2023 | <code>contracts/rpc-utils/NodeInterface.sol</code><br><code>contracts/rpc-utils/RetryableTicketCreator.sol</code><br><code>contracts/tokenbridge/arbitrum/L2ArbitrumMessenger.sol</code><br><code>contracts/tokenbridge/arbitrum/StandardArbERC20.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2CustomGateway.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2ERC20Gateway.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2GatewayRouter.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2ReverseCustomGateway.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2WethGateway.sol</code><br><code>contracts/tokenbridge/ethereum/ICustomToken.sol</code><br><code>contracts/tokenbridge/ethereum/L1ArbitrumMessenger.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ArbitrumExtendedGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1CustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ERC20Gateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ForceOnlyReverseCustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1GatewayRouter.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ReverseCustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1WethGateway.sol</code><br><code>contracts/tokenbridge/libraries/AddressAliasHelper.sol</code><br><code>contracts/tokenbridge/libraries/BytesLib.sol</code><br><code>contracts/tokenbridge/libraries/BytesParser.sol</code><br><code>contracts/tokenbridge/libraries/ClonableBeaconProxy.sol</code><br><code>contracts/tokenbridge/libraries/Cloneable.sol</code><br><code>contracts/tokenbridge/libraries/ERC165.sol</code><br><code>contracts/tokenbridge/libraries/ERC20Upgradeable.sol</code><br><code>contracts/tokenbridge/libraries/ITransferAndCall.sol</code><br><code>contracts/tokenbridge/libraries/L2CustomGatewayToken.sol</code><br><code>contracts/tokenbridge/libraries/L2GatewayToken.sol</code><br><code>contracts/tokenbridge/libraries/ProxyUtil.sol</code><br><code>contracts/tokenbridge/libraries/TransferAndCallToken.sol</code><br><code>contracts/tokenbridge/libraries/Whitelist.sol</code><br><code>contracts/tokenbridge/libraries/aeERC20.sol</code><br><code>contracts/tokenbridge/libraries/aeWETH.sol</code><br><code>contracts/tokenbridge/libraries/draft-ERC20PermitUpgradeable.sol</code><br><code>contracts/tokenbridge/libraries/gateway/GatewayMessageHandler.sol</code><br><code>contracts/tokenbridge/libraries/gateway/GatewayRouter.sol</code><br><code>contracts/tokenbridge/libraries/gateway/IGatewayRouter.sol</code><br><code>contracts/tokenbridge/libraries/gateway/TokenGateway.sol</code> |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/9503d3c0ce2d724648602af02e8275c2e2b5959d"><code>9503d3c0ce2d724648602af02e8275c2e2b5959d</code></a> | September 12, 2023 | <code>contracts/tokenbridge/arbitrum/L2AtomicTokenBridgeFactory.sol</code><br><code>contracts/tokenbridge/ethereum/L1ArbitrumMessenger.sol</code><br><code>contracts/tokenbridge/ethereum/L1AtomicTokenBridgeCreator.sol</code><br><code>contracts/tokenbridge/ethereum/L1TokenBridgeRetryableSender.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1CustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ERC20Gateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1GatewayRouter.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitCustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitERC20Gateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitGatewayRouter.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitReverseCustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1WethGateway.sol</code><br><code>contracts/tokenbridge/libraries/ERC20Upgradeable.sol</code><br><code>contracts/tokenbridge/libraries/IERC20Bridge.sol</code> |

## Offchain Labs BoLD and DAC Rewards Updates Security Assessment (June 2024)

- Report: [2024-06-offchain-labs-bold-dac-rewards-updates-securityreview.md](<reports/2024-06-offchain-labs-bold-dac-rewards-updates-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-08-05
- Description: Three engineer-week Trail of Bits diff review of a list of BoLD contract pull requests (audit and Code4rena fixes, staking flow changes, delay buffer and Stylus merges, upgrade action changes) up to commit 6b42a38, and of the DAC rewards fee router change supporting OP Stack chains. One Medium finding in the fee routers was reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/bold"><code>OffchainLabs/bold</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/bold/commit/56ef9b671f6348363689bd755df4b582f1f576a6"><code>56ef9b671f6348363689bd755df4b582f1f576a6</code></a> | April 16, 2024 | <code>contracts/src/challengeV2/EdgeChallengeManager.sol</code><br><code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/e8622a6c90a0b1f957429fdbe5ba432751dc643b"><code>e8622a6c90a0b1f957429fdbe5ba432751dc643b</code></a> | April 22, 2024 | <code>contracts/src/challengeV2/EdgeChallengeManager.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/a9e2f0b55a929c8ada710eb9a18f1bdc92f22cff"><code>a9e2f0b55a929c8ada710eb9a18f1bdc92f22cff</code></a> | April 29, 2024 | <code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/8a185c01f9aab2b03e70f581ab04ea28f9518a71"><code>8a185c01f9aab2b03e70f581ab04ea28f9518a71</code></a> | April 29, 2024 | <code>contracts/src/rollup/IRollupCore.sol</code><br><code>contracts/src/rollup/IRollupLogic.sol</code><br><code>contracts/src/rollup/RollupCore.sol</code><br><code>contracts/src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/c14559736863f02ec485cb09ea388800f11f2969"><code>c14559736863f02ec485cb09ea388800f11f2969</code></a> | May 1, 2024 | <code>contracts/src/bridge/AbsInbox.sol</code><br><code>contracts/src/bridge/DelayBuffer.sol</code><br><code>contracts/src/bridge/DelayBufferTypes.sol</code><br><code>contracts/src/bridge/IInboxBase.sol</code><br><code>contracts/src/bridge/ISequencerInbox.sol</code><br><code>contracts/src/bridge/Messages.sol</code><br><code>contracts/src/bridge/SequencerInbox.sol</code><br><code>contracts/src/libraries/Error.sol</code><br><code>contracts/src/rollup/BOLDUpgradeAction.sol</code><br><code>contracts/src/rollup/BridgeCreator.sol</code><br><code>contracts/src/rollup/Config.sol</code><br><code>contracts/src/rollup/RollupCreator.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/94ef2f71084c199c50d0704cd7f997a22b4c7008"><code>94ef2f71084c199c50d0704cd7f997a22b4c7008</code></a> | May 6, 2024 | <code>contracts/src/challengeV2/EdgeChallengeManager.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/25d4c720b420d37862dbef70586029bcd069b44d"><code>25d4c720b420d37862dbef70586029bcd069b44d</code></a> | May 6, 2024 | <code>contracts/src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/6e04ed9868bc768a750be7b178cce2c20a77a336"><code>6e04ed9868bc768a750be7b178cce2c20a77a336</code></a> | May 7, 2024 | <code>contracts/src/assertionStakingPool/AbsBoldStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/AssertionStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/AssertionStakingPoolCreator.sol</code><br><code>contracts/src/assertionStakingPool/EdgeStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/EdgeStakingPoolCreator.sol</code><br><code>contracts/src/assertionStakingPool/StakingPoolCreatorUtils.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAbsBoldStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAssertionStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAssertionStakingPoolCreator.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IEdgeStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IEdgeStakingPoolCreator.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/492490c756a996c3637f1fc8204e4e267dc3bfa2"><code>492490c756a996c3637f1fc8204e4e267dc3bfa2</code></a> | May 7, 2024 | <code>contracts/src/challenge/OldChallengeLib.sol</code><br><code>contracts/src/osp/IOneStepProofEntry.sol</code><br><code>contracts/src/osp/OneStepProofEntry.sol</code><br><code>contracts/src/osp/OneStepProver0.sol</code><br><code>contracts/src/osp/OneStepProverHostIo.sol</code><br><code>contracts/src/osp/OneStepProverMemory.sol</code><br><code>contracts/src/precompiles/ArbDebug.sol</code><br><code>contracts/src/precompiles/ArbOwner.sol</code><br><code>contracts/src/precompiles/ArbWasm.sol</code><br><code>contracts/src/precompiles/ArbWasmCache.sol</code><br><code>contracts/src/state/Deserialize.sol</code><br><code>contracts/src/state/Instructions.sol</code><br><code>contracts/src/state/Machine.sol</code><br><code>contracts/src/state/MerkleProof.sol</code><br><code>contracts/src/state/Module.sol</code><br><code>contracts/src/state/ModuleMemory.sol</code><br><code>contracts/src/state/MultiStack.sol</code><br><code>contracts/src/state/StackFrame.sol</code><br><code>contracts/src/state/Value.sol</code><br><code>contracts/src/state/ValueStack.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/a1339fce402c11cedea72790a6d7bc8c3ff22194"><code>a1339fce402c11cedea72790a6d7bc8c3ff22194</code></a> | May 7, 2024 | <code>contracts/src/rollup/RollupAdminLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/352e43ad88cd3006711aeff4ac1fbbd558706681"><code>352e43ad88cd3006711aeff4ac1fbbd558706681</code></a> | May 8, 2024 | <code>contracts/src/rollup/BOLDUpgradeAction.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/74093540d6b2a76591ce38250f1b191a9fa0c645"><code>74093540d6b2a76591ce38250f1b191a9fa0c645</code></a> | May 8, 2024 | <code>contracts/src/challengeV2/EdgeChallengeManager.sol</code><br><code>contracts/src/challengeV2/IAssertionChain.sol</code><br><code>contracts/src/challengeV2/libraries/ChallengeErrors.sol</code><br><code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code><br><code>contracts/src/rollup/IRollupCore.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/6191ecb3c6e137fef0a711c683b4ac70c86ffb86"><code>6191ecb3c6e137fef0a711c683b4ac70c86ffb86</code></a> | May 8, 2024 | <code>contracts/src/rollup/RollupLib.sol</code><br><code>contracts/src/rollup/ValidatorWallet.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/61a8d42e5d3997d8e3cc4a34a89f2b9871ded1f7"><code>61a8d42e5d3997d8e3cc4a34a89f2b9871ded1f7</code></a> | May 28, 2024 | <code>contracts/src/rollup/BOLDUpgradeAction.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/4e1d401ba5db398213a0a975e3e963f712743da5"><code>4e1d401ba5db398213a0a975e3e963f712743da5</code></a> | June 3, 2024 | <code>contracts/src/rollup/BOLDUpgradeAction.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/c50a27e9943e5e6fe074e2d88ac553ed219c5b13"><code>c50a27e9943e5e6fe074e2d88ac553ed219c5b13</code></a> | June 3, 2024 | <code>contracts/src/rollup/RollupAdminLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/68c7c115f2a45a51e8789107f1c0b453f4384c37"><code>68c7c115f2a45a51e8789107f1c0b453f4384c37</code></a> | June 3, 2024 | <code>contracts/src/bridge/ISequencerInbox.sol</code><br><code>contracts/src/bridge/SequencerInbox.sol</code><br><code>contracts/src/libraries/Error.sol</code><br><code>contracts/src/rollup/IRollupAdmin.sol</code><br><code>contracts/src/rollup/RollupAdminLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/ae28b172cc32cc61e9d4a745e9dba70126cf0ceb"><code>ae28b172cc32cc61e9d4a745e9dba70126cf0ceb</code></a> | June 4, 2024 | <code>contracts/src/assertionStakingPool/AssertionStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/EdgeStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAssertionStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IEdgeStakingPool.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/50cf6de1697def69e8b78bdff219fc80661d358d"><code>50cf6de1697def69e8b78bdff219fc80661d358d</code></a> | June 4, 2024 | <code>contracts/src/challengeV2/libraries/ChallengeErrors.sol</code><br><code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/daffb7c85f01bcae619e60f0920302c105c0237c"><code>daffb7c85f01bcae619e60f0920302c105c0237c</code></a> | June 4, 2024 | <code>contracts/src/challengeV2/IAssertionChain.sol</code><br><code>contracts/src/rollup/RollupAdminLogic.sol</code><br><code>contracts/src/rollup/RollupCore.sol</code><br><code>contracts/src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/023ff8527ba75937946cc53fe084ddd7d35265a8"><code>023ff8527ba75937946cc53fe084ddd7d35265a8</code></a> | June 4, 2024 | <code>contracts/src/rollup/IRollupCore.sol</code><br><code>contracts/src/rollup/IRollupLogic.sol</code><br><code>contracts/src/rollup/RollupCore.sol</code><br><code>contracts/src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/169c1a989adb439708c8e5b7600bb14ac8599032"><code>169c1a989adb439708c8e5b7600bb14ac8599032</code></a> | June 6, 2024 | <code>contracts/src/rollup/IRollupAdmin.sol</code><br><code>contracts/src/rollup/IRollupCore.sol</code><br><code>contracts/src/rollup/RollupAdminLogic.sol</code><br><code>contracts/src/rollup/RollupCore.sol</code><br><code>contracts/src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/bold/commit/6b42a38fc28f9b6a7864001fe797b9f07dad6357"><code>6b42a38fc28f9b6a7864001fe797b9f07dad6357</code></a> | June 6, 2024 | <code>contracts/src/assertionStakingPool/AbsBoldStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/AssertionStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/AssertionStakingPoolCreator.sol</code><br><code>contracts/src/assertionStakingPool/EdgeStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/EdgeStakingPoolCreator.sol</code><br><code>contracts/src/assertionStakingPool/StakingPoolCreatorUtils.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAbsBoldStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAssertionStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IAssertionStakingPoolCreator.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IEdgeStakingPool.sol</code><br><code>contracts/src/assertionStakingPool/interfaces/IEdgeStakingPoolCreator.sol</code><br><code>contracts/src/bridge/AbsInbox.sol</code><br><code>contracts/src/bridge/DelayBuffer.sol</code><br><code>contracts/src/bridge/DelayBufferTypes.sol</code><br><code>contracts/src/bridge/IInboxBase.sol</code><br><code>contracts/src/bridge/ISequencerInbox.sol</code><br><code>contracts/src/bridge/Messages.sol</code><br><code>contracts/src/bridge/SequencerInbox.sol</code><br><code>contracts/src/challengeV2/EdgeChallengeManager.sol</code><br><code>contracts/src/challengeV2/IAssertionChain.sol</code><br><code>contracts/src/challengeV2/libraries/ChallengeErrors.sol</code><br><code>contracts/src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code><br><code>contracts/src/libraries/Error.sol</code><br><code>contracts/src/osp/IOneStepProofEntry.sol</code><br><code>contracts/src/osp/OneStepProofEntry.sol</code><br><code>contracts/src/osp/OneStepProver0.sol</code><br><code>contracts/src/osp/OneStepProverHostIo.sol</code><br><code>contracts/src/osp/OneStepProverMemory.sol</code><br><code>contracts/src/precompiles/ArbDebug.sol</code><br><code>contracts/src/precompiles/ArbOwner.sol</code><br><code>contracts/src/precompiles/ArbWasm.sol</code><br><code>contracts/src/precompiles/ArbWasmCache.sol</code><br><code>contracts/src/rollup/BOLDUpgradeAction.sol</code><br><code>contracts/src/rollup/BridgeCreator.sol</code><br><code>contracts/src/rollup/Config.sol</code><br><code>contracts/src/rollup/IRollupAdmin.sol</code><br><code>contracts/src/rollup/IRollupCore.sol</code><br><code>contracts/src/rollup/IRollupLogic.sol</code><br><code>contracts/src/rollup/RollupAdminLogic.sol</code><br><code>contracts/src/rollup/RollupCore.sol</code><br><code>contracts/src/rollup/RollupCreator.sol</code><br><code>contracts/src/rollup/RollupLib.sol</code><br><code>contracts/src/rollup/RollupUserLogic.sol</code><br><code>contracts/src/rollup/ValidatorWallet.sol</code><br><code>contracts/src/state/Deserialize.sol</code><br><code>contracts/src/state/Instructions.sol</code><br><code>contracts/src/state/Machine.sol</code><br><code>contracts/src/state/MerkleProof.sol</code><br><code>contracts/src/state/Module.sol</code><br><code>contracts/src/state/ModuleMemory.sol</code><br><code>contracts/src/state/MultiStack.sol</code><br><code>contracts/src/state/StackFrame.sol</code><br><code>contracts/src/state/Value.sol</code><br><code>contracts/src/state/ValueStack.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/bold-private"><code>OffchainLabs/bold-private</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/OffchainLabs/fund-distribution-contracts"><code>OffchainLabs/fund-distribution-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/fund-distribution-contracts/commit/b390734d934e6d8b05b78e5ef38739c4b8e668b6"><code>b390734d934e6d8b05b78e5ef38739c4b8e668b6</code></a> | April 2, 2024 | <code>src/FeeRouter/ArbChildToParentRewardRouter.sol</code><br><code>src/FeeRouter/ChildToParentRewardRouter.sol</code><br><code>src/FeeRouter/OpChildToParentRewardRouter.sol</code><br><code>src/FeeRouter/ParentToChildRewardRouter.sol</code> |

## Offchain Labs Bridged USDC Custom Gateway Security Assessment Summary Report (August 2024)

- Report: [2024-08-offchainlabs-usdc-custom-gateway-securityreview.md](<reports/2024-08-offchainlabs-usdc-custom-gateway-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-08-29
- Description: One-week Trail of Bits manual review of the bridged USDC custom gateway contracts added by token-bridge-contracts PR #87 at d2c09d2, together with the relevant inherited gateway code, and of the ArbOS upgrade governance action of governance PR #297 at 163d7fa. Three Low findings about deployment scripts, paused or denylisted corner cases and in-flight operations were reported.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/OffchainLabs/token-bridge-contracts"><code>OffchainLabs/token-bridge-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/d2c09d2083d929d86022b30d1e625e69ca75e77c"><code>d2c09d2083d929d86022b30d1e625e69ca75e77c</code></a> | July 11, 2024 | <code>contracts/tokenbridge/ethereum/gateway/L1USDCGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitUSDCGateway.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2USDCGateway.sol</code><br><code>contracts/tokenbridge/libraries/IFiatToken.sol</code><br><code>contracts/tokenbridge/arbitrum/gateway/L2ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ArbitrumGateway.sol</code> |

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/163d7fa771ce2f7cf383ac43eaf11b23b23eb6d2"><code>163d7fa771ce2f7cf383ac43eaf11b23b23eb6d2</code></a> | July 12, 2024 | <code>src/gov-action-contracts/arbos-upgrade/UpgradeArbOSVersionAtTimestampAction.sol</code> |

## Offchain Labs Timeboost Auction Contracts Security Assessment (August 2024)

- Report: [2024-08-offchainlabs-timeboost-auction-contracts-securityreview.md](<reports/2024-08-offchainlabs-timeboost-auction-contracts-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-09-25
- Description: Three engineer-week review of the on-chain Timeboost express lane auction contracts of nitro-contracts PR #214 against the timeboost-design specification, at an initial and a fixes commit. One Medium and two Informational findings were reported; off-chain Timeboost components and the economics of the mechanism were not reviewed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/9dc19d21c0ba0df89529cc0085915fa9565ecafd"><code>9dc19d21c0ba0df89529cc0085915fa9565ecafd</code></a> | August 20, 2024 | <code>src/express-lane-auction</code> (recursive directory) |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/84ade5042533fb35c3f30ae7bfec85580eba461d"><code>84ade5042533fb35c3f30ae7bfec85580eba461d</code></a> | August 27, 2024 | <code>src/express-lane-auction</code> (recursive directory) |

### Repository: <a href="https://github.com/OffchainLabs/timeboost-design"><code>OffchainLabs/timeboost-design</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

## Offchain Labs Office Hours Governance Action Review (2024)

- Report: [2024-08-offchainlabs-office-hours-governance-action-securityreview.md](<reports/2024-08-offchainlabs-office-hours-governance-action-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-10-01
- Description: Three engineer-day Trail of Bits review of the reusable Office Hours governance action (governance PR #311), which lets a batch of governance actions execute only during certain hours of the day, focused on timezone and time edge cases. No findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/10d2968cedf92e93c52289f7fbbafa595dc6b74a"><code>10d2968cedf92e93c52289f7fbbafa595dc6b74a</code></a> | August 29, 2024 | <code>src/gov-action-contracts/util/OfficeHoursAction.sol</code> |

## Offchain Labs Nitro Contracts with BoLD Security Assessment Summary Report (October 2024)

- Report: [2024-10-30-Offchain-NitroContractswithBoLD-securityreview.md](<reports/2024-10-30-Offchain-NitroContractswithBoLD-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-10-30
- Description: One-week Trail of Bits review of the changes to the BoLD contracts in nitro-contracts between the previously audited bold commit 6b42a38 and acb2fd2, focused on EIP-7702 edge cases around address aliasing and retryable tickets. Two Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/acb2fd2703b8bda7c1dc15090d4b09052db4766f"><code>acb2fd2703b8bda7c1dc15090d4b09052db4766f</code></a> | October 9, 2024 | <code>src</code> (recursive directory) |

## Offchain BoLD Fixes Summary Report (December 2024)

- Report: [2024-12-offchain-boldfixes-securityreview.md](<reports/2024-12-offchain-boldfixes-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-12-26
- Description: Four engineer-day Trail of Bits review of a set of nitro-contracts pull requests prepared for the BoLD upgrade (BOLDUpgradeAction simplification, express lane auction contracts, BoLD interface refactor, zero-transfer token handling, a bridge gas optimization, config refactor, CREATE2 in BridgeCreator, deploy script and delay buffer configuration changes), focused on the changes made by the PRs. It also checked the BoLD upgrade instructions, proposal payload and deployed upgrade action contracts.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/d42f786e03058093e2658e8f93ff580fa3ba8466"><code>d42f786e03058093e2658e8f93ff580fa3ba8466</code></a> | November 5, 2024 | <code>src/assertionStakingPool/EdgeStakingPool.sol</code><br><code>src/assertionStakingPool/interfaces/IEdgeStakingPool.sol</code><br><code>src/challengeV2/EdgeChallengeManager.sol</code><br><code>src/challengeV2/IAssertionChain.sol</code><br><code>src/challengeV2/IEdgeChallengeManager.sol</code><br><code>src/challengeV2/libraries/ChallengeEdgeLib.sol</code><br><code>src/challengeV2/libraries/EdgeChallengeManagerLib.sol</code><br><code>src/challengeV2/libraries/Structs.sol</code><br><code>src/rollup/Config.sol</code><br><code>src/rollup/IRollupCore.sol</code><br><code>src/rollup/RollupCore.sol</code><br><code>src/rollup/RollupLib.sol</code><br><code>src/rollup/RollupUserLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/c7eaad69808df25576d8de93ddb00c2055777e1a"><code>c7eaad69808df25576d8de93ddb00c2055777e1a</code></a> | November 21, 2024 | <code>src/rollup/BOLDUpgradeAction.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/625ad646cd2f9595d6412cea4af2325b60d6a7ac"><code>625ad646cd2f9595d6412cea4af2325b60d6a7ac</code></a> | November 25, 2024 | <code>src/express-lane-auction/Balance.sol</code><br><code>src/express-lane-auction/Burner.sol</code><br><code>src/express-lane-auction/ELCRound.sol</code><br><code>src/express-lane-auction/Errors.sol</code><br><code>src/express-lane-auction/ExpressLaneAuction.sol</code><br><code>src/express-lane-auction/IExpressLaneAuction.sol</code><br><code>src/express-lane-auction/RoundTimingInfo.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/08c000ca8e5e6daae3db5502326d7197d83741ab"><code>08c000ca8e5e6daae3db5502326d7197d83741ab</code></a> | December 9, 2024 | <code>src/bridge/ERC20Bridge.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/1e15b78a6e8fc0dd5005392390fa6a79f9d23328"><code>1e15b78a6e8fc0dd5005392390fa6a79f9d23328</code></a> | December 9, 2024 | <code>src/bridge/AbsBridge.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/37826963b0eebe24850fedcb041dc6dfb31fca1a"><code>37826963b0eebe24850fedcb041dc6dfb31fca1a</code></a> | December 10, 2024 | <code>src/rollup/Config.sol</code><br><code>src/rollup/BOLDUpgradeAction.sol</code><br><code>src/rollup/RollupAdminLogic.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/81109885247715dc8a792aaab46a26cb7ca03bf9"><code>81109885247715dc8a792aaab46a26cb7ca03bf9</code></a> | December 10, 2024 | <code>src/rollup/BridgeCreator.sol</code> |

## Offchain Labs Custom Fee Token Exchange Rate Summary Report (March 2025)

- Report: [2025-03-offchain-custom-fee-token-exchange-rate-securityreview.md](<reports/2025-03-offchain-custom-fee-token-exchange-rate-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-03-12
- Description: Five engineer-day Trail of Bits review of the nitro-contracts changes adding an exchange rate for custom fee token chains so that batch posters are reimbursed correctly (PR #252 at c4ee8b8, PR #281 at 13f2cac), excluding testing and example pricer code. No findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/c4ee8b8b0bb4ffe1b93069988f29f836a1ea1f0b"><code>c4ee8b8b0bb4ffe1b93069988f29f836a1ea1f0b</code></a> | February 11, 2025 | <code>src/bridge/ISequencerInbox.sol</code><br><code>src/bridge/SequencerInbox.sol</code><br><code>src/libraries/Error.sol</code><br><code>src/rollup/BridgeCreator.sol</code><br><code>src/rollup/ERC20RollupEventInbox.sol</code><br><code>src/rollup/RollupCreator.sol</code><br><code>test</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/13f2cac50b3671f396973b1d15d941639fe063f5"><code>13f2cac50b3671f396973b1d15d941639fe063f5</code></a> | February 11, 2025 | <code>test</code> (recursive directory) (explicitly not audited)<br><code>test/foundry/fee-token-pricers</code> (recursive directory) (explicitly not audited) |

## Offchain Labs Security Council Rotation Summary Report (March 2025)

- Report: [2025-03-offchain-security-council-rotation-securityreview.md](<reports/2025-03-offchain-security-council-rotation-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-03-12
- Description: Eight engineer-day Trail of Bits review of the production contract changes of governance PR #322 at 57f495c, which let Security Council members rotate their own keys without a proposal and let upcoming members set a new key at cohort replacement. One Low finding about removal of an already elected member was reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/57f495c1e8546675f7596ae28431961fd0f84c95"><code>57f495c1e8546675f7596ae28431961fd0f84c95</code></a> | February 13, 2025 | <code>src/security-council-mgmt/SecurityCouncilManager.sol</code><br><code>src/security-council-mgmt/governors/modules/SecurityCouncilNomineeElectionGovernorCountingUpgradeable.sol</code><br><code>src/security-council-mgmt/interfaces/ISecurityCouncilManager.sol</code><br><code>src/security-council-mgmt/interfaces/ISecurityCouncilNomineeElectionGovernor.sol</code> |

## Offchain Labs Geth 14.4 Summary Report (March 2025)

- Report: [2025-03-offchain-geth-14.4-securityreview.md](<reports/2025-03-offchain-geth-14.4-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-03-12
- Description: Four engineer-day Trail of Bits review of the consensus-related changes adding Geth 1.14.4 support to the ArbOS go-ethereum fork (nitro 53f5c56, go-ethereum b6f989a), bounded by client-provided diffs of changes impacting the replay executable. No findings were reported; the only file the report names is state_transition.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/b6f989a10029b2439078182ed117d3882cff3eb3"><code>b6f989a10029b2439078182ed117d3882cff3eb3</code></a> | February 5, 2025 | <code>core/state_transition.go</code> (other) |

## Offchain Labs Custom Fee ERC-20 Bridge Upgrade and EIP-7702 Fixes Summary Report (March 2025)

- Report: [2025-03-offchain-custom-fee-erc20-bridge-securityreview.md](<reports/2025-03-offchain-custom-fee-erc20-bridge-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-03-31
- Description: One engineer-week review of the patched ERC20Bridge with a decimals fix for custom fee token chains, the Orbit upgrade actions to nitro-contracts 2.1.2 and 2.1.3, and the pre-BoLD EIP-7702 fixes in nitro-contracts. One Informational finding about an invalid downgrade path was reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/compare/625ad646cd2f9595d6412cea4af2325b60d6a7ac...275ba6cc4af028e67beea29b77df32807f5aefa2"><code>625ad646cd2f9595d6412cea4af2325b60d6a7ac…275ba6cc4af028e67beea29b77df32807f5aefa2</code></a> (commit range) | November 25, 2024 – January 15, 2025 | <code>src/bridge/ERC20Bridge.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/961a498b3ae3e218535a2a9fd28c306aaa04f3ee"><code>961a498b3ae3e218535a2a9fd28c306aaa04f3ee</code></a> | January 25, 2025 | <code>src</code> (recursive directory) |

### Repository: <a href="https://github.com/OffchainLabs/arbitrum-chain-actions"><code>OffchainLabs/arbitrum-chain-actions</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/arbitrum-chain-actions/commit/d7a8f01c3fddd0c684d38a0df8eb3db4dd02ef3e"><code>d7a8f01c3fddd0c684d38a0df8eb3db4dd02ef3e</code></a> | January 17, 2025 | <code>contracts/parent-chain/contract-upgrades/NitroContracts2Point1Point2UpgradeAction.sol</code> |
| <a href="https://github.com/OffchainLabs/arbitrum-chain-actions/commit/f4f878e101e54170080532ad3ba6e70dab56a2b9"><code>f4f878e101e54170080532ad3ba6e70dab56a2b9</code></a> | January 28, 2025 | <code>contracts/parent-chain/contract-upgrades/NitroContracts2Point1Point3UpgradeAction.sol</code> |

## Offchain Reward Distributor Fixes Security Assessment (Summary Report)

- Report: [2025-04-offchainlabs-reward-distributor-fixes-securityreview.md](<reports/2025-04-offchainlabs-reward-distributor-fixes-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-04-18
- Description: Four engineer-day review of the changes that let the reward distributor contract handle an ERC-20 token specified at deployment (fund-distribution-contracts PR #44 at fafc251); testing and deployment code was excluded. No security issues were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/fund-distribution-contracts"><code>OffchainLabs/fund-distribution-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/fund-distribution-contracts/commit/fafc2512f2754221a789fa9e22120c2f37b91575"><code>fafc2512f2754221a789fa9e22120c2f37b91575</code></a> | March 21, 2025 | <code>src/RewardDistributor.sol</code><br><code>test</code> (recursive directory) (explicitly not audited)<br><code>script</code> (recursive directory) (explicitly not audited) |

## Offchain Labs ArbOS 40 Nitro Security Assessment Summary Report (May 2025)

- Report: [2025-05-offchainlabs-arbos40nitro-securityreview.md](<reports/2025-05-offchainlabs-arbos40nitro-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-05-06
- Description: Eleven engineer-week Trail of Bits review of ArbOS 40 (Pectra hard fork support and go-ethereum merges) at two nitro and two go-ethereum fork commits, plus the fix PRs go-ethereum #444, nitro #3129 and #3132 and sys-asm #6, focused on EIP implementations, precompiles and the state transition function. One High finding (EIP-2935 block hash history update never called by ArbOS) and five Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/df1fe5636bb0ec4ddae6b8a0eddf8e84a91c3491"><code>df1fe5636bb0ec4ddae6b8a0eddf8e84a91c3491</code></a> | April 5, 2025 | <code>arbos</code> (recursive directory) (other)<br><code>precompiles</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/a1c56990475cbaaf81a3643d3327d487d6bef51c"><code>a1c56990475cbaaf81a3643d3327d487d6bef51c</code></a> | April 15, 2025 | <code>arbos</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/ed9d716d271c2f795361681e5717ca14ac987c39"><code>ed9d716d271c2f795361681e5717ca14ac987c39</code></a> | April 16, 2025 | <code>arbos</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/b3dd9797a306636ee106797e16b60310d6d3ccb3"><code>b3dd9797a306636ee106797e16b60310d6d3ccb3</code></a> | April 16, 2025 | <code>arbos</code> (recursive directory) (other)<br><code>precompiles</code> (recursive directory) (other) |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/084f63827520569955a905596878d90d42b734a7"><code>084f63827520569955a905596878d90d42b734a7</code></a> | April 3, 2025 | <code>core</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/6c0a409f211bb4c03842cb4a3fded1f2a514fe9d"><code>6c0a409f211bb4c03842cb4a3fded1f2a514fe9d</code></a> | April 14, 2025 | <code>core</code> (recursive directory) (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/2a0b8b6f146f62e609fc240b99a9f65df8f2eace"><code>2a0b8b6f146f62e609fc240b99a9f65df8f2eace</code></a> | April 15, 2025 | <code>core</code> (recursive directory) (other) |

### Repository: <a href="https://github.com/OffchainLabs/sys-asm"><code>OffchainLabs/sys-asm</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/sys-asm/commit/1181f7540070a025424ff702c29572ba4f1050c0"><code>1181f7540070a025424ff702c29572ba4f1050c0</code></a> | April 17, 2025 | <code>src/execution_hash/main.eas</code> |
| <a href="https://github.com/OffchainLabs/sys-asm/commit/a0e89fb6610db82785cf98a56f7689244a1eddef"><code>a0e89fb6610db82785cf98a56f7689244a1eddef</code></a> | April 17, 2025 | <code>src/execution_hash/main.eas</code> |

## Arbitrum Block Hash Pusher Security Assessment Summary Report (June 2025)

- Report: [2025-06-offchain-arbitrum-block-hash-pusher-securityreview.md](<reports/2025-06-offchain-arbitrum-block-hash-pusher-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-06-02
- Description: Nine engineer-day Trail of Bits review of the Block Hash Pusher contracts (parent chain Pusher and child chain ring-buffer Buffer) at two commits. No findings were reported, only code quality recommendations.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/block-hash-pusher"><code>OffchainLabs/block-hash-pusher</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/block-hash-pusher/commit/f7c2973a59b513729f54b03b42e3a9029085b61f"><code>f7c2973a59b513729f54b03b42e3a9029085b61f</code></a> | May 6, 2025 | <code>contracts</code> (recursive directory) |
| <a href="https://github.com/OffchainLabs/block-hash-pusher/commit/697ace304f720f90fb4730891635c49cd8327827"><code>697ace304f720f90fb4730891635c49cd8327827</code></a> | May 13, 2025 | <code>contracts</code> (recursive directory) |

## Offchain Labs Arbitrum Mint/Burn Precompile Security Assessment (Summary Report)

- Report: [2025-06-offchain-arbitrum-mint-burn-precompile-securityreview.md](<reports/2025-06-offchain-arbitrum-mint-burn-precompile-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-06-02
- Description: Nine engineer-day Trail of Bits review of the native token mint/burn feature (nitro PR #3186, go-ethereum PR #447, nitro-contracts PR #335, plus blockscout and nitro-testnode changes) and the ERC20MigrationOutbox contract (nitro-contracts PR #339). A fix review covered three follow-up nitro PRs (#3255, #3264, #3260).
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/e7a442ff33f52812c59795d69e4518c1da9ce919"><code>e7a442ff33f52812c59795d69e4518c1da9ce919</code></a> | May 15, 2025 | <code>arbos/arbosState/arbosstate.go</code> (other)<br><code>arbos/arbosState/initialize.go</code> (other)<br><code>cmd/nitro/init.go</code> (other)<br><code>cmd/replay/main.go</code> (other)<br><code>execution/gethexec/blockchain.go</code> (other)<br><code>precompiles/ArbNativeTokenManager.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>precompiles/precompile.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/fa3a7b282c48391b8231ba76307e26eb70c720e2"><code>fa3a7b282c48391b8231ba76307e26eb70c720e2</code></a> | May 22, 2025 | <code>precompiles/ArbSys.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/d11020b86061b1597f0967f02623e307ce34c2fa"><code>d11020b86061b1597f0967f02623e307ce34c2fa</code></a> | May 23, 2025 | <code>precompiles/ArbNativeTokenManager.go</code> (other)<br><code>precompiles/precompile.go</code> (other)<br><code>precompiles/ArbOwnerPublic.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/af31c44c0169497a54aeed276deb6cd8c05dea78"><code>af31c44c0169497a54aeed276deb6cd8c05dea78</code></a> | May 23, 2025 | <code>arbos/arbosState/arbosstate.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>precompiles/precompile.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/95b6300650267bb283884c7f6d075cc698cd3402"><code>95b6300650267bb283884c7f6d075cc698cd3402</code></a> | May 13, 2025 | <code>src/precompiles/ArbNativeTokenManager.sol</code><br><code>src/precompiles/ArbOwner.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/3af1a9f37670f14fa6a42c76dab0793c7f3093c9"><code>3af1a9f37670f14fa6a42c76dab0793c7f3093c9</code></a> | May 13, 2025 | <code>src/precompiles/ArbNativeTokenManager.sol</code><br><code>src/precompiles/ArbOwner.sol</code><br><code>src/bridge/extra/ERC20MigrationOutbox.sol</code><br><code>src/bridge/extra/IERC20MigrationOutbox.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/c517c5ecfb37a822cc56c736ae93b2d75cdc4d80"><code>c517c5ecfb37a822cc56c736ae93b2d75cdc4d80</code></a> | May 14, 2025 | <code>core/genesis.go</code> (other)<br><code>core/state/statedb.go</code> (other)<br><code>core/state/statedb_hooked.go</code> (other)<br><code>core/tracing/gen_balance_change_reason_stringer.go</code> (other)<br><code>core/tracing/hooks.go</code> (other)<br><code>core/types/arbitrum_signer.go</code> (other)<br><code>core/vm/interface.go</code> (other)<br><code>params/config.go</code> (other)<br><code>params/config_arbitrum.go</code> (other) |

## Offchain Labs Upgrade Executor Security Assessment (Summary Report)

- Report: [2025-07-offchain-upgrade-executor-securityreview.md](<reports/2025-07-offchain-upgrade-executor-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-07-30
- Description: One engineer-day Trail of Bits manual review of the Upgrade Executor at commit eaa9d60, focused exclusively on the new executeCall function that lets the executor make an arbitrary call instead of a delegatecall. It assessed the implementation, its alignment with the DAO proposal and unexpected side effects.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/upgrade-executor"><code>OffchainLabs/upgrade-executor</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/upgrade-executor/commit/eaa9d607464abb8683a3fe526acbf6d877f924e0"><code>eaa9d607464abb8683a3fe526acbf6d877f924e0</code></a> | October 17, 2024 | <code>src/UpgradeExecutor.sol</code> |

## Offchain Labs Security Council Update Code Review Summary Report with Fix Review (September 2025)

- Report: [2025_09_15_trail_of_bits_security_council_update_code_review_summary_report_with_fix_review.md](<reports/2025_09_15_trail_of_bits_security_council_update_code_review_summary_report_with_fix_review.md>)
- Auditor: Trail of Bits
- Date: 2025-09-15
- Description: One engineer-week review of the changes to the Security Council contracts implementing the election process improvements (longer cohort durations, adjusted thresholds, nominee rotation), with a fix review. One Medium and one Informational finding were reported and resolved in PR #361.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/d89b171429e3c4e6c1b7e5ef559a93aef5d35d8a"><code>d89b171429e3c4e6c1b7e5ef559a93aef5d35d8a</code></a> | August 14, 2025 | <code>src/security-council-mgmt</code> (recursive directory) |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/3e4b387dba94f6f3c7d6ae8b30f631fe0e5f3c4f"><code>3e4b387dba94f6f3c7d6ae8b30f631fe0e5f3c4f</code></a> | July 21, 2026 | <code>src/security-council-mgmt</code> (recursive directory) |

## Arbitrum Governor Cancel Upgrade Review (October 2025)

- Report: [2025_10_19_offbeat_security_governor_cancel_upgrade_review.md](<reports/2025_10_19_offbeat_security_governor_cancel_upgrade_review.md>)
- Auditor: Offbeat Security
- Date: 2025-10-19
- Description: Review of the governance upgrade adding proposal cancellation to the Core and Treasury governors: the L2ArbitrumGovernorV2 implementation, the MultiProxyUpgradeAction and the forge deployment and proposal scripts, including calldata formation and address validation. One Informational finding was reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ScopeLift/arbitrum-governance"><code>ScopeLift/arbitrum-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ScopeLift/arbitrum-governance/commit/df184f2cfb903cf2c3b72a12ce36e2b949cb3489"><code>df184f2cfb903cf2c3b72a12ce36e2b949cb3489</code></a> | October 10, 2025 | <code>src/L2ArbitrumGovernorV2.sol</code><br><code>src/gov-action-contracts/gov-upgrade-contracts/upgrade-proxy/MultiProxyUpgradeAction.sol</code><br><code>scripts/forge-scripts/DeployConstants.sol</code><br><code>scripts/forge-scripts/DeployImplementation.s.sol</code><br><code>scripts/forge-scripts/DeployMultiProxyUpgradeAction.s.sol</code><br><code>scripts/forge-scripts/SubmitUpgradeProposalScript.s.sol</code><br><code>scripts/forge-scripts/utils/EncodeL2ArbSysProposal.sol</code> |

## Offchain Labs Arbitrum ArbOS 50 and 51 (Fusaka) Security Assessment (Summary Report)

- Report: [2025-12-offchain-arbos50-and-51-securityreview.md](<reports/2025-12-offchain-arbos50-and-51-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-12-01
- Description: Trail of Bits review of the ArbOS 50 (Fusaka) upgrade through client-provided diffs of Nitro and its go-ethereum fork, together with the ArbOS 50 action contract, the upgrade activation payload and the ResourceConstraintManager contract. It also reviewed nitro PR #4068 and go-ethereum PR #586, which fix retryable gas calculations as part of ArbOS 51.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/cb86fcaa6972ce2a9680762721ca489bcd8068c5"><code>cb86fcaa6972ce2a9680762721ca489bcd8068c5</code></a> | September 5, 2025 | <code>arbos/block_processor.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbos/tx_processor.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/22f4bff08ad916355b7e71c87b7f5102551a8399"><code>22f4bff08ad916355b7e71c87b7f5102551a8399</code></a> | September 15, 2025 | <code>arbos/block_processor.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbos/tx_processor.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/475b033d9f57cac5653979d62c5e981df68e7f91"><code>475b033d9f57cac5653979d62c5e981df68e7f91</code></a> | October 24, 2025 | <code>arbos/block_processor.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbos/tx_processor.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/81b4585ba4f015565ba6696dd641b16fdd7f6b15"><code>81b4585ba4f015565ba6696dd641b16fdd7f6b15</code></a> | November 25, 2025 | <code>arbos/block_processor.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>arbos/tx_processor.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/arbosState/arbosstate.go</code> (other)<br><code>arbos/internal_tx.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>precompiles/ArbRetryableTx.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/860bd9d17daa3f1fdd9ce691fce3f7cddf4ed460"><code>860bd9d17daa3f1fdd9ce691fce3f7cddf4ed460</code></a> | September 4, 2025 | <code>core/headerchain.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/ba8d8fa2d7366b2725224f82693caa3072fbd558"><code>ba8d8fa2d7366b2725224f82693caa3072fbd558</code></a> | September 12, 2025 | <code>core/headerchain.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/57fe4b732d4e640e696da40773f2dacba97e722b"><code>57fe4b732d4e640e696da40773f2dacba97e722b</code></a> | October 22, 2025 | <code>core/headerchain.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/4e7047ef0da0e03874ba2afd58f0a1cd84e2d13c"><code>4e7047ef0da0e03874ba2afd58f0a1cd84e2d13c</code></a> | November 25, 2025 | <code>core/headerchain.go</code> (other)<br><code>params/config_arbitrum.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/5882897088883eb22afbab02e0c79c9f0437e1c5"><code>5882897088883eb22afbab02e0c79c9f0437e1c5</code></a> | November 11, 2025 | <code>src/chain/ResourceConstraintManager.sol</code> |

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/32adeba02be1a85975ee410ac783e2bfdafcdcb5"><code>32adeba02be1a85975ee410ac783e2bfdafcdcb5</code></a> | November 12, 2025 | <code>src/gov-action-contracts/AIPs/ArbOS50/ArbOS50SettingsAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/4f05a6cd6b5b1795a3701d49a966e1213961010b"><code>4f05a6cd6b5b1795a3701d49a966e1213961010b</code></a> | November 13, 2025 | <code>src/gov-action-contracts/AIPs/ArbOS50/ArbOS50SettingsAction.sol</code> |

## Offchain Labs Nitro External DA Security Assessment Summary Report (December 2025)

- Report: [2026-01-offchain-nitro-external-da-securityreview.md](<reports/2026-01-offchain-nitro-external-da-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-01-12
- Description: Four engineer-week review of the Nitro external Data Availability extension in the node (prover, inbox parsing, DA provider reader and proof enhancers) and the one-step prover contract, with a fix review. One Undetermined, two Low and one Informational finding were reported and resolved.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/3f226a0ecf91ceed3688a2fc41969fae1f32d03d"><code>3f226a0ecf91ceed3688a2fc41969fae1f32d03d</code></a> | December 12, 2025 | <code>arbitrator/prover/src/machine.rs</code> (other)<br><code>arbstate/inbox.go</code> (other)<br><code>daprovider/reader.go</code> (other)<br><code>daprovider/server/provider_server.go</code> (other)<br><code>validator/proofenhancement/readpreimage_proof_enhancer.go</code> (other)<br><code>validator/proofenhancement/validatecertificate_proof_enhancer.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/2fa24850b9d8dfc2b3e671b87959313e32d7d42c"><code>2fa24850b9d8dfc2b3e671b87959313e32d7d42c</code></a> | December 16, 2025 | <code>arbstate/inbox.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/594bd587c3e7c8dc6c667c19f30cbffbb3ce6ce4"><code>594bd587c3e7c8dc6c667c19f30cbffbb3ce6ce4</code></a> | December 30, 2025 | <code>arbstate/inbox.go</code> (other)<br><code>daprovider/reader.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/de26c5f2599064924c03de38e87657ea5ab33120"><code>de26c5f2599064924c03de38e87657ea5ab33120</code></a> | January 9, 2026 | <code>daprovider/reader.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/decedd984d387b9afd6ad1b268e5f49e3cd4e2d8"><code>decedd984d387b9afd6ad1b268e5f49e3cd4e2d8</code></a> | January 14, 2026 | <code>crates/prover/src/machine.rs</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/940373b68d0e9cffa006eb9e6d0b4376138d531c"><code>940373b68d0e9cffa006eb9e6d0b4376138d531c</code></a> | December 5, 2025 | <code>src/osp/OneStepProverHostIo.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/ae9b093a3fd7e8864dd14c60a5ff49e3ecfa84b6"><code>ae9b093a3fd7e8864dd14c60a5ff49e3ecfa84b6</code></a> | January 7, 2026 | <code>src/osp/OneStepProverHostIo.sol</code> |

## Offchain Labs Arbitrum Quorum Changes Security Assessment Summary Report (February 2026)

- Report: [2026-02-offchain-arbitrum-quorum-changes-securityreview.md](<reports/2026-02-offchain-arbitrum-quorum-changes-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-02-18
- Description: Trail of Bits review of the governance proposal changing the Arbitrum DAO quorum to a delegated-voting-power basis (PR #364), the L2 governor cancellation and quorum checkpointing follow-ups (PRs #365 and #371), and the corresponding action contract deployments and payload. Two Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/74e32d4c2baf07918b3367eecb70c1f8786bb79a"><code>74e32d4c2baf07918b3367eecb70c1f8786bb79a</code></a> | October 17, 2025 | <code>src/L2ArbitrumGovernor.sol</code><br><code>src/L2ArbitrumToken.sol</code><br><code>src/gov-action-contracts/AIPs/ActivateDvpQuorumAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/a2f690adb9df17f89a810273d3d83a798daca9fb"><code>a2f690adb9df17f89a810273d3d83a798daca9fb</code></a> | November 27, 2025 | <code>src/L2ArbitrumGovernor.sol</code><br><code>src/L2ArbitrumToken.sol</code><br><code>src/gov-action-contracts/AIPs/ActivateDvpQuorumAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/1ee03ed990a1b3c06e6b4e91503c4d245bb42a8f"><code>1ee03ed990a1b3c06e6b4e91503c4d245bb42a8f</code></a> | January 26, 2026 | <code>src/L2ArbitrumGovernor.sol</code><br><code>src/L2ArbitrumToken.sol</code><br><code>src/gov-action-contracts/AIPs/ActivateDvpQuorumAction.sol</code> |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/69cd418c1f34f955abbc1cec3c5a01dde220d7f5"><code>69cd418c1f34f955abbc1cec3c5a01dde220d7f5</code></a> | February 17, 2026 | <code>src/L2ArbitrumGovernor.sol</code><br><code>src/L2ArbitrumToken.sol</code><br><code>src/gov-action-contracts/AIPs/ActivateDvpQuorumAction.sol</code> |

## Offchain Labs Stylus SDK Security Assessment (2025)

- Report: [2026-04-offchain-stylus-sdk-securityreview.md](<reports/2026-04-offchain-stylus-sdk-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-04-08
- Description: Nine engineer-week Trail of Bits review (July-August 2025) of the stylus-sdk-rs crates, the cargo-stylus binary with a focus on deployment and verification, and the StylusDeployer and CacheManager contracts in nitro-contracts. One High and three Medium findings concern cargo-stylus verification and deployment tooling; the contracts received a single Low finding.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/0b8c04e8f5f66fe6678a4f53aa15f23da417260e"><code>0b8c04e8f5f66fe6678a4f53aa15f23da417260e</code></a> | June 17, 2025 | <code>src/stylus/StylusDeployer.sol</code><br><code>src/chain/CacheManager.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/stylus-sdk-rs"><code>OffchainLabs/stylus-sdk-rs</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/stylus-sdk-rs/commit/856597767d2d24d7d93a58a970a155c5979e7903"><code>856597767d2d24d7d93a58a970a155c5979e7903</code></a> | July 18, 2025 | <code>mini-alloc</code> (recursive directory) (other)<br><code>stylus-core</code> (recursive directory) (other)<br><code>stylus-proc</code> (recursive directory) (other)<br><code>stylus-sdk</code> (recursive directory) (other)<br><code>stylus-test</code> (recursive directory) (other)<br><code>stylus-tools</code> (recursive directory) (other) |

### Repository: <a href="https://github.com/OffchainLabs/cargo-stylus"><code>OffchainLabs/cargo-stylus</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/cargo-stylus/commit/7fc66955c4ec0b0f38de9ed29cecfe6d0b04f53d"><code>7fc66955c4ec0b0f38de9ed29cecfe6d0b04f53d</code></a> | June 25, 2025 | <code>main</code> (recursive directory) (other) |

## Offchain Labs Reward Distributor Fixes Extended Summary Report (June 2026)

- Report: [2026.06-offchainlabs-rewarddistributorfixes-securityreview.md](<reports/2026.06-offchainlabs-rewarddistributorfixes-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-06-16
- Description: Review of the changes that let the reward distributor contract pay out an ERC-20 token (fund-distribution-contracts PR #44 at fafc251, April 2025), extended in June 2026 with a review of the allowance-reset fix to the Arbitrum and Optimism child-to-parent reward routers (PR #1 of the private repository at a64cc11). Testing and deployment code was excluded; one Informational finding was reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/fund-distribution-contracts"><code>OffchainLabs/fund-distribution-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/fund-distribution-contracts/commit/fafc2512f2754221a789fa9e22120c2f37b91575"><code>fafc2512f2754221a789fa9e22120c2f37b91575</code></a> | March 21, 2025 | <code>src/RewardDistributor.sol</code><br><code>script</code> (recursive directory) (explicitly not audited)<br><code>test</code> (recursive directory) (explicitly not audited) |
| <a href="https://github.com/OffchainLabs/fund-distribution-contracts/commit/a64cc110f286d803f67a8e24e2c02009910be3fa"><code>a64cc110f286d803f67a8e24e2c02009910be3fa</code></a> | May 29, 2026 | <code>src/FeeRouter/ArbChildToParentRewardRouter.sol</code><br><code>src/FeeRouter/OpChildToParentRewardRouter.sol</code> |

### Repository: <a href="https://github.com/OffchainLabs/fund-distribution-contracts-private"><code>OffchainLabs/fund-distribution-contracts-private</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

## Arbitrum ArbOS 60 and 61 Security Assessment (2026)

- Report: [2026-07-offchainlabs-arbitrumarbos6061-securityreview.md](<reports/2026-07-offchainlabs-arbitrumarbos6061-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-07-10
- Description: Twenty-four engineer-week Trail of Bits review of the ArbOS 60 and 61 upgrades in Nitro and its go-ethereum fork (Stylus program fragments, multi-dimensional constraint gas pricing, bug fixes), six nitro-contracts pull requests for ResourceConstraintManager v2 and BaseFeeManager, and the ArbOS 61 governance payload. One High finding (non-deterministic Go map iteration in the multi-gas precompiles) and eight Informational findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro"><code>OffchainLabs/nitro</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro/commit/746bda2febea6b160f56267f0727cf0bc21e9eb7"><code>746bda2febea6b160f56267f0727cf0bc21e9eb7</code></a> | February 11, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/26d4dc21f9597fcc345c5ff1eb3355eb7444cae4"><code>26d4dc21f9597fcc345c5ff1eb3355eb7444cae4</code></a> | February 22, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/fd2a5b01b24c18c21c6d6f3748f7fd887859bc44"><code>fd2a5b01b24c18c21c6d6f3748f7fd887859bc44</code></a> | March 27, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/ec997e665e5851a0e0976eb1e169b39fae532fff"><code>ec997e665e5851a0e0976eb1e169b39fae532fff</code></a> | April 30, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/3569036ece4dc0a95f3f1926165cdf33ca3456dc"><code>3569036ece4dc0a95f3f1926165cdf33ca3456dc</code></a> | May 6, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/d162cc12e8c30db9248b41e55e40450d2b4da9b8"><code>d162cc12e8c30db9248b41e55e40450d2b4da9b8</code></a> | June 2, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |
| <a href="https://github.com/OffchainLabs/nitro/commit/c9fbd05597ad51258612039dca9348ab7d03d4ee"><code>c9fbd05597ad51258612039dca9348ab7d03d4ee</code></a> | June 5, 2026 | <code>precompiles/ArbGasInfo.go</code> (other)<br><code>arbos/l2pricing/multi_gas_constraint.go</code> (other)<br><code>arbos/programs/programs.go</code> (other)<br><code>arbos/block_processor.go</code> (other)<br><code>arbos/extra_transaction_checks.go</code> (other)<br><code>arbos/l2pricing/l2pricing.go</code> (other)<br><code>arbos/l2pricing/model.go</code> (other)<br><code>arbos/l2pricing/multi_gas_fees.go</code> (other)<br><code>precompiles/ArbOwner.go</code> (other)<br><code>util/arbmath/math.go</code> (other)<br><code>util/arbmath/bips.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/go-ethereum"><code>OffchainLabs/go-ethereum</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/c59dcce8b117bcee69a792f278fd9412f0586048"><code>c59dcce8b117bcee69a792f278fd9412f0586048</code></a> | February 10, 2026 | <code>core/state_processor.go</code> (other)<br><code>core/state/statedb.go</code> (other)<br><code>core/state/journal.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/fa29c9c651a28a8f91d698a9b45e7da86ec585c9"><code>fa29c9c651a28a8f91d698a9b45e7da86ec585c9</code></a> | March 26, 2026 | <code>core/state_processor.go</code> (other)<br><code>core/state/statedb.go</code> (other)<br><code>core/state/journal.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/9c369aa02836740d2844d037721e2fba6d573328"><code>9c369aa02836740d2844d037721e2fba6d573328</code></a> | May 6, 2026 | <code>core/state_processor.go</code> (other)<br><code>core/state/statedb.go</code> (other)<br><code>core/state/journal.go</code> (other) |
| <a href="https://github.com/OffchainLabs/go-ethereum/commit/f1c5f02b29e7c499232ecbd17bc0e32801f8181c"><code>f1c5f02b29e7c499232ecbd17bc0e32801f8181c</code></a> | June 2, 2026 | <code>core/state_processor.go</code> (other)<br><code>core/state/statedb.go</code> (other)<br><code>core/state/journal.go</code> (other) |

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/57e5b37a6cb704ed80150e6aa6938d5375a0d7dc"><code>57e5b37a6cb704ed80150e6aa6938d5375a0d7dc</code></a> | March 19, 2026 | <code>src/chain/BaseFeeManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/e266f6fd3d942bf09f0a63bd8f739ee8459aef56"><code>e266f6fd3d942bf09f0a63bd8f739ee8459aef56</code></a> | March 20, 2026 | <code>src/chain/ResourceConstraintManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/3284dbd3ccf7b9fe3938e09d3490aeea78452322"><code>3284dbd3ccf7b9fe3938e09d3490aeea78452322</code></a> | March 26, 2026 | <code>src/chain/ResourceConstraintManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/2fe5abe17dbfad31a81efc25d405b50466182aa4"><code>2fe5abe17dbfad31a81efc25d405b50466182aa4</code></a> | April 1, 2026 | <code>src/chain/ResourceConstraintManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/18728ceabb9040bfbdba8a2680ac9f35d90660df"><code>18728ceabb9040bfbdba8a2680ac9f35d90660df</code></a> | April 22, 2026 | <code>src/chain/ResourceConstraintManager.sol</code> |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/53635bdd519387b5de604ad2e45ae89eda2980a7"><code>53635bdd519387b5de604ad2e45ae89eda2980a7</code></a> | April 23, 2026 | <code>src/chain/ResourceConstraintManager.sol</code> |

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/730faa2ecd0c551f21b5f9d522f360247a2589f4"><code>730faa2ecd0c551f21b5f9d522f360247a2589f4</code></a> | July 7, 2026 | <code>src/gov-action-contracts/AIPs/ArbOS61/ArbOS61SettingsAction.sol</code> |

## Offchain Labs Sequencer Feed Ticketing Summary Report (July 2026)

- Report: [2026-07-offchainlabs-sequencerfeedticketing-securityreview.md](<reports/2026-07-offchainlabs-sequencerfeedticketing-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-07-31
- Description: Nine engineer-day review of the sequencer feed ticketing contracts, which handle the accounting and purchasing of tickets for a premium sequencer feed. Only code quality findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/feed-ticket-contracts"><code>OffchainLabs/feed-ticket-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/feed-ticket-contracts/commit/9d04eb0be29733b9f302a56976a0f3148f10866e"><code>9d04eb0be29733b9f302a56976a0f3148f10866e</code></a> | June 17, 2026 | <code>src</code> (recursive directory) |

## Offchain Labs Yield-Bearing Bridge Security Assessment Summary Report (2026)

- Report: [2026-08-offchain-yield-bearing-bridge-securityreview.md](<reports/2026-08-offchain-yield-bearing-bridge-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-08-07
- Description: Four engineer-week review of the yield-bearing bridge feature of the ERC-20 token bridge (an ERC-4626 master vault and yield-bearing ERC-20 and custom gateways), with a fix review at a second commit. One High finding in the Orbit yield-bearing gateway and four Informational findings were reported; four were resolved and one was risk accepted.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/token-bridge-contracts"><code>OffchainLabs/token-bridge-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/cdbd23820e0d746e1b505cc8a4463d282a5f36d3"><code>cdbd23820e0d746e1b505cc8a4463d282a5f36d3</code></a> | April 28, 2026 | <code>contracts/tokenbridge/ethereum/gateway/AbsYbbGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitERC20Gateway.sol</code><br><code>contracts/tokenbridge/libraries/vault/MasterVault.sol</code><br><code>contracts/tokenbridge/libraries/vault/MasterVaultRoles.sol</code> |
| <a href="https://github.com/OffchainLabs/token-bridge-contracts/commit/6813a97a66c54c16a3d1a5692b45569ffae5fa22"><code>6813a97a66c54c16a3d1a5692b45569ffae5fa22</code></a> | June 26, 2026 | <code>contracts/tokenbridge/ethereum/gateway/AbsYbbGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1ArbitrumGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitERC20Gateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1OrbitYbbCustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1YbbCustomGateway.sol</code><br><code>contracts/tokenbridge/ethereum/gateway/L1YbbERC20Gateway.sol</code><br><code>contracts/tokenbridge/libraries/vault/MasterVault.sol</code><br><code>contracts/tokenbridge/libraries/vault/MasterVaultRoles.sol</code> |

## Offchain Labs TipCollectionToggler Summary Report (August 2026)

- Report: [2026-08-offchainlabs-tipcollectiontoggler-securityreview.md](<reports/2026-08-offchainlabs-tipcollectiontoggler-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-08-14
- Description: Two engineer-day Trail of Bits review of the TipCollectionToggler contract (nitro-contracts PR #439), which lets a trusted party toggle priority fee collection through the ArbOwner precompile for a limited duration. No findings were reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/nitro-contracts"><code>OffchainLabs/nitro-contracts</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/OffchainLabs/nitro-contracts/commit/87a9c8d55c6737f711396289cedec674671f523d"><code>87a9c8d55c6737f711396289cedec674671f523d</code></a> | July 15, 2026 | <code>src/chain/TipCollectionToggler.sol</code> |

## Offchain Labs L1 Voting System Summary Report (November 2026)

- Report: [trail-of-bits-arbitrum-l1-voting-system-summary-2026-11.md](<reports/trail-of-bits-arbitrum-l1-voting-system-summary-2026-11.md>)
- Auditor: Trail of Bits
- Date: 2026-11-12
- Description: Two engineer-week Trail of Bits review (August 2026, with a September fix review) of the L1 Voting system, which lets the Arbitrum DAO vote on proposals entirely on Ethereum, at commit 596cd01 (PR #9) of the private governance-private-henry repository; the same commit is served publicly by ArbitrumFoundation/governance. One Low and two Informational findings were reported and resolved.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/OffchainLabs/governance-private-henry"><code>OffchainLabs/governance-private-henry</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/ArbitrumFoundation/governance"><code>ArbitrumFoundation/governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/ArbitrumFoundation/governance/commit/596cd010fb16b5c0cf6c2dacb1872751920e2175"><code>596cd010fb16b5c0cf6c2dacb1872751920e2175</code></a> | August 20, 2026 | <code>src/L2ArbitrumGovernor.sol</code><br><code>src/l1-voting/L2StateMirror.sol</code> |

## Irrelevant reports

### Code Assessment of the Security Council AIP Smart Contracts

- Report: [irrelevant/2024_03_18_chainsecurity_security_council_aip.md](<reports/irrelevant/2024_03_18_chainsecurity_security_council_aip.md>)
- Auditor: ChainSecurity
- Date: 2024-03-18
- Description: ChainSecurity assessment of three governance action contracts that raise the non-emergency Security Council multisig threshold on Arbitrum One from 7 to 9 and conditionally update the constitution hash. Irrelevant because the scope is one-time governance action code executed through the upgrade executor.

### Offchain Labs Orbit Actions Security Assessment (August 2024)

- Report: [irrelevant/2024-08-offchainlabs-orbit-actions-securityreview.md](<reports/irrelevant/2024-08-offchainlabs-orbit-actions-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-08-29
- Description: One-week Trail of Bits review of one-time upgrade actions: the Orbit v2.1.0 contract upgrade and fast-confirmation enablement actions (orbit-actions PRs #16, #19, #20), governance actions for permissioned fast confirmation and an eight-day timelock delay (governance PRs #305, #306), and the anyTrustFastConfirmer migration in the BoLD upgrade action (nitro-contracts PR #233). Irrelevant because the whole scope is upgrade and migration action code executed once.

### Stylus Rust SDK Audit

- Report: [irrelevant/2024_09_05_open_zeppelin_security_audit_stylus_rust_sdk.md](<reports/irrelevant/2024_09_05_open_zeppelin_security_audit_stylus_rust_sdk.md>)
- Auditor: OpenZeppelin
- Date: 2024-09-05
- Description: OpenZeppelin audit of the OffchainLabs/stylus-sdk-rs repository at commit 62bd831: procedural macros, core SDK modules, the mini allocator and example contracts used to write Stylus programs in Rust. Irrelevant because the SDK is a developer library compiled into user programs, not Arbitrum protocol or prover logic.

### RegisterAndSetArbCustomGateway Governance Action Security Assessment (Summary Report)

- Report: [irrelevant/2024-08-offchainlabs-register-and-set-arb-custom-gateway-action-governance-action-securityreview.md](<reports/irrelevant/2024-08-offchainlabs-register-and-set-arb-custom-gateway-action-governance-action-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-09-26
- Description: Trail of Bits review of the RegisterAndSetArbCustomGateway governance action (governance PR #308), which migrates the RARI token to a custom gateway. Irrelevant because the scope is a one-time governance action; no issues were found.

### Contracts for Stylus Audit (October 2024)

- Report: [irrelevant/2024_10_17_openzeppelin_contracts_for_stylus_v0.1.0_audit.md](<reports/irrelevant/2024_10_17_openzeppelin_contracts_for_stylus_v0.1.0_audit.md>)
- Auditor: OpenZeppelin
- Date: 2024-10-17
- Description: OpenZeppelin audit of its own OpenZeppelin/rust-contracts-stylus library (v0.1.0, commit 42c859f) providing ERC-20, ERC-721 and utility modules for Stylus developers. Classified irrelevant because it is an external contract library rather than Arbitrum protocol logic; one Medium and six Low findings were reported.

### Stylus Emergency Fixes Review Security Assessment (Summary Report)

- Report: [irrelevant/2024-10-offchain-stylus-emergency-fixes-securityreview.md](<reports/irrelevant/2024-10-offchain-stylus-emergency-fixes-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-10-23
- Description: Review of fixes for high-severity Stylus issues found after deployment (Go and Rust changes in the private nitro-private repository) and of the ArbOS 32 upgrade and Stylus emergency governance actions in the private governance-private repository. Irrelevant: both repositories are private and the Solidity part is one-time governance action code.

### Offchain Labs BoLD Optimized History Commitment Security Assessment Summary Report (October 2024)

- Report: [irrelevant/2024-10-offchain-bold-optimized-history-commit-securityreview.md](<reports/irrelevant/2024-10-offchain-bold-optimized-history-commit-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2024-11-08
- Description: One-week Trail of Bits review of the optimized history commitment computation (Go code in bold PRs #681 and #691) used by BoLD validators off-chain, including differential testing against the unoptimized implementation. Classified irrelevant because the scope is limited to off-chain validator software; one Medium floating-point finding was reported.

### Offchain Labs Disable Gateway Action Summary Report (March 2025)

- Report: [irrelevant/2025-03-offchain-disablegateway-action-securityreview.md](<reports/irrelevant/2025-03-offchain-disablegateway-action-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-03-12
- Description: Two engineer-day review of the one-time governance action that disables the USDT standard gateway for deposits in preparation for USDT0 (governance PR #334). No issues were reported.

### Offchain Labs Sequencer Liveness Security Assessment (Summary Report)

- Report: [irrelevant/2025-03-offchain-sequencer-liveness-securityreview.md](<reports/irrelevant/2025-03-offchain-sequencer-liveness-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-03-31
- Description: Three engineer-week review of the core Arbitrum Sequencer code (the loop that validates and feeds transactions into ArbOS) at commit fcb4018 of a private audit repository, focused on correctness and liveness. Irrelevant: offchain node software.

### Offchain Labs SetCoreGovernorQuorumAction Summary Report (June 2025)

- Report: [irrelevant/2025-06-offchain-setcoregovernorquorumaction-securityreview.md](<reports/irrelevant/2025-06-offchain-setcoregovernorquorumaction-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-06-16
- Description: Six engineer-day Trail of Bits manual review of the SetCoreGovernorQuorumAction and SetConstitutionHashAction governance proposals (governance PRs #341 and #346), which lower the DAO quorum from 5% to 4.5% and update the constitution hash. Irrelevant because the whole scope is one-time governance action code.

### Stylus Contracts Library v0.2.0 Audit

- Report: [irrelevant/2025_06_17_openzeppelin_stylus_contracts_library_v0.2.0_audit.md](<reports/irrelevant/2025_06_17_openzeppelin_stylus_contracts_library_v0.2.0_audit.md>)
- Auditor: OpenZeppelin
- Date: 2025-06-17
- Description: OpenZeppelin audit of its own OpenZeppelin/rust-contracts-stylus repository: the crypto library and the Rust contracts library for Stylus (access control, tokens, utilities). Irrelevant because it is a third-party library for application developers, not Arbitrum protocol logic.

### Stylus Contracts Library v0.3.0 Audit (September 2025)

- Report: [irrelevant/2025_09_08_openzeppelin_stylus_contracts_library_v0.3.0_audit.md](<reports/irrelevant/2025_09_08_openzeppelin_stylus_contracts_library_v0.3.0_audit.md>)
- Auditor: OpenZeppelin
- Date: 2025-09-08
- Description: OpenZeppelin audit of the rust-contracts-stylus library changes at commit 231d4f1 (v0.3.0-rc.1). Classified irrelevant because it is an external Stylus contract and cryptography library rather than Arbitrum protocol logic.

### Arbitrum Chains Genesis File Generator Summary Report (December 2025)

- Report: [irrelevant/2025-12-offchain-arbitrum-chains-genesis-generator-securityreview.md](<reports/irrelevant/2025-12-offchain-arbitrum-chains-genesis-generator-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2025-12-01
- Description: Eight engineer-day Trail of Bits review of the genesis file generator script that lets Arbitrum chains start with a predefined state, including the third-party contracts it pre-deploys (commit 59f69a9). Irrelevant offchain, one-time tooling; one Undetermined finding was reported.

### Arbitrum Stylus SDK v0.10 Audit

- Report: [irrelevant/2025_12_10_open_zeppelin_stylus_sdk_v0_10_audit.md](<reports/irrelevant/2025_12_10_open_zeppelin_stylus_sdk_v0_10_audit.md>)
- Auditor: OpenZeppelin
- Date: 2025-12-10
- Description: OpenZeppelin audit of the changes in OffchainLabs/stylus-sdk-rs v0.10-rc.1 (commit 4003c3f): the Stylus Rust SDK crates and the cargo-stylus and stylus-tools command line tooling for building, deploying and verifying contracts. Irrelevant because the scope is a developer SDK and offchain tooling, not Arbitrum protocol logic.

### Arbitrum Stylus SDK Pull Request #370 Audit (December 2025)

- Report: [irrelevant/2025_12_19_open_zeppelin_stylus_sdk_pull_request_370_audit.md](<reports/irrelevant/2025_12_19_open_zeppelin_stylus_sdk_pull_request_370_audit.md>)
- Auditor: OpenZeppelin
- Date: 2025-12-19
- Description: OpenZeppelin audit of the changes in stylus-sdk-rs pull request #370 at commit 8e2202c, which adds the usertrace command and debugger options for replay to cargo-stylus. Classified irrelevant because it is offchain developer tooling.

### Offchain Labs 3.2.0 Upgrade Action Contract Summary Report (July 2026)

- Report: [irrelevant/2026-07-offchainlabs-3.2.0-upgradeactioncontract-securityreview.md](<reports/irrelevant/2026-07-offchainlabs-3.2.0-upgradeactioncontract-securityreview.md>)
- Auditor: Trail of Bits
- Date: 2026-07-31
- Description: Four engineer-day review of the arbitrum-chain-actions action contract that upgrades the rollup proxy implementations of an existing rollup from nitro-contracts v3.1.0 to v3.2.0. It is one-time upgrade code; no findings were reported.

### Offchain Labs OSP Soundness Guard Summary Report (September 2026)

- Report: [irrelevant/trail-of-bits-arbitrum-osp-soundness-guard-2026-09.md](<reports/irrelevant/trail-of-bits-arbitrum-osp-soundness-guard-2026-09.md>)
- Auditor: Trail of Bits
- Date: 2026-09-15
- Description: Eight engineer-day Trail of Bits review of the BoLD OSP Soundness Guard contract and its PauseExecutor, a circuit breaker that pauses the challenge protocol when two rival length-one SmallStep edges can both be one-step-proven, at commit 12204ae of the private nitro-contracts-private repository. Irrelevant because the repository is private and inaccessible; two Informational findings were reported.

### Offchain Labs Glamsterdam Gas Parameters Security Assessment (Summary Report)

- Report: [irrelevant/trail-of-bits-arbitrum-glamsterdam-gas-parameters-2026-10.md](<reports/irrelevant/trail-of-bits-arbitrum-glamsterdam-gas-parameters-2026-10.md>)
- Auditor: Trail of Bits
- Date: 2026-10-19
- Description: Four engineer-day review of the governance actions (fork gate and gas parameter update action) and the generated proposal payload that update ArbOS gas parameters on Arbitrum One and Nova for the Ethereum Glamsterdam upgrade. Irrelevant: one-time governance action code; no issues were reported.

### Offchain Labs Stylus Permissioned Deployer Summary Report (November 2026)

- Report: [irrelevant/trail-of-bits-arbitrum-stylus-permissioned-deployer-2026-11.md](<reports/irrelevant/trail-of-bits-arbitrum-stylus-permissioned-deployer-2026-11.md>)
- Auditor: Trail of Bits
- Date: 2026-11-06
- Description: Three engineer-day Trail of Bits review of the StylusPermissionedDeployer, ActivationGasSetter and InstallStylusPermissionedDeployerAction contracts, which make Stylus program activation permissioned on Arbitrum One, Nova and Sepolia, at commit 3c31811 of the private nitro-contracts-private repository. Irrelevant because the repository is private and inaccessible; one Informational finding was reported.
