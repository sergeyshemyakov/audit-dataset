# Audit source summary: compound

Generated from [audit-summary.json](audit-summary.json). Do not edit manually.
Commit dates use Git committer timestamps (UTC). Paths are EVM contracts unless marked zk, cairo or other.

## Compound Finance - Timelock Audit

- Report: [OpenZeppelin - Compound Timelock Audit.md](<reports/OpenZeppelin - Compound Timelock Audit.md>)
- Auditor: OpenZeppelin
- Date: 2019-10-23
- Description: OpenZeppelin diff audit of the Compound patch between commits f385d71 and f244c22 that introduced the Timelock contract and the Comptroller pauseGuardian role, with a fix review at commit 681833a. Timelock is a new file in the patch and is therefore fully covered; the other scoped contracts are covered only for their changes.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/f244c2270f905287cb731d8fd3693ac77f8404f9/contracts/CErc20.sol"><code>f244c2270f905287cb731d8fd3693ac77f8404f9</code></a> | October 7, 2019 | <code>contracts/CErc20.sol</code><br><code>contracts/CEther.sol</code><br><code>contracts/CToken.sol</code><br><code>contracts/Comptroller.sol</code><br><code>contracts/ComptrollerStorage.sol</code><br><code>contracts/ErrorReporter.sol</code><br><code>contracts/Exponential.sol</code><br><code>contracts/Timelock.sol</code><br><code>contracts/Unitroller.sol</code> |
| <a href="https://github.com/compound-finance/compound-protocol/blob/681833a557a282fba5441b7d49edb05153bb28ec/contracts/CToken.sol"><code>681833a557a282fba5441b7d49edb05153bb28ec</code></a> | October 12, 2019 | <code>contracts/CToken.sol</code><br><code>contracts/Comptroller.sol</code><br><code>contracts/Timelock.sol</code> |

## Compound Alpha Governance System Audit

- Report: [OpenZeppelin - Compound Alpha Governance System Audit.md](<reports/OpenZeppelin - Compound Alpha Governance System Audit.md>)
- Auditor: OpenZeppelin
- Date: 2020-02-25
- Description: OpenZeppelin audit of the Compound Governance Token (COMP) and Governor Alpha contracts at commit 6858417, with a follow-up review of commit f5976a8 that fixed H02; H01 (unbounded number of proposal actions) stays open. The report cites the private compound-protocol-alpha repository, but both commits are reachable in the public compound-finance/compound-protocol repository, which is where the scope is recorded.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol-alpha"><code>compound-finance/compound-protocol-alpha</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/6858417c91921208c0b3ff342b11065c09665b1b/contracts/Governance/Comp.sol"><code>6858417c91921208c0b3ff342b11065c09665b1b</code></a> | January 16, 2020 | <code>contracts/Governance/Comp.sol</code><br><code>contracts/Governance/GovernorAlpha.sol</code> |
| <a href="https://github.com/compound-finance/compound-protocol/blob/f5976a8a1dcf4e14e435e5581bade8ef6b5d38ea/contracts/Governance/Comp.sol"><code>f5976a8a1dcf4e14e435e5581bade8ef6b5d38ea</code></a> | January 23, 2020 | <code>contracts/Governance/Comp.sol</code><br><code>contracts/Governance/GovernorAlpha.sol</code> |

## Compound Governance Security Assessment

- Report: [Trail of Bits - Compound Governance.md](<reports/Trail of Bits - Compound Governance.md>)
- Auditor: Trail of Bits
- Date: 2020-02-28
- Description: Trail of Bits review of the Compound Governance Token (Comp.sol) and GovernorAlpha.sol, including their interactions with Timelock.sol, at commit 55729b3 (version 2.5-rc1) of the compound-protocol-alpha repository; three informational findings. The commit is reachable in the public compound-finance/compound-protocol repository, where the scope is recorded.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol-alpha"><code>compound-finance/compound-protocol-alpha</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| _None recorded_ | — | _None recorded_ |

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/55729b31b85220ab42e26d7b6db0ff6c0eb0dd23/contracts/Governance/Comp.sol"><code>55729b31b85220ab42e26d7b6db0ff6c0eb0dd23</code></a> | February 8, 2020 | <code>contracts/Governance/Comp.sol</code><br><code>contracts/Governance/GovernorAlpha.sol</code><br><code>contracts/Timelock.sol</code> |

## Compound Governor Bravo Audit

- Report: [OpenZeppelin - Compound Governor Bravo Audit.md](<reports/OpenZeppelin - Compound Governor Bravo Audit.md>)
- Auditor: OpenZeppelin
- Date: 2021-02-12
- Description: OpenZeppelin audit of Compound&#x27;s upgradeable Governor Bravo governance (GovernorBravoDelegate, GovernorBravoDelegator and GovernorBravoInterfaces) at commit f86c247 of pull request #91, with no critical or high severity findings. Fixes for the medium and lower findings were reviewed as pull requests #4 to #10 in the Arr00-Blurr/compound-protocol fork.
- Code the report does not list: excluded by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/f86c247f6f81e14f8e0fd78402653a0b8371266a/contracts/Governance/GovernorBravoDelegate.sol"><code>f86c247f6f81e14f8e0fd78402653a0b8371266a</code></a> | January 26, 2021 | <code>contracts/Governance/GovernorBravoDelegate.sol</code><br><code>contracts/Governance/GovernorBravoDelegator.sol</code><br><code>contracts/Governance/GovernorBravoInterfaces.sol</code> |

### Repository: <a href="https://github.com/Arr00-Blurr/compound-protocol"><code>Arr00-Blurr/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/a3f69611180ee008cffd4048ce9137271bfe1a83/contracts/Governance/GovernorBravoDelegator.sol"><code>a3f69611180ee008cffd4048ce9137271bfe1a83</code></a> | February 15, 2021 | <code>contracts/Governance/GovernorBravoDelegator.sol</code> |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/feb7f5aa204e644fbe2dcb5cf30664acded9df09/contracts/Governance/GovernorBravoDelegate.sol"><code>feb7f5aa204e644fbe2dcb5cf30664acded9df09</code></a> | February 16, 2021 | <code>contracts/Governance/GovernorBravoDelegate.sol</code> |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/413fce0c4e3b97f80465000354ef8f4091c2de81/contracts/Governance/GovernorBravoInterfaces.sol"><code>413fce0c4e3b97f80465000354ef8f4091c2de81</code></a> | February 17, 2021 | <code>contracts/Governance/GovernorBravoInterfaces.sol</code> |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/2da44f2ef1fadf4359b2469c31af3cab95553637/contracts/Governance/GovernorBravoDelegate.sol"><code>2da44f2ef1fadf4359b2469c31af3cab95553637</code></a> | February 18, 2021 | <code>contracts/Governance/GovernorBravoDelegate.sol</code> |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/ac040f9f462bfc80c4b5817c062267e34285b087/contracts/Governance/GovernorBravoDelegator.sol"><code>ac040f9f462bfc80c4b5817c062267e34285b087</code></a> | February 23, 2021 | <code>contracts/Governance/GovernorBravoDelegator.sol</code><br><code>contracts/Governance/GovernorBravoDelegate.sol</code> |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/bd807558a01f74ade300366b4e96b6c9ce6dd3cc/contracts/Governance/GovernorBravoDelegate.sol"><code>bd807558a01f74ade300366b4e96b6c9ce6dd3cc</code></a> | February 23, 2021 | <code>contracts/Governance/GovernorBravoDelegate.sol</code> |
| <a href="https://github.com/Arr00-Blurr/compound-protocol/blob/149849ddc9528b5675ab5937a2abd4f0b8995e68/contracts/Governance/GovernorBravoDelegate.sol"><code>149849ddc9528b5675ab5937a2abd4f0b8995e68</code></a> | February 23, 2021 | <code>contracts/Governance/GovernorBravoDelegate.sol</code> |

## Compound Protocol Security Assessment

- Report: [trail-of-bits-compound-protocol-security-assessment-2019-08.md](<reports/trail-of-bits-compound-protocol-security-assessment-2019-08.md>)
- Auditor: Trail of Bits
- Date: 2019-08-16
- Description: Trail of Bits assessment of all smart contracts, tests and off-chain code of the compound-protocol repository at commit f385d71, with a status review of the findings of its earlier Compound assessments. One new High finding (26) is reported and the earlier High findings 18 and 22 are reported as still not addressed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/tree/f385d71983ae5c5799faae9b2dfea43e5cf75262/contracts"><code>f385d71983ae5c5799faae9b2dfea43e5cf75262</code></a> | August 5, 2019 | <code>contracts</code> (recursive directory)<br><code>contracts/Comptroller.sol</code> |

## Governor Bravo Signature Voting Audit

- Report: [openzeppelin-compound-governor-bravo-signature-voting-2023-09.md](<reports/openzeppelin-compound-governor-bravo-signature-voting-2023-09.md>)
- Auditor: OpenZeppelin
- Date: 2023-09-08
- Description: OpenZeppelin audit of the new and changed functions of GovernorBravoDelegate (proposeInternal, propose, proposeBySig, castVoteWithReasonBySig) at commit c965703 of compound-governance, with no critical or high severity findings. The fix of note N-01 was reviewed at commit bae4447.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-governance"><code>compound-finance/compound-governance</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-governance/blob/c96570375f6696baa576f760642d55ab28aa7340/contracts/GovernorBravoDelegate.sol"><code>c96570375f6696baa576f760642d55ab28aa7340</code></a> | August 7, 2023 | <code>contracts/GovernorBravoDelegate.sol</code> |
| <a href="https://github.com/compound-finance/compound-governance/blob/bae4447931ebb070fe8a342bc9b10f34437c4cbe/contracts/GovernorBravoDelegate.sol"><code>bae4447931ebb070fe8a342bc9b10f34437c4cbe</code></a> | September 7, 2023 | <code>contracts/GovernorBravoDelegate.sol</code> |

## Quark

- Report: [abdk-compound-quark-2024-04.md](<reports/abdk-compound-quark-2024-04.md>)
- Auditor: ABDK Consulting
- Date: 2024-04-09
- Description: ABDK Consulting audit of the Compound Quark wallet contracts (CodeJar, QuarkWallet, QuarkStateManager, the wallet proxy and factory, BatchExecutor, the core scripts and the terminal scripts) at commit d67860f, with a review of the code with fixes at commit b2ab0d6. Three major issues were found: CVF-4 and CVF-6 are fixed, CVF-9 was not changed.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/quark"><code>compound-finance/quark</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/quark/blob/d67860fa8fc4e94cf54d3ee6931ca52c5d4ea07d/codejar/src/CodeJar.sol"><code>d67860fa8fc4e94cf54d3ee6931ca52c5d4ea07d</code></a> | December 22, 2023 | <code>codejar/src/CodeJar.sol</code><br><code>codejar/src/CodeJarStub.sol</code><br><code>quark-core/src/QuarkScript.sol</code><br><code>quark-core/src/QuarkStateManager.sol</code><br><code>quark-core/src/QuarkWallet.sol</code><br><code>quark-core/src/periphery/BatchExecutor.sol</code><br><code>quark-core-scripts/src/lib/UniswapFactoryAddress.sol</code><br><code>quark-core-scripts/src/Ethcall.sol</code><br><code>quark-core-scripts/src/Multicall.sol</code><br><code>quark-core-scripts/src/UniswapFlashLoan.sol</code><br><code>quark-core-scripts/src/UniswapFlashSwapExactOut.sol</code><br><code>quark-proxy/src/QuarkWalletProxyFactory.sol</code><br><code>quark-proxy/src/QuarkMinimalProxy.sol</code><br><code>terminal-scripts/src/interfaces/IComet.sol</code><br><code>terminal-scripts/src/interfaces/ICometRewards.sol</code><br><code>terminal-scripts/src/TerminalScript.sol</code> |
| <a href="https://github.com/compound-finance/quark/blob/b2ab0d61425331f3a1c17e53cbb6875437f791c5/src/codejar/src/CodeJar.sol"><code>b2ab0d61425331f3a1c17e53cbb6875437f791c5</code></a> | March 15, 2024 | <code>src/codejar/src/CodeJar.sol</code><br><code>src/quark-core/src/QuarkScript.sol</code><br><code>src/quark-core/src/QuarkStateManager.sol</code><br><code>src/quark-core/src/QuarkWallet.sol</code><br><code>src/quark-core/src/periphery/BatchExecutor.sol</code><br><code>src/quark-core-scripts/src/lib/UniswapFactoryAddress.sol</code><br><code>src/quark-core-scripts/src/Ethcall.sol</code><br><code>src/quark-core-scripts/src/Multicall.sol</code><br><code>src/quark-core-scripts/src/UniswapFlashLoan.sol</code><br><code>src/quark-core-scripts/src/UniswapFlashSwapExactOut.sol</code><br><code>src/quark-proxy/src/QuarkWalletProxyFactory.sol</code><br><code>src/quark-proxy/src/QuarkMinimalProxy.sol</code> |

## Compound Audit

- Report: [openzeppelin-compound-audit-2019-08.md](<reports/openzeppelin-compound-audit-2019-08.md>)
- Auditor: OpenZeppelin
- Date: 2019-08-23
- Description: OpenZeppelin audit of a listed subset of the compound-protocol contracts (CToken, CErc20, CEther, Comptroller, Unitroller, the interest rate model and their math, storage, interface and error-reporting contracts) at commit f385d71; the Price Oracle system was not reviewed. Two high severity issues were found (Interest-Free Loans, Counterproductive Incentives) and no fix review is reported.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/f385d71983ae5c5799faae9b2dfea43e5cf75262/contracts/CarefulMath.sol"><code>f385d71983ae5c5799faae9b2dfea43e5cf75262</code></a> | August 5, 2019 | <code>contracts/CarefulMath.sol</code><br><code>contracts/CErc20.sol</code><br><code>contracts/CEther.sol</code><br><code>contracts/Comptroller.sol</code><br><code>contracts/ComptrollerInterface.sol</code><br><code>contracts/ComptrollerStorage.sol</code><br><code>contracts/CToken.sol</code><br><code>contracts/EIP20Interface.sol</code><br><code>contracts/EIP20NonStandardInterface.sol</code><br><code>contracts/ErrorReporter.sol</code><br><code>contracts/Exponential.sol</code><br><code>contracts/InterestRateModel.sol</code><br><code>contracts/Maximillion.sol</code><br><code>contracts/ReentrancyGuard.sol</code><br><code>contracts/Unitroller.sol</code><br><code>contracts/WhitePaperInterestRateModel.sol</code><br><code>contracts/AnchorPriceOracle.sol</code> (explicitly not audited)<br><code>contracts/PriceOracle.sol</code> (explicitly not audited)<br><code>contracts/PriceOracleProxy.sol</code> (explicitly not audited)<br><code>contracts/SimplePriceOracle.sol</code> (explicitly not audited) |

## Compound Finance (MCD and DSR Integration Audit)

- Report: [openzeppelin-compound-mcd-dsr-integration-2020-02.md](<reports/openzeppelin-compound-mcd-dsr-integration-2020-02.md>)
- Auditor: OpenZeppelin
- Date: 2020-02-09
- Description: OpenZeppelin diff audit of the contracts added or changed in the contracts directory between commits bcf0bc7 and 9ea64dd of compound-protocol, which integrate Multi-collateral DAI and the DAI Savings Rate: the new CDaiDelegate and DAIInterestRateModel files and the changes to JumpRateModel. Maker&#x27;s contracts were not audited and no critical or high severity issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/9ea64ddd166a78b264ba8006f688880085eeed13/contracts/JumpRateModel.sol"><code>9ea64ddd166a78b264ba8006f688880085eeed13</code></a> | December 6, 2019 | <code>contracts/JumpRateModel.sol</code><br><code>contracts/CDaiDelegate.sol</code><br><code>contracts/DAIInterestRateModel.sol</code> |

## Compound: Tether Integration Audit

- Report: [openzeppelin-compound-tether-integration-2020-04.md](<reports/openzeppelin-compound-tether-integration-2020-04.md>)
- Auditor: OpenZeppelin
- Date: 2020-04-26
- Description: OpenZeppelin audit of the patch at commit 65e870f (cited in Compound&#x27;s private compound-protocol-alpha repository; the same commit is served by the public compound-protocol repository) that adds USDT to PriceOracleProxy, changes PriceOracle and SimplePriceOracle, and applies gas optimizations to CToken and CErc20Delegator. No critical or high severity issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/65e870f7f45dca0a7a3a70209da9c5aec9d27c13/contracts/PriceOracleProxy.sol"><code>65e870f7f45dca0a7a3a70209da9c5aec9d27c13</code></a> | April 13, 2020 | <code>contracts/PriceOracleProxy.sol</code><br><code>contracts/PriceOracle.sol</code><br><code>contracts/SimplePriceOracle.sol</code><br><code>contracts/CToken.sol</code><br><code>contracts/CErc20Delegator.sol</code> |

## Compound COMP Distribution System Audit

- Report: [openzeppelin-compound-comp-distribution-system-2020-05.md](<reports/openzeppelin-compound-comp-distribution-system-2020-05.md>)
- Auditor: OpenZeppelin
- Date: 2020-05-22
- Description: OpenZeppelin audit of the code related to the new COMP distribution system at commit a303a32 (cited in Compound&#x27;s private compound-protocol-alpha repository; the same commit is served by the public compound-protocol repository), mostly in Comptroller.sol and ComptrollerStorage.sol, with one note that also concerns the new Dripper contract. No critical, high, medium or low severity issues were found.
- Code the report does not list: not mentioned by the report

### Repository: <a href="https://github.com/compound-finance/compound-protocol"><code>compound-finance/compound-protocol</code></a>

| Revision | Commit date | Audited files or directories |
| --- | --- | --- |
| <a href="https://github.com/compound-finance/compound-protocol/blob/a303a3259286869d0a4aae967d7cb9e55db39c37/contracts/Comptroller.sol"><code>a303a3259286869d0a4aae967d7cb9e55db39c37</code></a> | May 8, 2020 | <code>contracts/Comptroller.sol</code><br><code>contracts/ComptrollerStorage.sol</code><br><code>contracts/Flywheel/Dripper.sol</code> |

## Irrelevant reports

### Compound v2 Security Assessment

- Report: [irrelevant/trail-of-bits-compound-v2-security-assessment-2019-04.md](<reports/irrelevant/trail-of-bits-compound-v2-security-assessment-2019-04.md>)
- Auditor: Trail of Bits
- Date: 2019-04-08
- Description: Trail of Bits assessment of the Compound v2 smart contracts (CToken, Comptroller, Unitroller upgrade mechanism) at release v2.1-Beta1 and commits 4c93c93 and b7475c1 of the money-market repository. That repository is private and the commits are not reachable in the public compound-protocol repository.
