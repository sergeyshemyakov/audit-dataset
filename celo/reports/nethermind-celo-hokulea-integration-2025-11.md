# Security Review Report **NM-0679 - Celo-Hokulea** Integration

## **November 25, 2025**


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **Contents**


**1** **Executive Summary** **2**


**2** **Audited Files** **3**
2.1 op-succint PR 572 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
2.2 op-succint diff . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3
2.3 Celo-kona . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4


**3** **Summary of Issues** **4**


**4** **System Overview** **5**
4.1 PR 572 . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
4.2 op-succint diff . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
4.3 Celo-kona . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


**5** **Risk Rating Methodology** **6**


**6** **Issues** **7**
6.1 [Low] Insecure crate used . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
6.2 [INFO] Duplicate code leading to redundant cycles . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
6.3 [Best Practice] Gas behavior differs if precompile is used outside GoldToken . . . . . . . . . . . . . . . . . . . . . . . 7
6.4 [Best Practice] Missing STATICCALL guard allows state-changing precompile to be invoked in static context . . . . 8


**7** **Documentation Evaluation** **9**


**8** **Test Suite Evaluation** **10**


**9** **About Nethermind** **11**


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **1 Executive Summary**


This document presents the results of the security review conducted by [Nethermind](https://www.nethermind.io/zk-audits-and-zero-knowledge-security) Security for Celo’s integration of EigenDA
Hokulea. Specifically on the op-succint side we review PR 572 and a diff with the op-succint upstream. As well as changes
made to Celo-kona.


This audit focused on the end-to-end review of the above described changes. **The** **audit** **comprises** **1381** lines of Rust and
Solidity code combined. The audit was performed using (a) manual analysis of the codebase, and (b) automated analysis tools.


**Along this document, we report** 4 points of attention, where 1 is classified as Low, and 3 are classified as Informational or Best
Practices severity. The issues are summarized in Fig. 1. **It** **is** **important** **to** **note** **that** **the** **codebase** **does** **not** **include** **a** **test**
**suite.** **Implementing** **a** **comprehensive** **suite** **of** **tests** **before** **deployment** **is** **essential** **to** **validate** **the** **protocol’s** **behavior**
**and** **ensure** **its** **correctness.** **We** **recommend** **that** **the** **Fileverse** **team** **develop** **and** **maintain** **such** **a** **suite,** **covering** **both**
**expected workflows and edge-case scenarios.**


**This document is organized as follows.** Section 2 presents the files in the scope. Section 3 summarizes the issues. Section 4
presents the system overview. Section 5 discusses the risk rating methodology. Section 6 details the issues. Section 7 discusses
the documentation provided by the client for this audit. Section 8 presents the test suite evaluation and automated tools used.
Section 9 concludes the document.



Status


(b)



Fixed
100.0%



<u>Low</u>
25.0%


<u>Info</u>
25.0%



<u>Best Practices</u>
50.0%



Severity


(a)



Low


Info



**Fig. 1:** **Distribution of issues:** **Critical** (0), **High** (0), **Medium** (0), **Low** (1), **Undetermined** (0), **Informational** (1), **Best**

**Practices** (2).
**Distribution of status:** **Fixed** (4), **Acknowledged** (0), **Mitigated** (0), **Unresolved** (0)


**Summary of the Audit**


**Audit Type** Security Review
**Initial Report** October 13, 2025
**Final Report** November 25, 2025
**Initial op-succint** **PR** **572 Commit Hash** [b62d805e71838a2ab1dce25876e8617e20bc8673](https://github.com/succinctlabs/op-succinct/pull/572)
**Initial op-succint diff Commit Hash** [54657eb0e9ba100915808bb1c0fb72bb575eafbf](https://github.com/celo-org/op-succinct/commit/54657eb0e9ba100915808bb1c0fb72bb575eafbf)
**Initial Celo-kona Commit Hash** [0a5129b4d58f4d878c96852de843fa813fe84113](https://github.com/celo-org/celo-kona/commit/0a5129b4d58f4d878c96852de843fa813fe84113)
**Final op-succint Commit Hash** [fb8a7766f699af5f04c381b54156906dfd240936](https://github.com/celo-org/op-succinct/commit/fb8a7766f699af5f04c381b54156906dfd240936)
**Final Celo-kona Commit Hash** a90700bd2853d8f10b7f292b5efe3a2a5b0e1320
**Documentation Assessment** High
**<u>Test Suite Assessment</u>** <u>High</u>


**Summary of Engagement**


**<u>Dates</u>** **<u>Methods</u>** **<u>Consultants Engaged</u>** **<u>Level of Effort</u>**
**<u>Sept.</u>** **<u>29 - Oct.</u>** **<u>10, 2025</u>** <u>Manual</u> <u>2</u> <u>2-person weeks</u>



2


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **2 Audited Files**


**2.1** **op-succint** **PR** **572**


**<u>Contract</u>** **<u>LoC</u>**
<u>1</u> <u>[fault-proof/src/proposer.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-aa360f1b588bda4ad5068fa8888486e764ed416f3de096ef68042dd564319943)</u> <u>1</u>
<u>2</u> <u>[programs/range/eigenda/Cargo.toml](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-375d1840173462c5048b2220b2b6ae2c0ba422b2e8f870f7494311dc5dc0083c)</u> <u>35</u>
<u>3</u> <u>[programs/range/eigenda/src/main.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-487d94bafcfce51ec9b74c7fad4bceded1263bc4c669d0769241f3118ae9a903)</u> <u>44</u>
<u>4</u> <u>[scripts/prove/bin/agg.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-b34e97f0c100807dbfeb08a8dc5db855ce16faf94c50a9c3707d068d9f06313a)</u> <u>8</u>
<u>5</u> <u>[scripts/prove/src/lib.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-9c0bfdf7d3c3eb0c7f2142637419c9d22bfd38ec2e73d7084446c5b2996c2f2c)</u> <u>8</u>
<u>6</u> <u>[utils/build/src/lib.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-700c5399333803f8b18ab9aeb21b64465bc3a9c34dc4e16705540846b3916ddf)</u> <u>5</u>
<u>7</u> <u>[scripts/utils/bin/cost_estimator.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-700c5399333803f8b18ab9aeb21b64465bc3a9c34dc4e16705540846b3916ddf)</u> <u>2</u>
<u>8</u> <u>[utils/client/src/client.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-fddba422a1da5e275cfa920bead22e3a73d335775edf8d0f35e1f9404248d760)</u> <u>5</u>
<u>9</u> <u>[utils/client/src/witness/mod.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-56f36c368e5cef2bedf637814ecd471eecbad72995dee3d86562e930ff291f9c)</u> <u>20</u>
<u>10</u> <u>[utils/eigenda/client/Cargo.toml](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-373c523ef5bed8f5721bf74794b0189db1e08e11aa90eb9c0a498cea65221ee3)</u> <u>28</u>
<u>11</u> <u>[utils/eigenda/client/src/executor.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-e8382ed0e5caba9495a63a79aca4dcdcfda14a18f237ef855bb245742d9ff146)</u> <u>76</u>
<u>12</u> <u>[utils/eigenda/client/src/lib.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-afebd86f7a4e0716e2341ad70a78f46998fc804943e994fc635f4d7df00f275a)</u> <u>1</u>
<u>13</u> <u>[utils/eigenda/host/Cargo.toml](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-e075b83960430aa4fe1dd65cc2176db41bdb9507cef933b4661d27b13b5c631e)</u> <u>37</u>
<u>14</u> <u>[utils/eigenda/host/src/host.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-99c9c6378342ac1514ae6ae05fb7338110ec655ea63d521b6eb0ac3d43ac4882)</u> <u>85</u>
<u>15</u> <u>[utils/eigenda/host/src/witness_generator.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-6373290f6842c93398287e93a966318be94ff0e4eed7838e1af2cd0f9679038c)</u> <u>2</u>
<u>16</u> <u>[utils/eigenda/host/src/witness_generator.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-be3d2b84170ba0f06740dc3f6d850c35aa881c5f1cf5937198818bd128bb8f25)</u> <u>181</u>
<u>17</u> <u>[utils/elfs/src/lib.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-fb23990061e596bf52bcf7d4b1621b8e7b761d312f93a719c8aaab9945b258b2)</u> <u>5</u>
<u>18</u> <u>[utils/host/Cargo.toml](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-d2dcc8878f34659481be7c95089aa488804c83b4a8e9cc9d1e56c288f48cca6b)</u> <u>3</u>
<u>19</u> <u>[utils/host/src/host.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-204e3e528789ace6763ac19c4dfcc3e74b77dbe6b9cec2537ea6a907e78d4457)</u> <u>15</u>
<u>20</u> <u>[utils/proof/Cargo.toml](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-063960059a4473c893cc59d253050f699279284ecf98402ebf31c268af945629)</u> <u>2</u>
<u>21</u> <u>[utils/proof/src/lib.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-fb8739a6801190ecebe4f5d1ebb7780f8ff98e1a1c96fa8f43ebf70ce31c052a)</u> <u>14</u>
<u>22</u> <u>[validity/Cargo.toml](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-979b9c56dbd827a0fc02ab1ed114349b7f075926be333fa67eb58ea4168aedab)</u> <u>1</u>
<u>23</u> <u>[validity/Dockerfile.eigenda](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-867aa6dd12445c44c67389b8775b51d94cf5f058be0816ac37a78f4c0834989b)</u> <u>65</u>
<u>24</u> <u>[validity/src/proof_requester.rs](https://github.com/succinctlabs/op-succinct/pull/572/files#diff-bda9efed9f31be96c3131a9b892164eb6b9e79841c8007274c425207a0d43f8b)</u> <u>6</u>
**<u>Total</u>** **<u>649</u>**


**2.2** **op-succint diff**


**<u>Contract</u>** **<u>LoC</u>**
<u>1</u> <u>[contracts/script/fp/ConfigureDeploymentSafe.s.sol](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/contracts/script/fp/ConfigureDeploymentSafe.s.sol)</u> <u>147</u>
<u>2</u> <u>[contracts/script/fp/DeployOPSuccinctFDG.s.sol](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/contracts/script/fp/DeployOPSuccinctFDG.s.sol)</u> <u>137</u>
<u>3</u> <u>[contracts/script/fp/UpgradeOPSuccinctFDG.s.sol](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/contracts/script/fp/UpgradeOPSuccinctFDG.s.sol)</u> <u>10</u>
<u>4</u> <u>[contracts/test/helpers/JSONDecoder.sol](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/contracts/test/helpers/JSONDecoder.sol)</u> <u>5</u>
<u>5</u> <u>[fault-proof/bin/proposer.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/fault-proof/bin/proposer.rs)</u> <u>2</u>
<u>6</u> <u>[fault-proof/src/config.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/fault-proof/src/config.rs)</u> <u>9</u>
<u>7</u> <u>[fault-proof/src/lib.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/fault-proof/src/lib.rs)</u> <u>12</u>
<u>8</u> <u>[fault-proof/src/proposer.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/fault-proof/src/proposer.rs)</u> <u>7</u>
<u>9</u> <u>[fault-proof/tests/common/env.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/fault-proof/tests/common/env.rs)</u> <u>5</u>
<u>10</u> <u>[fault-proof/tests/common/process.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/fault-proof/tests/common/process.rs)</u> <u>1</u>
<u>11</u> <u>[programs/range/utils/src/lib.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/programs/range/utils/src/lib.rs)</u> <u>20</u>
<u>12</u> <u>[scripts/prove/bin/multi.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/scripts/prove/bin/multi.rs)</u> <u>2</u>
<u>13</u> <u>[scripts/utils/bin/cost_estimator.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/scripts/utils/bin/cost_estimator.rs)</u> <u>3</u>
<u>14</u> <u>[scripts/utils/bin/fetch_fault_dispute_game_config.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/scripts/utils/bin/fetch_fault_dispute_game_config.rs)</u> <u>44</u>
<u>15</u> <u>[utils/celestia/client/src/executor.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/celestia/client/src/executor.rs)</u> <u>11</u>
<u>16</u> <u>[utils/client/src/boot.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/client/src/boot.rs)</u> <u>10</u>
<u>17</u> <u>[utils/client/src/client.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/client/src/client.rs)</u> <u>37</u>
<u>18</u> <u>[utils/client/src/witness/executor.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/client/src/witness/executor.rs)</u> <u>42</u>
<u>19</u> <u>[utils/eigenda/client/src/executor.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/eigenda/client/src/executor.rs)</u> <u>11</u>
<u>20</u> <u>[utils/eigenda/host/src/host.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/eigenda/host/src/host.rs)</u> <u>8</u>
<u>21</u> <u>[utils/eigenda/host/src/witness_generator.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/eigenda/host/src/witness_generator.rs)</u> <u>21</u>
<u>22</u> <u>[utils/ethereum/client/src/executor.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/ethereum/client/src/executor.rs)</u> <u>11</u>
<u>23</u> <u>[utils/ethereum/host/src/host.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/ethereum/host/src/host.rs)</u> <u>10</u>
<u>24</u> <u>[utils/host/src/fetcher.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/host/src/fetcher.rs)</u> <u>27</u>
<u>25</u> <u>[utils/host/src/host.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/host/src/host.rs)</u> <u>5</u>
<u>26</u> <u>[utils/host/src/witness_generation/traits.rs](https://github.com/celo-org/op-succinct/blob/54657eb0e9ba100915808bb1c0fb72bb575eafbf/utils/host/src/witness_generation/traits.rs)</u> <u>20</u>
**<u>Total</u>** **<u>617</u>**



3


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**


**2.3** **Celo-kona**


**<u>Contract</u>** **<u>LoC</u>**
<u>1</u> <u>[transfer.rs](https://github.com/celo-org/celo-kona/blob/main/crates/celo-revm/src/precompiles/transfer.rs)</u> <u>115</u>
**<u>Total</u>** **<u>115</u>**

## **3 Summary of Issues**


**<u>Finding</u>** **<u>Severity</u>** **<u>Update</u>**
<u>0</u> <u>Insecure crate used</u> <u>Low</u> <u>Fixed</u>
<u>1</u> <u>Duplicate code leading to redundant cycles</u> <u>Info</u> <u>Fixed</u>
<u>2</u> <u>Gas behavior differs if precompile is used outside ‘GoldToken‘</u> <u>Best Practice</u> <u>Fixed</u>
3 Missing STATICCALL guard allows state-changing precom pile to Best Practice Fixed
<u>be invoked in static context</u>



4


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **4 System Overview**


**4.1** **PR** **572**


The primary objective of PR 572 is to implement comprehensive Eigen DA support within the Hokulea component of the OP
Succinct stack. Specifically, it extends Hokulea’s derivation and batch-processing pipeline to natively interact with EigenDA as
a data availability backend. This includes enabling the system to submit, retrieve, and verify data blobs via the EigenDA proxy,
manage KZG commitment verification, and ensure robust failover handling.


By introducing these capabilities, the PR allows rollups built on OP Succinct to seamlessly operate using EigenDA as their data
availability layer, thereby enhancing modularity, scalability, and interoperability across different DA solutions.


**4.2** **op-succint diff**


The OP-Succinct zero-knowledge proof system has been updated with several key shifts. First, it now supports the Celo
blockchain instead of just Optimism. All core types were replaced to integrate Celo’s OP Stack-based L2, enabling validity
proofs for Celo transactions that include its custom EVM extensions and transaction formats.


The ConfigureDeploymentSafe.s.sol script batches configuration calls via Safe delegate transactions, while the main script (DeployOPSuccinctFDG.s.sol) now separates the rollout into three clear stages: deploy, configure, and activate.


Finally, the SP1 prover setup moved from FulfillmentStrategy::Hosted (which skipped simulation) to FulfillmentStrategy::Reserved
(with simulation enabled). This ensures more rigorous validation and guarantees reserved prover capacity. A new configurable
cycle limit parameter—defaulting to 3 billion cycles—was also introduced for finer-grained control over proof execution.


**4.3** **Celo-kona**


The transfer precompile was reviewed. The transfer precompile enables the sending of the native token of a different user to that
who is calling the contract on-chain.


The precompile takes in the context, input, caller address, and the gas limit. The initial checks it performs are that the gas cost
is greater than the minimum transfer gas cost of 9 thousand, that the caller address is the celo token address and that the input
length is 96 bytes. The input contains the from, to and value values in one array.


Then it stores the warmth (cold or warm) of the to address and performs the transfer based on the input values. This applies a
state change to the journal. Finally, it resets the warmth of the address to its initial value.


5


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **5 Risk Rating Methodology**


The risk rating methodology used by [Nethermind](https://www.nethermind.io/smart-contract-audits) Security follows the principles established by the OWASP [Foundation.](https://owasp.org) The
severity of each finding is determined by two factors: **Likelihood** and **Impact** .


**Likelihood** measures how likely the finding is to be uncovered and exploited by an attacker. This factor will be one of the following
values:


a) **High** : The issue is trivial to exploit and has no specific conditions that need to be met;


b) **Medium** : The issue is moderately complex and may have some conditions that need to be met;


c) **Low** : The issue is very complex and requires very specific conditions to be met.


When defining the likelihood of a finding, other factors are also considered. These can include but are not limited to motive,
opportunity, exploit accessibility, ease of discovery, and ease of exploit.


**Impact** is a measure of the damage that may be caused if an attacker exploits the finding. This factor will be one of the following
values:


a) **High** : The issue can cause significant damage, such as loss of funds or the protocol entering an unrecoverable state;


b) **Medium** : The issue can cause moderate damage, such as impacts that only affect a small group of users or only a

particular part of the protocol;


c) **Low** : The issue can cause little to no damage, such as bugs that are easily recoverable or cause unexpected interactions

that cause minor inconveniences.


When defining the impact of a finding, other factors are also considered. These can include but are not limited to Data/state
integrity, loss of availability, financial loss, and reputation damage. After defining the likelihood and impact of an issue, the severity
can be determined according to the table below.


**Likelihood**


**Low** **Medium** **High**


**High** Medium High Critical



**Impact**



**Medium** Low Medium High


**Low** Info/Best Practices Low Medium


**Undetermined** Undetermined Undetermined Undetermined



To address issues that do not fit a High/Medium/Low severity, [Nethermind](https://www.nethermind.io/smart-contract-audits) Security also uses three more finding severities:
**Informational**, **Best Practices**, and **Undetermined** .


a) **Informational** findings do not pose any risk to the application, but they carry some information that the audit team intends

to pass to the client formally;


b) **Best Practice** findings are used when some piece of code does not conform with development best practices;


c) **Undetermined** findings are used when we cannot predict the impact or likelihood of the issue.


6


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **6 Issues**


**6.1** **[Low] Insecure crate used**


**File(s)** : [cargo.toml](https://github.com/celo-org/op-succinct/blob/piersy/upstream-diff-branch/Cargo.toml)


**Description** : Usage of tracing-subscriber package version 0.3.19 is deemed insecure as logging user input may result in
[poisoning logs with ANSI escape sequences explained in RUSTSEC.](https://rustsec.org/advisories/RUSTSEC-2025-0055)


**Recommendation(s)** : Upgrade to version >=0.3.20.


**Status** : Fixed


**Update from the client** : Created patch PR in both celo-kona and op-succinct:
[PR 78](https://github.com/celo-org/celo-kona/pull/78)
[PR 33](https://github.com/celo-org/op-succinct/pull/33)


**6.2** **[INFO] Duplicate code leading to redundant cycles**


**File(s)** : [main.rs, lib.rs](https://github.com/succinctlabs/op-succinct/blob/52d5d842aba25e41ca5df138f41a9fedcdfe9571/programs/range/eigenda/src/main.rs#L30)


**Description** : In both main.rs and lib.rs/run_range_program(...) the function get_oracle_and_blob_provider(...) is called
to create an oracle and a blob store. This means the same code is executed twice and can thus slow down the proving time of
the code.


**Recommendation(s)** : Editing the function run_range_program(...) to take as parameters the oracle and blob store, as this
would mean that it would not need to be recalculated.


**Status** : Fixed


**Update from the client** : [Included in the following PR: PR 38.](https://github.com/celo-org/op-succinct/pull/38)


**6.3** **[Best Practice] Gas behavior differs if precompile is used outside GoldToken**


**File(s)** : [precompiles/transfer.rs](https://github.com/celo-org/celo-kona/blob/0a5129b4d58f4d878c96852de843fa813fe84113/crates/celo-revm/src/precompiles/transfer.rs)


**Description** : The transfer precompile’s run(...) function restores the warmness of the to address after performing a balance
transfer but does not restore the warmness of the from address. In the current system, this behavior is correct and has no side
effects because the precompile is always invoked through the GoldToken contract.


Before calling the precompile, GoldToken performs a balance check on the from address, which triggers the EVM BALANCE opcode:


function balanceOf(address owner) public view returns (uint256) {

//@audit BALANCE opcode warms ``` owner ```
return owner.balance;
}


According to EVM semantics, any address accessed via the BALANCE opcode is automatically added to the access list and
becomes warm. Therefore, by the time the precompile executes, the from account is already warm, and restoring its warmness
state is unnecessary.


However, this assumption only holds as long as the precompile is invoked through GoldToken. If the precompile were to be called
directly by another contract or address that does not access from beforehand, the from address could start as cold. In such a
case, the internal journal.transfer(...) call would mark it warm and alter gas metering for the remainder of the transaction.


**Recommendation(s)** : Consider documenting that the from address is guaranteed to be warm when the precompile is called
through GoldToken.


**Status** : Fixed


**Update from the client** : [Made a PR for it and merged PR 77.](https://github.com/celo-org/celo-kona/pull/77)


7


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**


**6.4** **[Best Practice] Missing STATICCALL guard allows state-changing precom-**
**pile to be invoked in static context**


**File(s)** : [precompiles/transfer.rs](https://github.com/celo-org/celo-kona/blob/0a5129b4d58f4d878c96852de843fa813fe84113/crates/celo-revm/src/precompiles/transfer.rs)


**Description** : The transfer_run(...) flow exposes a state-changing precompile that debits and credits balances through
journal().transfer(...). This precompile is intended to be called only by the token contract in standard, non-static execution, and it charges gas before returning. However, the implementation does not verify whether the call is being executed under
STATICCALL (static context). In static context, EVM semantics prohibit state changes. Despite that, the code proceeds to execute
the transfer, which attempts to mutate state.


**fn** run<CTX>(

context: **&mut** CTX,
input: **&Bytes**,
caller_address: **Address**,
gas_limit: **u64**,
) -> **PrecompileResult**
**where**

CTX: **ContextTr** <Cfg: **Cfg** <Spec = OpSpecId>>,
{

// ...
**if** input.len() != 96 {

**return** Err(PrecompileError::Other("invalid input length".to_string()));
}
// ...
// @audit This call mutates state but there is no STATICCALL guard before it.
**let** result = context.journal().transfer(from, to, value);
// ...
}


**Recommendation(s)** : Consider introducing a strict check that rejects execution when the precompile is invoked in a static context.
The precompile should exit early with an error indicating that state changes are not allowed during static calls.


**Status** : Fixed


**Update from the client** : [Opened a PR PR 79.](https://github.com/celo-org/celo-kona/pull/79)


8


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **7 Documentation Evaluation**


Software documentation refers to the written or visual information that describes the functionality, architecture, design, and implementation of software. It provides a comprehensive overview of the software system and helps users, developers, and stakeholders understand how the software works, how to use it, and how to maintain it. Software documentation can take different
forms, such as user manuals, system manuals, technical specifications, requirements documents, design documents, and code
comments. Software documentation is critical in software development, enabling effective communication between developers,
testers, users, and other stakeholders. It helps to ensure that everyone involved in the development process has a shared understanding of the software system and its functionality. Moreover, software documentation can improve software maintenance
by providing a clear and complete understanding of the software system, making it easier for developers to maintain, modify, and
update the software over time. SDK’s can use various types of software documentation. Some of the most common types include:


  - Technical whitepaper: A technical whitepaper is a comprehensive document describing the SDK’s design and technical

details. It includes information about the purpose of the contract, its architecture, its components, and how they interact
with each other;


  - User manual: A user manual is a document that provides information about how to use the SDK. It includes step-by-step

instructions on how to perform various tasks and explains the different features and functionalities of the contract;


  - Code documentation: Code documentation is a document that provides details about the code of the SDK. It includes

information about the functions, variables, and classes used in the code, as well as explanations of how they work;


  - API documentation: API documentation is a document that provides information about the API (Application Programming

Interface) of the SDK. It includes details about the methods, parameters, and responses that can be used to interact with
the contract;


  - Testing documentation: Testing documentation is a document that provides information about how the SDK was tested.

It includes details about the test cases that were used, the results of the tests, and any issues that were identified during
testing;


  - Audit documentation: Audit documentation includes reports, notes, and other materials related to the security audit of the

SDK. This type of documentation is critical in ensuring that the SDK is secure and free from vulnerabilities.


These types of documentation are essential for SDK development and maintenance. They help ensure that the contract is properly
designed, implemented, and tested, and they provide a reference for developers who need to modify or maintain the contract in
the future.


Remarks about Celo’s documentation


Celo’s team addressed all questions and concerns raised by the Nethermind Security team, providing valuable insights
and a comprehensive understanding of the project’s technical aspects.


9


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **8 Test Suite Evaluation**


 - cargo test
test contracts::erc20::tests::test_credit_gas_fees_calldata_structure ... ok
test contracts::core_contracts::tests::test_get_intrinsic_gas ... ok
test api::default_ctx::test::default_run_celo ... ok
test contracts::core_contracts::tests::test_get_currencies ... ok
test contracts::core_contracts::tests::test_get_exchange_rates ... ok
test common::fee_currency_context::tests::test_new_from_evm ... ok
test contracts::erc20::tests::test_debit_gas_fees_calldata_structure ... ok
test evm::tests::test_deposit_tx ... ok
test evm::tests::test_halted_deposit_tx ... ok
test evm::tests::test_halted_tx_call_bls12_381_g1_add_input_wrong_size ... ok
test evm::tests::test_halted_tx_call_bls12_381_g1_msm_input_wrong_size ... ok
test evm::tests::test_halted_tx_call_bls12_381_g1_add_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_g1_msm_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_g1_msm_wrong_input_layout ... ok
test evm::tests::test_halted_tx_call_bls12_381_g2_add_input_wrong_size ... ok
test evm::tests::test_halted_tx_call_bls12_381_g2_add_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_g2_msm_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_g2_msm_input_wrong_size ... ok
test evm::tests::test_halted_tx_call_bls12_381_map_fp2_to_g2_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_map_fp_to_g1_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_map_fp2_to_g2_input_wrong_size ... ok
test evm::tests::test_halted_tx_call_bls12_381_pairing_input_wrong_size ... ok
test evm::tests::test_halted_tx_call_bls12_381_g2_msm_wrong_input_layout ... ok
test evm::tests::test_halted_tx_call_bls12_381_pairing_out_of_gas ... ok
test evm::tests::test_halted_tx_call_bls12_381_map_fp_to_g1_input_wrong_size ... ok
test evm::tests::test_tx_call_bls12_381_pairing_wrong_input_layout ... ok
test evm::tests::test_tx_call_p256verify ... ok
test handler::tests::test_consume_gas ... ok
test handler::tests::test_consume_gas_deposit_tx ... ok
test evm::tests::test_halted_tx_call_bn128_pair_granite ... ok
test handler::tests::test_commit_mint_value ... ok
test handler::tests::test_consume_gas_sys_deposit_tx ... ok
test evm::tests::test_log_inspector ... ok
test handler::tests::test_consume_gas_with_refund ... ok
test handler::tests::test_operator_fee_refund::case_1_deposit ... ok
test evm::tests::test_halted_tx_call_p256verify ... ok
test handler::tests::test_operator_fee_refund::case_2_dyn_fee ... ok
test handler::tests::test_remove_l1_cost_non_deposit ... ok
test handler::tests::test_remove_l1_cost ... ok
test evm::tests::test_halted_tx_call_bn128_pair_fjord ... ok
test handler::tests::test_remove_operator_cost ... ok
test handler::tests::test_remove_l1_cost_lack_of_funds ... ok
test handler::tests::test_validate_sys_tx ... ok
test handler::tests::test_revert_gas ... ok
test precompiles::tests::test_celo_precompiles_count ... ok
test precompiles::tests::test_transfer ... ok
test handler::tests::test_validate_deposit_tx ... ok
test precompiles::transfer::tests::test_basic_transfer_cold_account ... ok
test precompiles::transfer::tests::test_basic_transfer_oog ... ok
test precompiles::transfer::tests::test_basic_transfer_success ... ok
test handler::tests::test_validate_tx_against_state_deposit_tx ... ok
test transaction::abstraction::tests::test_cip64_transaction_fields ... ok
test precompiles::tests::test_token_duality ... ok


test result: ok. 53 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished **in** 0.00s



10


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**

## **9 About Nethermind**


Nethermind is a Blockchain Research and Software Engineering company. Our work touches every part of the web3 ecosystem

- from layer 1 and layer 2 engineering, cryptography research, and security to application-layer protocol development. We offer
strategic support to our institutional and enterprise partners across the blockchain, digital assets, and DeFi sectors, guiding them
through all stages of the research and development process, from initial concepts to successful implementation.


We offer security audits of projects built on EVM-compatible chains and Starknet. We are active builders of the Starknet ecosystem, delivering a node implementation, a block explorer, a Solidity-to-Cairo transpiler, and formal verification tooling. Nethermind
also provides strategic support to our institutional and enterprise partners in blockchain, digital assets, and decentralized finance
(DeFi). In the next paragraphs, we introduce the company in more detail.


**Blockchain Security:** At Nethermind, we believe security is vital to the health and longevity of the entire Web3 ecosystem. We
provide security services related to Smart Contract Audits, Formal Verification, and Real-Time Monitoring. Our Security Team
comprises blockchain security experts in each field, often collaborating to produce comprehensive and robust security solutions.
The team has a strong academic background, can apply state-of-the-art techniques, and is experienced in analyzing cutting-edge
Solidity and Cairo smart contracts, such as ArgentX and StarkGate (the bridge connecting Ethereum and StarkNet). Most team
members hold a Ph.D. degree and actively participate in the research community, accounting for 240+ articles published and
1,450+ citations in Google Scholar. The security team adopts customer-oriented and interactive processes where clients are
involved in all stages of the work.


**Blockchain** **Core** **Development:** Our core engineering team, consisting of over 20 developers, maintains, improves, and upgrades our flagship product - the Nethermind Ethereum Execution Client. The client has been successfully operating for several
years, supporting both the Ethereum Mainnet and its testnets, and now accounts for nearly a quarter of all synced Mainnet nodes.
Our unwavering commitment to Ethereum’s growth and stability extends to sidechains and layer 2 solutions. Notably, we were the
sole execution layer client to facilitate Gnosis Chain’s Merge, transitioning from Aura to Proof of Stake (PoS), and we are actively
developing a full-node client to bolster Starknet’s decentralization efforts. Our core team equips partners with tools for seamless
node set-up, using generated docker-compose scripts tailored to their chosen execution client and preferred configurations for
various network types.


**DevOps and Infrastructure Management:** Our infrastructure team ensures our partners’ systems operate securely, reliably, and
efficiently. We provide infrastructure design, deployment, monitoring, maintenance, and troubleshooting support, allowing you
to focus on your core business operations. Boasting extensive expertise in Blockchain as a Service, private blockchain implementations, and node management, our infrastructure and DevOps engineers are proficient with major cloud solution providers
and can host applications in-house or on clients’ premises. Our global in-house SRE teams offer 24/7 monitoring and alerts for
both infrastructure and application levels. We manage over 5,000 public and private validators and maintain nodes on major
public blockchains such as Polygon, Gnosis, Solana, Cosmos, Near, Avalanche, Polkadot, Aptos, and StarkWare L2. Sedge is an
open-source tool developed by our infrastructure experts, designed to simplify the complex process of setting up a proof-of-stake
(PoS) network or chain validator. Sedge generates docker-compose scripts for the entire validator set-up based on the chosen
client, making the process easier and quicker while following best practices to avoid downtime and being slashed.


**Cryptography** **Research:** At Nethermind, our Cryptography Research team is dedicated to continuous internal research while
fostering close collaboration with external partners. The team has expertise across a wide range of domains, including cryptography protocols, consensus design, decentralized identity, verifiable credentials, Sybil resistance, oracles, and credentials,
distributed validator technology (DVT), and Zero-knowledge proofs. This diverse skill set, combined with strong collaboration
between our engineering teams, enables us to deliver cutting-edge solutions to our partners and clients.


**Smart** **Contract** **Development** **&** **DeFi** **Research:** Our smart contract development and DeFi research team comprises 40+
world-class engineers who collaborate closely with partners to identify needs and work on value-adding projects. The team specializes in Solidity and Cairo development, architecture design, and DeFi solutions, including DEXs, AMMs, structured products,
derivatives, and money market protocols, as well as ERC20, 721, and 1155 token design. Our research and data analytics
focuses on three key areas: technical due diligence, market research, and DeFi research. Utilizing a data-driven approach, we
offer in-depth insights and outlooks on various industry themes.


**Our** **suite** **of** **L2** **tooling:** Warp is Starknet’s approach to EVM compatibility. It allows developers to take their Solidity smart
contracts and transpile them to Cairo, Starknet’s smart contract language. In the short time since its inception, the project has
accomplished many achievements, including successfully transpiling Uniswap v3 onto Starknet using Warp.


  - **Voyager** is a user-friendly Starknet block explorer that offers comprehensive insights into the Starknet network. With its

intuitive interface and powerful features, Voyager allows users to easily search for and examine transactions, addresses,
and contract details. As an essential tool for navigating the Starknet ecosystem, Voyager is the go-to solution for users
seeking in-depth information and analysis;


  - **Horus** is an open-source formal verification tool for StarkNet smart contracts. It simplifies the process of formally verifying

Starknet smart contracts, allowing developers to express various assertions about the behavior of their code using a simple
assertion language;


  - **Juno** is a full-node client implementation for Starknet, drawing on the expertise gained from developing the Nethermind

Client. Written in Golang and open-sourced from the outset, Juno verifies the validity of the data received from Starknet
by comparing it to proofs retrieved from Ethereum, thus maintaining the integrity and security of the entire ecosystem.


11


**<u>NM-0679 - CELO HOKULEA - SECURITY REVIEW</u>**


**Learn more about us at nethermind.io** .


**General Advisory to Clients**


As auditors, we recommend that any changes or updates made to the audited codebase undergo a re-audit or security review
to address potential vulnerabilities or risks introduced by the modifications. By conducting a re-audit or security review of the
modified codebase, you can significantly enhance the overall security of your system and reduce the likelihood of exploitation.
However, we do not possess the authority or right to impose obligations or restrictions on our clients regarding codebase updates,
modifications, or subsequent audits. Accordingly, the decision to seek a re-audit or security review lies solely with you.


**Disclaimer**


[This report is based on the scope of materials and documentation provided by you to Nethermind in order that Nethermind could](https://nethermind.io)
conduct the security review outlined in **1.** **Executive** **Summary** and **2.** **Audited** **Files** . The results set out in this report may
not be complete nor inclusive of all vulnerabilities. [Nethermind](https://nethermind.io) has provided the review and this report on an as-is, where-is,
and as-available basis. You agree that your access and/or use, including but not limited to any associated services, products,
protocols, platforms, content, and materials, will be at your sole risk. Blockchain technology remains under development and is
subject to unknown risks and flaws. The review does not extend to the compiler layer, or any other areas beyond the programming
language, or other programming aspects that could present security risks. This report does not indicate the endorsement of any
particular project or team, nor guarantee its security. No third party should rely on this report in any way, including for the purpose
of making any decisions to buy or sell a product, service or any other asset. To the fullest extent permitted by law, [Nethermind](https://nethermind.io)
disclaims any liability in connection with this report, its content, and any related services and products and your use thereof,
including, without limitation, the implied warranties of merchantability, fitness for a particular purpose, and non-infringement.
[Nethermind](https://nethermind.io) does not warrant, endorse, guarantee, or assume responsibility for any product or service advertised or offered by
a third party through the product, any open source or third-party software, code, libraries, materials, or information linked to,
called by, referenced by or accessible through the report, its content, and the related services and products, any hyperlinked
[websites, any websites or mobile applications appearing on any advertising, and Nethermind will not be a party to or in any way](https://nethermind.io)
be responsible for monitoring any transaction between you and any third-party providers of products or services. As with the
purchase or use of a product or service through any medium or in any environment, you should use your best judgment and
exercise caution where appropriate. FOR AVOIDANCE OF DOUBT, THE REPORT, ITS CONTENT, ACCESS, AND/OR USAGE
THEREOF, INCLUDING ANY ASSOCIATED SERVICES OR MATERIALS, SHALL NOT BE CONSIDERED OR RELIED UPON
AS ANY FORM OF FINANCIAL, INVESTMENT, TAX, LEGAL, REGULATORY, OR OTHER ADVICE.


12


