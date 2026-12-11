# REPORT

### Security consultation for Lido

Prepared by: Composable Security

Test time period: 2026-11-18 - 2026-11-18

Report date: 2026-11-19

Version: 1.0

Visit: [composable-security.com](https://composable-security.com)


[composable-security.com](https://composable-security.com)

## **Contents**


**1. Security consultation summary (2026-11-18)** **2**

1.1 Subject of Consultation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2

1.2 Scope . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2

1.3 Issue . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2

1.4 Consultation Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3

1.5 Deployments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3

1.6 Disclaimer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4


1


[composable-security.com](https://composable-security.com)

## **1. Security consultation summary (2026-11-18)**

### **1.1. Subject of Consultation**


The **Composable Security** team was engaged by **Lido** to perform a focused security review

of changes introduced in Lido Oracle version **8.3.0**, including:


excluding builder deposits from the pending deposits that are not credited to the Lido

or staking vault validators.

### **1.2. Scope**


[The assessment focused on changes introduced in version](https://github.com/lidofinance/lido-oracle/compare/8.2.0...7d772da0c5a05c284490a5e0962ae40b38d768ed) **8.3.0** .


**GitHub repository:**

[https://github.com/lidofinance/lido-oracle](https://github.com/lidofinance/lido-oracle)

**CommitID:** 7d772da0c5a05c284490a5e0962ae40b38d768ed

### **1.3. Issue**


The `_get_total_pending_amount_by_pubkey` function from `StakingVaultsService` sums ev
ery pending deposit for a pubkey without checking its withdrawal credentials.


The `_calculate_vault_total_value` function adds that sum for an eligible vault validator,

including a slashed validator that has exited.


The Gloas fork logic permits builder registration with the same pubkey. Its migration removes

valid builder-credential deposits from the pending queue. It credits a separate builder whose

execution address comes from the deposit credentials.


Before the fork, the builder-credential deposits are lost because they are credited to valdia
tors with unsupported withdrawal credentials. However, the slashed validator’s withdrawal

delay keeps these deposit queued across repeated reports. The slashing reserve uses the

validator’s past balance. It does not reserve the pending builder principal.


Therefore, the balance of the vault is overstated with pending deposits that are credited to

the builder on Gloas migration and the vault owner can use it as collateral to mint stETH.

#### **The Resolution**


The fix excluded builder pending deposits with builder withdrawal credentials (0xb0) from

pending deposits credited to Lido validators and staking vaults.


All pendings (include builder-credential ones) are still used to detect front-running attack on

initial deposit for Lido pubkeys.


2


[composable-security.com](https://composable-security.com)

### **1.4. Consultation Results**


The reviewed changes correctly fix the issue. Any pending deposit that would not be credited

to Lido validator or staking vault validator is excluded and does not overstate the balance.


There is a case where the balance can be understated. An external deposit with builder with
drawal credentials and pubkey of existing validator is excluded even though it would increase

the balance of Lido validator. However, this is accepted by Lido team because Lido protocol

does not make deposits with builder credentials so the deposit value is not taked from other

Lido component (it is an external deposit that will be credited with a delay).


Additionally, the calculation of negative rebase can be manipulated but in the safer direction

and cannot reach a situation when the rebase is lower than 0 (forcing a bunker mode).


The `old_pending` and `current_pending` might not include deposits that would end up in raw

rebase and `current_pending` can include pending deposits for new validatiors not known

at prev that would increase the value, decrease the injected capital and increase rebase.

However, that’s not an issue because the deposited ETH would end up on validators anyway.

### **1.5. Deployments**


After the consultation, the Dockerfile used to build an image was verified and it uses the

reviewed source code. The published image with the manifest digest


**sha256:6ccbbc5b815108fd7ddb9075845aace873744f216133768518a5446c83b30f0f**


corresponds to the commitID: **[7d772da0c5a05c284490a5e0962ae40b38d768ed](https://github.com/lidofinance/lido-oracle/tree/7d772da0c5a05c284490a5e0962ae40b38d768ed)** .


3


[composable-security.com](https://composable-security.com)

### **1.6. Disclaimer**


Security consultation **IS NOT A SECURITY WARRANTY** .


During the review, the Composable Security team makes every effort to detect any occurring

problems and help to address them. However, it is not allowed to treat the report as a se
curity certificate and assume that the project does not contain any vulnerabilities. Securing

applications is a multi-stage process.


**_Therefore, we encourage the implementation of security mechanisms at all stages of_**

**_development and maintenance._**


4


## Damian Rusinek
#### Smart Contracts Auditor @drdr zz [damian.rusinek@composable- security.com](mailto:damian.rusinek@composable- security.com)

## Paweł Kuryłowicz
#### Smart Contracts Auditor @wh01s7 [pawel.kurylowicz@composable- security.com](mailto:pawel.kurylowicz@composable- security.com)


