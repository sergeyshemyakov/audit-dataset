### | security

# **ZKsync Verifier** **Changes Diff** **Audit**

#### **September 4, 2026**

_This document has been prepared solely for the named client and it may not be relied upon by any_
_third parties. The content in this document is provided for informational purposes only and does not_
_constitute professional advice of any kind. Security assessments are limited by factors such as scope,_
_time, and techniques used and therefore this document does not constitute a certification, guarantee,_
_or warranty regarding the proper functioning of any system or the absence of security vulnerabilities._


Copyright © 2026 Zeppelin Group Ltd.


## **Table of Contents**

Table of Contents __________________________________________________________________  2


Summary _________________________________________________________________________  3


Scope ____________________________________________________________________________  4


System Overview __________________________________________________________________  5

Evaluation Domain Constants Derived from the Verification Key 5

Verifier Regenerated Against a 100-Bit Security Key 6

Public Input Aggregation Across a Batch Range 6


Security Model and Trust Assumptions _______________________________________________  6

Privileged Roles 7


Notes & Additional Information ______________________________________________________  8

N-01 Multi-Batch Public Input Fold Lacks a Cross-Implementation Test Vector 8

N-02 Public Input Fold and Its Caller Validate Each Other's Inputs Instead of Their Own 9

N-03 Verification Key Hash Does Not Cover All Verifier-Critical Constants 9

N-04 Generated PLONK Verifiers Lack a Security Contact 10

N-05 Hardcoded Shifted-Opening Root Prevents FFLONK Generation for Custom Domains 11

N-06 Missing Docstrings 11


Recommendations _______________________________________________________________ 12

Proof-Level Testing for the ZKsync OS Verifier 12

Validation of Trusted Setup Points During Verifier Generation 12


Conclusion ______________________________________________________________________ 14


Appendix _______________________________________________________________________ 15

Issue Classification 15


ZKsync Verifier Changes Diff Audit − Table of Contents − 2


## **Summary**

**Type** Layer 2 & Rollups


**Timeline** From 2026-08-24
To 2026-08-25


**Languages** Solidity



**Critical Severity**
**Issues**


**High Severity**
**Issues**


**Medium Severity**
**Issues**



0 (0 resolved)


0 (0 resolved)


0 (0 resolved)



**Total Issues** 6 (0 resolved)



**Low Severity Issues** 0 (0 resolved)



**Notes & Additional**
**Information**


**Client Reported**
**Issues**



6 (0 resolved)


0 (0 resolved)



ZKsync Verifier Changes Diff Audit − Summary − 3


## **Scope**

We conducted a diff audit of the <u>[matter-labs/era-contracts](https://github.com/matter-labs/era-contracts)</u> repository with base commit

<u>[3fcc626](https://github.com/matter-labs/era-contracts/tree/3fcc62644d0694556f64589fa64542e3a3eaa03c)</u> [and head commit cc492ea. These commits correspond to](https://github.com/matter-labs/era-contracts/tree/cc492ea1d9fd54e013ec92a775beba8796babeb8) <u>[pull request #2417, which](https://github.com/matter-labs/era-contracts/pull/2417)</u>

consolidates the verifier changes originally raised in pull requests #2381 and #2275.


In scope were the following files:

```
era-contracts
├── l1-contracts
│  └── contracts
│    ├── common
│    │  └── L1ContractErrors.sol
│    └── state-transition
│      ├── chain-deps
│      │  └── facets
│      │    └── Executor.sol
│      └── verifiers
│        ├── ZKsyncOSVerifier.sol
│        └── ZKsyncOSVerifierPlonk.sol
└── tools
└── verifier-gen
└── src
├── fflonk.rs
├── plonk.rs
└── utils.rs

```

**Addendum.** During the review the verification key was regenerated, and the committed

<mark>`ZKsyncOSVerifierPlonk`</mark> was regenerated with it, so the latest audited commit is

<u>[a5ef1a3c. Within the scope listed above this changed two files. In](https://github.com/matter-labs/era-contracts/tree/a5ef1a3c1cbb57733ebeda3b8fb6c4d06905ab0c)</u>

<mark>`ZKsyncOSVerifierPlonk.sol`</mark> <mark>,</mark> only the verification key commitments and the recorded

key hash differ: the evaluation domain constants, the non-residues, and the trusted setup

elements are unchanged, so the findings and observations in this report apply to it unchanged.

We reproduced the regenerated contract byte for byte by running the generator, which is itself

unchanged between the two commits, against the new key. In <mark>`L1ContractErrors.sol`</mark> <mark>,</mark>

fourteen legacy-bridge error declarations that are no longer referenced by the contracts were

removed. The revision of the wrapper that produced the new key belongs to a fork that was

private at the time of writing. No issues were identified in either change.


ZKsync Verifier Changes Diff Audit − Scope − 4


## **System Overview**

ZKsync OS chains settle on Ethereum by submitting a validity proof for a range of batches. The

proof system has two layers. The inner layer is FRI/STARK-based and proves execution of the

state transition function over a small field, with recursion compressing many such proofs into

one. The outer layer wraps that single proof into a PLONK proof with KZG commitments over

the BN254 curve, and that wrapper is the only object the L1 contract verifies. The wrap exists

because the EVM has precompiles for BN254 and none for the inner field, and because

verifying the inner proof directly would cost tens of thousands of hashes; the KZG verifier is

two pairings and a handful of scalar multiplications, at a cost independent of the length of the

execution being proved.


On this path, <mark>`ExecutorFacet`</mark> derives one public input per batch, <mark>`ZKsyncOSVerifier`</mark>

folds those inputs into the single field element the wrapped proof commits to, and the

generated <mark>`ZKsyncOSVerifierPlonk`</mark> performs the pairing check. The

<mark>`ZKsyncOSVerifier`</mark> dispatcher supports one live verification type, ZKsync OS PLONK, and

a mock type that reverts unconditionally in the production contract; any other type is rejected.

The verifier contract itself is not written by hand but generated by the <mark>`verifier-gen`</mark> tool

from a committed verification key, and a continuous integration job regenerates it on every

push and compares the result against the committed file.


The changes under review fall into three groups.

### **Evaluation Domain Constants Derived from the** **Verification Key**


The generated verifier evaluates the proof over a multiplicative subgroup of the scalar field,

fixed by a domain size and a domain generator. Both were previously hardcoded in the code

generator's PLONK and FFLONK templates. Raising the wrapper's security target from 80 to

100 bits enlarged the circuit and moved its evaluation domain from <mark>`2^24`</mark> to <mark>`2^25`</mark> <mark>,</mark> leaving

those hardcoded constants stale; a verifier carrying them rejects every valid proof. The change

adds a helper that derives both values from the verification key's degree at generation time,

asserting that the degree plus one is an exact power of two, and applies the same edit to the

PLONK and FFLONK renderers.


ZKsync Verifier Changes Diff Audit − System Overview − 5


### **Verifier Regenerated Against a 100-Bit Security** **Key**

The committed <mark>`ZKsyncOSVerifierPlonk`</mark> is regenerated from the new verification key, so

its domain constants now describe a <mark>`2^25`</mark> domain. The committed key and the generated

contract are updated together.

### **Public Input Aggregation Across a Batch Range**


<mark>`ExecutorFacet`</mark> computes a per-batch public input as a hash over the state commitments

before and after the batch, a commitment to the chain's execution configuration, and the batch

output. Previously each of those values was truncated and the range was reduced by a rolling

chain of hashes. The prover instead hashes the concatenation of the untruncated per-batch

values once. The two rules coincide for ranges of one or two batches and diverge from three

onwards, so multi-batch ranges of three or more could not be proved. The change aligns the

contract with the prover: the per-batch value is returned untruncated,

<mark>`computeZKsyncOSHash`</mark> hashes the concatenation once, and the single truncation is applied

after the fold. The same change rejects a non-zero carried hash in the second word of the

submitted proof, a continuation input belonging to a pre-V8 aggregation scheme for which the

current aggregation program has no counterpart.

## **Security Model and Trust** **Assumptions**


**Trusted setup.** While the inner proof layer is transparent, the outer PLONK layer requires a

structured reference string, and the origin of that string is material to the soundness of the on
chain verifier. We confirmed that the <mark>`g2_elements`</mark> carried by the ZKsync OS verification key

are identical to those in both the Era PLONK and Era FFLONK keys, so the key under review

inherits the same setup as verifiers previously audited for this client, and the changes introduce

no new trusted-setup assumption. The honesty of the ceremony that produced that string is

assumed.


**Verification key provenance.** We reproduced the committed <mark>`ZKsyncOSVerifierPlonk`</mark> byte

for byte by running the committed generator against the committed verification key, and

likewise for both Era verifiers, confirming that the change is behaviour-preserving for the


ZKsync Verifier Changes Diff Audit − Security Model and Trust Assumptions

                                                  - 6


previously audited Era path. We further confirmed that each domain generator is a primitive

root of unity of exactly the order its domain size claims, that the three generators lie on a single

squaring chain, that every G1 commitment in the three keys is a valid curve point, and that the

shared trusted setup element is accepted as a group element of the correct order. What cannot

be established from the repository is that the committed key corresponds to the intended 100
bit circuit. The commits that introduce it record the generating command, the security

parameter, the trusted setup used, an identifying hash of the program proved, and the resulting

key hash. The revision of the wrapper that produced it belongs to a fork that was private at the

time of writing and could not be inspected. We assume the key is the intended one.


**End-to-end proof verification.** The commit messages accompanying these changes report

that a real proof was verified end to end against the deployed contracts, and that ranges of

one, two, and three batches settle. No test in the repository exercises the generated verifier

against a real proof, so this validation is not reproducible from the repository and is accepted

as reported.


**Timing of public input evaluation.** The rule that derives a batch's public input is applied when

the batch is proved rather than when it is committed. This is not consequential for the change

under review, but any future change to the public input encoding will require the verifier

upgrade to be sequenced against the corresponding change on the prover side.

### **Privileged Roles**


**Validator.** Proofs are submitted through <mark>`proveBatchesSharedBridge`</mark> <mark>,</mark> restricted to the

chain's validator or to priority mode, and to the settlement layer. A validator chooses which

committed batches to prove and supplies the proof, but does not influence the public input

against which it is checked: that value is derived by the contract from batch data already

stored on chain.


**Chain admin.** The two chain configuration values that enter the public input, the ZKsync OS

maximum transaction gas limit and the pubdata content mode, are set through <mark>`Admin`</mark> facet

functions restricted to the chain admin. Both are additionally guarded against being changed

while committed batches remain unverified, so a configuration change cannot invalidate the

public input of a batch that has been committed but not yet proved.


**Governance.** The verifier address is established at chain initialization from the chain type

manager and can subsequently be changed only through the upgrade path. Deploying and

adopting a verifier is therefore a governance action, and the correctness of the deployed

artifact is assumed to be established before that action is taken.


ZKsync Verifier Changes Diff Audit − Security Model and Trust Assumptions

                                                  - 7


## **Notes & Additional** **Information**

### **N-01 Multi-Batch Public Input Fold Lacks a Cross-** **Implementation Test Vector**

The per-batch public input encoding is pinned on both sides of the prover/verifier boundary by

shared constants. The <u><mark>`[PUBLIC_INPUT_HASH_GOLDEN](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/test/foundry/l1/unit/concrete/BatchProcessing/ZKsyncOSPublicInput.t.sol#L53-L54)`</mark></u> vector in

<mark>`ZKsyncOSPublicInput.t.sol`</mark> corresponds to

<u><mark>`[batch_public_input_hash_golden_vector](https://github.com/matter-labs/zksync-os/blob/20fdb610f8a29655dff3b87fc5eeb16340cd8a7b/basic_bootloader/src/bootloader/block_flow/zk/post_tx_op/public_input.rs#L202-L211)`</mark></u> in ZKsync OS, and each carries a comment

stating that a change to the encoding on either side must update both. This is an effective

guard, and the same pattern covers <mark>`chain_config_hash`</mark> <mark>.</mark>


The multi-batch fold introduced by these changes has no equivalent. On the contract side,

<u><mark>`[test_publicInput_multiBatchFoldHashesConcatenationOnce](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/test/foundry/l1/unit/concrete/BatchProcessing/ZKsyncOSPublicInput.t.sol#L111)`</mark></u> builds the expected

value in Solidity and compares it against the Solidity implementation, so it verifies the fold's

shape but not its agreement with the prover. On the proving side,

<u><mark>`[test_compute_combined_recursion_layers_output_matches_keccak256](https://github.com/matter-labs/zksync-airbender/blob/03454c7a41053a4b88bb421e97fb9efe893a92f5/execution_utils/src/unified_circuit.rs#L388)`</mark></u> checks

the in-circuit hasher against a reference <mark>`keccak256`</mark> implementation, but in isolation from the

contract.


Neither test relates the two implementations to a common value. The fold is the step at which

the public inputs of `N` batches collapse into the single field element the SNARK commits to, so

a divergence there would cause every multi-batch proof to be rejected, or possibly cause the

contract to accept a value that does not correspond to the batches being proved. Currently,

such a divergence would not be detected by any test in either repository.


Consider pinning a shared golden vector for the folded public input at <mark>`N = 2`</mark> and <mark>`N = 3`</mark> in

both repositories, following the convention already established for the per-batch hash,

including the reciprocal comments that require both sides to be updated together.


**_Update:_** _Acknowledged, will resolve._


ZKsync Verifier Changes Diff Audit − Notes & Additional Information − 8


### **N-02 Public Input Fold and Its Caller Validate** **Each Other's Inputs Instead of Their Own**

In the <mark>`ZKsyncOSVerifier`</mark> contract, the <u><mark>`[verify](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L43-L72)`</mark></u> function parses the proof envelope. It

checks that the envelope is long enough and that the public inputs are non-empty, but does

not validate the second word. That check lives instead inside <u><mark>`[computeZKsyncOSHash](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L110-L123)`</mark></u> <mark>,</mark> which

reverts with <mark>`NonZeroCarriedHash`</mark> if its first parameter <mark>`_initialHash`</mark> is nonzero. The

fold therefore enforces a constraint on a word belonging to its caller's parsing step, and its

signature advertises a continuation parameter that can only be zero.


In the opposite direction, <mark>`computeZKsyncOSHash`</mark> does not fully validate its parameter

<mark>`_publicInputs.length`</mark> <mark>.</mark> An array of length zero passes through the <mark>`length == 1`</mark> filter

[and takes the hashing branch, where](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L110-L123) <mark>`keccak256`</mark> of the empty encoding yields a fixed non
zero digest that is then shifted like any other value, producing a constant indistinguishable from

a public input for a real batch range. No currently reachable path arrives there, because

<mark>`verify`</mark> <u>[rejects an empty array](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L50-L52)</u> before dispatching. However, since both functions are

<mark>`public`</mark> <mark>,</mark> the fold's guarantee now rests entirely on callers applying a check that the fold does

not itself perform: a future caller inherits no protection.


Consider having each function validate its own inputs: rejecting a zero-length array inside the

fold, and enforcing the reserved-word constraint in <mark>`verify`</mark> <mark>,</mark> where the envelope is parsed. If

ABI stability permits, consider removing the parameter from the signature of

<mark>`computeZKsyncOSHash`</mark> <mark>.</mark>


**_Update:_** _Acknowledged, will resolve._

### **N-03 Verification Key Hash Does Not Cover All** **Verifier-Critical Constants**


The generated PLONK verifier exposes <u><mark>`[verificationKeyHash](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L260-L270)`</mark></u> <mark>,</mark> which hashes a contiguous

region of memory running from <mark>`VK_GATE_SETUP_0_X_SLOT`</mark> to

<mark>`VK_RECURSIVE_FLAG_SLOT`</mark> <mark>.</mark> Every value written into that region is a commitment loaded by

<mark>`_loadVerificationKey`</mark> <mark>,</mark> together with the recursive flag. The <u><mark>`[ZKsyncOSVerifier](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L81-L83)`</mark></u>

<u>[wrapper](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L81-L83)</u> forwards the same value, so whatever the region excludes is excluded from the only

key-identity accessor the deployed contract exposes.


The omission is not incidental to the key. Three fields of the committed verification key are

rendered into the contract as constants the verifier uses, and none of them is written into the

hashed region: the degree `n`, the non-residues, and the trusted setup elements. The degree


ZKsync Verifier Changes Diff Audit − Notes & Additional Information − 9


fixes <u><mark>`[DOMAIN_SIZE](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L236-L237)`</mark></u> <u>and</u> <u><mark>`[OMEGA](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L236-L237)`</mark></u> <mark>,</mark> which determine the evaluation domain from which the

vanishing polynomial and the Lagrange evaluations are computed. The <u>[non-residues](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L245-L247)</u> are the

coset representatives of the permutation argument. The <u>[trusted setup elements](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L250-L257)</u> are the points

[against which the final pairing](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L1626) is performed. Two verifiers generated from different keys may

therefore differ in any of these values while reporting an identical hash.


Note that this accessor is not relied upon to establish the validity of a verification key: no

contract consumes the value, the <mark>`protocol-ops`</mark> upgrade tooling never reads it, and key

integrity is established by governance review of the deployed artifact rather than by this hash.


Consider extending the hashed region to cover the domain constants, the non-residues, and

the trusted setup elements as defence in depth, so that the value commits to every constant

that determines the verifier's behaviour, and documenting that <mark>`verificationKeyHash()`</mark>

alone is not sufficient to establish that a deployed verifier corresponds to the intended one.


**_Update:_** _Acknowledged, will resolve._

### **N-04 Generated PLONK Verifiers Lack a Security** **Contact**


[The ZKsyncOSVerifierPlonk](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L7-L21) contract does not declare a <mark>`@custom:security-contact`</mark> tag.

Providing one gives anyone who identifies a vulnerability an unambiguous channel for reporting

it, and allows the contact to be picked up by tooling that consumes the convention, such as

the OpenZeppelin Wizard and ethereum-lists.


[The omission originates in the code generator rather than in the contract. The FFLONK](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L13)

<u>[template](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L13)</u> carries the tag, while the <u>[PLONK template](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/plonk_verifier_contract_template.txt#L7-L21)</u> does not, so every verifier rendered from

the latter inherits the gap. <u><mark>`[EraVerifierPlonk](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/EraVerifierPlonk.sol#L21)`</mark></u> is affected for the same reason. The tag is

otherwise present in <mark>`EraVerifierFflonk`</mark> and in each of the hand-written verifiers in the

same directory.


Consider adding the tag to the PLONK verifier template alongside the one already present in

the FFLONK template, so that both generated verifiers carry it on the next regeneration.


**_Update:_** _Acknowledged, will resolve._


ZKsync Verifier Changes Diff Audit − Notes & Additional Information − 10


### **N-05 Hardcoded Shifted-Opening Root Prevents** **FFLONK Generation for Custom Domains**

The FFLONK renderer now <u>[derives](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/src/fflonk.rs#L50-L58)</u> the domain size and generator from the verification key's

degree and renders them into the template as <u><mark>`[DOMAIN_SIZE](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L33-L34)`</mark></u> <u>and</u> <u><mark>`[OMEGA](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L33-L34)`</mark></u> <mark>.</mark> The generated

<u><mark>`[compute_opening_points](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L744-L763)`</mark></u> <mark>,</mark> however, still forms the shifted second-round point by

[multiplying with a hardcoded constant](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L761) whose cube is the generator of the <mark>`2^23`</mark> domain. That

point requires a value whose cube equals <mark>`OMEGA`</mark> <mark>,</mark> so for any other domain the generated

verifier derives opening points inconsistent with its own generator, computes different

Lagrange denominators from those the prover used, and rejects otherwise valid proofs at

<u>[Precompute Eval. Error [PALBE].](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L716)</u>


[The tool documents a custom variant](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/README.md#L33-L38) accepting arbitrary key paths, so a supplied key implying

any domain other than <mark>`2^23`</mark> yields a verifier that cannot accept a valid proof. The bundled Era

FFLONK key uses <mark>`2^23`</mark> and is unaffected, and the ZKsync OS variant generates no FFLONK

verifier, so no committed artifact is affected.


The purpose of the change under review is to remove hardcoded domain constants from the

templates so that a change of security parameter no longer requires a manual edit. Retaining a

constant that is itself a function of the domain means that goal is met for the PLONK path but

not for the FFLONK one, and the omission is silent until a proof is verified.


Consider deriving the shifted-opening root from the same domain used to produce <mark>`OMEGA`</mark> <mark>,</mark>

rendering it into the template alongside the other domain constants, and asserting at

generation time that its cube equals <mark>`OMEGA`</mark> <mark>,</mark> so that a mismatch fails the build rather than the

first proof. Note also that the <u>[comment](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/data/fflonk_verifier_contract_template.txt#L239)</u> above <mark>`initialize_transcript`</mark> states the <mark>`2^23`</mark>

generator and becomes inaccurate for any other domain.


**_Update:_** _Acknowledged, will resolve._

### **N-06 Missing Docstrings**


In <mark>`ZKsyncOSVerifier.sol`</mark> <mark>,</mark> the <u><mark>`[computeZKsyncOSHash](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/./l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifier.sol#L110-L123)`</mark></u> <u>function</u> is missing NatSpec

documentation.


Consider thoroughly documenting all functions (and their parameters) that are part of any

[contract's public API. When writing docstrings, consider following the Ethereum Natural](https://solidity.readthedocs.io/en/latest/natspec-format.html)

<u>[Specification Format](https://solidity.readthedocs.io/en/latest/natspec-format.html)</u> (NatSpec).


**_Update:_** _Acknowledged, will resolve._


ZKsync Verifier Changes Diff Audit − Notes & Additional Information − 11


## **Recommendations**

### **Proof-Level Testing for the ZKsync OS Verifier**

The code generation step is well guarded. The <mark>`check-verifier-generator-l1`</mark> job in

<u><mark>`[l1-contracts-ci.yaml](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/.github/workflows/l1-contracts-ci.yaml#L290-L323)`</mark></u> regenerates all three verifiers on every push and diffs them against

the committed files, and we independently reproduced that result: the committed

<mark>`ZKsyncOSVerifierPlonk`</mark> is the faithful rendering of the committed verification key.


What no automated test establishes is that the generated verifier accepts a proof the prover

actually produces. No test instantiates <mark>`ZKsyncOSVerifierPlonk`</mark> <mark>;</mark> the wrapper's tests run

against <u><mark>`[MockPlonkVerifierOS](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/test/foundry/l1/unit/concrete/state-transition/verifiers/ZKsyncOSVerifier.t.sol#L29-L33)`</mark></u> <mark>,</mark> which returns a fixed result without verifying, so existing

coverage reaches the dispatcher's routing and the public input fold but not the cryptography

beneath them. The end-to-end validation reported in the commit message for <mark>`2f1473b1`</mark> was

performed manually and is not reproducible from the repository. This matters most for the

change under review, which regenerates the verifier and moves its evaluation domain from

<mark>`2^24`</mark> to <mark>`2^25`</mark> <mark>.</mark>


The pattern needed already exists in the codebase for a different verifier. PR 2275 adds a

fixture generator, <u><mark>`[serialize_test_proof.rs](https://github.com/matter-labs/era-contracts/blob/101ab952b2c7b03e7648e30842f081042afc2d9a/tools/verifier-gen/src/bin/serialize_test_proof.rs)`</mark></u> <mark>,</mark> which reconstructs a Solidity fixture from a

persisted SNARK proof blob, together with a committed fixture, an <u>[integration test](https://github.com/matter-labs/era-contracts/blob/101ab952b2c7b03e7648e30842f081042afc2d9a/l1-contracts/test/foundry/l1/unit/concrete/state-transition/verifiers/AirbenderPlonkProofIntegration.t.sol)</u> that

exercises <mark>`AirbenderVerifierPlonk`</mark> against it, and a test pinning that verifier's key hash.


We suggest generating the equivalent ZKsync OS fixture with that tool and adding an

integration test that verifies a real V8 proof against the committed

<mark>`ZKsyncOSVerifierPlonk`</mark> <mark>,</mark> covering both the single-batch and multi-batch public input

shapes. Such a test would convert the manual validation into a regression guard, and would

detect a mismatch in the evaluation domain constants or in the public input encoding without

relying on <mark>`verificationKeyHash()`</mark> <mark>.</mark>

### **Validation of Trusted Setup Points During Verifier** **Generation**


The code generator renders the trusted setup points from the verification key into the verifier as

constants without validating them. <u><mark>`[extract_g2_elements](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/tools/verifier-gen/src/plonk.rs#L160-L192)`</mark></u> copies the four coordinate limbs

of each point, and neither it nor the hash computed alongside it examines the values further.


ZKsync Verifier Changes Diff Audit − Recommendations − 12


For most malformed inputs this is immaterial, because the pairing precompile validates its own

arguments. EIP-197 requires a G2 input to lie on the twist curve and to have order equal to the

group order, so a point that is off-curve, or on-curve but outside the correct subgroup, causes

the precompile to fail and the generated verifier to revert. The point at infinity is the exception:

it is encoded as <mark>`(0, 0)`</mark> <mark>,</mark> which is a valid encoding that the precompile accepts. We

confirmed against the precompile that when both trusted setup points are the point at infinity,

the pairing product is the identity for any G1 arguments, so the <u>[final pairing](https://github.com/matter-labs/era-contracts/blob/cc492ea1d9fd54e013ec92a775beba8796babeb8/l1-contracts/contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol#L1626)</u> succeeds

irrespective of the values it is given and the polynomial opening check is not performed at all.


The committed key is not affected: we verified that the first trusted setup point is the canonical

BN254 generator and that the second is accepted by the precompile as a group element of the

correct order. A key whose setup points were zeroed, whether through corruption of the key file

or an error in the pipeline that produces it, would nonetheless yield a verifier that accepts

arbitrary proofs, and generation would raise no objection. Such a key would be unlikely to

reach deployment: zeroed coordinates are conspicuous in a diff, and the integrity of a

verification key is in any case established by governance review rather than by the generator.

The consequence if one did reach deployment, however, would be the complete loss of the

guarantee the verifier exists to provide.


We suggest rejecting a verification key whose trusted setup points encode the point at infinity

when generating a verifier. This is the only class of malformed setup point that the runtime

check does not catch, and rejecting it at generation converts a silent failure into a build failure

at negligible cost.


ZKsync Verifier Changes Diff Audit − Recommendations − 13


## **Conclusion**

The changes under audit adjust how ZKsync OS batch proofs are verified on Ethereum. They

derive the verifier's evaluation domain from the verification key rather than hardcoding it in the

code generator's templates, regenerate the ZKsync OS PLONK verifier against a verification

key targeting 100-bit security, and change the way the public inputs of a range of batches are

combined into the single value the wrapped proof commits to. The second and third of these

repair defects that prevented valid proofs from settling: a verifier carrying the stale domain

constants rejected every valid proof, and the previous rolling combination of per-batch inputs

diverged from the prover for ranges of three or more batches.


During the audit, we reproduced the committed verifier byte for byte from the committed

verification key, and confirmed that both previously audited Era verifiers regenerate identically,

so the change to the code generator is behaviour-preserving for them. We further confirmed

that the combined public input the contract computes agrees byte for byte with the value the

aggregation program produces, tracing it through the pinned revisions of the state transition

function, the aggregation program, and the proof wrapper.


The repository's internal consistency checks are strong, and the observations of most

consequence concern its boundaries. The repository hands off to components outside it at two

points -- the hash the prover computes over the per-batch public inputs, and the proof the

prover produces -- and neither handoff is covered by a check spanning both sides. In both

cases the remedy is to extend a practice the project already follows rather than to adopt a new

one, and our recommendations set out how. We thank the Matter Labs team for the detailed

commit messages accompanying these changes, which aided this review considerably.


ZKsync Verifier Changes Diff Audit − Conclusion − 14


## **Appendix**

### **Issue Classification**

OpenZeppelin classifies smart contract vulnerabilities on a 5-level scale:











Critical

High

Medium

Low

Note/Information



**Critical Severity**


This classification is applied when the issue’s impact is catastrophic, threatening extensive

damage to the client's reputation and/or causing severe financial loss to the client or users.

The likelihood of exploitation can be high, warranting a swift response. Critical issues typically

involve significant risks such as the permanent loss or locking of a large volume of users'

sensitive assets or the failure of core system functionalities without viable mitigations. These

issues demand immediate attention due to their potential to compromise system integrity or

user trust significantly.


**High Severity**


These issues are characterized by the potential to substantially impact the client’s reputation

and/or result in considerable financial losses. The likelihood of exploitation is significant,

warranting a swift response. Such issues might include temporary loss or locking of a

significant number of users' sensitive assets or disruptions to critical system functionalities,

albeit with potential, yet limited, mitigations available. The emphasis is on the significant but

not always catastrophic effects on system operation or asset security, necessitating prompt

and effective remediation.


**Medium Severity**


Issues classified as being of medium severity can lead to a noticeable negative impact on the

client's reputation and/or moderate financial losses. Such issues, if left unattended, have a

moderate likelihood of being exploited or may cause unwanted side effects in the system.


ZKsync Verifier Changes Diff Audit − Appendix − 15


These issues are typically confined to a smaller subset of users' sensitive assets or might

involve deviations from the specified system design that, while not directly financial in nature,

compromise system integrity or user experience. The focus here is on issues that pose a real

but contained risk, warranting timely attention to prevent escalation.


**Low Severity**


Low-severity issues are those that have a low impact on the client's operations and/or

reputation. These issues may represent minor risks or inefficiencies to the client's specific

business model. They are identified as areas for improvement that, while not urgent, could

enhance the security and quality of the codebase if addressed.


**Notes & Additional Information Severity**


This category is reserved for issues that, despite having a minimal impact, are still important to

resolve. Addressing these issues contributes to the overall security posture and code quality

improvement but does not require immediate action. It reflects a commitment to maintaining

high standards and continuous improvement, even in areas that do not pose immediate risks.


ZKsync Verifier Changes Diff Audit − Appendix − 16


