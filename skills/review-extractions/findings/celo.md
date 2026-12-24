# Extraction review findings: celo

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · fixed

- Report: `verilog-staked-celo-prs-72-120-2023` ([Verilog - Staked Celo PRs 72-120.md](<../../../celo/reports/Verilog - Staked Celo PRs 72-120.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `celo-org/staked-celo` · `contracts/Account.sol, contracts/DefaultStrategy.sol, contracts/RebasedStakedCelo.sol, contracts/Vote.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The entry records only the head commits of the nine reviewed pull requests; the latest revision of these files is e129acd8d1efb9434dfdaeb667ad28ecc6eeabf3 (PR #88), and 5aba3e309cbf94334036e0be928264251c8316e3 (PR #120) for Vote.sol. Commit 51ce968ed1c22031dd3080f6171ebd7176720960 is not recorded for any path.
- Report says: The header table names 51ce968 as the final commit of the engagement, and all six findings, located in these four files, are marked resolved in PR #122 or PR #119, both of which are contained in that commit. The blob of each of the four files at 51ce968 differs from every recorded revision, and in code, not only comments (indexed events, removed error, new functions). Caveat: 51ce968 is dated 2023-05-17, after the report date of 2023-03-27, and also contains PRs #126, #127, #133 and #135, which are not in the report's PR list; the report does not say what 'Final' covers. contracts/GroupHealth.sol also differs at that commit, but the report names it only in the project summary, so it is left out.
- Quote:
  > | Commit Hash | First: [655c4bb](https://github.com/celo-org/staked-celo/tree/655c4bb5bd3a98d28d4ffe345b579a9ec25daa1b); <br/> Final: [51ce968](https://github.com/celo-org/staked-celo/tree/51ce968ed1c22031dd3080f6171ebd7176720960); |
- Proposed change: In scopes[celo-org/staked-celo].paths, append to versions[] of contracts/Account.sol, contracts/DefaultStrategy.sol, contracts/RebasedStakedCelo.sol and contracts/Vote.sol a last version {revision: {kind: "commit", commit: "51ce968ed1c22031dd3080f6171ebd7176720960", timestamp: "2023-05-17T14:22:58Z", url: "https://github.com/celo-org/staked-celo/commit/51ce968ed1c22031dd3080f6171ebd7176720960"}, status: "partially_audited_without_major_findings"}.

## F-002 · fixed

- Report: `oz-celo-contracts-mainnet-releases-1-3` ([OpenZeppelin - Celo Contracts Mainnet and Releases 1-3.md](<../../../celo/reports/OpenZeppelin - Celo Contracts Mainnet and Releases 1-3.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `celo-org/celo-monorepo` · `packages/protocol/contracts/governance/Governance.sol, packages/protocol/contracts/governance/Validators.sol, packages/protocol/contracts/governance/Election.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: The phase 1 findings H01 (Governance.sol) and H03 (Validators.sol, Election.sol) are carried on the 7be2260 version and on the fix-PR versions up to spring 2020, then dropped: every version from b2f0a58 onward is partially_audited_without_major_findings, and so is Election.sol at c88a69f, which sits between versions that do carry H03.
- Report says: Phase 1 marks both findings 'Not Fixed' (cLabs calls the behaviour intended), and no later phase reports them fixed. The blamed code is still present in the later recorded revisions: Governance.sol `setApprover ... onlyOwner` and `require(proposal.isApproved(), "Proposal not approved")` at b2f0a58 and 64e618b; Validators.sol `reorderMember` and `members.headN(n)` in `getTopGroupValidators` at b2f0a58 and 64e618b; Election.sol `electValidatorSigners` calling `getValidators().getTopGroupValidators(` at c88a69f, b2f0a58 and da72e7e. The intermediate revisions were not read one by one.
- Quote:
  > ****Update:*** Not Fixed. cLabs’ statement for this issue:*
- Proposed change: In scopes[celo-org/celo-monorepo].paths: (1) packages/protocol/contracts/governance/Governance.sol, versions b2f0a58, ce93c3f, da72e7e, 6b5143a, 64e618b: status partially_audited_without_major_findings -> partially_audited_with_major_findings, add major_finding_ids ["H01"]. (2) packages/protocol/contracts/governance/Validators.sol, versions b2f0a58, 9b22e59, 0ccb483, ce93c3f, da72e7e, 6b5143a, 585ee97, 64e618b: same status change, add major_finding_ids ["H03"]. (3) packages/protocol/contracts/governance/Election.sol, versions c88a69f, b2f0a58, 69afcba, 9270c70, ce93c3f, da72e7e: same status change, add major_finding_ids ["H03"]. For consistency the directory packages/protocol/contracts at db2e561 would then read major_finding_ids ["H01", "H03"] instead of ["H01"].

## F-003 · fixed

- Report: `hexens-clabs-core-contracts-2023-07-14` ([Hexens - cLabs Core Contracts v15.md](<../../../celo/reports/Hexens - cLabs Core Contracts v15.md>))
- Type: `major_findings` (a different set of major_finding_ids)
- Where: `celo-org/celo-monorepo` · `packages/protocol/contracts/governance/Governance.sol, packages/protocol/contracts/governance/LockedGold.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: At commit d23a0805c50aed116451020a3cb2edf8be816d25 (final head of PR #10325) Governance.sol is partially_audited_with_major_findings with CLAB-8 and CLAB-19, and LockedGold.sol is partially_audited_with_major_findings with CLAB-6, CLAB-9, CLAB-21 and CLAB-23.
- Report says: Each of these six findings (Weaknesses section, PATH: PR #10325) carries STATUS: fixed, and the executive summary says all issues were fixed or acknowledged and validated. The report names no vulnerable commit for PR #10325; the recorded commit is the PR's final head of 2023-08-04, which comes after the PR's commits 'Audit critical fixes' (6e3f405ae4, 2023-07-11) and 'Auditor comments' (9dfbacb86f, 2023-07-23). I read both files at d23a0805 and the fixes the report describes are in place: _removeVotesWhenRevokingDelegatedVotes calls proposal.updateVote (CLAB-8); upvote takes its weight from getAccountTotalLockedGold, not delegated voting power (CLAB-19); getDelegatorDelegateeExpectedAndRealAmount reads delegatorInfo[delegator] (CLAB-6); revokeDelegatedGovernanceVotes uses checked subtract/sub (CLAB-9); the delegatee-removal conditional is gone from revokeFromDelegatedWhenUnlocking (CLAB-21); revokeDelegatedGovernanceVotes removes the delegatee on percentage == 0, not amount (CLAB-23). So the remediated revision is recorded as the vulnerable one.
- Quote:
  > SEVERITY: Critical** PATH: PR #10325 LockedGold.sol:getDelegatorDelegateeExpectedAndRealAmount: L580-598 REMEDIATION: line 588 in LockedGold.sol should be replaced with: DelegatedInfo storage currentDelegateeInfo = delegatorInfo[delegatorAccount] STATUS: fixed
- Proposed change: In scopes[celo-org/celo-monorepo].paths, for packages/protocol/contracts/governance/Governance.sol and packages/protocol/contracts/governance/LockedGold.sol, version with commit d23a0805c50aed116451020a3cb2edf8be816d25: change status from partially_audited_with_major_findings to partially_audited_without_major_findings and remove major_finding_ids (['CLAB-8','CLAB-19'] and ['CLAB-6','CLAB-9','CLAB-21','CLAB-23'] respectively). The report identifies no vulnerable commit of PR #10325, so no version is added for them.
