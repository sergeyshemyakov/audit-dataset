# **Zodiac V3 Audit**

## Gnosis Ltd ‑ Report by Côme du Crest 2026‑08‑06


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>

## **Table of contents**


   - Table of contents

   - Zodiac V3 Audit


**–** Scope

**–** Context

**–** Status

**–** Legal Information And Disclaimer


   - Issues


**–** [Med][Fixed] Authentication Signature Manipulation

**–** [Gas][Acknowledged] Membership._authenticate() verifies signatures twice

**–** [Info][Answered] `Membership._hasActiveMembership()` does not take into

account consumptions

**–** [Info][Acknowledged] Targets with None clearance are not blocked

**–** [Info][Acknowledged] `ConditionEvaluator.evaluate()` misinterprets placehold‑

ers

**–** [Info][Fixed] Misleading documentation of `Integrity._checkSlice()`

**–** [Info][Fixed] Misleading documentation of `Integrity._checkPluck()`

**–** [Info][Fixed] Topology.inlinedSize() reverts on non inlined element

**–** [Question][Answered] `ConditionEvaluator.__input()` value may unexpectedly

be a hash

**–** [Question][Answered] Adding 32 bytes to start location

**–** [Question][Answered] AbiLocation improper use of dynamic elements

**–** [Question][Answered] AbiLocation when encoding is None takes first element


Gnosis Ltd ‑ Report by Côme du Crest 1


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>

## **Zodiac V3 Audit**


This document presents the findings of a smart contract audit conducted by Côme du Crest for Gnosis
Ltd.


**Scope**


**Zodiac‑Core**


The scope includes all contracts within `[gnosisguild/zodiac-core](https://github.com/gnosisguild/zodiac-core/tree/11708aca2f75a29a0a8a40be6aa8e8b925e8c9ad)` as of commit `[0x1170](https://github.com/gnosisguild/zodiac-core/tree/11708aca2f75a29a0a8a40be6aa8e8b925e8c9ad)`
`[8ac](https://github.com/gnosisguild/zodiac-core/tree/11708aca2f75a29a0a8a40be6aa8e8b925e8c9ad)` .

After remarks, the code of `zodiac-core` has been reviewed on commit `[0xadeb727](https://github.com/gnosisguild/zodiac-core/pull/35/commits)` of `[PR#35](https://github.com/gnosisguild/zodiac-core/pull/35)` .


**Zodiac‑Modifier‑Roles**


The scope also includes all contracts within `[gnosisguild/zodiac-modifier-roles](https://github.com/gnosisguild/zodiac-modifier-roles/tree/3c6f49d92128db20794774974f15b6c3b27dacf3)` as of
commit `[0x3c6f49d](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/commits)` of `[PR#393](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/commits)` .

Afterremarks, thecodeof `zodiac-modifier-roles` hasbeenreviewedoncommits `[0xa28ac04](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/commits)`
and `[0x172723b](https://github.com/gnosisguild/zodiac-modifier-roles/tree/172723b165d482c5565e413e9927604b0dc168b6)` of `[PR#393](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/commits)` .

Additional fix have been reviewed in `[PR#501](https://github.com/gnosisguild/zodiac-modifier-roles/pull/501/changes/a19001b2baf24696a61e2d2c4d6e92a34019bbf4)` as of commit `[0x81a09df](https://github.com/gnosisguild/zodiac-modifier-roles/tree/81a09dfb83e1910422ab5854e88aa3dd1a9d3185)` .

Lastly, after rebasing and merging the audited commit corresponds to `[0xd50a1b2](https://github.com/zodiaceco/zodiac-modifier-roles/tree/d50a1b2b5b3c)` .


**Context**


**Code structure**


**`common/AbiDecoder`** Decodes ABI calldata, trusts the encoding is sane
**`common/AbiLocation`** Gives the location / size within calldata of encoded Condition
**`common/AllowanceLoader`** Loadsallowancefromstorageandreturns `(accruedAllowance,`
```
   timestampToStore)
```

**`common/ConsumptionList`** Makes shallow (reference) copy of a list of Consumptions and

replace/add one element
**`common/ImmutableStorage`** Uses create2 to deploy a contract storing blob in bytecode
**`common/PriceConversion`** Queries adapter for price and returns `amount*price/1e18`
**`core/evaluate/BitmaskChecker`** Applies a bitmask to compare calldata bytes to expected

values


Gnosis Ltd ‑ Report by Côme du Crest 2


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**`core/evaluate/WithinAllowanceChecker`** Ensuresavalueisbelowallowancelimitbycom‑

paring either with storage `allowances[key]` or input `consumption[i]` if key found
**`core/evaluate/WithinRatioChecker`** Ensures a ratio of relative/reference is within certain

limits. Theindexofthevalueswithin `pluckedValues` isencodedwithin `compValue` (among
other parameters)
**`core/evaluate/CustomConditionChecker`** Calls a custom adapter decoded from `comp`

`Value` as a condition checker
**`core/evaluate/ConditionEvaluator`** Evaluates a condition depending on its operator re‑

turning a `Result` struct with a `status` (OK or different violation/errors), a `violatedNode`
`Index` (0 if not violated, index of the condition otherwise), `payloadLocation` (0 if OK, in‑
put location otherwise), and a `consumptions` array (empty if violated). For most operators
the result `consumptions` is the input `consumptions` array. For ZipSome and ArraySome
the consumption array is only modified for the one “some” zip used for passing. The `within`
`Allowance` operator will increase the consumption by the input value (or add it to the list)
**`core/serialize/ConditionUnpacker`** Unpacks condition from bytes. If operator is `Equal`

`ToAvatar` it is replaced by `EqualTo`, which is why `EqualToAvatar` is not handled in
```
   ConditionEvaluator
```

**`core/serialize/Topology`** `ConditionFlat[]` assumes parents are directly followed by all

of their children (as before no child has two parents, no loop). None encoding have the inlined
size of their first child
**`core/serialize/ConditionPacker`** AbiEncoded nodes without compValue get a default

leadingBytes of `0x0004` (function selector size). If operator is `EqualTo`, then the first word of
compValue gets removed. For pluck operators, the pluck index is the first byte of compValue,
maxPluckCount represents the highest pluck index
**`core/serialize/ConditionLoader`** Loads condition as buffer from immutable storage and

unpacks it with `ConditionUnpacker`
**`core/serialize/ConditionStorer`** Stores condition as immutable storage and returns the

address packed with `ExecutionOptions.pack()` also verifies integrity of conditions
**`core/serialize/TypeTree`** Extracts type trees from flat conditions for use in decoding. Pro‑

vides a definition of structural nodes as being not encoded as None or EtherValue
**`core/serialize/Integrity`** Verifies conditions integrity
**`core/Storage`** Defines storage of Zodiac Roles module. Defines the keys to access storage as con‑

catenation of target address and selector
**`core/Authorization`** If adapter registered for target+selector, unwraps calldata, then validates

transaction through `ConditionEvaluator.evaluate()` . Condition is loaded from
`scopeConfig` pointed by `roleKey`
**`core/Membership`** Provides functions to authenticate a module as a registered module enabled

for a role key


Gnosis Ltd ‑ Report by Côme du Crest 3


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**`core/Settlement`** Provides `_persist()` function to update membership and consumption in

storage for given consumptions and roleKey
**`core/Setup`** Owner can enable/disable modules with a specific roleKey and membership, scope

targets and functions and perform allowance updates
**`periphery/AvatarIsOwnerOfERC721`** Custom condition that can be called by `Custom`

`ConditionChecker` to verify that `avatar` pointed by module is owner of the ERC721 token
specified by `to` and `data`
**`periphery/EIP712Encoder`** Converts custom ABI encoded calldata into EIP hash. Assumes in‑

put calldata elements are packed to 32 bytes
**`periphery/SignTypedMessageLib`** Contract (not library) that sets a message as signed in a

safe. There are no authorization checks in place and any message can be set
**`periphery/MultiSendUnwrapper`** Unpacks Safe `multiSend()` calldata into a custom array

of `UnwrappedTransaction`
**`types/*`** Defines enums and structs used throughout the code
**`Roles`** Main entrypoint. Has `exec...()` functions to execute transactions on the underlying Safe

with authorization. Inherits `RolesStorage`, `Modifier` from `zodiac-core` to manage
modules and check module signatures (enforces signer is enabled), `Setup` to manage role and
scoped targets, `Membership` for authentication (enforces roleKey is authorized and limits on
roleKey), `Authorization` for transaction verification rules (enforces tx follows rules set for
roleKey), and `Settlement` to update roleKey/sender consumption


**Transaction verification flow**


   - Module or anyone with a module signature calls `Roles.execTransactionWithRole()`

   - it calls `Membership._authenticate(roleKey)` which uses `moduleOnly` from
`Modifier` in `zodiac-core` ensuring caller/provided signature is from enabled module
`modules[signer]` `!=` `0` and in case of signature it is not consumed.

   - `Membership._authenticate(roleKey)` also recovers signer and ensures `roles[`
`roleKey].members[module]` is valid (as set by owner)

   - `Authorization._authorize()` is called to unwrap (if necessary) the transaction data be‑
fore calling `_transaction()`

   - `_transaction()` loads the `scopeConfig` associated with the roleKey/target/selector,
ensures options are correct (call/delegatecall/value) and calls `ConditionEvaluator.`
`evaluate()` with the loaded config from `scopeConfig` and transaction context

   - `evaluate()` goes through conditions and evaluate wether the transaction is valid. It also
computes the `Consumption[]` array (e.g. consuming an token transfer allowance)

   - `Roles` calls `target.execTransactionFromModule()` on the target Safe to execute the
transaction


Gnosis Ltd ‑ Report by Côme du Crest 4


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


   - If successful, `Roles` calls `Settlement._persist()` to register consumptions for the
roleKey, sender, and allowanceKey


**Configuration flow**


Packed conditions integrity is solely enforced off‑chain, there is no on‑chain verification occurring to
prevent the owner of Roles to set buggy conditions


**Dynamic types and structs**


Throughout the code it is often assumed that the first word of dynamic size elements is the size of the
element. This is not true in ABI encoding of dynamic structs. However, structs will always be encoded
as `Tuple` and and will not have the `Encoding` type `Dynamic` or `AbiEncoded` . Similarly, static size
arrays will be encoded as `Tuple` and the `Array` encoding is reserved for dynamic size arrays. The
encoding `AbiEncoded` is thus reserved for `bytes[]` and `strings` .

The `condition[]` array is determining what the data will be decoded as and it is set by the “trusted”
owner of the Roles mod.


**Validations enforced by Integrity**


The integrity checks in `Integrity.enforce()` ensures the following:


   - length is not 0

   - first condition has no parent

   - _validateBFS(): parent of condition must be before condition and children are directly following
their parents, ordered by indexes (BFS)

   - _validateOperator(): calls `check...()` depending on the operator. Discards unsupported op‑
erators. Does differentiate between EqualTo and EqualToAvatar

   - _validateEncoding(): if Encoding is Static, Dynamic, or EtherValue and operator is not Slice then
there are no children

   - _validateEncoding(): if Encoding is AbiEncoded, Tuple, or Array, then they have at least one
structural child

   - _validateVariantTypes(): if Operator is And, Or, or Array, loop through children to check that
their hash matches in the TypeTree (i.e. they have the same hash or layout encoding is Dynamic,
AbiEncoded, or None. They do not need to have the same encoding.)

   - _validatePluckZipTypes(): for Operator ZipSome and ZipEvery, loop through children
of only child, find plucked condition, resolve its layout, ensure that `_isTypeCompatible`


Gnosis Ltd ‑ Report by Côme du Crest 5


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>

```
   (resolvedPluckedCondition.children[0], resolvedOnlyChildCondition.
```

`children[pluckedIndex])` .

   - _validatePluckOrder(): if Operator is `WithinRatio`, the `referencePluckIndex` is `uint8`
`(condition.compValue[0])` and `relativePluckIndex` is `uint8(condition.`
`compValue[2])`, they must be visited after the Pluck condition. If Operator is `ZipSome`,
or `ZipEvery`, the pluck index is `uint8(condition.compValue[k])`, it must be visited
after the Pluck condition. The visit occur from `conditions[0]` and process its children in
DFS order.


The individual checks performed for different operator are summed up in the following table.


<u>Operator</u> <u>paramType (encoding)</u> <u>compValue</u> <u>Other</u>


`Pass` empty

`And` None empty Must have children

`Or` None empty Must have children

`Empty` None empty No children



`Matches` Tuple/Array/AbiEncoded empty unless

AbiEncoded



If AbiEncoded,
compValue is 0 or 2
bytes or starts with 2
bytes encoded length
(less than 24 bytes
long). At least one
child and all children
structural



`ArraySome` Array empty Exactly one child and it
is structural

`ArrayEvery` Array empty Exactly one child and it
is structural


```
ArrayTail
Matches

```


Array empty At least one child and
all children structural



Gnosis Ltd ‑ Report by Côme du Crest 6


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<u>Operator</u> <u>paramType (encoding)</u> <u>compValue</u> <u>Other</u>


`ZipSome` / `ZipEvery` None at least 2 bytes Exactly one child and it
is structural, encoding
is tuple, it is recovered
as a tuple by `Type`
```
                                Tree.resolve
                                (conditions,
```

`childStart)`,
```
                                childLayout.
                                children.length
                                == condition.
                                compValue.
```

`length` . For each
pluck index (defined
by each byte of
compValue) there is at
least one condition
with matching `comp`
`Value[0]` and it is
encoded as Array. The
only child (and its
children) is not of
operator `Pluck`

`Slice` Static/Dynamic 3 bytes Exactly 1 child and it
has encoding Static

`Pluck` Not None 1 byte and not 255

`EqualToAvatar` Static empty



`EqualTo` Not None, not
AbiEncoded



If encoding Static or
EtherValue 32 bytes, if
Array or Tuple < 32
bytes



`Gt`, `Lt`, `SGt`, `SLt` Static, EtherValue 32 bytes

`BitMask` Static, Dynamic At least 4 bytes and
even


Gnosis Ltd ‑ Report by Côme du Crest 7


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<u>Operator</u> <u>paramType (encoding)</u> <u>compValue</u> <u>Other</u>


`Custom` At least 20 bytes



`WithinRatio` None 12 bytes + 1 or 2
adapter blobs



No children, encoded
ratios in compValue
are not both 0



`WithinAllowance` Static, EtherValue 32, 34, or >= 54 bytes 33rd and 34th bytes
cannot be >27


```
CallWithin
Allowance

```

**Status**



None 32 bytes No children



The report is complete and has been sent to the core developer.


Gnosis Ltd ‑ Report by Côme du Crest 8


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Legal Information And Disclaimer**


1. This report is based solely on the information provided by Zodiac, with the assumption that the
information provided to Gnosis is authentic, accurate, complete, and not misleading as of the
date of this report. Gnosis has not conducted any independent enquiries, investigations or due
diligence in respect of the Company, its business or its operations.

2. Changes to the information contained in the documents, repositories and any other materials
referenced in this report might affect or change the analysis and conclusions presented. Gnosis
is not responsible for monitoring, nor will we be aware of, any future additions, modifications,
or deletions to the audited code. As such, Gnosis does not assume any responsibility to update
any information, content or data contained in this report following the date of its publication.

3. This report does not address, nor should it be interpreted as addressing, any regulatory, tax
or legal matters, including but not limited to: tax treatment, tax consequences, levies, duties,
data privacy, data protection laws, issues relating to the licensing of information technology,
intellectual property, money laundering and countering the financing of terrorism, or any other
legal restrictions or prohibitions. Gnosis disclaims any liability for omissions or errors in the
findings or conclusions presented in this report.

4. The views expressed in this report are solely our views regarding the specific issues discussed
within this report. This report is not intended to be exhaustive, nor should it be construed as
an assurance, guarantee or warranty that the code is free from bugs, vulnerabilities, defects
or deficiencies. Different use cases may carry different risks, and integration with third‑party
applications may introduce additional risks.

5. This report is provided for informational purposes only and should not be used as the basis for
making investment or financial decisions. This report does not constitute investment research
andshouldnotbeviewedasaninvitation,recommendation,solicitationoroffertosubscribefor
or purchase any securities, investments, products or services. Gnosis is not a financial advisor,
and this report does not constitute financial or investment advice.

6. The statements in this report should be considered as a whole, and no individual statement
should be extracted or referenced independently.

7. This report is addressed exclusively to the Company, and except with prior written consent from
Gnosis, itmaynotbeshared, disclosed, transmitted,orrelieduponbyanyotherpersonorentity
for any purpose.

8. To the fullest extent permitted by applicable laws, Gnosis disclaims any and all other liability,
whether in contract, tort, or otherwise, that may arise from this report or the use thereof.


Gnosis Ltd ‑ Report by Côme du Crest 9


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>

## **Issues**


**[Med][Fixed] Authentication Signature Manipulation**


**Summary**


`zodiac-core` ’s `SignatureChecker.moduleTxSignedBy()` expects a calldata structured as
`dataToBeHashed` `|` `1271Signature` `|` `arbitrary` `|` `checkerSignature` . The whole
calldata is not hashed and signed which allows setting up a malicious but hard to detect forgeable
signature scheme.


**Vulnerability Detail**


The function `SignatureChecker.moduleTxSignedBy()` gets the `(v,` `r,` `s)` component of
the signature as well as the `salt` from the end of the calldata. If `v` is zero, it attempts to verify the
signature using an EIP1271 signature. It assumes the signature is pointed by `s` and computes the hash
of what is signed by taking everything before `s` . This means that the expected structure of the calldata
is `dataToBeHashed` `|` `1271Signature` `|` `arbitrary` `|` `salt` `|` `v` `|` `r` `|` `s` with all
parameters controlled by caller.


<u><mark>1</mark></u> **<mark>`abstract`</mark>** **<mark>`contract`</mark>** <mark>`SignatureChecker`</mark> <mark>`{`</mark>
<mark>2</mark> <mark>`...`</mark>
<mark>3</mark> **<mark>`function`</mark>** <mark>`moduleTxSignedBy()`</mark> **<mark>`internal`</mark>** **<mark>`view`</mark>** **<mark>`returns`</mark>** <mark>`(bytes32,`</mark> <mark>`address)`</mark> <mark>`{`</mark>
<mark>4</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data`</mark> <mark>`=`</mark> <mark>`msg.data;`</mark>
<mark>5</mark>
<mark>6</mark> <mark>`...`</mark>
<mark>7</mark> **<mark>`if`</mark>** <mark>`(data.length`</mark> <mark>`<`</mark> <mark>`4`</mark> <mark>`+`</mark> <mark>`32`</mark> <mark>`+`</mark> <mark>`65)`</mark> <mark>`{`</mark>
<mark>8</mark> **<mark>`return`</mark>** <mark>`(bytes32(0),`</mark> <mark>`address(0));`</mark>
<mark>9</mark> <mark>`}`</mark>
<mark>10</mark>
<mark>11</mark> <mark>`(uint8`</mark> <mark>`v,`</mark> <mark>`bytes32`</mark> <mark>`r,`</mark> <mark>`bytes32`</mark> <mark>`s)`</mark> <mark>`=`</mark> <mark>`_splitSignature(data);`</mark>
<mark>12</mark>
<mark>13</mark> <mark>`uint256`</mark> <mark>`end`</mark> <mark>`=`</mark> <mark>`data.length`</mark> <mark>`-`</mark> <mark>`(32`</mark> <mark>`+`</mark> <mark>`65);`</mark>
<mark>14</mark> <mark>`bytes32`</mark> <mark>`salt`</mark> <mark>`=`</mark> <mark>`bytes32(data[end:]);`</mark>
<mark>15</mark>
<mark>16</mark> <mark>`...`</mark>
<mark>17</mark> **<mark>`if`</mark>** <mark>`(v`</mark> <mark>`==`</mark> <mark>`0)`</mark> <mark>`{`</mark>
<mark>18</mark> <mark>`uint256`</mark> <mark>`start`</mark> <mark>`=`</mark> <mark>`uint256(s);`</mark>
<mark>19</mark> **<mark>`if`</mark>** <mark>`(start`</mark> <mark>`<`</mark> <mark>`4`</mark> <mark>`||`</mark> <mark>`start`</mark> <mark>`>`</mark> <mark>`end)`</mark> <mark>`{`</mark>
<mark>20</mark> **<mark>`return`</mark>** <mark>`(bytes32(0),`</mark> <mark>`address(0));`</mark>
<mark>21</mark> <mark>`}`</mark>
<mark>22</mark> <mark>`address`</mark> <mark>`signer`</mark> <mark>`=`</mark> <mark>`address(uint160(uint256(r)));`</mark>
<mark>23</mark>
<mark>24</mark> <mark>`bytes32`</mark> <mark>`hash`</mark> <mark>`=`</mark> <mark>`moduleTxHash(data[:start],`</mark> <mark>`salt);`</mark>
<mark>25</mark> **<mark>`return`</mark>**
<mark>26</mark> <mark>`_isValidContractSignature(signer,`</mark> <mark>`hash,`</mark> <mark>`data[start:end])`</mark>
<mark>27</mark> <mark>`?`</mark> <mark>`(hash,`</mark> <mark>`signer)`</mark>


<u>Gnosis Ltd ‑ Report by Côme du Crest</u> <u>10</u>


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<mark>28</mark> <mark>`:`</mark> <mark>`(bytes32(0),`</mark> <mark>`address(0));`</mark>
<mark>29</mark> <mark>`}`</mark> **<mark>`else`</mark>** <mark>`{`</mark>
<mark>30</mark> <mark>`...`</mark>
<mark>31</mark> <mark>`}`</mark>
<mark>32</mark> <mark>`}`</mark>
<mark>33</mark> <mark>`...`</mark>
<u><mark>34</mark></u> <u><mark>`}`</mark></u>


`Roles` execution functions call `_authenticate(roleKey)` which has the `moduleOnly` modi‑
fier which uses `moduleTxSignedBy()` to recover signer.

With `v` `=` `0`, `r` `=` `authorizedModule`, and `s` `=` `craftedPointer` the hash sent to `r` is com‑
puted from the beginning part of the calldata until `s` . We can craft two different calldatas to `Roles.`
`execTransactionWithRole()` that will result in the same hash being verified by `r` .

One of the exec function signature is:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`execTransactionWithRole(`</mark>
<mark>2</mark> <mark>`address`</mark> <mark>`to,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`value,`</mark>
<mark>4</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>5</mark> <mark>`Operation`</mark> <mark>`operation,`</mark>
<mark>6</mark> <mark>`bytes32`</mark> <mark>`roleKey,`</mark>
<mark>7</mark> <mark>`bool`</mark> <mark>`shouldRevert`</mark>
<u><mark>8</mark></u> <u><mark>`)`</mark></u>


The following calldata (assume concatenation of listed elements) will result in a hash computed by
`SignatureChecker.moduleTxSignedBy()` that does not include the actual `data` being sent
during the underlying contract call:


   - `execTransactionWithRole()` signature

   - to = validContract

   - value = 0

   - data = pointer to encoded data location after 1271Signature (malicious)

   - operation = 0

   - roleKey = transferAuthorized

   - shouldRevert = false

   - 1271Signature expected by authorized module

   - encodedData pointed by previous data pointer for valid call

   - salt

   - (v, r, s) = (0, authorizedModule, pointer to 1271Signature)


For this calldata, the hash will include the pointer of `data` but not the data itself as it will stop before
`1271Signature` . If the signature is valid for one specific data, it will be valid for any data.


Gnosis Ltd ‑ Report by Côme du Crest 11


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Impact**


A malicious operator of a module multisig could propose accepting a signature to crafted calldata
that looks like a legit call (e.g. a call to `function(arg1,` `arg2)` with signed data `function`
`(arg1,` `pointerToArg2)` ) but since the encoded data is outside the hashing range, the signature
will also accept malicious calls (e.g. a call to `function(arg1,` `maliciousArg2)` with same
pointersigneddata). Dependingonthetoolchain, itmaybealmostimpossibleforthemultisigsigners
to detect the malicious intent behind the signature.

If the `Roles` module is set up to accept the function call signed by the module multisig, both the valid
and malicious transactions could be executed.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑core/blob/11708aca2f75a29a0a8a40be6aa8e8b925e8c9ad](https://github.com/gnosisguild/zodiac-core/blob/11708aca2f75a29a0a8a40be6aa8e8b925e8c9ad/contracts/signature/SignatureChecker.sol#L57)
[/contracts/signature/SignatureChecker.sol#L57](https://github.com/gnosisguild/zodiac-core/blob/11708aca2f75a29a0a8a40be6aa8e8b925e8c9ad/contracts/signature/SignatureChecker.sol#L57)


**Recommendation**


Hash and signature should be provided by consuming function to ensure proper encoding.

For example, replace:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`execTransactionWithRole(`</mark>
<mark>2</mark> <mark>`address`</mark> <mark>`to,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`value,`</mark>
<mark>4</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>5</mark> <mark>`Operation`</mark> <mark>`operation,`</mark>
<mark>6</mark> <mark>`bytes32`</mark> <mark>`roleKey,`</mark>
<mark>7</mark> <mark>`bool`</mark> <mark>`shouldRevert`</mark>
<mark>8</mark> <mark>`)`</mark> **<mark>`public`</mark>** <mark>`nonReentrant`</mark> **<mark>`returns`</mark>** <mark>`(bool`</mark> <mark>`success)`</mark> <mark>`{`</mark>
<mark>9</mark> <mark>`(address`</mark> <mark>`module,`</mark> <mark>`uint256`</mark> <mark>`nextMembership)`</mark> <mark>`=`</mark> <mark>`_authenticate(roleKey);`</mark>
<mark>10</mark> <mark>`...`</mark>
<u><mark>11</mark></u> <u><mark>`}`</mark></u>


With:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`execTransactionWithRole(`</mark>
<mark>2</mark> <mark>`address`</mark> <mark>`to,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`value,`</mark>
<mark>4</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>5</mark> <mark>`Operation`</mark> <mark>`operation,`</mark>
<mark>6</mark> <mark>`bytes32`</mark> <mark>`roleKey,`</mark>
<mark>7</mark> <mark>`bool`</mark> <mark>`shouldRevert,`</mark>
<mark>8</mark> <mark>`bytes32`</mark> <mark>`salt,`</mark>
<mark>9</mark> <mark>`bytes`</mark> <mark>`signature,`</mark>
<mark>10</mark> <mark>`)`</mark> **<mark>`public`</mark>** <mark>`nonReentrant`</mark> **<mark>`returns`</mark>** <mark>`(bool`</mark> <mark>`success)`</mark> <mark>`{`</mark>


<u>Gnosis Ltd ‑ Report by Côme du Crest</u> <u>12</u>


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<mark>11</mark> <mark>`bytes32`</mark> <mark>`hash`</mark> <mark>`=`</mark> <mark>`EIP712Encode(to,`</mark> <mark>`value,`</mark> <mark>`data,`</mark> <mark>`operation,`</mark> <mark>`roleKey,`</mark>
```
          shouldRevert, salt);
```

<mark>12</mark> <mark>`(address`</mark> <mark>`module,`</mark> <mark>`uint256`</mark> <mark>`nextMembership)`</mark> <mark>`=`</mark> <mark>`_authenticate(roleKey,`</mark> <mark>`hash,`</mark>
```
          signature);
```

<mark>13</mark> <mark>`...`</mark>
<u><mark>14</mark></u> <u><mark>`}`</mark></u>


Where `EIP712Encode()` is similar to `SignatureChecker.moduleTxHash()` .

And let `_authenticate()`, `moduleOnly`, and `sentOrSignedByModule()` handle the verifi‑
cation with the given signature and hash without attempting to recover it from calldata themselves
(as they cannot be aware of what should be in calldata and where).


**Response**


The code has been updated as of commit `[0x172723b](https://github.com/gnosisguild/zodiac-modifier-roles/tree/172723b165d482c5565e413e9927604b0dc168b6)` to exactly sign the struct `ModuleTx({to:`
`to,` `value:` `value,` `data:` `data,` `operation:` `operation})` . Unfortunately, this
does not include the `roleKey` and `shouldRevert` . As a result, a signature for a module with a
specific role could be applied to the same module with a different role.

This issue has low impact but the owner decided it needs to be fixed anyway.

This has been fixed in commit `[0xa19001b](https://github.com/gnosisguild/zodiac-modifier-roles/pull/501/changes/a19001b2baf24696a61e2d2c4d6e92a34019bbf4)` .


Gnosis Ltd ‑ Report by Côme du Crest 13


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Gas][Acknowledged] Membership._authenticate() verifies signatures twice**


**Summary**


The function `Membership._authenticate()` used to verify the the call has been signed by a
module (by appending a signature or being `msg.sender` ) and that the membership of the module
is valid verifies the signature twice from calldata which is a waste of gas.


**Vulnerability Detail**


The function `_authenticate()` uses the `moduleOnly` modifier before getting the valid signer via
```
sentOrSignedByModule()

```

<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`_authenticate(`</mark>
<mark>2</mark> <mark>`bytes32`</mark> <mark>`roleKey`</mark>
<mark>3</mark> <mark>`)`</mark> **<mark>`internal`</mark>** <mark>`moduleOnly`</mark> **<mark>`returns`</mark>** <mark>`(address`</mark> <mark>`module,`</mark> <mark>`uint256`</mark> <mark>`nextMembership)`</mark> <mark>`{`</mark>
<mark>4</mark> _<mark>`//`</mark>_ _<mark>`Never`</mark>_ _<mark>`authorize`</mark>_ _<mark>`the`</mark>_ _<mark>`zero`</mark>_ _<mark>`role`</mark>_
<mark>5</mark> **<mark>`if`</mark>** <mark>`(roleKey`</mark> <mark>`==`</mark> <mark>`0)`</mark> <mark>`{`</mark>
<mark>6</mark> **<mark>`revert`</mark>** <mark>`NoMembership();`</mark>
<mark>7</mark> <mark>`}`</mark>
<mark>8</mark>
<mark>9</mark> <mark>`module`</mark> <mark>`=`</mark> <mark>`sentOrSignedByModule();`</mark>
<mark>10</mark> <mark>`...`</mark>
<u><mark>11</mark></u> <u><mark>`}`</mark></u>


Both the modifier and function call `SignatureChecker.moduleTxSignedBy()` to recover
signer and validate signature in case `msg.sender` is not directly a module:


<u><mark>1</mark></u> **<mark>`modifier`</mark>** <mark>`moduleOnly()`</mark> <mark>`{`</mark>
<mark>2</mark> **<mark>`if`</mark>** <mark>`(modules[msg.sender]`</mark> <mark>`==`</mark> <mark>`address(0))`</mark> <mark>`{`</mark>
<mark>3</mark> <mark>`(bytes32`</mark> <mark>`hash,`</mark> <mark>`address`</mark> <mark>`signer)`</mark> <mark>`=`</mark> <mark>`moduleTxSignedBy();`</mark>
<mark>4</mark>
<mark>5</mark> <mark>`...`</mark>
<mark>6</mark> <mark>`}`</mark>
<mark>7</mark>
<mark>8</mark> <mark>`_;`</mark>
<mark>9</mark> <mark>`}`</mark>
<mark>10</mark>
<mark>11</mark> **<mark>`function`</mark>** <mark>`sentOrSignedByModule()`</mark> **<mark>`internal`</mark>** **<mark>`view`</mark>** **<mark>`returns`</mark>** <mark>`(address)`</mark> <mark>`{`</mark>
<mark>12</mark> **<mark>`if`</mark>** <mark>`(modules[msg.sender]`</mark> <mark>`!=`</mark> <mark>`address(0))`</mark> <mark>`{`</mark>
<mark>13</mark> **<mark>`return`</mark>** <mark>`msg.sender;`</mark>
<mark>14</mark> <mark>`}`</mark>
<mark>15</mark>
<mark>16</mark> <mark>`(,`</mark> <mark>`address`</mark> <mark>`signer)`</mark> <mark>`=`</mark> <mark>`moduleTxSignedBy();`</mark>
<mark>17</mark> **<mark>`if`</mark>** <mark>`(modules[signer]`</mark> <mark>`!=`</mark> <mark>`address(0))`</mark> <mark>`{`</mark>
<mark>18</mark> **<mark>`return`</mark>** <mark>`signer;`</mark>
<mark>19</mark> <mark>`}`</mark>
<mark>20</mark>
<mark>21</mark> **<mark>`return`</mark>** <mark>`address(0);`</mark>
<u><mark>22</mark></u> <u><mark>`}`</mark></u>


Gnosis Ltd ‑ Report by Côme du Crest 14


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Impact**


Waste of gas by recovering twice the signature in case `msg.sender` is not a module.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Membership.sol#L28)
[27dacf3/packages/evm/contracts/core/Membership.sol#L28](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Membership.sol#L28)


**Recommendation**


Get the signer and validate the signature is from a module once by inlining the logic of the modifier in
the function.


**Response**


The issue has been acknowledged.


Gnosis Ltd ‑ Report by Côme du Crest 15


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Info][Answered]** **`Membership._hasActiveMembership()`** **does not take into**
**account consumptions**


**Summary**


The function `Membership._hasActiveMembership()` returns whether a module has an active
membership for role key taking into account timestamps but not uses left. A module could have an ac‑
tive membership for a role key as seen from `Roles.isMember()` but fail to execute any transaction
due to insufficient uses left.


**Vulnerability Detail**


The function `_hasActiveMembership()` does not check for uses left:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`_hasActiveMembership(`</mark>
<mark>2</mark> <mark>`bytes32`</mark> <mark>`roleKey,`</mark>
<mark>3</mark> <mark>`address`</mark> <mark>`module`</mark>
<mark>4</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`view`</mark>** **<mark>`returns`</mark>** <mark>`(bool)`</mark> <mark>`{`</mark>
<mark>5</mark> **<mark>`if`</mark>** <mark>`(roleKey`</mark> <mark>`==`</mark> <mark>`0)`</mark> **<mark>`return`</mark>** **<mark>`false`</mark>** <mark>`;`</mark>
<mark>6</mark> <mark>`uint256`</mark> <mark>`membership`</mark> <mark>`=`</mark> <mark>`roles[roleKey].members[module];`</mark>
<mark>7</mark> **<mark>`if`</mark>** <mark>`(membership`</mark> <mark>`==`</mark> <mark>`0)`</mark> **<mark>`return`</mark>** **<mark>`false`</mark>** <mark>`;`</mark>
<mark>8</mark> **<mark>`if`</mark>** <mark>`(block.timestamp`</mark> <mark>`<`</mark> <mark>`uint64(membership`</mark> <mark>`>>`</mark> <mark>`192))`</mark> **<mark>`return`</mark>** **<mark>`false`</mark>** <mark>`;`</mark>
<mark>9</mark> **<mark>`if`</mark>** <mark>`(block.timestamp`</mark> <mark>`>`</mark> <mark>`uint64(membership`</mark> <mark>`>>`</mark> <mark>`128))`</mark> **<mark>`return`</mark>** **<mark>`false`</mark>** <mark>`;`</mark>
<mark>10</mark> **<mark>`return`</mark>** **<mark>`true`</mark>** <mark>`;`</mark>
<u><mark>11</mark></u> <u><mark>`}`</mark></u>


**Impact**


This could be intended behaviour.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Membership.sol#L74)
[27dacf3/packages/evm/contracts/core/Membership.sol#L74](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Membership.sol#L74)


**Response**


Memberships are removed when uses left reach 0 so it cannot be that a membership has an active
timestamp and no uses left.


Gnosis Ltd ‑ Report by Côme du Crest 16


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Info][Acknowledged] Targets with None clearance are not blocked**


**Summary**


The inline documentation of `Setup` seem to state that targets with clearance `None` are blocked but
implementation of `Authorization` falls back to using the selector to scope the config.


**Vulnerability Detail**


The inline documentation of `Setup` define `Clearance.None` as blocked target:


<u><mark>1</mark></u> _<mark>`/*`</mark>_
<mark>2</mark> _<mark>`*`</mark>_ _<mark>`Permission`</mark>_ _<mark>`Model`</mark>_
<mark>3</mark> _<mark>`*`</mark>_
<mark>4</mark> _<mark>`*`</mark>_ _<mark>`Role`</mark>_
<mark>5</mark> _<mark>`*`</mark>_ <mark>`│`</mark>
<mark>6</mark> _<mark>`*`</mark>_ <mark>`├─`</mark> _<mark>`members`</mark>_ <mark>`───────────────────────►`</mark> _<mark>`who`</mark>_ _<mark>`can`</mark>_ _<mark>`use`</mark>_ _<mark>`this`</mark>_ _<mark>`role`</mark>_
<mark>7</mark> _<mark>`*`</mark>_ <mark>`│`</mark>
<mark>8</mark> _<mark>`*`</mark>_ <mark>`├─`</mark> _<mark>`targets`</mark>_ _<mark>`(address`</mark>_ <mark>`→`</mark> _<mark>`Clearance)`</mark>_
<mark>9</mark> _<mark>`*`</mark>_ <mark>`││`</mark>
<mark>10</mark> _<mark>`*`</mark>_ <mark>`│├─`</mark> _<mark>`Clearance.None`</mark>_ <mark>`────────────►`</mark> _<mark>`target`</mark>_ _<mark>`blocked`</mark>_ _<mark>`(default)`</mark>_ _<mark>`//`</mark>_ _<mark>`@audit`</mark>_
```
      misleading
```

<mark>11</mark> _<mark>`*`</mark>_ _<mark>`...`</mark>_
<u><mark>12</mark></u> _<u><mark>`*/`</mark></u>_


The function that verifies the transaction can be executed uses the function selector when clearance
is `None` instead of blocking the call:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`_transaction(`</mark>
<mark>2</mark> <mark>`...`</mark>
<mark>3</mark> <mark>`)`</mark> **<mark>`private`</mark>** **<mark>`view`</mark>** **<mark>`returns`</mark>** <mark>`(Consumption[]`</mark> **<mark>`memory`</mark>** <mark>`)`</mark> <mark>`{`</mark>
<mark>4</mark> <mark>`...`</mark>
<mark>5</mark> <mark>`uint256`</mark> <mark>`scopeConfig;`</mark>
<mark>6</mark> **<mark>`if`</mark>** <mark>`(clearance`</mark> <mark>`!=`</mark> <mark>`Clearance.None)`</mark> <mark>`{`</mark>
<mark>7</mark> <mark>`...`</mark>
<mark>8</mark> <mark>`}`</mark>
<mark>9</mark>
<mark>10</mark> _<mark>`//`</mark>_ _<mark>`Global`</mark>_ _<mark>`entry`</mark>_
<mark>11</mark> **<mark>`if`</mark>** <mark>`(scopeConfig`</mark> <mark>`==`</mark> <mark>`0`</mark> <mark>`&&`</mark> <mark>`data.length`</mark> <mark>`!=`</mark> <mark>`0)`</mark> <mark>`{`</mark>
<mark>12</mark> <mark>`scopeConfig`</mark> <mark>`=`</mark> <mark>`role.scopeConfig[bytes32(bytes4(data))`</mark> <mark>`>>`</mark> <mark>`160];`</mark>
<mark>13</mark> <mark>`}`</mark>
<mark>14</mark>
<mark>15</mark> **<mark>`if`</mark>** <mark>`(scopeConfig`</mark> <mark>`==`</mark> <mark>`0)`</mark> <mark>`{`</mark>
<mark>16</mark> **<mark>`revert`</mark>** <mark>`TransactionNotAllowed(transaction.to,`</mark> <mark>`bytes4(data));`</mark>
<mark>17</mark> <mark>`}`</mark>
<mark>18</mark> <mark>`...`</mark>
<u><mark>19</mark></u> <u><mark>`}`</mark></u>


Gnosis Ltd ‑ Report by Côme du Crest 17


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Impact**


If an owner calls `Setup.revokeTarget()` to revoke a target which sets the clearance to `None`
expecting calls to be blocked, transactions could still be executed if the default config allows the se‑
lector.

This may be intended behaviour.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Setup.sol#L22)
[27dacf3/packages/evm/contracts/core/Setup.sol#L22](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Setup.sol#L22)

[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Authorization.sol#L91)
[27dacf3/packages/evm/contracts/core/Authorization.sol#L91](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/Authorization.sol#L91)


**Response**


The issue has been acknowledged.


Gnosis Ltd ‑ Report by Côme du Crest 18


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Info][Acknowledged]** **`ConditionEvaluator.evaluate()`** **misinterprets**
**placeholders**


**Summary**


Thefunction `ConditionEvaluator.evaluate()` doesalogicswitchonthevalueof `operator`
but interprets `EqualToAvatar` (that should not exist in this place of the code due to being replaced
with `EqualTo` by ConditionUnpacker) and `3`, `9`, `12` placeholders as `zipIterators` . It also inter‑
prets remaining operator placeholders as custom conditions.

Incorrectly encoded conditions with invalid operators will interpret the condition arbitrarily instead
of reverting / returning a violation which may cause confusion.


**Vulnerability Detail**


**Impact**


No expected impact.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/evaluate/ConditionEvaluator.sol)
[27dacf3/packages/evm/contracts/core/evaluate/ConditionEvaluator.sol](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/evaluate/ConditionEvaluator.sol)


**Recommendation**


Revert or return a violation when unexpected operator are used.


**Response**


The issue has been acknowledged.


Gnosis Ltd ‑ Report by Côme du Crest 19


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Info][Fixed] Misleading documentation of** **`Integrity._checkSlice()`**


**Summary**


The inline documenation of `Integrity._checkSlice()` states that the condition must have at
most 1 child and if it is structural it must be Static. The code enforces that there is exactly one child
and that is Static. I think the code makes more sense than the inline documentation.


**Vulnerability Detail**


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`_checkSlice(`</mark>
<mark>2</mark> <mark>`ConditionFlat[]`</mark> **<mark>`memory`</mark>** <mark>`conditions,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`index`</mark>
<mark>4</mark> <mark>`)`</mark> **<mark>`private`</mark>** **<mark>`pure`</mark>** <mark>`{`</mark>
<mark>5</mark> <mark>`ConditionFlat`</mark> **<mark>`memory`</mark>** <mark>`condition`</mark> <mark>`=`</mark> <mark>`conditions[index];`</mark>
<mark>6</mark> <mark>`...`</mark>
<mark>7</mark>
<mark>8</mark> <mark>`(uint256`</mark> <mark>`childStart,`</mark> <mark>`uint256`</mark> <mark>`childCount)`</mark> <mark>`=`</mark> <mark>`Topology.childBounds(`</mark>
<mark>9</mark> <mark>`conditions,`</mark>
<mark>10</mark> <mark>`index`</mark>
<mark>11</mark> <mark>`);`</mark>
<mark>12</mark> _<mark>`//`</mark>_ _<mark>`Children:`</mark>_ _<mark>`At`</mark>_ _<mark>`most`</mark>_ _<mark>`1`</mark>_ _<mark>`child`</mark>_ _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`cannot`</mark>_ _<mark>`be`</mark>_ _<mark>`0`</mark>_
<mark>13</mark> **<mark>`if`</mark>** <mark>`(childCount`</mark> <mark>`!=`</mark> <mark>`1)`</mark> <mark>`{`</mark>
<mark>14</mark> **<mark>`revert`</mark>** <mark>`IRolesError.UnsuitableChildCount(index);`</mark>
<mark>15</mark> <mark>`}`</mark>
<mark>16</mark>
<mark>17</mark> _<mark>`//`</mark>_ _<mark>`If`</mark>_ _<mark>`it`</mark>_ _<mark>`has`</mark>_ _<mark>`a`</mark>_ _<mark>`structural`</mark>_ _<mark>`child,`</mark>_ _<mark>`it`</mark>_ _<mark>`must`</mark>_ _<mark>`resolve`</mark>_ _<mark>`to`</mark>_ _<mark>`Static`</mark>_ _<mark>`//`</mark>_ _<mark>`@audit`</mark>_
```
          does not check structural
```

<mark>18</mark> **<mark>`if`</mark>** <mark>`(conditions[childStart].paramType`</mark> <mark>`!=`</mark> <mark>`Encoding.Static)`</mark> <mark>`{`</mark>
<mark>19</mark> **<mark>`revert`</mark>** <mark>`IRolesError.SliceChildNotStatic(index);`</mark>
<mark>20</mark> <mark>`}`</mark>
<u><mark>21</mark></u> <u><mark>`}`</mark></u>


**Impact**


Misleading documentation.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/serialize/Integrity.sol#L367)
[27dacf3/packages/evm/contracts/core/serialize/Integrity.sol#L367](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/serialize/Integrity.sol#L367)


Gnosis Ltd ‑ Report by Côme du Crest 20


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Recommendation**


Confirm code behaviour is intended and update documentation.


**Response**


Updated the inline documentation in commit `[0xe808a44](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/changes/e808a44f4f6a0c0f1b3f49a8cb83b09a38cc59fd)`


Gnosis Ltd ‑ Report by Côme du Crest 21


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Info][Fixed] Misleading documentation of** **`Integrity._checkPluck()`**


**Summary**


The inline documentation of `Integrity._checkPluck()` states the ParamType should be Static
/ EtherValue / Array while it also allows Dynamic / Tuple / AbiEncoded.


**Vulnerability Detail**


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`_checkPluck(`</mark>
<mark>2</mark> <mark>`ConditionFlat[]`</mark> **<mark>`memory`</mark>** <mark>`conditions,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`index`</mark>
<mark>4</mark> <mark>`)`</mark> **<mark>`private`</mark>** **<mark>`pure`</mark>** <mark>`{`</mark>
<mark>5</mark> <mark>`ConditionFlat`</mark> **<mark>`memory`</mark>** <mark>`condition`</mark> <mark>`=`</mark> <mark>`conditions[index];`</mark>
<mark>6</mark> <mark>`Encoding`</mark> <mark>`encoding`</mark> <mark>`=`</mark> <mark>`condition.paramType;`</mark>
<mark>7</mark> _<mark>`//`</mark>_ _<mark>`ParamType:`</mark>_ _<mark>`Static`</mark>_ _<mark>`/`</mark>_ _<mark>`EtherValue`</mark>_ _<mark>`/`</mark>_ _<mark>`Array`</mark>_ _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`can`</mark>_ _<mark>`be`</mark>_ _<mark>`Dynamic,`</mark>_
```
          Tuple, AbiEncoded
```

<mark>8</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.None)`</mark> <mark>`{`</mark>
<mark>9</mark> **<mark>`revert`</mark>** <mark>`IRolesError.UnsuitableParameterType(index);`</mark>
<mark>10</mark> <mark>`}`</mark>
<mark>11</mark> _<mark>`//`</mark>_ _<mark>`CompValue:`</mark>_ _<mark>`1`</mark>_ _<mark>`byte`</mark>_
<mark>12</mark> **<mark>`if`</mark>** <mark>`(`</mark>
<mark>13</mark> <mark>`condition.compValue.length`</mark> <mark>`!=`</mark> <mark>`1`</mark> <mark>`||`</mark>
<mark>14</mark> <mark>`uint8(condition.compValue[0])`</mark> <mark>`==`</mark> <mark>`255`</mark>
<mark>15</mark> <mark>`)`</mark> <mark>`{`</mark>
<mark>16</mark> **<mark>`revert`</mark>** <mark>`IRolesError.UnsuitableCompValue(index);`</mark>
<mark>17</mark> <mark>`}`</mark>
<u><mark>18</mark></u> <u><mark>`}`</mark></u>


**Impact**


Misleading documentation.


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/serialize/Integrity.sol#L401)
[27dacf3/packages/evm/contracts/core/serialize/Integrity.sol#L401](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/serialize/Integrity.sol#L401)


**Recommendation**


Confirm code behaviour is intended and update documentation.


Gnosis Ltd ‑ Report by Côme du Crest 22


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Response**


Updated the inline documentation in commit `[0xe808a44](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/changes/e808a44f4f6a0c0f1b3f49a8cb83b09a38cc59fd)`


Gnosis Ltd ‑ Report by Côme du Crest 23


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Info][Fixed] Topology.inlinedSize() reverts on non inlined element**


**Summary**


The function `Topology.inlinedSize()` documents that it would return 0 if input is not inlined
but it reverts in that case instead.

When the element is inlined and a tuple, the function loops through children to return the sum of
the size of its elements. There seem to be no reason for some children of the tuple to not be inlined
causing a revert.


**Vulnerability Detail**


<u><mark>1</mark></u> _<mark>`/**`</mark>_
<mark>2</mark> _<mark>`*`</mark>_ _<mark>`@notice`</mark>_ _<mark>`Computes`</mark>_ _<mark>`inlined`</mark>_ _<mark>`size`</mark>_ _<mark>`for`</mark>_ _<mark>`a`</mark>_ _<mark>`node`</mark>_ _<mark>`(0`</mark>_ _<mark>`if`</mark>_ _<mark>`not`</mark>_ _<mark>`inlined)`</mark>_ _<mark>`//`</mark>_ _<mark>`@audit`</mark>_
```
        not true
```

<mark>3</mark> _<mark>`*/`</mark>_
<mark>4</mark> **<mark>`function`</mark>** <mark>`inlinedSize(`</mark>
<mark>5</mark> <mark>`ConditionFlat[]`</mark> **<mark>`memory`</mark>** <mark>`conditions,`</mark>
<mark>6</mark> <mark>`uint256`</mark> <mark>`index`</mark>
<mark>7</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(uint256`</mark> <mark>`size)`</mark> <mark>`{`</mark>
<mark>8</mark> <mark>`assert(isInlined(conditions,`</mark> <mark>`index)`</mark> <mark>`==`</mark> **<mark>`true`</mark>** <mark>`);`</mark>
<mark>9</mark>
<mark>10</mark> <mark>`...`</mark>
<mark>11</mark> <mark>`Encoding`</mark> <mark>`encoding`</mark> <mark>`=`</mark> <mark>`conditions[index].paramType;`</mark>
<mark>12</mark>
<mark>13</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.Static)`</mark> <mark>`{`</mark>
<mark>14</mark> **<mark>`return`</mark>** <mark>`32;`</mark>
<mark>15</mark> <mark>`}`</mark>
<mark>16</mark>
<mark>17</mark> <mark>`...`</mark>
<mark>18</mark> <mark>`(uint256`</mark> <mark>`childStart,`</mark> <mark>`uint256`</mark> <mark>`childCount)`</mark> <mark>`=`</mark> <mark>`childBounds(`</mark>
<mark>19</mark> <mark>`conditions,`</mark>
<mark>20</mark> <mark>`index`</mark>
<mark>21</mark> <mark>`);`</mark>
<mark>22</mark>
<mark>23</mark> **<mark>`for`</mark>** <mark>`(uint256`</mark> <mark>`i;`</mark> <mark>`i`</mark> <mark>`<`</mark> <mark>`childCount;`</mark> <mark>`++i)`</mark> <mark>`{`</mark>
<mark>24</mark> <mark>`uint256`</mark> <mark>`childSize`</mark> <mark>`=`</mark> <mark>`inlinedSize(conditions,`</mark> <mark>`childStart`</mark> <mark>`+`</mark> <mark>`i);`</mark>
<mark>25</mark> <mark>`...`</mark>
<mark>26</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.None`</mark> <mark>`&&`</mark> <mark>`childSize`</mark> <mark>`>`</mark> <mark>`0)`</mark> **<mark>`return`</mark>** <mark>`childSize;`</mark>
<mark>27</mark> <mark>`size`</mark> <mark>`+=`</mark> <mark>`childSize;`</mark>
<mark>28</mark> <mark>`}`</mark>
<u><mark>29</mark></u> <u><mark>`}`</mark></u>


**Impact**


Function `inlinedSize()` may revert unexpectedly. It is used during packing of conditions so
should not have a high impact.


Gnosis Ltd ‑ Report by Côme du Crest 24


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/6a3a46862bd730d6a7817b5845b0d00](https://github.com/gnosisguild/zodiac-modifier-roles/blob/6a3a46862bd730d6a7817b5845b0d0002ebaf871/packages/evm/contracts/core/serialize/Topology.sol#L71)
[02ebaf871/packages/evm/contracts/core/serialize/Topology.sol#L71](https://github.com/gnosisguild/zodiac-modifier-roles/blob/6a3a46862bd730d6a7817b5845b0d0002ebaf871/packages/evm/contracts/core/serialize/Topology.sol#L71)


**Recommendation**


Ensure code behaviour is intended and update documentation


**Response**


`Topology.inlinedSize()` is only called when the whole topology of the conditions is inlined in
`ConditionPacker._packNodes()` .

Updated the inline documentation in commit `[0xe808a44](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/changes/e808a44f4f6a0c0f1b3f49a8cb83b09a38cc59fd)`


Gnosis Ltd ‑ Report by Côme du Crest 25


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Question][Answered]** **`ConditionEvaluator.__input()`** **value may unexpectedly**
**be a hash**


**Summary**


The function to get an input value from calldata `ConditionEvaluator.__input()` returns a
hash of part of the calldata in case the size e.g. determined by `AbiLocation.size(data,` `lo-`
`cation,` `condition)` is greater than 32. Otherwise it returns a value loaded from context or
location.

To my understanding, a condition might expect for example a fixed size ABI encoded value within a
certain allowance but receives a hash of encoded data longer than 32 bytes instead. The size of the
encoded data depends on the user provided calldata and not on the owner setting up the condition.


**Vulnerability Detail**


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`__input(`</mark>
<mark>2</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`location,`</mark>
<mark>4</mark> <mark>`Condition`</mark> **<mark>`memory`</mark>** <mark>`condition,`</mark>
<mark>5</mark> <mark>`Context`</mark> **<mark>`memory`</mark>** <mark>`context`</mark>
<mark>6</mark> <mark>`)`</mark> **<mark>`private`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(bytes32`</mark> <mark>`result,`</mark> <mark>`bool`</mark> <mark>`overflow)`</mark> <mark>`{`</mark>
<mark>7</mark> <mark>`...`</mark>
<mark>8</mark> _<mark>`//`</mark>_ _<mark>`Check`</mark>_ _<mark>`if`</mark>_ _<mark>`condition`</mark>_ _<mark>`has`</mark>_ _<mark>`size`</mark>_ _<mark>`set`</mark>_ _<mark>`(e.g.,`</mark>_ _<mark>`from`</mark>_ _<mark>`Slice),`</mark>_ _<mark>`otherwise`</mark>_ _<mark>`get`</mark>_
```
          from decoder
```

<mark>9</mark> <mark>`uint256`</mark> <mark>`size`</mark> <mark>`=`</mark> <mark>`condition.size`</mark> <mark>`!=`</mark> <mark>`0`</mark>
<mark>10</mark> <mark>`?`</mark> <mark>`condition.size`</mark>
<mark>11</mark> <mark>`:`</mark> <mark>`AbiLocation.size(data,`</mark> <mark>`location,`</mark> <mark>`condition);`</mark>
<mark>12</mark>
<mark>13</mark> <mark>`...`</mark>
<mark>14</mark>
<mark>15</mark> **<mark>`if`</mark>** <mark>`(size`</mark> <mark>`==`</mark> <mark>`32)`</mark> <mark>`{`</mark>
<mark>16</mark> **<mark>`assembly`</mark>** <mark>`{`</mark>
<mark>17</mark> <mark>`result`</mark> <mark>`:=`</mark> <mark>`calldataload(add(data.offset,`</mark> <mark>`location))`</mark>
<mark>18</mark> <mark>`}`</mark>
<mark>19</mark> **<mark>`return`</mark>** <mark>`(result,`</mark> **<mark>`false`</mark>** <mark>`);`</mark>
<mark>20</mark> <mark>`}`</mark>
<mark>21</mark>
<mark>22</mark> <mark>`...`</mark>
<mark>23</mark>
<mark>24</mark> _<mark>`//`</mark>_ _<mark>`size`</mark>_ _<mark>`>`</mark>_ _<mark>`32`</mark>_
<mark>25</mark> **<mark>`return`</mark>** <mark>`(keccak256(data[location:location`</mark> <mark>`+`</mark> <mark>`size]),`</mark> **<mark>`false`</mark>** <mark>`);`</mark>
<u><mark>26</mark></u> <u><mark>`}`</mark></u>


Gnosis Ltd ‑ Report by Côme du Crest 26


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Impact**


I am unsure this can occur in practice that a condition expects a fixed size ABI encoded data to
decode it as `__input()` and pass with an hash instead. This functions is used for operators
EqualTo, GreaterThan, LessThan, SignedIntGreaterThan, SignedIntLessThan, WithinAllowance or
within `_pluck()` .


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/evaluate/ConditionEvaluator.sol#L570)
[27dacf3/packages/evm/contracts/core/evaluate/ConditionEvaluator.sol#L570](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/core/evaluate/ConditionEvaluator.sol#L570)


**Response**


It has been discussed wether the data should be always hashed to have a consistent behaviour.


`__input()` is a shared utility. Operator comparisons like Gt, Lt, and signed variants require the
rawvalue, sohashingwouldbreakthem. IntegrityconstrainsthosecallerstoStaticorEtherValue,
so they are structurally excluded from the hash branch.


EqualTo is the only operator that can reach either branch (hash non hash). There yes we are
hashing only when larger than 32. This is the only case where both behaviors exist we could
perhaps adjust behavior.


Gnosis Ltd ‑ Report by Côme du Crest 27


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Question][Answered] Adding 32 bytes to start location**


**Summary**


The function `BitmaskChecker.check()` that applies a bitmask to compare calldata bytes to ex‑
pected values adds 32 bytes to the starting point of the comparison in case it is not inlined. I do not
understand the reason.

`ConditionEvaluator.evaluate()` also adds 32 bytes to the location for Operator.Matches if
encoding is AbiEncoded, which may be related.


**Vulnerability Detail**


<u><mark>1</mark></u> **<mark>`library`</mark>** <mark>`BitmaskChecker`</mark> <mark>`{`</mark>
<mark>2</mark> **<mark>`function`</mark>** <mark>`check(`</mark>
<mark>3</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>4</mark> <mark>`uint256`</mark> <mark>`location,`</mark>
<mark>5</mark> <mark>`bytes`</mark> **<mark>`memory`</mark>** <mark>`compValue,`</mark>
<mark>6</mark> <mark>`bool`</mark> <mark>`inlined`</mark>
<mark>7</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(Status)`</mark> <mark>`{`</mark>
<mark>8</mark> <mark>`uint256`</mark> <mark>`shift`</mark> <mark>`=`</mark> <mark>`uint16(bytes2(compValue));`</mark>
<mark>9</mark> <mark>`uint256`</mark> <mark>`length`</mark> <mark>`=`</mark> <mark>`(compValue.length`</mark> <mark>`-`</mark> <mark>`2)`</mark> <mark>`/`</mark> <mark>`2;`</mark>
<mark>10</mark>
<mark>11</mark> <mark>`uint256`</mark> <mark>`start`</mark> <mark>`=`</mark> <mark>`location`</mark> <mark>`+`</mark> <mark>`(inlined`</mark> <mark>`?`</mark> <mark>`0`</mark> <mark>`:`</mark> <mark>`32);`</mark> _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`idk`</mark>_ _<mark>`why`</mark>_ _<mark>`we`</mark>_ _<mark>`add`</mark>_
```
          32
```

<mark>12</mark> <mark>`uint256`</mark> <mark>`end`</mark> <mark>`=`</mark> <mark>`data.length;`</mark>
<mark>13</mark>
<mark>14</mark> <mark>`...`</mark>
<mark>15</mark> <mark>`}`</mark>
<u><mark>16</mark></u> <u><mark>`}`</mark></u>


<u><mark>1</mark></u> **<mark>`library`</mark>** <mark>`ConditionEvaluator`</mark> <mark>`{`</mark>
<mark>2</mark> **<mark>`function`</mark>** <mark>`evaluate(`</mark>
<mark>3</mark> <mark>`...`</mark>
<mark>4</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`view`</mark>** **<mark>`returns`</mark>** <mark>`(Result`</mark> **<mark>`memory`</mark>** <mark>`)`</mark> <mark>`{`</mark>
<mark>5</mark> <mark>`Operator`</mark> <mark>`operator`</mark> <mark>`=`</mark> <mark>`condition.operator;`</mark>
<mark>6</mark>
<mark>7</mark> **<mark>`if`</mark>** <mark>`(operator`</mark> <mark>`<`</mark> <mark>`Operator.EqualTo)`</mark> <mark>`{`</mark>
<mark>8</mark> **<mark>`if`</mark>** <mark>`(operator`</mark> <mark>`==`</mark> <mark>`Operator.Pass)`</mark> <mark>`{`</mark>
<mark>9</mark> <mark>`...`</mark>
<mark>10</mark> <mark>`}`</mark> **<mark>`else`</mark>** **<mark>`if`</mark>** <mark>`(operator`</mark> <mark>`==`</mark> <mark>`Operator.Matches)`</mark> <mark>`{`</mark>
<mark>11</mark> <mark>`location`</mark> <mark>`=`</mark> <mark>`location`</mark> <mark>`>`</mark> <mark>`0`</mark> <mark>`&&`</mark>
<mark>12</mark> <mark>`condition.encoding`</mark> <mark>`==`</mark> <mark>`Encoding.AbiEncoded`</mark>
<mark>13</mark> <mark>`?`</mark> <mark>`location`</mark> <mark>`+`</mark> <mark>`32`</mark> _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`idk`</mark>_
<mark>14</mark> <mark>`:`</mark> <mark>`location;`</mark>
<mark>15</mark> **<mark>`return`</mark>**
<mark>16</mark> <mark>`_matches(data,`</mark> <mark>`location,`</mark> <mark>`condition,`</mark> <mark>`consumptions,`</mark> <mark>`context);`</mark>
<mark>17</mark> <mark>`}`</mark>
<mark>18</mark> <mark>`...`</mark>
<mark>19</mark> <mark>`}`</mark>


<u>Gnosis Ltd ‑ Report by Côme du Crest</u> <u>28</u>


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<mark>20</mark> <mark>`}`</mark>
<u><mark>21</mark></u> <u><mark>`}`</mark></u>


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/contracts‑v3/packages/evm/contracts/](https://github.com/gnosisguild/zodiac-modifier-roles/blob/contracts-v3/packages/evm/contracts/core/evaluate/BitmaskChecker.sol)
[core/evaluate/BitmaskChecker.sol](https://github.com/gnosisguild/zodiac-modifier-roles/blob/contracts-v3/packages/evm/contracts/core/evaluate/BitmaskChecker.sol)


**Response**


Dynamic types in the code are really just bytes and strings. Dynamic structs will be encoded as tuple.
Static‑size array are encoded as tuples and dynamic‑size array as Arrays. In which case the first word
of dynamic types is always the length of the encoded element.

Bitmask only applies to static and dynamic as defined above (not dynamic structs, i.e. buffers).

A new commit `[0xa28ac04](https://github.com/gnosisguild/zodiac-modifier-roles/pull/393/changes/a28ac04242b9cf56e8353cf8fa88cb26d9d346ed)` has been added to tighten the boundary checks in `BitmaskChecker`


Gnosis Ltd ‑ Report by Côme du Crest 29


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Question][Answered] AbiLocation improper use of dynamic elements**


**Summary**


The library `AbiLocation` documents and behaves as if the first word of encoded dynamic elements
is the size of the element which is not the case for structs containing dynamic elements such as
bytes.


**Vulnerability Detail**


The function `size()` that computes the size of an ABI encoded element at location in data assumes
the first word is the size of the element:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`size(`</mark>
<mark>2</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`location,`</mark>
<mark>4</mark> <mark>`Condition`</mark> **<mark>`memory`</mark>** <mark>`condition`</mark>
<mark>5</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(uint256`</mark> <mark>`result)`</mark> <mark>`{`</mark>
<mark>6</mark> _<mark>`//`</mark>_ _<mark>`Every`</mark>_ _<mark>`ABI-encoded`</mark>_ _<mark>`element`</mark>_ _<mark>`occupies`</mark>_ _<mark>`at`</mark>_ _<mark>`least`</mark>_ _<mark>`one`</mark>_ _<mark>`word.`</mark>_
<mark>7</mark> **<mark>`if`</mark>** <mark>`(location`</mark> <mark>`+`</mark> <mark>`32`</mark> <mark>`>`</mark> <mark>`data.length)`</mark> **<mark>`return`</mark>** <mark>`data.length`</mark> <mark>`+`</mark> <mark>`1;`</mark>
<mark>8</mark>
<mark>9</mark> <mark>`Encoding`</mark> <mark>`encoding`</mark> <mark>`=`</mark> <mark>`condition.encoding;`</mark>
<mark>10</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.Static)`</mark> <mark>`{`</mark>
<mark>11</mark> **<mark>`return`</mark>** <mark>`32;`</mark>
<mark>12</mark> <mark>`}`</mark>
<mark>13</mark>
<mark>14</mark> _<mark>`/*`</mark>_
<mark>15</mark> _<mark>`*`</mark>_ _<mark>`Always`</mark>_ _<mark>`preload`</mark>_ _<mark>`the`</mark>_ _<mark>`first`</mark>_ _<mark>`word`</mark>_ _<mark>`-`</mark>_ _<mark>`its`</mark>_ _<mark>`meaning`</mark>_ _<mark>`depends`</mark>_ _<mark>`on`</mark>_ _<mark>`encoding:`</mark>_
<mark>16</mark> _<mark>`*`</mark>_ _<mark>`-`</mark>_ _<mark>`Dynamic:`</mark>_ _<mark>`byte`</mark>_ _<mark>`length`</mark>_ _<mark>`of`</mark>_ _<mark>`content`</mark>_ _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`not`</mark>_ _<mark>`true`</mark>_ _<mark>`for`</mark>_ _<mark>`dynamic`</mark>_
```
          structs
```

<mark>17</mark> _<mark>`*`</mark>_ _<mark>`-`</mark>_ _<mark>`Array:`</mark>_ _<mark>`element`</mark>_ _<mark>`count`</mark>_
<mark>18</mark> _<mark>`*/`</mark>_
<mark>19</mark> <mark>`uint256`</mark> <mark>`word;`</mark>
<mark>20</mark> **<mark>`assembly`</mark>** <mark>`{`</mark>
<mark>21</mark> <mark>`word`</mark> <mark>`:=`</mark> <mark>`calldataload(add(data.offset,`</mark> <mark>`location))`</mark>
<mark>22</mark> <mark>`}`</mark>
<mark>23</mark>
<mark>24</mark> <mark>`...`</mark>
<mark>25</mark>
<mark>26</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.Dynamic`</mark> <mark>`||`</mark> <mark>`encoding`</mark> <mark>`==`</mark> <mark>`Encoding.AbiEncoded)`</mark> <mark>`{`</mark>
<mark>27</mark> _<mark>`//`</mark>_ _<mark>`Dynamic`</mark>_ _<mark>`types:`</mark>_ _<mark>`length`</mark>_ _<mark>`prefix`</mark>_ _<mark>`+`</mark>_ _<mark>`padded`</mark>_ _<mark>`content`</mark>_ _<mark>`(ceil32)`</mark>_
<mark>28</mark> **<mark>`return`</mark>** <mark>`32`</mark> <mark>`+`</mark> <mark>`((word`</mark> <mark>`+`</mark> <mark>`31)`</mark> <mark>`&`</mark> <mark>`~uint256(31));`</mark>
<mark>29</mark> <mark>`}`</mark>
<u><mark>30</mark></u> <u><mark>`}`</mark></u>


Suppose a struct and function defined as:


<u><mark>1</mark></u> **<mark>`struct`</mark>** <mark>`myStruct`</mark> <mark>`{`</mark>
<mark>2</mark> <mark>`uint256`</mark> <mark>`x,`</mark>
<mark>3</mark> <mark>`bytes`</mark> <mark>`y,`</mark>


<u>Gnosis Ltd ‑ Report by Côme du Crest</u> <u>30</u>


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<mark>4</mark> <mark>`uint256`</mark> <mark>`z`</mark>
<mark>5</mark> <mark>`}`</mark>
<mark>6</mark>
<u><mark>7</mark></u> **<u><mark>`function`</mark></u>** <u><mark>`test(uint256`</mark></u> <u><mark>`a,`</mark></u> <u><mark>`myStruct`</mark></u> <u><mark>`b);`</mark></u>


A call to `test(123456,` `[1111,"0x1234",2222])` will have the following encoding:


<u><mark>1</mark></u> <mark>`89202f61`</mark> _<mark>`//`</mark>_ _<mark>`selector`</mark>_
<mark>2</mark> <mark>`000000000000000000000000000000000000000000000000000000000001e240`</mark> _<mark>`//`</mark>_ _<mark>`123456`</mark>_
<mark>3</mark> <mark>`0000000000000000000000000000000000000000000000000000000000000040`</mark> _<mark>`//`</mark>_ _<mark>`where`</mark>_ _<mark>`to`</mark>_
```
     find the struct relative to start of encoded data
```

<mark>4</mark> <mark>`0000000000000000000000000000000000000000000000000000000000000457`</mark> _<mark>`//`</mark>_ _<mark>`1111`</mark>_
<mark>5</mark> <mark>`0000000000000000000000000000000000000000000000000000000000000060`</mark> _<mark>`//`</mark>_ _<mark>`where`</mark>_ _<mark>`to`</mark>_
```
     find "0x1234" relative to start of struct
```

<mark>6</mark> <mark>`00000000000000000000000000000000000000000000000000000000000008ae`</mark> _<mark>`//`</mark>_ _<mark>`2222`</mark>_
<mark>7</mark> <mark>`0000000000000000000000000000000000000000000000000000000000000002`</mark> _<mark>`//`</mark>_ _<mark>`length`</mark>_ _<mark>`of`</mark>_
```
     "0x1234"
```

<u><mark>8</mark></u> <u><mark>`1234000000000000000000000000000000000000000000000000000000000000`</mark></u> _<u><mark>`//`</mark></u>_ _<u><mark>`"0x1234"`</mark></u>_


The first word of the struct at position `0x40` is not the length of the struct but the first element of the
struct.


**Impact**


No idea, maybe it is expected that the encoding is different.

This also impacts the `_tailLocation()` function that could point at anything since it is used with
the first word of dynamic elements:


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`_tailLocation(`</mark>
<mark>2</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`location,`</mark>
<mark>4</mark> <mark>`uint256`</mark> <mark>`headOffset`</mark>
<mark>5</mark> <mark>`)`</mark> **<mark>`private`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(uint256)`</mark> <mark>`{`</mark>
<mark>6</mark> <mark>`...`</mark>
<mark>7</mark>
<mark>8</mark> <mark>`uint256`</mark> <mark>`tailOffset;`</mark>
<mark>9</mark> **<mark>`assembly`</mark>** <mark>`{`</mark>
<mark>10</mark> <mark>`tailOffset`</mark> <mark>`:=`</mark> <mark>`calldataload(`</mark>
<mark>11</mark> <mark>`add(data.offset,`</mark> <mark>`add(location,`</mark> <mark>`headOffset))`</mark> _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`can`</mark>_
```
               point at anything
```

<mark>12</mark> <mark>`)`</mark>
<mark>13</mark> <mark>`}`</mark>
<mark>14</mark>
<mark>15</mark> <mark>`...`</mark>
<u><mark>16</mark></u> <u><mark>`}`</mark></u>


Gnosis Ltd ‑ Report by Côme du Crest 31


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**Code Snippets**


[https://github.com/gnosisguild/zodiac‑modifier‑roles/blob/3c6f49d92128db20794774974f15b6c3b](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/common/AbiLocation.sol#L101)
[27dacf3/packages/evm/contracts/common/AbiLocation.sol#L101](https://github.com/gnosisguild/zodiac-modifier-roles/blob/3c6f49d92128db20794774974f15b6c3b27dacf3/packages/evm/contracts/common/AbiLocation.sol#L101)


**Response**


Dynamic structs are encoded as tuples and not `AbiEncoded` .


Gnosis Ltd ‑ Report by Côme du Crest 32


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


**[Question][Answered] AbiLocation when encoding is None takes first element**


**Summary**


I am sure it makes sense but I cannot figure out why AbiLocation.size() only takes the size of the first
valid children and ignores invalid values.


**Vulnerability Detail**


<u><mark>1</mark></u> **<mark>`function`</mark>** <mark>`size(`</mark>
<mark>2</mark> <mark>`bytes`</mark> **<mark>`calldata`</mark>** <mark>`data,`</mark>
<mark>3</mark> <mark>`uint256`</mark> <mark>`location,`</mark>
<mark>4</mark> <mark>`Condition`</mark> **<mark>`memory`</mark>** <mark>`condition`</mark>
<mark>5</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(uint256`</mark> <mark>`result)`</mark> <mark>`{`</mark>
<mark>6</mark> <mark>`...`</mark>
<mark>7</mark>
<mark>8</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.None)`</mark> <mark>`{`</mark>
<mark>9</mark> _<mark>`/*`</mark>_
<mark>10</mark> _<mark>`*`</mark>_ _<mark>`Logical`</mark>_ _<mark>`nodes`</mark>_ _<mark>`(And/Or)`</mark>_ _<mark>`are`</mark>_ _<mark>`transparent.`</mark>_ _<mark>`We`</mark>_ _<mark>`delegate`</mark>_ _<mark>`the`</mark>_ _<mark>`size`</mark>_
<mark>11</mark> _<mark>`*`</mark>_ _<mark>`calculation`</mark>_ _<mark>`to`</mark>_ _<mark>`the`</mark>_ _<mark>`first`</mark>_ _<mark>`valid`</mark>_ _<mark>`(non-empty,`</mark>_ _<mark>`non-overflowing)`</mark>_
<mark>12</mark> _<mark>`*`</mark>_ _<mark>`child`</mark>_ _<mark>`subtree.`</mark>_
<mark>13</mark> _<mark>`*`</mark>_
<mark>14</mark> _<mark>`*`</mark>_ _<mark>`This`</mark>_ _<mark>`works`</mark>_ _<mark>`for`</mark>_ _<mark>`both:`</mark>_
<mark>15</mark> _<mark>`*`</mark>_ _<mark>`-`</mark>_ _<mark>`Non-Variant:`</mark>_ _<mark>`All`</mark>_ _<mark>`children`</mark>_ _<mark>`share`</mark>_ _<mark>`the`</mark>_ _<mark>`same`</mark>_ _<mark>`type`</mark>_ _<mark>`tree.`</mark>_
<mark>16</mark> _<mark>`*`</mark>_ _<mark>`-`</mark>_ _<mark>`Variant:`</mark>_ _<mark>`Children`</mark>_ _<mark>`have`</mark>_ _<mark>`different`</mark>_ _<mark>`types,`</mark>_ _<mark>`but`</mark>_ _<mark>`variants`</mark>_ _<mark>`are`</mark>_
<mark>17</mark> _<mark>`*`</mark>_ _<mark>`always`</mark>_ _<mark>`Dynamic-encoded,`</mark>_ _<mark>`so`</mark>_ _<mark>`size`</mark>_ _<mark>`is`</mark>_ _<mark>`deterministic.`</mark>_
<mark>18</mark> _<mark>`*/`</mark>_
<mark>19</mark> **<mark>`for`</mark>** <mark>`(uint256`</mark> <mark>`i;`</mark> <mark>`i`</mark> <mark>`<`</mark> <mark>`childCount;`</mark> <mark>`++i)`</mark> <mark>`{`</mark> _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`idk`</mark>_ _<mark>`why`</mark>_ _<mark>`we`</mark>_ _<mark>`get`</mark>_
```
            the size of the first valid element
```

<mark>20</mark> <mark>`result`</mark> <mark>`=`</mark> <mark>`size(data,`</mark> <mark>`location,`</mark> <mark>`condition.children[i]);`</mark>
<mark>21</mark> **<mark>`if`</mark>** <mark>`(result`</mark> <mark>`>`</mark> <mark>`0`</mark> <mark>`&&`</mark> <mark>`result`</mark> <mark>`<=`</mark> <mark>`data.length)`</mark> **<mark>`return`</mark>** <mark>`result;`</mark>
<mark>22</mark> <mark>`}`</mark> _<mark>`//`</mark>_ _<mark>`@audit`</mark>_ _<mark>`ignores`</mark>_ _<mark>`subsequent`</mark>_ _<mark>`overflows`</mark>_
<mark>23</mark> **<mark>`return`</mark>** <mark>`data.length`</mark> <mark>`+`</mark> <mark>`1;`</mark>
<mark>24</mark> <mark>`}`</mark>
<mark>25</mark> <mark>`...`</mark>
<u><mark>26</mark></u> <u><mark>`}`</mark></u>


The logic is similar in `Topology.inlinedSize()` :


<u><mark>1</mark></u> **<mark>`library`</mark>** <mark>`Topology`</mark> <mark>`{`</mark>
<mark>2</mark> **<mark>`function`</mark>** <mark>`inlinedSize(`</mark>
<mark>3</mark> <mark>`ConditionFlat[]`</mark> **<mark>`memory`</mark>** <mark>`conditions,`</mark>
<mark>4</mark> <mark>`uint256`</mark> <mark>`index`</mark>
<mark>5</mark> <mark>`)`</mark> **<mark>`internal`</mark>** **<mark>`pure`</mark>** **<mark>`returns`</mark>** <mark>`(uint256`</mark> <mark>`size)`</mark> <mark>`{`</mark>
<mark>6</mark> <mark>`...`</mark>
<mark>7</mark>
<mark>8</mark> **<mark>`for`</mark>** <mark>`(uint256`</mark> <mark>`i;`</mark> <mark>`i`</mark> <mark>`<`</mark> <mark>`childCount;`</mark> <mark>`++i)`</mark> <mark>`{`</mark>
<mark>9</mark> <mark>`uint256`</mark> <mark>`childSize`</mark> <mark>`=`</mark> <mark>`inlinedSize(conditions,`</mark> <mark>`childStart`</mark> <mark>`+`</mark> <mark>`i);`</mark>
<mark>10</mark> _<mark>`/*`</mark>_
<mark>11</mark> _<mark>`*`</mark>_ _<mark>`None`</mark>_ _<mark>`nodes`</mark>_ _<mark>`are`</mark>_ _<mark>`transparent`</mark>_ _<mark>`wrappers`</mark>_ _<mark>`(And/Or`</mark>_ _<mark>`or`</mark>_ _<mark>`non-structural).`</mark>_
<mark>12</mark> _<mark>`*`</mark>_ _<mark>`Since`</mark>_ _<mark>`inlined`</mark>_ _<mark>`nodes`</mark>_ _<mark>`can't`</mark>_ _<mark>`have`</mark>_ _<mark>`variants,`</mark>_ _<mark>`all`</mark>_ _<mark>`structural`</mark>_ _<mark>`children`</mark>_


<u>Gnosis Ltd ‑ Report by Côme du Crest</u> <u>33</u>


<u>Zodiac V3 Audit</u> <u>2026‑08‑06</u>


<mark>13</mark> _<mark>`*`</mark>_ _<mark>`share`</mark>_ _<mark>`the`</mark>_ _<mark>`same`</mark>_ _<mark>`size.`</mark>_ _<mark>`Return`</mark>_ _<mark>`on`</mark>_ _<mark>`first`</mark>_ _<mark>`non-zero`</mark>_ _<mark>`(structural)`</mark>_ _<mark>`child`</mark>_
```
             .
```

<mark>14</mark> _<mark>`*/`</mark>_
<mark>15</mark> **<mark>`if`</mark>** <mark>`(encoding`</mark> <mark>`==`</mark> <mark>`Encoding.None`</mark> <mark>`&&`</mark> <mark>`childSize`</mark> <mark>`>`</mark> <mark>`0)`</mark> **<mark>`return`</mark>** <mark>`childSize;`</mark>
<mark>16</mark> <mark>`size`</mark> <mark>`+=`</mark> <mark>`childSize;`</mark>
<mark>17</mark> <mark>`}`</mark>
<u><mark>18</mark></u> <u><mark>`}`</mark></u>


**Response**


None with structural children are And/Or. For these, elements are either a tree of stuff that matches
(everything is the same) as verified by `Integrity._validateVariantTypes()`, or they are
stored within a bytes which all use 32 bytes length.


Gnosis Ltd ‑ Report by Côme du Crest 34


