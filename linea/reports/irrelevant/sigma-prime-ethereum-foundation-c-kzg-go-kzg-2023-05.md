## Ethereum Foundation

# **c-kzg & go-kzg**

## **Security Assessment Report**

### _Version: 1.0_

**May, 2023**


### **Contents**

**Introduction** **2**
Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
Document Structure . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2
Overview . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2


**Security Assessment Summary** **3**
Findings Summary . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


**Detailed Findings** **4**


**Summary of Findings** **5**
Incorrect Deserialisation of BLS12-381 Points . . . . . . . . . . . . . . . . . . . . . . . . . . . 6
Panics in `from_hex()` for Rust Bindings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7
Panics in `UnmarshalText()` for Go Bindings . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8
Potential Panics Loading Trusted Setup . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9
Lack of Validation of Parameter Length . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10
`NewDomain()` Will Panic for Certain Input . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11
Random Oracle for Batch Proofs may be Zero . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12
Miscellaneous General Comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13


**A** **Vulnerability Severity Classification** **14**


1


<u>c-kzg & go-kzg</u> <u>Introduction</u>

### **Introduction**


Sigma Prime was commercially engaged to perform a time-boxed security review of the Ethereum Foundation
KZG implementations. The review focused solely on the security aspects of the source code, though general
recommendations and informational comments are also provided.


**Disclaimer**


Sigma Prime makes all effort but holds no responsibility for the findings of this security review. Sigma Prime
does not provide any guarantees relating to the function of the KZG implementations. Sigma Prime makes
no judgements on, or provides any security review, regarding the underlying business model or the individuals
involved in the project.


**Document Structure**


The first section provides an overview of the functionality of the Ethereum Foundation KZG implementations
contained within the scope of the security review. A summary followed by a detailed review of the discovered
vulnerabilities is then given which assigns each vulnerability a severity rating (see Vulnerability Severity Classification), an _open/closed/resolved_ status and a recommendation. Additionally, findings which do not have direct
security implications (but are potentially of interest) are marked as _informational_ .


The appendix provides additional documentation, including the severity matrix used to classify vulnerabilities
within the Ethereum Foundation smart contracts.


**Overview**


[An upcoming improvement to the Ethereum protocol is the introduction of EIP-4844.](https://www.eip4844.com/) EIP-4844 introduces the
[KZG Polynomial Commitment Scheme.](https://www.iacr.org/archive/asiacrypt2010/6477178/6477178.pdf)


The implementation in EIP-4844 is aimed at polynomials of degree 4096 where each coefficient or evaluation is
in the finite field denoted by the prime <mark>`r`</mark> <mark>,</mark> where <mark>`r`</mark> is the size of the subgroup group use in BLS12-381 curves.
The implementation uses BLS12-381 elliptic curve points for the elliptic curve discrete logarithm (ECDLP).


A trusted setup is required for the scheme. The trusted setup has not yet completed, contributions can be added
[here.](https://ceremony.ethereum.org/)


Scope of the review includes the following repositories including the bindings of `c-kzg-4844` into the languages
Rust, Golang, Nim, Java, Node JS, C Sharp and Python.


 - [go-kzg-4844](https://github.com/crate-crypto/go-kzg-4844/)


 - [c-kzg-4844](https://github.com/ethereum/c-kzg-4844/)


Page | 2


<u>c-kzg & go-kzg</u> <u>Security Assessment Summary</u>

### **Security Assessment Summary**


This review was conducted on the files hosted on the [crate-crypto/go-kzg-4844](https://github.com/crate-crypto/go-kzg-4844/) and [ethereum/c-kzg-4844](https://github.com/ethereum/c-kzg-4844/tree/fd24cf8e1e2f09a96b4e62a595b4e49f046ce6cf)
[repositories. They were assessed at commits a201da1 and fd24cf8 respectively.](https://github.com/crate-crypto/go-kzg-4844/tree/a201da1a03ff17ba4361705604e1bce6abce5581)


The manual code review section of the report is focused on identifying any and all issues/vulnerabilities associated with the business logic implementation of the source code. This includes their internal interactions,
[intended functionality and correct implementation with respect to the consensus specifications.](https://github.com/ethereum/consensus-specs/blob/dev/specs/deneb/polynomial-commitments.md)


Additionally, differential fuzzing was performed between the two implementations. Differential fuzzing targets
were designed to discover variances between the execution of clients given the same input.


**Findings Summary**


The testing team identified a total of 8 issues during this assessment. Categorised by their severity:


 - Critical: 1 issue.


 - High: 2 issues.


 - Low: 1 issue.


 - Informational: 4 issues.


Page | 3


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>

### **Detailed Findings**


This section provides a detailed description of the vulnerabilities identified within the Ethereum Foundation
smart contracts. Each vulnerability has a severity classification which is determined from the likelihood and
impact of each issue by the matrix given in the Appendix: Vulnerability Severity Classification.


A number of additional properties of the source code are also described in this section and are labelled as “informational”.


Each vulnerability is also assigned a **status** :


 - **_Open:_** the issue has not been addressed by the project team.


 - **_Resolved:_** the issue was acknowledged by the project team and updates to the affected contract(s) have
been made to mitigate the related risk.


 - **_Closed:_** the issue was acknowledged by the project team but no further actions have been taken.


Page | 4


# **Summary of Findings**

### **ID Description Severity Status**

EKZG-01 Incorrect Deserialisation of BLS12-381 Points **Critical** **Resolved**


EKZG-02 Panics in `from_hex()` for Rust Bindings **High** **Open**


EKZG-03 Panics in `UnmarshalText()` for Go Bindings **High** **Open**


EKZG-04 Potential Panics Loading Trusted Setup **Low** **Open**


EKZG-05 Lack of Validation of Parameter Length **Informational** **Open**


EKZG-06 `NewDomain()` Will Panic for Certain Input **Informational** **Open**


EKZG-07 Random Oracle for Batch Proofs may be Zero **Informational** **Open**


EKZG-08 Miscellaneous General Comments **Informational** **Open**


5


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-01** Incorrect Deserialisation of BLS12-381 Points


Asset `ConsensysSys/gnark-crypto/ecc/bls12-381/marshal.go`


Status **Resolved:** See Resolution


Rating Severity: Critical Impact: High Likelihood: High


**Description**


[The upstream library ConsensysSys/gnark-crypto contains a bug in the decoding of BLS12-381 points. The error allows](https://github.com/ConsenSys/gnark-crypto)
invalid points to be successfully decoded.


The three leading bits of BLS12-381 encoded points are used to determine if the bytes are compressed, the point at
infinity and the sign of the y-coordinate. There are three cases which are invalid and should return an error.


 - `0b111`


 - `0b011`


 - `0b001`


Points with these bit combinations are treated as valid compressed points and decoded successfully. Therefore, the

`go-kzg` implementation will accept proofs which have an invalid bit combination. As a result, verification of the proofs
may be successful for invalid encodings.


`go-kzg` and `c-kzg` will therefore have a consensus fault when verifying proofs which contain these bit combinations.


[The issue occurs for points for each of the groups G1 and G2.](https://github.com/ConsenSys/gnark-crypto/blob/f93a56c714c4e6266429cac111a004e9eec7daa0/ecc/bls12-381/marshal.go#L677-L726)


**Recommendations**


[To resolve the issue update the library ConsensysSys/gnark-crypto such that it returns an error when decoding points](https://github.com/ConsenSys/gnark-crypto)
with these bit combinations.


**Resolution**


[A resolution can be seen in commit da59459. The resolution is, to return an error for each of the invalid bit combinations](https://github.com/ConsenSys/gnark-crypto/commit/da59459f67d1b7e066f40f87a1efa17056c91bfb)
decoding points in both G1 and G2.


Page | 6


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-02** Panics in `from_hex()` for Rust Bindings


Asset `c-kzg-4844/bindings/rust/src/bindings/mode.rs`


Status **Open**


Rating Severity: High Impact: High Likelihood: Medium


**Description**


There are three `from_hex()` functions in the `c-kzg` rust bindings. Each of these functions contains an index out of


bounds panic and a reachable `unwrap()` <mark>.</mark>


The functions decode hex strings for the following types:


 - [Blob](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/rust/src/bindings/mod.rs#L177)


 - [Bytes32](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/rust/src/bindings/mod.rs#L197)


 - [Bytes48](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/rust/src/bindings/mod.rs#L216)


The following code snippet is taken from the decoding of `Blob`, however each of `Bytes32` and `Bytes48` contains the
same issues.

```
pub fn from_hex ( hex_str: &str) -> Result < Self, Error > {
   Self::from_bytes (& hex::decode (& hex_str [2..]). unwrap ())
}

```

An index out of bounds panic will occur `hex_str` is less than two bytes due to `hex_str[2:]` <mark>.</mark> An `unwrap()` panic will
occur if `hex_str` is not valid hex encoding. That is the length is not even length or consists of characters outside `0..f` <mark>.</mark>


**Recommendations**


To improve the robustness of these functions three actions should be implemented:


 - ensure the length of `hex_str` is more than 2,


 - ensure the first two bytes of `hex_str` are <mark>`0x`</mark> and


 - remove the `unwrap()` and propagate an error if `hex::decode()` errors.


Page | 7


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-03** Panics in `UnmarshalText()` for Go Bindings


Asset `c-kzg-4844/bindings/go/main.go`


Status **Open**


Rating Severity: High Impact: High Likelihood: Medium


**Description**


The functions `UnmarshalText()` for types `Bytes32` <mark>,</mark> `Bytes48` and `Blob` contain a potential index out of bounds panic.


The following is an excerpt from `Bytes32.UnmarshalText()` <mark>.</mark>

```
func ( b * Bytes32 ) UnmarshalText ( input []byte) error {
   if string ( input [:2]) == "0x" { //@audit index array without validating length
     input = input [2:]
     }
     bytes, err := hex . DecodeString ( string ( input ))
if err != nil {
   return err
}
if len ( bytes ) != len ( b ) {
   return ErrBadArgs
}
copy ( b [:], bytes )
return nil
}

```

If the `input` length is less than 2 then `input[:2]` will cause an index out of bounds panic.


The issue can be seen in the following locations.


 - [Bytes32.UnmarshalText()](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L71)


 - [Bytes48.UnmarshalText()](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L86)


 - [Blob.UnmarshalText()](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L101)


**Recommendations**


To improve the robustness of these functions validate the length of `input` is more than 2.


Page | 8


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-04** Potential Panics Loading Trusted Setup


Asset `c-kzg-4844/bindings/go/main.go`


Status **Open**


Rating Severity: Low Impact: Low Likelihood: Low


**Description**


A range of reachable panics exist in the Golang bindings related to the trusted setup.


There are direct panics in the function `LoadTrustedSetup()` which occur on malformed input:


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L131) **`131`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L134) **`134`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L137) **`137`** ]


Similarly, for `LoadTrustedSetupFile()` :


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L162) **`162`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L170) **`170`** ]


Additionally, the remaining API functions will panic if the trusted setup is not `loaded` .


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L188) **`188`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L204) **`204`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L226) **`226`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L274) **`274`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L299) **`299`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L323) **`323`** ]


Finally, when an unknown error type is returned from `c-kzg` [a panic occurs on line [](https://github.com/ethereum/c-kzg-4844/blob/8e3dd604244161c3b8f60bdfc779b287cc4fb4c2/bindings/go/main.go#L61) **`61`** ].


**Recommendations**


It is recommended to propagate errors as opposed to panicking. Errors may be easily handed by the calling function
and prevent program failure by safely exiting.


Page | 9


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-05** Lack of Validation of Parameter Length


Asset `c-kzg-4844/bindings/node.js/src/kzg.cxx`


Status **Open**


Rating Informational


**Description**


There is insufficient validation on the number of input parameters before they are indexed in the node bindings.


The variable `info` is not validated before it is indexed, to fetch the input parameters. Each of the following lines
contains unchecked indexing of `info` <mark>:</mark>


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L176) **`176`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L213) **`213`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L249) **`249`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L298) **`298`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L343) **`343`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L393) **`393`** ]


 - [line [](https://github.com/ethereum/c-kzg-4844/blob/b9ae77d6d2872873d44f512f195293de98f00dab/bindings/node.js/src/kzg.cxx#L448) **`448`** ]


The impact is considered informational as the Typescript interface `kzg.d.ts` specifies the number of arguments that
should be passed to each function.


**Recommendations**


To mitigate this issue add validation of `info.Length` for each of the binding functions to prevent an index out of
bounds.


Page | 10


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-06** `NewDomain()` Will Panic for Certain Input


Asset `go-kzg-4844/internal/kzg/domain.go`


Status **Open**


Rating Informational


**Description**


There are multiple panic statements in the function `NewDomain()` which are triggered if invalid input is supplied.


Panics will occur if the input, _x_, is not a power of 2 i.e. _x_ - 2 <sup>_a_</sup> for some _a_ . Additionally, a panic will occur if the input
is a power of two greater than 32, which is the largest power of 2 that is a factor of _r_ - 1.


The function is only called for constant input 4096 from `api.go` and `trusted_setup.go` and thus is raised as informational severity.


**Recommendations**


Consider propagating an error as opposed to panicking in invalid input is supplied.


Page | 11


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-07** Random Oracle for Batch Proofs may be Zero


Asset `go-kzg-4844/internal/kzg/kzg_verify.go` & `consensus-specs/specs/deneb/polynomial-commitments.md`


Status **Open**


Rating Informational


**Description**


[The consensus specs generate a random oracle used to verify batch commitments.](https://github.com/ethereum/consensus-specs/blob/32358e8fad3425eb23e406413d60744e0f274d40/specs/deneb/polynomial-commitments.md?plain=1#L420) The random oracle is generated in
the range `[0,` `q)` as it uses the output of the SHA256 hash function and takes the modulus of _q_ .


Batch verification is seen in the following equation where _r_ is the random oracle.

_e_ ( <sup>�</sup> _r_ <sup>_i_</sup> _pr oofi_, [ _s_ ]) == _e_ ( <sup>�</sup> _r_ <sup>_i_</sup> ( _commitment_ _i_ −[ _yi_ ]) + <sup>�</sup> _r_ <sup>_i_</sup> _zi_ _pr oofi_, [1])


It is unadvisable to allow _r_ = 0 as the random oracle. That is because each individual pairing in the batch has components multiplied by a power of the random oracle. Hence, if the random oracle is zero each pairing will contain the
point at infinity and therefore verify as true, irrelevant of the correctness of the proof.


The issue is raised as informational as the probability of this occurring is approximately <sup><u>1</u></sup> <u>3</u>

_q_ <sup>or</sup> 2 <sup>256</sup> <sup>.</sup>


**Recommendations**


Consider preventing the random oracle from being zero. Alternative solutions are to use rejection sampling or setting
the value to a fixed non-zero value if it is zero e.g. 2.


Page | 12


<u>c-kzg & go-kzg</u> <u>Detailed Findings</u>


**EKZG-08** Miscellaneous General Comments


Asset `*`


Status **Open**


Rating Informational


**Description**


This section details miscellaneous findings discovered by the testing team that do not have direct security implications:


1. **BLST interface defines parameter as** **`bool`** **but takes** **`int`** **<mark>.</mark>**


The function `blst_p1_cneg(POINTonE1` `*a,` `int` `cbit)` expects `cbit` to be of type `int` [in . However, the inter-](https://github.com/supranational/blst/blob/e9dfc5ee724b5b25d50a3b6226bee8c2c9d5e65d/src/e1.c#L57)


[face in blst.h has definition](https://github.com/supranational/blst/blob/e9dfc5ee724b5b25d50a3b6226bee8c2c9d5e65d/bindings/blst.h#L180) `void` `blst_p1_cneg(blst_p1` `*p,` `bool` `cbit)` <mark>,</mark> where `cbit` is of type `bool` <mark>.</mark>


**Recommendations**


Ensure that the comments are understood and acknowledged, and consider implementing the suggestions above.


Page | 13


<u>c-kzg & go-kzg</u> <u>Vulnerability Severity Classification</u>

### **Appendix A Vulnerability Severity Classification**


This security review classifies vulnerabilities based on their potential impact and likelihood of occurance. The total
severity of a vulnerability is derived from these two metrics based on the following matrix.


High Medium High Critical


Medium Low Medium High


Low Low Low Medium


Low Medium High


**Likelihood**


Table 1: Severity Matrix - How the severity of a vulnerability is given based on the _impact_ and the _likelihood_ of a
vulnerability.

### **References**


Page | 14


