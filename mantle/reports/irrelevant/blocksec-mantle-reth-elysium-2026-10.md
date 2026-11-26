# **Report for Reth**

## Date: October 8, 2026 Version: 1.0 Contact: contact@blocksec.com


### **Contents**

**Chapter 1 Introduction** **1**

1.1 About the Audit Target . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 1

1.2 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2

1.3 Procedure of Auditing . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2

1.3.1 Security Issues . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3

1.3.2 Additional Recommendation . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3

1.4 Security Model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


**Chapter 2 Findings** **5**

2.1 Security Issue . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

2.1.1 Inconsistent decoding of `_ethTxValue` across L2 clients . . . . . . . . . . . 5

2.1.2 Incorrect state handling of revived FIFO entries during deduplication . . . 6

2.1.3 Incorrect RPC extension hook composition prevents Mantle RPC initialization 7

2.1.4 Incorrect L1 data fee estimation in the function `mantle_arsia_check_funds()` 11

2.1.5 Double deduction of `SDM` refunds understates preconfirmation gas account
ing . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

2.1.6 Missing access and authorization lists from the L1 fee estimation envelope 15

2.2 Recommendation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

2.2.1 Include the L1 and operator fee in the balance pre-check of the function

`handle_inner()` . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

2.2.2 Perform transaction deduplication before preconfirmation admission checks 18

2.2.3 Prevent responder overwrites during concurrent preconfirmation retries

for the same transaction hash . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

2.3 Note . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

2.3.1 Potential centralization risk . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


**Report Manifest**


<u><mark>Item</mark></u> <u><mark>Description</mark></u>
<u>Client</u> <u>Mantle</u>
<u>Target</u> <u>Reth</u>


**Version History**


<u><mark>Version</mark></u> <u><mark>Date</mark></u> <u><mark>Description</mark></u>
<u>1.0</u> <u>October 8, 2026</u> <u>First release</u>


**Signature**


Digitally signed by: BlockSec (https://blocksec.com)

SHA1 digest of public key: BAB106D3708BC6DE0963CE05E9478C24B326AE1C

Date: 2026-10-29 08:13:39+0000


**About** **BlockSec** [BlockSec](https://www.blocksec.com) focuses on the security of the blockchain ecosystem and col
laborates with leading DeFi projects to secure their products. BlockSec is founded by top
notch security researchers and experienced experts from both academia and industry. They

have published multiple blockchain security papers in prestigious conferences, reported sev
eral zero-day attacks of DeFi applications, and successfully protected digital assets that are

worth more than 14 million dollars by blocking multiple attacks. [They can be reached at Email,](mailto:contact@blocksec.com)

[Twitter and Medium.](https://twitter.com/BlockSecTeam)


### **Chapter 1 Introduction**

##### **1.1 About the Audit Target**

<u><mark>Information</mark></u> <u><mark>Description</mark></u>
<u>Type</u> <u>Smart Contract</u>
<u>Language</u> <u>Rust</u>
<u>Approach</u> <u>Semi-automatic and manual verification</u>


The audit target (hereinafter referred to as the Target) of this audit is the code repository <sup>1</sup> of Reth of Mantle.


Mantle is an Ethereum Layer 2 (L2) network built on the OP Stack, with MNT as its gas

token and BVM-ETH as its L2 representation of ETH. This audit covers Mantle’s customized

fork of the Rust execution client reth, implemented in mantle-reth and op-reth. The client adds

the Everest, Skadi, Limb, and Arsia hardforks and their activation rules, genesis construction

for supported Mantle networks, and Layer 1 (L1) deposit processing with MNT and BVM-ETH

minting and transfers. It also implements a frozen base fee mechanism and a data availability

(DA) fee model with L1 data fees, operator fees, and a token ratio. Its preconfirmation trans
action flow uses a dedicated transaction pool, a remote procedure call (RPC) entry point, and

a journal for recovery after a restart. Additional RPC methods provide Mantle-specific fee es
timation.


Note this audit focuses on the codes located in the following directories/files:


op-reth/crates/consensus/src/lib.rs

op-reth/crates/evm/src/l1.rs

op-reth/crates/evm/src/build.rs

op-reth/crates/node/src/engine.rs

op-reth/crates/payload/src/validator.rs

op-reth/crates/rpc/src/eth/receipt.rs

op-reth/crates/rpc/src/eth/call.rs

op-reth/crates/rpc/src/eth/transaction.rs

op-reth/crates/rpc/src/engine.rs

op-reth/crates/rpc/src/error.rs

op-reth/crates/rpc/src/sequencer.rs

op-reth/crates/txpool/src/validator.rs

mantle-reth/crates/chainspec/

mantle-reth/crates/cli/

mantle-reth/crates/eth-api/

mantle-reth/crates/rpc-ext/

mantle-reth/crates/preconf/

patches/reth-provider/src/providers/state/mod.rs

patches/reth-provider/src/providers/state/latest.rs


1 `[https://github.com/mantle-xyz/reth](https://github.com/mantle-xyz/reth)`


patches/reth-trie-common/src/proofs.rs(StorageMultiProof/DecodedStorageMultiProof::storage_pr

patches/reth-transaction-pool/src/traits.rs/extra_balance_cost()

patches/reth-transaction-pool/src/pool/txpool.rs

patches/reth-transaction-pool/src/lib.rs

patches/reth-transaction-pool/src/validate/eth.rs

patches/reth-transaction-pool/src/validate/mod.rs

Other files are not within the scope of the audit. Additionally, all dependencies of the

Target are considered reliable in terms of both functionality and security, and are therefore not

included in the audit scope.


The auditing process is iterative. Specifically, we would audit the commits that fix the

discovered issues. If there are new issues, we will continue this process. The commit SHA

values during the audit are shown in the following table. Our audit report is responsible for the

code in the initial version ( `Version` `1` ), as well as new code (in the following versions) to fix

issues in the audit report. Code prior to and including the baseline version ( `Version` `0` ), where

applicable, is outside the scope of this audit and assumes to be reliable and secure.


<u><mark>Project</mark></u> <u><mark>Version</mark></u> <u><mark>Commit Hash</mark></u>

```
                 Version 1 c4a1f11803d2bc37cd6e8a4e3bb8737c0ca23705
```

Reth
```
                 Version 2 bcc99c42909291948a79e0c84467e2cc20e8e95c

##### **1.2 Disclaimer**

```

This audit report does not constitute investment advice or a personal recommendation.

It does not consider, and should not be interpreted as considering or having any bearing on,

the potential economics of a token, token sale or any other product, service or other asset.

Any entity should not rely on this report in any way, including for the purpose of making any

decisions to buy or sell any token, product, service or other asset.


This audit report is not an endorsement of any particular project or team, and the re
port does not guarantee the security of any particular project. This audit does not give any

warranties on discovering all security issues of the Target, i.e., the evaluation result does not

guarantee the nonexistence of any further findings of security issues. As one audit cannot be

considered comprehensive, we always recommend proceeding with independent audits and a

public bug bounty program to ensure the security of the Target.


The scope of this audit is limited to the code mentioned in Section 1.1. Unless explic
itly specified, the security of the language itself (e.g., the solidity language), the underlying

compiling toolchain and the computing infrastructure are out of the scope.

##### **1.3 Procedure of Auditing**


We perform the audit according to the following procedure.

 - **Vulnerability** **Detection** We first scan the Target with automatic code analyzers, and

then manually verify (reject or confirm) the issues reported by them.


2


   - **Semantic Analysis** We study the business logic of the Target and conduct further in
vestigation on the possible vulnerabilities using an automatic fuzzing tool (developed by

our research team). We also manually analyze possible attack scenarios with indepen
dent auditors to cross-check the result.

   - **Recommendation** We provide some useful advice to developers from the perspective

of good programming practice, including gas optimization, code style, and etc.

We show the main concrete checkpoints in the following.


**1.3.1** **Security Issues**


_∗_ Access control

_∗_ Permission management

_∗_ Whitelist and blacklist mechanisms

_∗_ Initialization consistency

_∗_ Improper use of the proxy system

_∗_ Reentrancy

_∗_ Denial of Service (DoS)

_∗_ Untrusted external call and control flow

_∗_ Exception handling

_∗_ Data handling and flow

_∗_ Events operation

_∗_ Error-prone randomness

_∗_ Oracle security

_∗_ Business logic correctness

_∗_ Semantic and functional consistency

_∗_ Emergency mechanism

_∗_ Economic and incentive impact


**1.3.2** **Additional Recommendation**


_∗_ Gas optimization

_∗_ Code quality and style

**Note** _The previous checkpoints are the main ones._ _We may use more checkpoints during the_

_auditing process according to the functionality of the project._

##### **1.4 Security Model**


To evaluate the risk, we follow the standards or suggestions that are widely adopted by
both industry and academy, including OWASP Risk Rating Methodology <sup>2</sup> and Common Weakness Enumeration <sup>3</sup> . The overall _severity_ of the risk is determined by _likelihood_ and _impact_ .


[2https://owasp.org/www-community/OWASP_Risk_Rating_Methodology](https://owasp.org/www-community/OWASP_Risk_Rating_Methodology)


[3https://cwe.mitre.org/](https://cwe.mitre.org/)


3


Specifically, likelihood is used to estimate how likely a particular vulnerability can be uncov
ered and exploited by an attacker, while impact is used to measure the consequences of a

successful exploit.


In this report, both likelihood and impact are categorized into two ratings, i.e., _high_ and _low_

respectively, and their combinations are shown in Table 1.1.


**Table 1.1:** Vulnerability Severity Classification


_High_ High Medium


_Low_ Medium Low


_High_ _Low_


**Likelihood**


Accordingly, the severity measured in this report are classified into three categories: **High**,

**Medium**, **Low** . For the sake of completeness, **Undetermined** is also used to cover circum
stances when the risk cannot be well determined.


Furthermore, the status of a discovered item will fall into one of the following five cate
gories:


 - **Undetermined** No response yet.

 - **Acknowledged** The item has been received by the client, but not confirmed yet.

 - **Confirmed** The item has been recognized by the client, but not fixed yet.

 - **Partially Fixed** The item has been confirmed and partially fixed by the client.

 - **Fixed** The item has been confirmed and fixed by the client.


4


### **Chapter 2 Findings**

In total, we found **six** potential security issues. Besides, we have **three** recommendations

and **one** note.


 - Medium Risk: 2

 - Low Risk: 4

 - Recommendation: 3

 - Note: 1


<u><mark>ID</mark></u> <u><mark>Severity</mark></u> <u><mark>Description</mark></u> <u><mark>Category</mark></u> <u><mark>Status</mark></u>

Inconsistent decoding of `_ethTxValue`
1 Medium Security Issue Fixed
<u>across L2 clients</u>

Incorrect state handling of revived FIFO
2 Medium Security Issue Fixed
<u>entries during deduplication</u>

Incorrect RPC extension hook composi3 Low Security Issue Confirmed
<u>tion prevents Mantle RPC initialization</u>

Incorrect L1 data fee estimation in the
4 Low Security Issue Fixed
<u>function</u> <u>`mantle_arsia_check_funds()`</u>

Double deduction of `SDM` refunds under5 Low Security Issue Confirmed
<u>states preconfirmation gas accounting</u>

Missing access and authorization lists
6 Low Security Issue Fixed
<u>from the L1 fee estimation envelope</u>



7 


Include the L1 and operator fee in
the balance pre-check of the function

```
handle_inner()

```


Recommendation Confirmed



Perform transaction deduplication before
8 - Recommendation Fixed
<u>preconfirmation admission checks</u>



9 


Responder overwrite during concurrent
preconfirmation retries for same transac<u>tion hash</u>



Recommendation Fixed



<u>10</u> <u>-</u> <u>Potential centralization risk</u> <u>Note</u> <u>-</u>


The details are provided in the following sections.

##### **2.1 Security Issue**


**2.1.1** **Inconsistent decoding of** **`_ethTxValue`** **across L2 clients**


**Severity** Medium


**Status** Fixed in `Version` `2`


**Introduced by** `Version` `1`


**Description** In the L1 bridge, the function `depositTransaction()` records the user-supplied

`_ethTxValue` in the `TransactionDeposited` event as a `uint256` . The Go client, `op-geth`, decodes

the complete 256-bit value in the function `unmarshalDepositVersion1()` and attempts to trans
fer the corresponding amount of BVM-ETH to the recipient. However, the Rust client truncates

the value to a `u128` during deposit derivation, discarding the upper 128 bits. For example, an


`_ethTxValue` of `2` <sup>`128`</sup> is interpreted as `2` <sup>`128`</sup> by `op-geth` but as zero by the Rust client. A user does

not need to hold the specified amount to trigger this discrepancy because the transaction de
rived by op-geth reverts due to insufficient balance, whereas the transaction derived by the

Rust client succeeds with a zero-value transfer. The two clients therefore produce different

execution results for the same L1 deposit event.


**Impact** An attacker can submit a deposit that produces inconsistent state transitions across

the two clients, causing the L2 network to split.


**Suggestion** Enforce a `u128` upper bound on `_ethTxValue` in the function `depositTransaction()`

and ensure that both clients reject values exceeding this limit during deposit derivation.


**2.1.2** **Incorrect state handling of revived FIFO entries during deduplication**


**Severity** Medium


**Status** Fixed in `Version` `2`


**Introduced by** `Version` `1`


**Description** In the file `dispatch.rs`, when a transaction is rejected during a payload build, its

hash is recorded as excluded in `loop_state`, and the corresponding FIFO entry is marked as

terminal. If the same transaction hash is resubmitted within the same build cycle, the FIFO entry

is revived and transitioned back to the `Waiting` state. However, the deduplication check still

retrieves the previous exclusion reason and invokes the function `cancel_responder()`, which

returns the previous error to the new responder without updating the FIFO entry’s status. Con
sequently, the entry remains in the `Waiting` state and may be selected during a subsequent

payload build and included on-chain, even though the resubmitted transaction was reported

as rejected.


257 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(reason)`</mark> <mark>`=`</mark> <mark>`loop_state.excluded_reason(&hash).cloned()`</mark> <mark>`{`</mark>

258 **<mark>`if`</mark>** <mark>`matches!(reason,`</mark> <mark>`PreconfError::Timeout`</mark> <mark>`{`</mark> <mark>`..`</mark> <mark>`})`</mark> <mark>`{`</mark>

259 <mark>`trace!(`</mark>

260 <mark>`target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark>

261 <mark>`?hash,`</mark>

262 <mark>`"prior`</mark> <mark>`exclusion`</mark> <mark>`was`</mark> <mark>`Timeout;`</mark> <mark>`clearing`</mark> <mark>`to`</mark> <mark>`re-evaluate`</mark> <mark>`against`</mark> <mark>`refreshed`</mark> <mark>`inserted_at`</mark>
```
            "
```

263 <mark>`);`</mark>

264 <mark>`loop_state.clear_excluded(&hash);`</mark>

265 <mark>`//`</mark> <mark>`Fall`</mark> <mark>`through`</mark> <mark>`to`</mark> <mark>`gate`</mark> <mark>`evaluation.`</mark>

266 <mark>`}`</mark> **<mark>`else`</mark>** <mark>`{`</mark>

267 <mark>`trace!(`</mark>

268 <mark>`target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark>

269 <mark>`?hash,`</mark> <mark>`?reason,`</mark>

270 <mark>`"dedup`</mark> <mark>`hit;`</mark> <mark>`forwarding`</mark> <mark>`prior`</mark> <mark>`rejection`</mark> <mark>`to`</mark> <mark>`any`</mark> <mark>`pending`</mark> <mark>`responder"`</mark>

271 <mark>`);`</mark>

272 <mark>`fifo.cancel_responder(&hash,`</mark> <mark>`reason).await;`</mark>


**Listing 2.1:** mantle-reth/crates/preconf/src/builder/dispatch.rs


742 **<mark>`pub`</mark>** <mark>`async`</mark> **<mark>`fn`</mark>** <mark>`cancel_responder(&`</mark> **<mark>`self`</mark>** <mark>`,`</mark> <mark>`hash:`</mark> <mark>`&TxHash,`</mark> <mark>`err:`</mark> <mark>`PreconfError)`</mark> <mark>`{`</mark>

743 **<mark>`let`</mark>** <mark>`responder`</mark> <mark>`=`</mark> <mark>`{`</mark>

744 **<mark>`let`</mark>** **<mark>`mut`</mark>** <mark>`inner`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.inner.`</mark> **<mark>`lock`</mark>** <mark>`().await;`</mark>


6


745 **<mark>`let`</mark>** <mark>`r`</mark> <mark>`=`</mark> <mark>`inner`</mark>

746 <mark>`.entries`</mark>

747 <mark>`.get_mut(hash)`</mark>

748 <mark>`.and_then(|e|`</mark> <mark>`e.responder.take())`</mark>

749 <mark>`.or_else(||`</mark> <mark>`inner.pending_responders.remove(hash).map(|(_,`</mark> <mark>`r)|`</mark> <mark>`r));`</mark>

750 <mark>`//`</mark> <mark>`Drop`</mark> <mark>`any`</mark> <mark>`ghost`</mark> <mark>`pending`</mark> <mark>`responder`</mark> <mark>`(invariant`</mark> <mark>`#2`</mark> <mark>`violation);`</mark>

751 <mark>`//`</mark> <mark>`no-op`</mark> <mark>`in`</mark> <mark>`the`</mark> <mark>`normal`</mark> <mark>`case.`</mark>

752 <mark>`inner.pending_responders.remove(hash);`</mark>


**Listing 2.2:** mantle-reth/crates/preconf/src/preconf_tx_set.rs


**Impact** A resubmitted transaction may be reported as rejected but subsequently included in

the next block, resulting in behavior that contradicts the builder’s response.


**Suggestion** Remove the stale rejection forwarding logic for revived entries and keep the re
sponder pending until a subsequent payload build determines the transaction’s actual execu
tion result.


**2.1.3** **Incorrect RPC extension hook composition prevents Mantle RPC**

**initialization**


**Severity** Low


**Status** Confirmed


**Introduced by** `Version` `1`


**Description** In the function `launch_with_proof_history()` in the file `main.rs`, the function

`node()` configures the builder with the add-ons returned by the function `MantleNode::add_ons()` .

As part of this configuration, the function `extend_rpc_modules()` registers a hook that installs

the Mantle-specific RPC methods and initializes the preconfirmation canonical-state handler

and journal-maintenance task. The same builder is then passed to the function `with_proofs-`

`_history_launch_ctx()`, where the macro `install_proofs_history!` invokes the function

`extend_rpc_modules()` again to register the proof-history RPC methods. However, the second

call replaces the previously registered hook instead of composing with it. Consequently, when

proof history is enabled, only the proof-history hook is executed during node startup, while

the Mantle RPC extensions and the related preconfirmation maintenance components are not

initialized.


139 <mark>`async`</mark> **<mark>`fn`</mark>** <mark>`launch_with_proof_history<S>(`</mark>

140 <mark>`builder:`</mark> <mark>`WithLaunchContext<NodeBuilder<DatabaseEnv,`</mark> <mark>`OpChainSpec>>,`</mark>

141 <mark>`node:`</mark> <mark>`MantleNode,`</mark>

142 <mark>`args:`</mark> <mark>`RollupArgs,`</mark>

143 <mark>`mdbx:`</mark> **<mark>`Arc`</mark>** <mark>`<S>,`</mark>

144 <mark>`preconf_enabled:`</mark> **<mark>`bool`</mark>** <mark>`,`</mark>

145 <mark>`)`</mark> <mark>`->`</mark> <mark>`eyre::`</mark> **<mark>`Result`</mark>** <mark>`<(),`</mark> <mark>`ErrReport>`</mark>


146 **<mark>`where`</mark>**

147 <mark>`S:`</mark> <mark>`OpProofsStore`</mark> <mark>`+`</mark> <mark>`DatabaseMetrics`</mark> <mark>`+`</mark> **<mark>`Send`</mark>** <mark>`+`</mark> **<mark>`Sync`</mark>** <mark>`+`</mark> <mark>`’`</mark> **<mark>`static`</mark>** <mark>`,`</mark>

148 <mark>`{`</mark>

149 **<mark>`let`</mark>** <mark>`metrics_mdbx`</mark> <mark>`=`</mark> <mark>`mdbx.clone();`</mark>


150

151 **<mark>`let`</mark>** <mark>`builder`</mark> <mark>`=`</mark> <mark>`builder.node(node).on_node_started(`</mark> **<mark>`move`</mark>** <mark>`|full_node|`</mark> <mark>`{`</mark>


7


152 <mark>`seed_blockchain_tree_metrics(&full_node.provider);`</mark>

153 <mark>`//`</mark> <mark>`Pre-register`</mark> <mark>`preconf`</mark> <mark>`metric`</mark> <mark>`series`</mark> <mark>`(0`</mark> <mark>`baseline).`</mark> <mark>`Preconf-only.`</mark>

154 **<mark>`if`</mark>** <mark>`preconf_enabled`</mark> <mark>`{`</mark>

155 <mark>`seed_preconf_metrics();`</mark>

156 <mark>`}`</mark>

157 <mark>`spawn_proofs_db_metrics(`</mark>

158 <mark>`full_node.task_executor,`</mark>

159 <mark>`metrics_mdbx,`</mark>

160 <mark>`full_node.config.metrics.push_gateway_interval,`</mark>

161 <mark>`);`</mark>

162 **<mark>`Ok`</mark>** <mark>`(())`</mark>

163 <mark>`});`</mark>


164

165 **<mark>`let`</mark>** <mark>`handle`</mark> <mark>`=`</mark> <mark>`with_proofs_history_launch_ctx(builder,`</mark> <mark>`&args,`</mark> <mark>`mdbx).launch().await?;`</mark>


166

167 <mark>`handle.node_exit_future.await`</mark>

168 <mark>`}`</mark>


**Listing 2.3:** mantle-reth/crates/cli/src/main.rs


470 <mark>`.task_executor()`</mark>

471 <mark>`.spawn_critical_task("mantle-preconf-canon-handler",`</mark> <mark>`canon.run());`</mark>

472 <mark>`info!(target:`</mark> <mark>`"reth::cli",`</mark> <mark>`"Mantle`</mark> <mark>`preconf`</mark> <mark>`canonical-state`</mark> <mark>`handler`</mark> <mark>`spawned")`</mark>
```
               ;

```

473

474 <mark>`//`</mark> <mark>`If`</mark> <mark>`persistence`</mark> <mark>`is`</mark> <mark>`on,`</mark> <mark>`drive`</mark> <mark>`the`</mark> <mark>`periodic`</mark> <mark>`rotation`</mark>

475 <mark>`//`</mark> <mark>`loop`</mark> <mark>`under`</mark> <mark>`the`</mark> <mark>`reth`</mark> <mark>`‘TaskManager‘’s`</mark> <mark>`graceful-`</mark>

476 <mark>`//`</mark> <mark>`shutdown`</mark> <mark>`protocol.`</mark> <mark>`Holding`</mark> <mark>`the`</mark> <mark>`‘GracefulShutdownGuard‘`</mark>

477 <mark>`//`</mark> <mark>`across`</mark> <mark>`‘run_rejournal_loop‘’s`</mark> <mark>`final`</mark> <mark>`rotate`</mark> <mark>`makes`</mark> <mark>`the`</mark>

478 <mark>`//`</mark> <mark>`‘TaskManager‘`</mark> <mark>`wait`</mark> <mark>`for`</mark> <mark>`the`</mark> <mark>`last`</mark> <mark>`on-disk`</mark> <mark>`write`</mark> <mark>`to`</mark>

479 <mark>`//`</mark> <mark>`finish`</mark> <mark>`before`</mark> <mark>`returning`</mark> <mark>`from`</mark> <mark>`process`</mark> <mark>`shutdown,`</mark> <mark>`so`</mark>

480 <mark>`//`</mark> <mark>`sealed`</mark> <mark>`hashes`</mark> <mark>`reported`</mark> <mark>`by`</mark> <mark>`the`</mark> <mark>`canon`</mark> <mark>`handler`</mark> <mark>`on`</mark> <mark>`the`</mark>

481 <mark>`//`</mark> <mark>`way`</mark> <mark>`down`</mark> <mark>`are`</mark> <mark>`dropped`</mark> <mark>`from`</mark> <mark>`the`</mark> <mark>`journal`</mark> <mark>`file`</mark> <mark>`before`</mark>

482 <mark>`//`</mark> <mark>`the`</mark> <mark>`node`</mark> <mark>`exits.`</mark>

483 **<mark>`let`</mark>** <mark>`journal`</mark> <mark>`=`</mark> <mark>`svc.journal().clone();`</mark>

484 **<mark>`let`</mark>** <mark>`interval`</mark> <mark>`=`</mark> <mark>`svc.cfg().rejournal_interval;`</mark>

485 <mark>`ctx.node().task_executor().spawn_critical_with_graceful_shutdown_signal(`</mark>

486 <mark>`"mantle-preconf-rejournal-loop",`</mark>

487 **<mark>`move`</mark>** <mark>`|`</mark> **<mark>`signal`</mark>** <mark>`|`</mark> <mark>`async`</mark> **<mark>`move`</mark>** <mark>`{`</mark>

488 <mark>`//`</mark> <mark>`‘signal‘`</mark> <mark>`(‘GracefulShutdown‘)`</mark> <mark>`resolves`</mark> <mark>`to`</mark>

489 <mark>`//`</mark> <mark>`a`</mark> <mark>`‘GracefulShutdownGuard‘`</mark> <mark>`when`</mark> <mark>`the`</mark> <mark>`reth`</mark>

490 <mark>`//`</mark> <mark>`‘TaskManager‘`</mark> <mark>`begins`</mark> <mark>`shutdown.`</mark> <mark>`Passing`</mark> <mark>`it`</mark>

491 <mark>`//`</mark> <mark>`as`</mark> <mark>`the`</mark> <mark>`shutdown`</mark> <mark>`future`</mark> <mark>`to`</mark>

492 <mark>`//`</mark> <mark>`‘run_rejournal_loop‘`</mark> <mark>`-whose`</mark> <mark>`‘T‘`</mark> <mark>`type`</mark>

493 <mark>`//`</mark> <mark>`parameter`</mark> <mark>`carries`</mark> <mark>`the`</mark> <mark>`guard`</mark> <mark>`through`</mark> <mark>`the`</mark>

494 <mark>`//`</mark> <mark>`final-rotate`</mark> <mark>`step`</mark> <mark>`-keeps`</mark> <mark>`the`</mark> <mark>`guard`</mark> <mark>`alive`</mark>

495 <mark>`//`</mark> <mark>`until`</mark> <mark>`the`</mark> <mark>`last`</mark> <mark>`on-disk`</mark> <mark>`write`</mark> <mark>`finishes,`</mark>

496 <mark>`//`</mark> <mark>`so`</mark> <mark>`the`</mark> <mark>`process`</mark> <mark>`only`</mark> <mark>`exits`</mark> <mark>`after`</mark> <mark>`the`</mark>

497 <mark>`//`</mark> <mark>`journal`</mark> <mark>`file`</mark> <mark>`has`</mark> <mark>`been`</mark> <mark>`closed`</mark> <mark>`cleanly.`</mark>

498 **<mark>`let`</mark>** <mark>`guard`</mark> <mark>`=`</mark>

499 <mark>`mantle_reth_preconf::run_rejournal_loop(journal,`</mark> <mark>`interval,`</mark> **<mark>`signal`</mark>**
```
                     )
```

500 <mark>`.await;`</mark>


8


501 <mark>`//`</mark> <mark>`Explicit`</mark> <mark>`drop`</mark> <mark>`for`</mark> <mark>`clarity;`</mark> <mark>`the`</mark> <mark>`guard`</mark> <mark>`is`</mark>

502 <mark>`//`</mark> <mark>`released`</mark> <mark>`here,`</mark> <mark>`letting`</mark> <mark>`‘TaskManager‘’s`</mark>

503 <mark>`//`</mark> <mark>`outstanding-tasks`</mark> <mark>`counter`</mark> <mark>`reach`</mark> <mark>`zero.`</mark>

504 <mark>`drop(guard);`</mark>

505 <mark>`},`</mark>

506 <mark>`);`</mark>

507 <mark>`info!(target:`</mark> <mark>`"reth::cli",`</mark> <mark>`"Mantle`</mark> <mark>`preconf`</mark> <mark>`journal`</mark> <mark>`rotation`</mark> <mark>`loop`</mark> <mark>`spawned");`</mark>


508

509 **<mark>`let`</mark>** <mark>`handler`</mark> <mark>`=`</mark>

510 <mark>`svc.rpc_handler(ctx.node().pool().clone(),`</mark> <mark>`ctx.node().provider().clone())`</mark>
```
                 ;
```

511 **<mark>`Arc`</mark>** <mark>`::new(handler)`</mark> **<mark>`as`</mark>** **<mark>`Arc`</mark>** <mark>`<`</mark> **<mark>`dyn`</mark>** <mark>`mantle_reth_rpc_ext::DynPreconfHandler>`</mark>

512 <mark>`});`</mark>


513

514 **<mark>`let`</mark>** <mark>`mantle_ext`</mark> <mark>`=`</mark> <mark>`MantleRpcExt::new(`</mark>

515 <mark>`ctx.node().provider().clone(),`</mark>

516 **<mark>`Arc`</mark>** <mark>`::new(ctx.registry.eth_api().clone()),`</mark>

517 <mark>`sequencer_client,`</mark>

518 <mark>`preconf_handler,`</mark>

519 <mark>`);`</mark>

520 <mark>`//`</mark> <mark>`‘replace_configured‘,`</mark> <mark>`not`</mark> <mark>`‘merge_configured‘:`</mark> <mark>`this`</mark> <mark>`module`</mark> <mark>`now`</mark> <mark>`also`</mark> <mark>`serves`</mark>

521 <mark>`//`</mark> <mark>`‘eth_simulateV1‘,`</mark> <mark>`which`</mark> <mark>`the`</mark> <mark>`standard`</mark> <mark>`‘eth_‘`</mark> <mark>`namespace`</mark> <mark>`already`</mark> <mark>`registers.`</mark> <mark>`Merging`</mark>
```
            a
```

522 <mark>`//`</mark> <mark>`duplicate`</mark> <mark>`method`</mark> <mark>`name`</mark> <mark>`fails,`</mark> <mark>`so`</mark> <mark>`remove-then-add`</mark> <mark>`to`</mark> <mark>`override`</mark> <mark>`it.`</mark> <mark>`The`</mark> <mark>`other`</mark>
```
           methods in
```

523 <mark>`//`</mark> <mark>`this`</mark> <mark>`module`</mark> <mark>`are`</mark> <mark>`new`</mark> <mark>`names`</mark> <mark>`and`</mark> <mark>`are`</mark> <mark>`unaffected`</mark> <mark>`by`</mark> <mark>`the`</mark> <mark>`choice.`</mark>

524 <mark>`ctx.modules.replace_configured(mantle_ext.into_rpc())?;`</mark>

525 <mark>`info!(target:`</mark> <mark>`"reth::cli",`</mark> <mark>`"Mantle`</mark> <mark>`RPC`</mark> <mark>`extensions`</mark> <mark>`registered");`</mark>


526

527 **<mark>`Ok`</mark>** <mark>`(())`</mark>

528 <mark>`});`</mark>

529 <mark>`add_ons`</mark>

530 <mark>`}`</mark>

531 <mark>`}`</mark>


532


533 _<mark>`#[cfg(test)]`</mark>_

534 **<mark>`mod`</mark>** <mark>`tests`</mark> <mark>`{`</mark>

535 **<mark>`use`</mark>** **<mark>`super`</mark>** <mark>`::*;`</mark>

536 **<mark>`use`</mark>** <mark>`mantle_reth_preconf::PreconfConfig;`</mark>

537 **<mark>`use`</mark>** <mark>`reth_optimism_node::args::RollupArgs;`</mark>


538

539 **<mark>`fn`</mark>** <mark>`default_args()`</mark> <mark>`->`</mark> <mark>`RollupArgs`</mark> <mark>`{`</mark>

540 <mark>`RollupArgs::default()`</mark>

541 <mark>`}`</mark>


542


543 _<mark>`#[test]`</mark>_

544 **<mark>`fn`</mark>** <mark>`new_starts_with_preconf_disabled()`</mark> <mark>`{`</mark>

545 <mark>`//`</mark> <mark>`Default`</mark> <mark>`constructor:`</mark> <mark>`preconf`</mark> <mark>`opt-in,`</mark> <mark>`must`</mark> <mark>`be`</mark> <mark>`None`</mark> <mark>`at`</mark> <mark>`entry.`</mark> <mark>`Regression`</mark>

546 <mark>`//`</mark> <mark>`guard`</mark> <mark>`for`</mark> <mark>`the`</mark> <mark>`"MantleNode`</mark> <mark>`behaves`</mark> <mark>`exactly`</mark> <mark>`like`</mark> <mark>`OpNode`</mark> <mark>`when`</mark> <mark>`preconf`</mark> <mark>`is`</mark>

547 <mark>`//`</mark> <mark>`not`</mark> <mark>`configured"`</mark> <mark>`contract.`</mark>

548 **<mark>`let`</mark>** <mark>`node`</mark> <mark>`=`</mark> <mark>`MantleNode::new(default_args());`</mark>

549 **<mark>`assert!`</mark>** <mark>`(node.preconf.is_none());`</mark>

550 <mark>`}`</mark>


9


551

552 <mark>`///`</mark> <mark>`Build`</mark> <mark>`a`</mark> <mark>`service`</mark> <mark>`builder`</mark> <mark>`with`</mark> <mark>`a`</mark> <mark>`fresh`</mark> <mark>`journal`</mark> <mark>`under`</mark> <mark>`a`</mark> <mark>`temp`</mark> <mark>`dir.`</mark>

553 <mark>`///`</mark> <mark>`The`</mark> <mark>`journal`</mark> <mark>`is`</mark> <mark>`mandatory,`</mark> <mark>`so`</mark> <mark>`construction`</mark> <mark>`opens`</mark> <mark>`a`</mark> <mark>`real`</mark> <mark>`file.`</mark>

554 <mark>`async`</mark> **<mark>`fn`</mark>** <mark>`test_svc(dir:`</mark> <mark>`&tempfile::`</mark> **<mark>`TempDir`</mark>** <mark>`)`</mark> <mark>`->`</mark> <mark>`PreconfServiceBuilder`</mark> <mark>`{`</mark>

555 **<mark>`let`</mark>** <mark>`cfg`</mark> <mark>`=`</mark> <mark>`PreconfConfig`</mark> <mark>`{`</mark>

556 <mark>`journal_path:`</mark> **<mark>`Some`</mark>** <mark>`(dir.path().join("preconf.jsonl")),`</mark>

557 <mark>`..PreconfConfig::default()`</mark>

558 <mark>`};`</mark>

559 <mark>`PreconfServiceBuilder::from_config(cfg).await.expect("default`</mark> <mark>`validates`</mark> <mark>`+`</mark> <mark>`journal`</mark> <mark>`opens`</mark>
```
          ")
```

560 <mark>`}`</mark>


561


562 _<mark>`#[tokio::test]`</mark>_

563 <mark>`async`</mark> **<mark>`fn`</mark>** <mark>`with_preconf_attaches_service_builder()`</mark> <mark>`{`</mark>

564 <mark>`//`</mark> <mark>`‘with_preconf‘`</mark> <mark>`must`</mark> <mark>`store`</mark> <mark>`the`</mark> <mark>`service`</mark> <mark>`builder`</mark> <mark>`reachable`</mark> <mark>`through`</mark>


**Listing 2.4:** mantle-reth/crates/cli/src/node.rs


44 <mark>`macro_rules!`</mark> <mark>`install_proofs_history`</mark> <mark>`{`</mark>

45 <mark>`($builder:expr,`</mark> <mark>`$args:expr,`</mark> <mark>`$mdbx:expr)`</mark> <mark>`=>`</mark> <mark>`{{`</mark>

46 **<mark>`let`</mark>** <mark>`storage:`</mark> <mark>`OpProofsStorage<`</mark> **<mark>`Arc`</mark>** <mark>`<_>>`</mark> <mark>`=`</mark> <mark>`$mdbx.into();`</mark>

47 **<mark>`let`</mark>** <mark>`storage_exec`</mark> <mark>`=`</mark> <mark>`storage.clone();`</mark>


48

49 **<mark>`let`</mark>** <mark>`RollupArgs`</mark> <mark>`{`</mark>

50 <mark>`proofs_history_window,`</mark>

51 <mark>`proofs_history_prune_interval,`</mark>

52 <mark>`proofs_history_verification_interval,`</mark>

53 <mark>`..`</mark>

54 <mark>`}`</mark> <mark>`=`</mark> <mark>`*$args;`</mark>


55

56 <mark>`$builder`</mark>

57 <mark>`.install_exex("proofs-history",`</mark> <mark>`async`</mark> **<mark>`move`</mark>** <mark>`|exex_context|`</mark> <mark>`{`</mark>

58 **<mark>`Ok`</mark>** <mark>`(OpProofsExEx::builder(exex_context,`</mark> <mark>`storage_exec)`</mark>

59 <mark>`.with_proofs_history_window(proofs_history_window)`</mark>

60 <mark>`.with_proofs_history_prune_interval(proofs_history_prune_interval)`</mark>

61 <mark>`.with_verification_interval(proofs_history_verification_interval)`</mark>

62 <mark>`.build()`</mark>

63 <mark>`.run()`</mark>

64 <mark>`.boxed())`</mark>

65 <mark>`})`</mark>

66 <mark>`.extend_rpc_modules(`</mark> **<mark>`move`</mark>** <mark>`|ctx|`</mark> <mark>`{`</mark>

67 <mark>`info!(`</mark>

68 <mark>`target:`</mark> <mark>`"reth::cli",`</mark>

69 <mark>`"Installing`</mark> <mark>`proofs-history`</mark> <mark>`RPC`</mark> <mark>`overrides`</mark> <mark>`(eth_getProof,`</mark> <mark>`debug_*)"`</mark>

70 <mark>`);`</mark>

71 **<mark>`let`</mark>** <mark>`api_ext`</mark> <mark>`=`</mark> <mark>`EthApiExt::new(ctx.registry.eth_api().clone(),`</mark> <mark>`storage.clone());`</mark>

72 <mark>`//`</mark> <mark>`‘Attrs‘`</mark> <mark>`is`</mark> <mark>`a`</mark> <mark>`phantom`</mark> <mark>`parameter`</mark> <mark>`on`</mark> <mark>`‘DebugApiExt‘`</mark> <mark>`-nothing`</mark> <mark>`in`</mark> <mark>`‘new()‘`</mark> <mark>`pins`</mark> <mark>`it,`</mark>
```
             so
```

73 <mark>`//`</mark> <mark>`in`</mark> <mark>`a`</mark> <mark>`generic`</mark> <mark>`context`</mark> <mark>`it`</mark> <mark>`has`</mark> <mark>`to`</mark> <mark>`be`</mark> <mark>`named`</mark> <mark>`explicitly`</mark> <mark>`for`</mark> <mark>`‘into_rpc()‘`</mark> <mark>`to`</mark>
```
             resolve.
```

74 **<mark>`let`</mark>** <mark>`debug_ext:`</mark> <mark>`DebugApiExt<`</mark>

75 <mark>`_,`</mark>

76 <mark>`_,`</mark>


10


77 <mark>`_,`</mark>

78 <mark>`_,`</mark>

79 <mark>`OpPayloadBuilderAttributes<OpTransactionSigned>,`</mark>

80 <mark>`>`</mark> <mark>`=`</mark> <mark>`DebugApiExt::new(`</mark>

81 <mark>`ctx.node().provider().clone(),`</mark>

82 <mark>`ctx.registry.eth_api().clone(),`</mark>

83 <mark>`storage,`</mark>

84 <mark>`ctx.node().task_executor().clone(),`</mark>

85 <mark>`ctx.node().evm_config().clone(),`</mark>

86 <mark>`);`</mark>

87 <mark>`ctx.modules.replace_configured(api_ext.into_rpc())?;`</mark>

88 <mark>`ctx.modules.replace_configured(debug_ext.into_rpc())?;`</mark>

89 <mark>`info!(target:`</mark> <mark>`"reth::cli",`</mark> <mark>`"Proofs-history`</mark> <mark>`RPC`</mark> <mark>`overrides`</mark> <mark>`installed");`</mark>

90 **<mark>`Ok`</mark>** <mark>`(())`</mark>

91 <mark>`})`</mark>

92 <mark>`}};`</mark>

93 <mark>`}`</mark>


**Listing 2.5:** mantle-reth/crates/cli/src/proofs_history.rs


**Impact** The Mantle RPC extension hook is not executed, which prevents the Mantle RPC func
tionality and related preconfirmation maintenance from being initialized.


**Suggestion** Compose the Mantle and proof-history RPC registration logic so that both hooks

are preserved and executed during node startup.


**Feedback from the project** Confirmed by the project team and deferred to a future release.

The team clarified that the affected configuration is not used for preconfirmation in the current

deployment, limiting the issue’s practical impact, and that a fix is planned for the next release.


**2.1.4** **Incorrect L1 data fee estimation in the function** **`mantle_arsia_check_funds()`**


**Severity** Low


**Status** Fixed in `Version` `2`


**Introduced by** `Version` `1`


**Description** In the file `call.rs`, the function `eth_estimateGas()` invokes the function

`mantle_arsia_check_funds()` to determine whether the sender’s balance can cover the trans
action value, L2 execution fee, L1 data fee, and operator fee. The function estimates the L1 data

fee from the transaction input with an additional fixed length of 80 bytes. In contrast, `op-geth`

constructs a complete dynamic-fee transaction and calculates the L1 data fee from the entire

encoded transaction. For a native asset transfer with empty input, the current implementa
tion calculates an L1 data fee of zero, although the complete signed transaction submitted to

the transaction pool still incurs an L1 data fee. Consequently, the function `eth_estimateGas()`

may consider the sender’s balance sufficient, while the actual transaction is rejected during

transaction pool validation as the balance cannot cover the complete fee.


69 **<mark>`let`</mark>** <mark>`l1_cost`</mark> <mark>`=`</mark>

70 <mark>`check.l1_block_info.calculate_tx_l1_cost_for_estimate(check.tx_input,`</mark> <mark>`spec_id,`</mark> <mark>`80);`</mark>


**Listing 2.6:** mantle-reth/crates/eth-api/src/lib.rs


11


100 <mark>`EstimateCall::estimate_gas_at(`</mark> **<mark>`self`</mark>** <mark>`,`</mark> <mark>`request.clone(),`</mark> <mark>`at,`</mark> <mark>`state_override).await?;`</mark>


101

102 <mark>`//`</mark> <mark>`[MANTLE]`</mark> <mark>`Post-estimation`</mark> <mark>`Arsia`</mark> <mark>`balance`</mark> <mark>`check`</mark> <mark>`(op-geth`</mark> <mark>`v1.5.5`</mark> <mark>`mantleArsiaCheckFunds)`</mark>

103 <mark>`//`</mark> <mark>`geth`</mark> <mark>`uses`</mark> <mark>`target`</mark> <mark>`block`</mark> <mark>`state`</mark> <mark>`(opts.State`</mark> <mark>`from`</mark> <mark>`StateAndHeaderByNumberOrHash).`</mark>

104 **<mark>`let`</mark>** <mark>`chain_spec`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.provider().chain_spec();`</mark>

105 **<mark>`if`</mark>** <mark>`chain_spec.is_mantle()`</mark> <mark>`&&`</mark>

106 **<mark>`let`</mark>** **<mark>`Ok`</mark>** <mark>`(`</mark> **<mark>`Some`</mark>** <mark>`(block))`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.provider().block_by_id(at)`</mark> <mark>`&&`</mark>

107 <mark>`chain_spec.is_mantle_arsia_active_at_timestamp(block.header().`</mark> **<mark>`timestamp`</mark>** <mark>`())`</mark>

108 <mark>`{`</mark>

109 **<mark>`let`</mark>** <mark>`fee_cap`</mark> <mark>`=`</mark> <mark>`U256::from(`</mark>

110 <mark>`request`</mark>

111 <mark>`.as_ref()`</mark>

112 <mark>`.max_fee_per_gas`</mark>

113 <mark>`.unwrap_or(request.as_ref().gas_price.unwrap_or(0)),`</mark>

114 <mark>`);`</mark>

115 **<mark>`if`</mark>** <mark>`!fee_cap.is_zero()`</mark> <mark>`&&`</mark>

116 **<mark>`let`</mark>** **<mark>`Ok`</mark>** <mark>`(`</mark> **<mark>`mut`</mark>** <mark>`l1_block_info)`</mark> <mark>`=`</mark> <mark>`extract_l1_info(block.body())`</mark> <mark>`&&`</mark>

117 **<mark>`let`</mark>** **<mark>`Ok`</mark>** <mark>`(state)`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.provider().state_by_block_id(at)`</mark> <mark>`&&`</mark>

118 **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(from)`</mark> <mark>`=`</mark> <mark>`request.as_ref().from`</mark>

119 <mark>`{`</mark>

120 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Ok`</mark>** <mark>`(`</mark> **<mark>`Some`</mark>** <mark>`(ratio))`</mark> <mark>`=`</mark> <mark>`state.storage(`</mark>

121 <mark>`op_revm::constants::GAS_ORACLE_CONTRACT,`</mark>

122 <mark>`op_revm::constants::TOKEN_RATIO_SLOT.into(),`</mark>

123 <mark>`)`</mark> <mark>`{`</mark>

124 <mark>`l1_block_info.token_ratio`</mark> <mark>`=`</mark> <mark>`ratio;`</mark>

125 <mark>`}`</mark>

126 **<mark>`let`</mark>** <mark>`balance`</mark> <mark>`=`</mark> <mark>`from_override_balance`</mark>

127 <mark>`.or_else(||`</mark> <mark>`state.account_balance(&from).ok().flatten())`</mark>

128 <mark>`.unwrap_or(U256::ZERO);`</mark>

129 **<mark>`let`</mark>** **<mark>`input`</mark>** <mark>`=`</mark> <mark>`request.as_ref().`</mark> **<mark>`input`</mark>** <mark>`.`</mark> **<mark>`input`</mark>** <mark>`().cloned().unwrap_or_default();`</mark>


130

131 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Err`</mark>** <mark>`(e)`</mark> <mark>`=`</mark> <mark>`mantle_reth_eth_api::mantle_arsia_check_funds(`</mark>

132 <mark>`&mantle_reth_eth_api::ArsiaFundsCheck`</mark> <mark>`{`</mark>

133 <mark>`gas_limit:`</mark> <mark>`estimate.try_into().unwrap_or(`</mark> **<mark>`u64`</mark>** <mark>`::MAX),`</mark>

134 <mark>`fee_cap,`</mark>

135 <mark>`value:`</mark> <mark>`request.as_ref().value.unwrap_or(U256::ZERO),`</mark>

136 <mark>`from_balance:`</mark> <mark>`balance,`</mark>

137 <mark>`l1_block_info:`</mark> <mark>`&l1_block_info,`</mark>

138 <mark>`tx_input:`</mark> <mark>`&`</mark> **<mark>`input`</mark>** <mark>`,`</mark>

139 <mark>`chain_spec:`</mark> <mark>`chain_spec.as_ref(),`</mark>

140 **<mark>`timestamp`</mark>** <mark>`:`</mark> <mark>`block.header().`</mark> **<mark>`timestamp`</mark>** <mark>`(),`</mark>

141 <mark>`},`</mark>

142 <mark>`)`</mark> <mark>`{`</mark>

143 **<mark>`return`</mark>** **<mark>`Err`</mark>** <mark>`(`</mark>

144 <mark>`reth_rpc_eth_types::EthApiError::InvalidParams(e.to_string()).into()`</mark>

145 <mark>`);`</mark>

146 <mark>`}`</mark>

147 <mark>`}`</mark>

148 <mark>`}`</mark>


149

150 **<mark>`Ok`</mark>** <mark>`(estimate)`</mark>


12


**Listing 2.7:** op-reth/crates/rpc/src/eth/call.rs


**Impact** A sender may receive a successful gas estimate but subsequently have the transac
tion rejected because the actual L1 data fee was not included in the balance check.


**Suggestion** Calculate the L1 data fee from a complete encoded transaction consistent with

transaction pool validation, including transactions with empty input.


**2.1.5** **Double deduction of** **`SDM`** **refunds understates preconfirmation gas**
**accounting**


**Severity** Low


**Status** Confirmed


**Introduced by** `Version` `1`


**Description** In file `apply.rs`, the function `apply_preconf_tx()` executes a preconfirmation

transaction and invokes the function `build_receipt()` with the resulting `ExecutionResult` to

construct an internal `PreconfReceipt` . The `gas_used` field of this receipt is set to the value re
turned by the function `tx_gas_used()` and is subsequently used to update the shared block gas

usage, the preconfirmation gas budget, and the payload value.


When the gas floor is not applied, the upstream function `canonicalize_result_gas()` has

already deducted the Sequencer-Defined Metering ( `SDM` ) refund from the transaction’s gas

consumption. However, the function `tx_gas_used()` deducts the regular refund counter, which

includes the same `SDM` refund, from the canonicalized gas value again. Consequently, the `SDM`

refund is deducted twice, causing the internal receipt and the related preconfirmation account
ing to record less gas than the canonical execution result.


65 **<mark>`pub`</mark>** **<mark>`fn`</mark>** <mark>`apply_preconf_tx<B>(`</mark>

66 <mark>`builder:`</mark> <mark>`&`</mark> **<mark>`mut`</mark>** <mark>`B,`</mark>

67 <mark>`tx:`</mark> **<mark>`impl`</mark>** <mark>`ExecutorTx<B::Executor>,`</mark>

68 <mark>`tx_hash:`</mark> <mark>`TxHash,`</mark>

69 <mark>`block_height:`</mark> **<mark>`u64`</mark>** <mark>`,`</mark>

70 <mark>`)`</mark> <mark>`->`</mark> **<mark>`Result`</mark>** <mark>`<PreconfReceipt,`</mark> <mark>`ApplyError>`</mark>


71 **<mark>`where`</mark>**

72 <mark>`B:`</mark> <mark>`BlockBuilder,`</mark>

73 <mark>`{`</mark>

74 **<mark>`let`</mark>** **<mark>`mut`</mark>** <mark>`captured:`</mark> **<mark>`Option`</mark>** <mark>`<PreconfReceipt>`</mark> <mark>`=`</mark> **<mark>`None`</mark>** <mark>`;`</mark>

75 **<mark>`let`</mark>** <mark>`exec_result`</mark> <mark>`=`</mark> <mark>`builder.execute_transaction_with_result_closure(tx,`</mark> <mark>`|res|`</mark> <mark>`{`</mark>

76 **<mark>`let`</mark>** <mark>`ras`</mark> <mark>`=`</mark> <mark>`res.result();`</mark>

77 <mark>`captured`</mark> <mark>`=`</mark> **<mark>`Some`</mark>** <mark>`(build_receipt(tx_hash,`</mark> <mark>`block_height,`</mark> <mark>`&ras.result));`</mark>

78 <mark>`});`</mark>

79 <mark>`//`</mark> <mark>`Route`</mark> <mark>`the`</mark> <mark>`raw`</mark> <mark>`‘BlockExecutionError‘`</mark> <mark>`(variant`</mark> <mark>`intact)`</mark> <mark>`into`</mark> <mark>`the`</mark>

80 <mark>`//`</mark> <mark>`classifier`</mark> <mark>`-stringifying`</mark> <mark>`here`</mark> <mark>`would`</mark> <mark>`erase`</mark> <mark>`the`</mark> <mark>`InvalidTx-vs-fatal`</mark>

81 <mark>`//`</mark> <mark>`distinction`</mark> <mark>`the`</mark> <mark>`caller`</mark> <mark>`needs.`</mark>

82 <mark>`interpret_apply_result(exec_result.map(|_|`</mark> <mark>`()),`</mark> <mark>`captured)`</mark>

83 <mark>`}`</mark>


**Listing 2.8:** mantle-reth/crates/preconf/src/apply.rs


13


129 **<mark>`pub`</mark>** **<mark>`fn`</mark>** <mark>`build_receipt<H:`</mark> <mark>`core::fmt::`</mark> **<mark>`Debug`</mark>** <mark>`+`</mark> <mark>`’`</mark> **<mark>`static`</mark>** <mark>`>(`</mark>

130 <mark>`tx_hash:`</mark> <mark>`TxHash,`</mark>

131 <mark>`block_height:`</mark> **<mark>`u64`</mark>** <mark>`,`</mark>

132 <mark>`result:`</mark> <mark>`&ExecutionResult<H>,`</mark>

133 <mark>`)`</mark> <mark>`->`</mark> <mark>`PreconfReceipt`</mark> <mark>`{`</mark>

134 **<mark>`match`</mark>** <mark>`result`</mark> <mark>`{`</mark>

135 <mark>`ExecutionResult::Success`</mark> <mark>`{`</mark> <mark>`gas,`</mark> <mark>`logs,`</mark> <mark>`..`</mark> <mark>`}`</mark> <mark>`=>`</mark> <mark>`PreconfReceipt`</mark> <mark>`{`</mark>

136 <mark>`tx_hash,`</mark>

137 <mark>`block_height,`</mark>

138 <mark>`status:`</mark> **<mark>`true`</mark>** <mark>`,`</mark>

139 <mark>`logs:`</mark> <mark>`logs.clone(),`</mark>

140 <mark>`gas_used:`</mark> <mark>`gas.tx_gas_used(),`</mark>

141 <mark>`reason:`</mark> **<mark>`String`</mark>** <mark>`::new(),`</mark>

142 <mark>`revert_data:`</mark> **<mark>`Bytes`</mark>** <mark>`::new(),`</mark>

143 <mark>`},`</mark>

144 <mark>`ExecutionResult::Revert`</mark> <mark>`{`</mark> <mark>`gas,`</mark> <mark>`output,`</mark> <mark>`..`</mark> <mark>`}`</mark> <mark>`=>`</mark> <mark>`{`</mark>

145 <mark>`//`</mark> <mark>`Decode`</mark> <mark>`‘Error(string)‘`</mark> <mark>`→"execution`</mark> <mark>`reverted:`</mark> <mark>`<msg>",`</mark> <mark>`matching`</mark>

146 <mark>`//`</mark> <mark>`op-geth’s`</mark> <mark>`‘abi.UnpackRevert‘.`</mark> <mark>`Panic/custom/raw`</mark> <mark>`reverts`</mark> <mark>`miss`</mark> <mark>`the`</mark>

147 <mark>`//`</mark> <mark>`selector`</mark> <mark>`→‘Err‘`</mark> <mark>`→bare`</mark> <mark>`"execution`</mark> <mark>`reverted".`</mark>

148 **<mark>`let`</mark>** <mark>`reason`</mark> <mark>`=`</mark> **<mark>`match`</mark>** <mark>`Revert::abi_decode(output.as_ref())`</mark> <mark>`{`</mark>

149 **<mark>`Ok`</mark>** <mark>`(r)`</mark> <mark>`=>`</mark> **<mark>`format!`</mark>** <mark>`("execution`</mark> <mark>`reverted:`</mark> <mark>`{}",`</mark> <mark>`r.reason),`</mark>

150 **<mark>`Err`</mark>** <mark>`(_)`</mark> <mark>`=>`</mark> <mark>`"execution`</mark> <mark>`reverted".to_string(),`</mark>

151 <mark>`};`</mark>

152 <mark>`PreconfReceipt`</mark> <mark>`{`</mark>

153 <mark>`tx_hash,`</mark>

154 <mark>`block_height,`</mark>

155 <mark>`status:`</mark> **<mark>`false`</mark>** <mark>`,`</mark>

156 <mark>`//`</mark> <mark>`revm`</mark> <mark>`surfaces`</mark> <mark>`"logs`</mark> <mark>`emitted`</mark> <mark>`before`</mark> <mark>`revert"`</mark> <mark>`as`</mark> <mark>`an`</mark>

157 <mark>`//`</mark> <mark>`observability`</mark> <mark>`field,`</mark> <mark>`but`</mark> <mark>`the`</mark> <mark>`EVM’s`</mark> <mark>`state`</mark> <mark>`rollback`</mark> <mark>`erases`</mark>

158 <mark>`//`</mark> <mark>`them`</mark> <mark>`from`</mark> <mark>`statedb.`</mark> <mark>`Op-geth`</mark> <mark>`reads`</mark> <mark>`receipts`</mark> <mark>`from`</mark> <mark>`statedb`</mark>

159 <mark>`//`</mark> <mark>`(‘state_processor.go:281‘)`</mark> <mark>`so`</mark> <mark>`its`</mark> <mark>`Failed-status`</mark> <mark>`receipts`</mark>

160 <mark>`//`</mark> <mark>`observe`</mark> <mark>`empty`</mark> <mark>`logs`</mark> <mark>`naturally.`</mark> <mark>`To`</mark> <mark>`keep`</mark> <mark>`our`</mark> <mark>`preconf`</mark> <mark>`receipt`</mark>

161 <mark>`//`</mark> <mark>`byte-equal`</mark> <mark>`with`</mark> <mark>`the`</mark> <mark>`eventually-sealed`</mark> <mark>`receipt,`</mark> <mark>`we`</mark> <mark>`drop`</mark>

162 <mark>`//`</mark> <mark>`revm’s`</mark> <mark>`pre-revert`</mark> <mark>`log`</mark> <mark>`snapshot`</mark> <mark>`here.`</mark>

163 <mark>`logs:`</mark> **<mark>`Vec`</mark>** <mark>`::new(),`</mark>

164 <mark>`gas_used:`</mark> <mark>`gas.tx_gas_used(),`</mark>

165 <mark>`reason,`</mark>

166 <mark>`revert_data:`</mark> <mark>`output.clone(),`</mark>

167 <mark>`}`</mark>

168 <mark>`}`</mark>

169 <mark>`ExecutionResult::Halt`</mark> <mark>`{`</mark> <mark>`reason,`</mark> <mark>`gas,`</mark> <mark>`..`</mark> <mark>`}`</mark> <mark>`=>`</mark> <mark>`{`</mark>

170 <mark>`//`</mark> <mark>`Map`</mark> <mark>`to`</mark> <mark>`op-geth’s`</mark> <mark>`vm-error`</mark> <mark>`text`</mark> <mark>`when`</mark> <mark>`the`</mark> <mark>`concrete`</mark> <mark>`halt`</mark> <mark>`type`</mark> <mark>`is`</mark>

171 <mark>`//`</mark> <mark>`known`</mark> <mark>`(production:`</mark> <mark>`OpHaltReason).`</mark> <mark>`build_receipt`</mark> <mark>`is`</mark> <mark>`generic`</mark> <mark>`over`</mark>

172 <mark>`//`</mark> <mark>`the`</mark> <mark>`EVM’s`</mark> <mark>`abstract`</mark> <mark>`HaltReason,`</mark> <mark>`so`</mark> <mark>`we`</mark> <mark>`downcast`</mark> <mark>`rather`</mark> <mark>`than`</mark> <mark>`thread`</mark>

173 <mark>`//`</mark> <mark>`a`</mark> <mark>`new`</mark> <mark>`trait`</mark> <mark>`bound`</mark> <mark>`through`</mark> <mark>`the`</mark> <mark>`(deliberately`</mark> <mark>`generic)`</mark> <mark>`builder`</mark>

174 <mark>`//`</mark> <mark>`path;`</mark> <mark>`unknown`</mark> <mark>`halt`</mark> <mark>`types`</mark> <mark>`keep`</mark> <mark>`their`</mark> <mark>`opaque`</mark> <mark>`Debug`</mark> <mark>`form.`</mark>

175 **<mark>`let`</mark>** <mark>`any`</mark> <mark>`=`</mark> <mark>`reason`</mark> **<mark>`as`</mark>** <mark>`&`</mark> **<mark>`dyn`</mark>** **<mark>`Any`</mark>** <mark>`;`</mark>

176 **<mark>`let`</mark>** <mark>`reason`</mark> <mark>`=`</mark> <mark>`any`</mark>

177 <mark>`.downcast_ref::<OpHaltReason>()`</mark>

178 <mark>`.map(|h|`</mark> <mark>`h.geth_halt_reason())`</mark>

179 <mark>`.or_else(||`</mark> <mark>`any.downcast_ref::<HaltReason>().map(|h|`</mark> <mark>`h.geth_halt_reason()))`</mark>

180 <mark>`.unwrap_or_else(||`</mark> **<mark>`format!`</mark>** <mark>`("{reason:?}"));`</mark>


14


181 <mark>`PreconfReceipt`</mark> <mark>`{`</mark>

182 <mark>`tx_hash,`</mark>

183 <mark>`block_height,`</mark>

184 <mark>`status:`</mark> **<mark>`false`</mark>** <mark>`,`</mark>

185 <mark>`logs:`</mark> **<mark>`Vec`</mark>** <mark>`::new(),`</mark>

186 <mark>`gas_used:`</mark> <mark>`gas.tx_gas_used(),`</mark>

187 <mark>`reason,`</mark>

188 <mark>`revert_data:`</mark> **<mark>`Bytes`</mark>** <mark>`::new(),`</mark>

189 <mark>`}`</mark>

190 <mark>`}`</mark>

191 <mark>`}`</mark>

192 <mark>`}`</mark>


**Listing 2.9:** mantle-reth/crates/preconf/src/apply.rs


**Impact** The understated gas usage may allow subsequent transactions to pass the precon
firmation gas admission checks despite insufficient remaining block gas, causing them to fail

the executor’s authoritative remaining block gas check. The payload value may also be un
derstated.


**Suggestion** Use the canonical gas-used value from the post-execution `GasOutput` for the

internal receipt and all related gas and fee calculations without deducting the `SDM` refund again.


**Feedback from the project** Confirmed by the project team and deferred to a future release.

The team clarified that the affected code path is unreachable under Mantle’s current configu
ration and that the upstream fix will be incorporated in the next upstream sync.


**2.1.6** **Missing access and authorization lists from the L1 fee estimation envelope**


**Severity** Low


**Status** Fixed in `Version` `2`


**Introduced by** `Version` `1`


**Description** In the function `build_unsigned_tx_envelope()`, the transaction envelope used to

estimate the L1 data fee is reconstructed as either an EIP-1559 transaction or a legacy trans
action. When constructing an EIP-1559 transaction, the function always initializes the access

list as empty instead of preserving the access list provided in the request. The function also

does not construct an EIP-7702 transaction and therefore omits the request’s authorization list

entirely. In contrast, `op-geth` preserves these fields when constructing the transaction used for

fee estimation. Consequently, a request containing an access list or EIP-7702 authorizations

is encoded without all of its data, causing the calculated L1 data fee to be lower than the fee

charged for the actual transaction.


764 **<mark>`fn`</mark>** <mark>`build_unsigned_tx_envelope(`</mark>

765 <mark>`request:`</mark> <mark>`&TransactionRequest,`</mark>

766 <mark>`gas_estimate:`</mark> <mark>`U256,`</mark>

767 <mark>`base_fee:`</mark> **<mark>`u64`</mark>** <mark>`,`</mark>

768 <mark>`chain_id:`</mark> **<mark>`u64`</mark>** <mark>`,`</mark>

769 <mark>`)`</mark> <mark>`->`</mark> **<mark>`Vec`</mark>** <mark>`<`</mark> **<mark>`u8`</mark>** <mark>`>`</mark> <mark>`{`</mark>

770 **<mark>`use`</mark>** <mark>`alloy_consensus::{SignableTransaction,`</mark> <mark>`TxEip1559,`</mark> <mark>`TxLegacy};`</mark>

771 **<mark>`use`</mark>** <mark>`alloy_eips::eip2718::Encodable2718;`</mark>


15


772 **<mark>`use`</mark>** <mark>`alloy_primitives::Signature;`</mark>


773

774 **<mark>`let`</mark>** <mark>`gas_limit:`</mark> **<mark>`u64`</mark>** <mark>`=`</mark> <mark>`gas_estimate.try_into().unwrap_or(`</mark> **<mark>`u64`</mark>** <mark>`::MAX);`</mark>

775 **<mark>`let`</mark>** <mark>`to`</mark> <mark>`=`</mark> <mark>`request.to.unwrap_or(TxKind::Create);`</mark>

776 **<mark>`let`</mark>** <mark>`value`</mark> <mark>`=`</mark> <mark>`request.value.unwrap_or(U256::ZERO);`</mark>

777 **<mark>`let`</mark>** **<mark>`input`</mark>** <mark>`=`</mark> <mark>`request.`</mark> **<mark>`input`</mark>** <mark>`.`</mark> **<mark>`input`</mark>** <mark>`().cloned().unwrap_or_default();`</mark>

778 **<mark>`let`</mark>** <mark>`nonce`</mark> <mark>`=`</mark> <mark>`request.nonce.unwrap_or(0);`</mark>

779 **<mark>`let`</mark>** <mark>`zero_sig`</mark> <mark>`=`</mark> <mark>`Signature::new(U256::ZERO,`</mark> <mark>`U256::ZERO,`</mark> **<mark>`false`</mark>** <mark>`);`</mark>


780

781 **<mark>`if`</mark>** <mark>`base_fee`</mark> <mark>`>`</mark> <mark>`0`</mark> <mark>`&&`</mark> <mark>`request.gas_price.is_none()`</mark> <mark>`{`</mark>

782 <mark>`TxEip1559`</mark> <mark>`{`</mark>

783 <mark>`chain_id,`</mark>

784 <mark>`nonce,`</mark>

785 <mark>`max_fee_per_gas:`</mark> <mark>`request.max_fee_per_gas.unwrap_or(0),`</mark>

786 <mark>`max_priority_fee_per_gas:`</mark> <mark>`request.max_priority_fee_per_gas.unwrap_or(0),`</mark>

787 <mark>`gas_limit,`</mark>

788 <mark>`to,`</mark>

789 <mark>`value,`</mark>

790 **<mark>`input`</mark>** <mark>`,`</mark>

791 <mark>`access_list:`</mark> **<mark>`Default`</mark>** <mark>`::default(),`</mark>

792 <mark>`}`</mark>

793 <mark>`.into_signed(zero_sig)`</mark>

794 <mark>`.encoded_2718()`</mark>

795 <mark>`}`</mark> **<mark>`else`</mark>** <mark>`{`</mark>

796 <mark>`TxLegacy`</mark> <mark>`{`</mark>

797 <mark>`chain_id:`</mark> **<mark>`None`</mark>** <mark>`,`</mark>

798 <mark>`nonce,`</mark>

799 <mark>`gas_price:`</mark> <mark>`request.gas_price.unwrap_or(0),`</mark>

800 <mark>`gas_limit,`</mark>

801 <mark>`to,`</mark>

802 <mark>`value,`</mark>

803 **<mark>`input`</mark>** <mark>`,`</mark>

804 <mark>`}`</mark>

805 <mark>`.into_signed(zero_sig)`</mark>

806 <mark>`.encoded_2718()`</mark>

807 <mark>`}`</mark>

808 <mark>`}`</mark>


**Listing 2.10:** mantle-reth/crates/rpc-ext/src/lib.rs


**Impact** Transactions containing an access list or EIP-7702 authorizations may receive an L1

data fee estimate that is lower than their actual L1 cost.


**Suggestion** Preserve the transaction type, access list, and authorization list when construct
ing the envelope used for L1 data fee estimation.

##### **2.2 Recommendation**


**2.2.1** **Include the L1 and operator fee in the balance pre-check of the function**

```
   handle_inner()

```

**Status** Confirmed


16


**Introduced by** `Version` `1`


**Description** In the function `handle_inner()`, the synchronous balance pre-check calculates

the required balance using the transaction cost and the value returned by the function

`extra_balance_cost()` . However, the transaction is constructed through the function `from_pooled()`,

which initializes `extra_balance_cost` to zero. The validator does not calculate and store the ad
ditional balance cost representing the L1 data fee and operator fee until the function `pool.add()` .

Consequently, a transaction whose cumulative cost exceeds the sender’s balance may pass

the initial pre-check but subsequently remain non-executable in the transaction pool due to

insufficient funds. The RPC caller must then wait until the preconfirmation request times out

instead of receiving an immediate insufficient funds error.


158 **<mark>`if`</mark>** <mark>`nonce`</mark> <mark>`==`</mark> <mark>`pending_nonce`</mark> <mark>`{`</mark>

159 **<mark>`let`</mark>** <mark>`own_cost`</mark> <mark>`=`</mark> <mark>`pool_tx.cost().saturating_add(pool_tx.extra_balance_cost());`</mark>

160 **<mark>`let`</mark>** <mark>`required`</mark> <mark>`=`</mark> <mark>`committed_cost.saturating_add(own_cost);`</mark>

161 **<mark>`if`</mark>** <mark>`own_cost`</mark> <mark>`<=`</mark> <mark>`on_chain_balance`</mark> <mark>`&&`</mark> <mark>`required`</mark> <mark>`>`</mark> <mark>`on_chain_balance`</mark> <mark>`{`</mark>

162 <mark>`debug!(`</mark>

163 <mark>`target:`</mark> <mark>`"mantle::preconf::rpc",`</mark>

164 <mark>`?sender,`</mark> <mark>`?nonce,`</mark> <mark>`%required,`</mark> <mark>`%on_chain_balance,`</mark>

165 <mark>`"insufficient`</mark> <mark>`funds`</mark> <mark>`rejected"`</mark>

166 <mark>`);`</mark>

167 **<mark>`return`</mark>** **<mark>`Err`</mark>** <mark>`(preconf_error_to_rpc(&PreconfError::InsufficientFunds`</mark> <mark>`{`</mark>

168 <mark>`balance:`</mark> <mark>`on_chain_balance,`</mark>

169 <mark>`required,`</mark>

170 <mark>`}));`</mark>

171 <mark>`}`</mark>

172 <mark>`}`</mark>


**Listing 2.11:** mantle-reth/crates/preconf/src/rpc.rs


64 **<mark>`pub`</mark>** **<mark>`fn`</mark>** <mark>`new(transaction:`</mark> <mark>`Recovered<Cons>,`</mark> <mark>`encoded_length:`</mark> **<mark>`usize`</mark>** <mark>`)`</mark> <mark>`->`</mark> **<mark>`Self`</mark>** <mark>`{`</mark>

65 **<mark>`Self`</mark>** <mark>`{`</mark>

66 <mark>`inner:`</mark> <mark>`EthPooledTransaction::new(transaction,`</mark> <mark>`encoded_length),`</mark>

67 <mark>`estimated_tx_compressed_size:`</mark> **<mark>`Default`</mark>** <mark>`::default(),`</mark>

68 <mark>`conditional:`</mark> **<mark>`None`</mark>** <mark>`,`</mark>

69 <mark>`interop:`</mark> **<mark>`Arc`</mark>** <mark>`::new(AtomicU64::new(NO_INTEROP_TX)),`</mark>

70 <mark>`_pd:`</mark> <mark>`core::marker::`</mark> **<mark>`PhantomData`</mark>** <mark>`,`</mark>

71 <mark>`encoded_2718:`</mark> **<mark>`Default`</mark>** <mark>`::default(),`</mark>

72 <mark>`extra_balance_cost:`</mark> <mark>`U256::ZERO,`</mark>

73 <mark>`}`</mark>

74 <mark>`}`</mark>


**Listing 2.12:** op-reth/crates/txpool/src/transaction.rs


346 <mark>`//`</mark> <mark>`Checks`</mark> <mark>`for`</mark> <mark>`max`</mark> <mark>`cost`</mark>

347 **<mark>`if`</mark>** <mark>`cost`</mark> <mark>`>`</mark> <mark>`balance`</mark> <mark>`{`</mark>

348 **<mark>`return`</mark>** <mark>`TransactionValidationOutcome::Invalid(`</mark>

349 <mark>`valid_tx.into_transaction(),`</mark>

350 <mark>`InvalidTransactionError::InsufficientFunds(`</mark>

351 <mark>`GotExpected`</mark> <mark>`{`</mark> <mark>`got:`</mark> <mark>`balance,`</mark> <mark>`expected:`</mark> <mark>`cost`</mark> <mark>`}.into(),`</mark>

352 <mark>`)`</mark>

353 <mark>`.into(),`</mark>

354 <mark>`);`</mark>


17


355 <mark>`}`</mark>


356

357 <mark>`//`</mark> <mark>`[MANTLE]`</mark> <mark>`Stash`</mark> <mark>`the`</mark> <mark>`overlay`</mark> <mark>`so`</mark> <mark>`the`</mark> <mark>`pool’s`</mark> <mark>`cumulative`</mark> <mark>`accounting`</mark> <mark>`reserves`</mark> <mark>`it`</mark> <mark>`too.`</mark> <mark>`OP`</mark>

358 <mark>`//`</mark> <mark>`txs`</mark> <mark>`are`</mark> <mark>`never`</mark> <mark>`EIP-4844,`</mark> <mark>`so`</mark> <mark>`the`</mark> <mark>`sidecar-less`</mark> <mark>`‘Valid‘`</mark> <mark>`variant`</mark> <mark>`is`</mark> <mark>`correct.`</mark>

359 **<mark>`let`</mark>** **<mark>`mut`</mark>** <mark>`tx`</mark> <mark>`=`</mark> <mark>`valid_tx.into_transaction();`</mark>

360 <mark>`tx.set_extra_balance_cost(cost_addition);`</mark>


**Listing 2.13:** op-reth/crates/txpool/src/validator.rs


**Suggestion** Calculate and store the L1 data fee and operator fee in `extra_balance_cost` be
fore performing the synchronous balance pre-check in the function `handle_inner()`, using the

same calculation as the transaction pool validator.


**Feedback** **from** **the** **project** Confirmed by the project team, remediation is planned for the

next release.


**2.2.2** **Perform transaction deduplication before preconfirmation admission**

**checks**


**Status** Fixed in `Version` `2`


**Introduced by** `Version` `1`


**Description** In the file `payload_builder.rs`, the function `admit_and_dispatch()` performs the

same-sender cascade check and block-capacity admission before invoking the function

`apply_one_preconf(),` where the transaction deduplication check is performed. Consequently,

a transaction that has already been committed, excluded, or otherwise processed may undergo

admission handling before its previous status is identified. If the transaction is deferred or

rejected during admission, the deduplication check is never reached, and the transaction may

be handled as a new candidate rather than according to its existing result.


253 **<mark>`if`</mark>** <mark>`loop_state.is_committed(&hash)`</mark> <mark>`{`</mark>

254 <mark>`trace!(target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark> <mark>`?hash,`</mark> <mark>`"dedup`</mark> <mark>`hit;`</mark> <mark>`already`</mark> <mark>`committed");`</mark>

255 **<mark>`return`</mark>** **<mark>`Ok`</mark>** <mark>`(());`</mark>

256 <mark>`}`</mark>

257 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(reason)`</mark> <mark>`=`</mark> <mark>`loop_state.excluded_reason(&hash).cloned()`</mark> <mark>`{`</mark>

258 **<mark>`if`</mark>** <mark>`matches!(reason,`</mark> <mark>`PreconfError::Timeout`</mark> <mark>`{`</mark> <mark>`..`</mark> <mark>`})`</mark> <mark>`{`</mark>

259 <mark>`trace!(`</mark>

260 <mark>`target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark>

261 <mark>`?hash,`</mark>

262 <mark>`"prior`</mark> <mark>`exclusion`</mark> <mark>`was`</mark> <mark>`Timeout;`</mark> <mark>`clearing`</mark> <mark>`to`</mark> <mark>`re-evaluate`</mark> <mark>`against`</mark> <mark>`refreshed`</mark> <mark>`inserted_at`</mark>
```
            "
```

263 <mark>`);`</mark>

264 <mark>`loop_state.clear_excluded(&hash);`</mark>

265 <mark>`//`</mark> <mark>`Fall`</mark> <mark>`through`</mark> <mark>`to`</mark> <mark>`gate`</mark> <mark>`evaluation.`</mark>

266 <mark>`}`</mark> **<mark>`else`</mark>** <mark>`{`</mark>

267 <mark>`trace!(`</mark>

268 <mark>`target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark>

269 <mark>`?hash,`</mark> <mark>`?reason,`</mark>

270 <mark>`"dedup`</mark> <mark>`hit;`</mark> <mark>`forwarding`</mark> <mark>`prior`</mark> <mark>`rejection`</mark> <mark>`to`</mark> <mark>`any`</mark> <mark>`pending`</mark> <mark>`responder"`</mark>

271 <mark>`);`</mark>

272 <mark>`fifo.cancel_responder(&hash,`</mark> <mark>`reason).await;`</mark>


18


273 **<mark>`return`</mark>** **<mark>`Ok`</mark>** <mark>`(());`</mark>

274 <mark>`}`</mark>

275 <mark>`}`</mark>


**Listing 2.14:** mantle-reth/crates/preconf/src/builder/dispatch.rs


420 <mark>`//`</mark> <mark>`(1)`</mark> <mark>`Same-sender`</mark> <mark>`cascade`</mark> <mark>`-Replay`</mark> <mark>`entries`</mark> <mark>`only.`</mark> <mark>`A`</mark> <mark>`successor`</mark> <mark>`inherits`</mark> <mark>`the`</mark>

421 <mark>`//`</mark> <mark>`predecessor’s`</mark> <mark>`non-admission`</mark> <mark>`outcome;`</mark> <mark>`it`</mark> <mark>`cannot`</mark> <mark>`execute`</mark> <mark>`before`</mark> <mark>`the`</mark>

422 <mark>`//`</mark> <mark>`predecessor`</mark> <mark>`lands.`</mark>

423 **<mark>`if`</mark>** <mark>`source`</mark> <mark>`==`</mark> <mark>`PreconfSource::Replay`</mark> <mark>`&&`</mark>

424 **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(kind)`</mark> <mark>`=`</mark> <mark>`loop_state.sender_blocked_at(&sender,`</mark> <mark>`nonce)`</mark>

425 <mark>`{`</mark>

426 **<mark>`match`</mark>** <mark>`kind`</mark> <mark>`{`</mark>

427 <mark>`dispatch::BlockKind::Defer`</mark> <mark>`=>`</mark> <mark>`{`</mark>

428 <mark>`metrics::counter!("preconf.fifo.replay_deferred_total").increment(1);`</mark>

429 <mark>`debug!(`</mark>

430 <mark>`target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark>

431 <mark>`?hash,`</mark> <mark>`?sender,`</mark> <mark>`nonce,`</mark>

432 <mark>`"replay`</mark> <mark>`tx`</mark> <mark>`cascade-deferred`</mark> <mark>`(predecessor`</mark> <mark>`deferred)"`</mark>

433 <mark>`);`</mark>

434 **<mark>`return`</mark>** **<mark>`Ok`</mark>** <mark>`(());`</mark>

435 <mark>`}`</mark>

436 <mark>`dispatch::BlockKind::Reject`</mark> <mark>`=>`</mark> <mark>`{`</mark>

437 <mark>`//`</mark> <mark>`Server`</mark> <mark>`pre-apply`</mark> <mark>`rejection`</mark> <mark>`(predecessor`</mark> <mark>`can’t`</mark> <mark>`land`</mark> <mark>`→nonce`</mark>

438 <mark>`//`</mark> <mark>`gap)`</mark> <mark>`-never`</mark> <mark>`handed`</mark> <mark>`to`</mark> <mark>`the`</mark> <mark>`builder,`</mark> <mark>`so`</mark> <mark>`‘Canceled‘,`</mark> <mark>`not`</mark>

439 <mark>`//`</mark> <mark>`‘Failed‘.`</mark>

440 **<mark>`let`</mark>** <mark>`_`</mark> <mark>`=`</mark> <mark>`fifo.mark_canceled(&hash).await;`</mark>

441 <mark>`loop_state.record_excluded(`</mark>

442 <mark>`hash,`</mark>

443 <mark>`PreconfError::BuilderRejected(`</mark>

444 <mark>`"preconf`</mark> <mark>`predecessor`</mark> <mark>`from`</mark> <mark>`same`</mark> <mark>`sender`</mark> <mark>`rejected`</mark> <mark>`(nonce`</mark> <mark>`gap)".into(),`</mark>

445 <mark>`),`</mark>

446 <mark>`);`</mark>

447 **<mark>`return`</mark>** **<mark>`Ok`</mark>** <mark>`(());`</mark>

448 <mark>`}`</mark>

449 <mark>`}`</mark>

450 <mark>`}`</mark>


451

452 <mark>`//`</mark> <mark>`(2)`</mark> <mark>`Block-capacity`</mark> <mark>`admission.`</mark> <mark>`Reads`</mark> <mark>`are`</mark> <mark>`‘u64‘`</mark> <mark>`copies`</mark> <mark>`→the`</mark> <mark>`immutable`</mark>

453 <mark>`//`</mark> <mark>`borrow`</mark> <mark>`of`</mark> <mark>`‘*info‘`</mark> <mark>`ends`</mark> <mark>`before`</mark> <mark>`the`</mark> <mark>`‘&mut`</mark> <mark>`info‘`</mark> <mark>`closure`</mark> <mark>`below.`</mark>

454 **<mark>`let`</mark>** <mark>`da_used`</mark> <mark>`=`</mark> <mark>`info.cumulative_da_bytes_used;`</mark>

455 **<mark>`let`</mark>** <mark>`gas_used`</mark> <mark>`=`</mark> <mark>`info.cumulative_gas_used;`</mark>

456 **<mark>`match`</mark>** <mark>`preconf_admission(tx_da,`</mark> <mark>`tx_gas,`</mark> <mark>`da_used,`</mark> <mark>`gas_used,`</mark> <mark>`limits,`</mark> <mark>`source)`</mark> <mark>`{`</mark>

457 <mark>`Admission::Admit`</mark> <mark>`=>`</mark> <mark>`{`</mark>

458 **<mark>`let`</mark>** **<mark>`mut`</mark>** <mark>`apply_fn`</mark> <mark>`=`</mark>

459 <mark>`|tx,`</mark> <mark>`h,`</mark> <mark>`height|`</mark> <mark>`apply_preconf_with_da::<N,`</mark> <mark>`_>(builder,`</mark> <mark>`info,`</mark> <mark>`limits,`</mark> <mark>`tx,`</mark> <mark>`h,`</mark> <mark>`height)`</mark>
```
           ;
```

460 <mark>`//`</mark> <mark>`Propagate`</mark> <mark>`a`</mark> <mark>`fatal`</mark> <mark>`apply`</mark> <mark>`error`</mark> <mark>`to`</mark> <mark>`abort`</mark> <mark>`the`</mark> <mark>`whole`</mark> <mark>`build;`</mark> <mark>`a`</mark>

461 <mark>`//`</mark> <mark>`per-tx`</mark> <mark>`rejection`</mark> <mark>`resolves`</mark> <mark>`inside`</mark> <mark>`‘apply_one_preconf‘`</mark> <mark>`and`</mark>

462 <mark>`//`</mark> <mark>`returns`</mark> <mark>`‘Ok(())‘.`</mark>

463 <mark>`dispatch::apply_one_preconf(fifo,`</mark> <mark>`cfg,`</mark> <mark>`hash,`</mark> <mark>`loop_state,`</mark> <mark>`&`</mark> **<mark>`mut`</mark>** <mark>`apply_fn).await?;`</mark>

464 <mark>`}`</mark>

465 <mark>`Admission::Defer`</mark> <mark>`=>`</mark> <mark>`{`</mark>


19


466 <mark>`loop_state.block_sender(sender,`</mark> <mark>`nonce,`</mark> <mark>`dispatch::BlockKind::Defer);`</mark>

467 <mark>`metrics::counter!("preconf.fifo.replay_deferred_total").increment(1);`</mark>

468 <mark>`debug!(`</mark>

469 <mark>`target:`</mark> <mark>`"mantle::preconf::dispatch",`</mark>

470 <mark>`?hash,`</mark> <mark>`?sender,`</mark> <mark>`nonce,`</mark>

471 <mark>`"replay`</mark> <mark>`tx`</mark> <mark>`deferred`</mark> <mark>`(transient`</mark> <mark>`block`</mark> <mark>`capacity);`</mark> <mark>`keeping`</mark> <mark>`Waiting`</mark> <mark>`for`</mark> <mark>`next`</mark> <mark>`slot"`</mark>

472 <mark>`);`</mark>

473 <mark>`}`</mark>

474 <mark>`Admission::Reject(e)`</mark> <mark>`=>`</mark> <mark>`{`</mark>

475 <mark>`loop_state.block_sender(sender,`</mark> <mark>`nonce,`</mark> <mark>`dispatch::BlockKind::Reject);`</mark>

476 <mark>`metrics::counter!("preconf.fifo.da_rejected_total").increment(1);`</mark>

477 <mark>`//`</mark> <mark>`Server`</mark> <mark>`pre-apply`</mark> <mark>`capacity`</mark> <mark>`rejection`</mark> <mark>`(DA`</mark> <mark>`/`</mark> <mark>`real`</mark> <mark>`block`</mark> <mark>`gas)`</mark> <mark>`-the`</mark>

478 <mark>`//`</mark> <mark>`tx`</mark> <mark>`never`</mark> <mark>`reaches`</mark> <mark>`the`</mark> <mark>`builder,`</mark> <mark>`so`</mark> <mark>`‘Canceled‘`</mark> <mark>`(like`</mark> <mark>`the`</mark> <mark>`preconf`</mark>

479 <mark>`//`</mark> <mark>`block-gas-budget`</mark> <mark>`gate),`</mark> <mark>`not`</mark> <mark>`‘Failed‘`</mark> <mark>`(which`</mark> <mark>`means`</mark> <mark>`the`</mark> <mark>`builder`</mark> <mark>`ran`</mark>

480 <mark>`//`</mark> <mark>`and`</mark> <mark>`rejected`</mark> <mark>`it).`</mark>

481 **<mark>`let`</mark>** <mark>`_`</mark> <mark>`=`</mark> <mark>`fifo.mark_canceled(&hash).await;`</mark>

482 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(resp)`</mark> <mark>`=`</mark> <mark>`fifo.take_responder(&hash).await`</mark> <mark>`{`</mark>

483 **<mark>`let`</mark>** <mark>`_`</mark> <mark>`=`</mark> <mark>`resp.`</mark> **<mark>`send`</mark>** <mark>`(`</mark> **<mark>`Err`</mark>** <mark>`(e.clone()));`</mark>

484 <mark>`}`</mark>

485 <mark>`loop_state.record_excluded(hash,`</mark> <mark>`e);`</mark>

486 <mark>`}`</mark>

487 <mark>`}`</mark>


**Listing 2.15:** mantle-reth/crates/preconf/src/builder/payload_builder.rs


**Suggestion** Move the deduplication check ahead of the admission checks.


**2.2.3** **Prevent responder overwrites during concurrent preconfirmation retries for**

**the same transaction hash**


**Status** Fixed in `Version` `2`


**Introduced by** `Version` `1`


**Description** When a transaction is submitted through the RPC method `eth_sendRawTransaction-`

`WithPreconf()`, the RPC handler invokes function `attach_responder()` to associate a responder

with the corresponding `PreconfTxSet` entry. For an entry in the `Timeout`, `Canceled`, or `Failed`

state, the function replaces the existing responder without checking whether the responder

slot is already occupied. If two requests concurrently retry the same transaction hash, the

second request may overwrite and drop the responder registered by the first request. The first

request then receives a channel error and invokes the function `cancel_responder()`, which re
moves the responder currently registered for the second request and sends an error through it.

Consequently, both requests may return JSON-RPC errors, even though the pool listener can

subsequently invoke the function `push_if_absent()` to restore the entry to the `Waiting` state for

execution.


677 **<mark>`pub`</mark>** <mark>`async`</mark> **<mark>`fn`</mark>** <mark>`attach_responder(`</mark>

678 <mark>`&`</mark> **<mark>`self`</mark>** <mark>`,`</mark>

679 <mark>`hash:`</mark> <mark>`TxHash,`</mark>

680 <mark>`origin_instant:`</mark> **<mark>`Instant`</mark>** <mark>`,`</mark>

681 <mark>`responder:`</mark> <mark>`oneshot::`</mark> **<mark>`Sender`</mark>** <mark>`<`</mark> **<mark>`Result`</mark>** <mark>`<PreconfReceipt,`</mark> <mark>`PreconfError>>,`</mark>

682 <mark>`)`</mark> <mark>`->`</mark> **<mark>`Result`</mark>** <mark>`<(),`</mark> <mark>`AttachError>`</mark> <mark>`{`</mark>


20


683 **<mark>`let`</mark>** **<mark>`mut`</mark>** <mark>`inner`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.inner.`</mark> **<mark>`lock`</mark>** <mark>`().await;`</mark>

684 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(entry)`</mark> <mark>`=`</mark> <mark>`inner.entries.get_mut(&hash)`</mark> <mark>`{`</mark>

685 **<mark>`match`</mark>** <mark>`entry.status`</mark> <mark>`{`</mark>

686 <mark>`//`</mark> <mark>`A`</mark> <mark>`prior`</mark> <mark>`client`</mark> <mark>`already`</mark> <mark>`resolved`</mark> <mark>`on`</mark> <mark>`this`</mark> <mark>`hash`</mark> <mark>`-the`</mark>

687 <mark>`//`</mark> <mark>`apply`</mark> <mark>`succeeded`</mark> <mark>`and`</mark> <mark>`the`</mark> <mark>`receipt`</mark> <mark>`was`</mark> <mark>`delivered`</mark> <mark>`via`</mark>

688 <mark>`//`</mark> <mark>`‘mark_succeeded‘`</mark> <mark>`+`</mark> <mark>`‘take_responder‘.`</mark> <mark>`Any`</mark> <mark>`second`</mark>

689 <mark>`//`</mark> <mark>`submission`</mark> <mark>`would`</mark> <mark>`have`</mark> <mark>`nothing`</mark> <mark>`new`</mark> <mark>`to`</mark> <mark>`await,`</mark> <mark>`so`</mark>

690 <mark>`//`</mark> <mark>`surface`</mark> <mark>`as`</mark> <mark>`‘AlreadyInProgress‘`</mark> <mark>`at`</mark> <mark>`the`</mark> <mark>`caller.`</mark>

691 <mark>`PreconfStatus::Success`</mark> <mark>`=>`</mark> <mark>`{`</mark>

692 **<mark>`return`</mark>** **<mark>`Err`</mark>** <mark>`(AttachError::AlreadyAttached);`</mark>

693 <mark>`}`</mark>

694 <mark>`//`</mark> <mark>`Waiting`</mark> <mark>`-the`</mark> <mark>`entry`</mark> <mark>`is`</mark> <mark>`live.`</mark> <mark>`Allow`</mark> <mark>`attach`</mark> <mark>`only`</mark> <mark>`when`</mark>

695 <mark>`//`</mark> <mark>`no`</mark> <mark>`responder`</mark> <mark>`is`</mark> <mark>`currently`</mark> <mark>`registered`</mark> <mark>`(fresh`</mark> <mark>`listener-`</mark>

696 <mark>`//`</mark> <mark>`only`</mark> <mark>`push,`</mark> <mark>`or`</mark> <mark>`the`</mark> <mark>`RPC`</mark> <mark>`handler`</mark> <mark>`that`</mark> <mark>`owns`</mark> <mark>`the`</mark> <mark>`slot`</mark> <mark>`has`</mark>

697 <mark>`//`</mark> <mark>`taken`</mark> <mark>`its`</mark> <mark>`responder).`</mark> <mark>`If`</mark> <mark>`a`</mark> <mark>`responder`</mark> <mark>`is`</mark> <mark>`present,`</mark> <mark>`a`</mark>

698 <mark>`//`</mark> <mark>`client`</mark> <mark>`is`</mark> <mark>`actively`</mark> <mark>`waiting`</mark> <mark>`and`</mark> <mark>`we`</mark> <mark>`must`</mark> <mark>`not`</mark> <mark>`overwrite`</mark>

699 <mark>`//`</mark> <mark>`its`</mark> <mark>`‘oneshot::Sender‘.`</mark>

700 <mark>`PreconfStatus::Waiting`</mark> <mark>`=>`</mark> <mark>`{`</mark>

701 **<mark>`if`</mark>** <mark>`entry.responder.is_some()`</mark> <mark>`{`</mark>

702 **<mark>`return`</mark>** **<mark>`Err`</mark>** <mark>`(AttachError::AlreadyAttached);`</mark>

703 <mark>`}`</mark>

704 <mark>`entry.responder`</mark> <mark>`=`</mark> **<mark>`Some`</mark>** <mark>`(responder);`</mark>

705 **<mark>`return`</mark>** **<mark>`Ok`</mark>** <mark>`(());`</mark>

706 <mark>`}`</mark>

707 <mark>`//`</mark> <mark>`Reclaimable`</mark> <mark>`-this`</mark> <mark>`is`</mark> <mark>`a`</mark> <mark>`same-hash`</mark> <mark>`retry`</mark> <mark>`after`</mark> <mark>`a`</mark>

708 <mark>`//`</mark> <mark>`‘Timeout‘`</mark> <mark>`(client`</mark> <mark>`deadline),`</mark> <mark>`‘Canceled‘`</mark> <mark>`(block-gas-budget`</mark> <mark>`pre-apply`</mark>

709 <mark>`//`</mark> <mark>`reject),`</mark> <mark>`or`</mark> <mark>`‘Failed‘`</mark> <mark>`(reth`</mark> <mark>`builder`</mark> <mark>`pre-execute`</mark> <mark>`reject;`</mark>

710 <mark>`//`</mark> <mark>`tx`</mark> <mark>`NOT`</mark> <mark>`on`</mark> <mark>`chain).`</mark> <mark>`Install`</mark> <mark>`the`</mark> <mark>`fresh`</mark> <mark>`responder`</mark> <mark>`and`</mark>

711 <mark>`//`</mark> <mark>`refresh`</mark> <mark>`‘inserted_at‘`</mark> <mark>`so`</mark> <mark>`‘builder::dispatch‘’s`</mark>

712 <mark>`//`</mark> <mark>`deadline`</mark> <mark>`gate`</mark> <mark>`measures`</mark> <mark>`against`</mark> <mark>`the`</mark> <mark>`second`</mark> <mark>`submission`</mark>

713 <mark>`//`</mark> <mark>`rather`</mark> <mark>`than`</mark> <mark>`the`</mark> <mark>`(already-expired)`</mark> <mark>`first.`</mark> <mark>`The`</mark>

714 <mark>`//`</mark> <mark>`subsequent`</mark> <mark>`‘push_if_absent‘`</mark> <mark>`from`</mark> <mark>`the`</mark> <mark>`pool`</mark> <mark>`listener`</mark>

715 <mark>`//`</mark> <mark>`flips`</mark> <mark>`the`</mark> <mark>`entry`</mark> <mark>`back`</mark> <mark>`to`</mark> <mark>`‘Waiting‘`</mark> <mark>`and`</mark> <mark>`broadcasts.`</mark>

716 <mark>`PreconfStatus::Timeout`</mark> <mark>`|`</mark> <mark>`PreconfStatus::Canceled`</mark> <mark>`|`</mark> <mark>`PreconfStatus::Failed`</mark> <mark>`=>`</mark> <mark>`{`</mark>

717 <mark>`entry.responder`</mark> <mark>`=`</mark> **<mark>`Some`</mark>** <mark>`(responder);`</mark>

718 <mark>`entry.inserted_at`</mark> <mark>`=`</mark> <mark>`origin_instant;`</mark>

719 **<mark>`return`</mark>** **<mark>`Ok`</mark>** <mark>`(());`</mark>

720 <mark>`}`</mark>

721 <mark>`}`</mark>

722 <mark>`}`</mark>

723 **<mark>`if`</mark>** <mark>`inner.pending_responders.contains_key(&hash)`</mark> <mark>`{`</mark>

724 **<mark>`return`</mark>** **<mark>`Err`</mark>** <mark>`(AttachError::AlreadyAttached);`</mark>

725 <mark>`}`</mark>

726 <mark>`inner.pending_responders.insert(hash,`</mark> <mark>`(origin_instant,`</mark> <mark>`responder));`</mark>

727 **<mark>`Ok`</mark>** <mark>`(())`</mark>

728 <mark>`}`</mark>


**Listing 2.16:** mantle-reth/crates/preconf/src/preconf_tx_set.rs


268 <mark>`//`</mark> <mark>`Builder`</mark> <mark>`dropped`</mark> <mark>`the`</mark> <mark>`responder`</mark> <mark>`without`</mark> <mark>`sending`</mark> <mark>`-should`</mark> <mark>`not`</mark>

269 <mark>`//`</mark> <mark>`happen`</mark> <mark>`on`</mark> <mark>`healthy`</mark> <mark>`paths.`</mark> <mark>`Mark`</mark> <mark>`the`</mark> <mark>`entry`</mark> <mark>`‘Canceled‘`</mark>

270 <mark>`//`</mark> <mark>`(revivable`</mark> <mark>`+`</mark> <mark>`swept`</mark> <mark>`by`</mark> <mark>`‘clean_reclaimable‘)`</mark> <mark>`to`</mark> <mark>`signal`</mark> <mark>`a`</mark>

271 <mark>`//`</mark> <mark>`server-side`</mark> <mark>`failure`</mark> <mark>`with`</mark> <mark>`the`</mark> <mark>`tx`</mark> <mark>`never`</mark> <mark>`applied.`</mark>


21


272 **<mark>`Some`</mark>** <mark>`(`</mark> **<mark>`Err`</mark>** <mark>`(_recv_err))`</mark> <mark>`=>`</mark> <mark>`{`</mark>

273 <mark>`warn!(target:`</mark> <mark>`"mantle::preconf::rpc",`</mark> <mark>`?hash,`</mark> <mark>`"responder`</mark> <mark>`dropped`</mark> <mark>`before`</mark> <mark>`send");`</mark>

274 **<mark>`let`</mark>** <mark>`_`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.fifo.mark_canceled(&hash).await;`</mark>

275 **<mark>`let`</mark>** <mark>`err`</mark> <mark>`=`</mark> <mark>`PreconfError::`</mark> **<mark>`Internal`</mark>** <mark>`("responder`</mark> <mark>`dropped`</mark> <mark>`before`</mark> <mark>`send".to_string());`</mark>

276 **<mark>`self`</mark>** <mark>`.fifo.cancel_responder(&hash,`</mark> <mark>`err.clone()).await;`</mark>

277 **<mark>`Err`</mark>** <mark>`(preconf_error_to_rpc(&err))`</mark>

278 <mark>`}`</mark>


**Listing 2.17:** mantle-reth/crates/preconf/src/rpc.rs


742 **<mark>`pub`</mark>** <mark>`async`</mark> **<mark>`fn`</mark>** <mark>`cancel_responder(&`</mark> **<mark>`self`</mark>** <mark>`,`</mark> <mark>`hash:`</mark> <mark>`&TxHash,`</mark> <mark>`err:`</mark> <mark>`PreconfError)`</mark> <mark>`{`</mark>

743 **<mark>`let`</mark>** <mark>`responder`</mark> <mark>`=`</mark> <mark>`{`</mark>

744 **<mark>`let`</mark>** **<mark>`mut`</mark>** <mark>`inner`</mark> <mark>`=`</mark> **<mark>`self`</mark>** <mark>`.inner.`</mark> **<mark>`lock`</mark>** <mark>`().await;`</mark>

745 **<mark>`let`</mark>** <mark>`r`</mark> <mark>`=`</mark> <mark>`inner`</mark>

746 <mark>`.entries`</mark>

747 <mark>`.get_mut(hash)`</mark>

748 <mark>`.and_then(|e|`</mark> <mark>`e.responder.take())`</mark>

749 <mark>`.or_else(||`</mark> <mark>`inner.pending_responders.remove(hash).map(|(_,`</mark> <mark>`r)|`</mark> <mark>`r));`</mark>

750 <mark>`//`</mark> <mark>`Drop`</mark> <mark>`any`</mark> <mark>`ghost`</mark> <mark>`pending`</mark> <mark>`responder`</mark> <mark>`(invariant`</mark> <mark>`#2`</mark> <mark>`violation);`</mark>

751 <mark>`//`</mark> <mark>`no-op`</mark> <mark>`in`</mark> <mark>`the`</mark> <mark>`normal`</mark> <mark>`case.`</mark>

752 <mark>`inner.pending_responders.remove(hash);`</mark>

753 <mark>`r`</mark>

754 <mark>`};`</mark>

755 **<mark>`if`</mark>** **<mark>`let`</mark>** **<mark>`Some`</mark>** <mark>`(r)`</mark> <mark>`=`</mark> <mark>`responder`</mark> <mark>`{`</mark>

756 **<mark>`let`</mark>** <mark>`_`</mark> <mark>`=`</mark> <mark>`r.`</mark> **<mark>`send`</mark>** <mark>`(`</mark> **<mark>`Err`</mark>** <mark>`(err));`</mark>

757 <mark>`}`</mark>

758 <mark>`}`</mark>


**Listing 2.18:** mantle-reth/crates/preconf/src/preconf_tx_set.rs


**Suggestion** Return the error `AlreadyAttached` whenever any responder slot for the transac
tion hash is occupied, regardless of the current entry state.

##### **2.3 Note**


**2.3.1** **Potential centralization risk**


**Introduced by** `Version` `1`


**Description** The `mantle-reth` ’s preconfirmation mechanism is a centralized service provided

solely by the sequencer, not a protocol-enforced guarantee. The sequencer unilaterally de
cides which transactions receive preconfirmation eligibility, executes them ahead of ordinary

mempool traffic, and returns inclusion promises backed by no bond, slashing, or verifiable

proof. A malicious or compromised sequencer can therefore selectively discard commitments,

deviate from the acknowledged transaction order, or act on privileged knowledge of precon
firmed transaction contents. Clients relying on preconfirmations bear counterparty risk that

the consensus layer neither detects nor penalizes. This design is acceptable only under the

assumption that the sequencer remains honest and available.


22


