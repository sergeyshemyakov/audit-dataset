# Extraction review findings: taiko

Logged by the `review-extractions` skill. Nothing here has been applied to `audit-summary.json`.
After handling a finding, change `open` in its heading to `fixed` or `rejected`.

## F-001 · rejected

- Report: `halborn-taiko-alethia-pacaya-2025-03` ([2025_03-halborn-taiko-alethia-pacaya-upgrade-audit.md](<../../../taiko/reports/2025_03-halborn-taiko-alethia-pacaya-upgrade-audit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `taikoxyz/taiko-mono` · `packages/protocol/contracts/layer1/forced-inclusion/TaikoWrapper.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: TaikoWrapper.sol has a third version at commit cc06bfae84d8480af0a91e8bdf175b9ed9c52e31 (partially_audited_without_major_findings), after a1e4ed7 and 3e9cd73. cc06bfae is the head of PR 19013, a 'Merge branch main' commit.
- Report says: The report never names cc06bfae. For PR 19013 (remediation of 8.4, also in the Scope list of remediation commit IDs) it pins one specific PR commit, 3e9cd7333311b7eeaf726d8805480ae3df22cdc2, so the PR head must not be substituted. TaikoWrapper.sol differs in code between the two (blob 325db52f at 3e9cd73 vs c25c7a64 at cc06bfae: cc06bfae adds the InvalidTimeShift and InvalidSignalSlots checks and drops the loop over blocks). Caveat: the same blob c25c7a64 is also the file's content at a7cf79e127e9a8f1b792db5f77731d7ef744ea6b, the remediation commit of 8.5, a finding that says 'This is also true for TaikoWrapper.sol'; that commit does not change TaikoWrapper.sol itself.
- Quote:
  > https://github.com/taikoxyz/taiko-mono/pull/19013/commits/3e9cd7333311b7eeaf726d8805480ae3df22cdc2
- Proposed change: In scopes[taikoxyz/taiko-mono].paths["packages/protocol/contracts/layer1/forced-inclusion/TaikoWrapper.sol"].versions, remove the version with revision.commit cc06bfae84d8480af0a91e8bdf175b9ed9c52e31, leaving a1e4ed7f3cf72734d518e12ea6aa1df834ac469a and 3e9cd7333311b7eeaf726d8805480ae3df22cdc2. (If the 8.5 remediation is to be recorded for this file, the commit the report names for it is a7cf79e127e9a8f1b792db5f77731d7ef744ea6b, not cc06bfae.)

## F-002 · rejected

- Report: `openzeppelin-taiko-shasta-protocol-2026-01` ([2026_01-openzeppelin-taiko-shasta-protocol-audit.md](<../../../taiko/reports/2026_01-openzeppelin-taiko-shasta-protocol-audit.md>))
- Type: `revision` (a wrong, missing or extra revision of an EVM path)
- Where: `taikoxyz/taiko-mono` · `packages/protocol/contracts/layer1/core/iface/IInbox.sol`
- Logged: 2026-12-23 at dataset commit `c4cb2dfd47`
- Repo says: IInbox.sol has a single version, the audited commit 503445678a4bd875d761e56ba80a29a5b8e68d6e. The head of pull request #20927 (4ce354ddf0a517a5b8d5b704519163112cc568e8) is recorded for Inbox.sol, LibBondInstruction.sol and Anchor.sol, but not for IInbox.sol.
- Report says: The Critical finding "Problematic Conflict Resolution Design" locates the `TransitionConflictDetected` design in IInbox.sol through a code link (IInbox.sol#L213) and is marked resolved in pull request #20927. That pull request changes IInbox.sol; its blob at the PR head (cbce9fe4) differs in code, not only comments, from the blob at 5034456 (a0756e45), and `review_queue.py attributed` prints the path as `absent` at 4ce354d.
- Quote:
  > The current [`TransitionConflictDetected`](https://github.com/taikoxyz/taiko-mono/blob/503445678a4bd875d761e56ba80a29a5b8e68d6e/packages/protocol/contracts/layer1/core/iface/IInbox.sol#L213) design assumes that, once a conflict is detected, finalization is effectively paused [...] ***Update:** Resolved in [pull request #20927](https://github.com/taikoxyz/taiko-mono/pull/20927).*
- Proposed change: In scopes[taikoxyz/taiko-mono].paths["packages/protocol/contracts/layer1/core/iface/IInbox.sol"].versions, append after the 5034456 version: {revision: {kind: "commit", commit: "4ce354ddf0a517a5b8d5b704519163112cc568e8", timestamp: the same value the entry already uses for this commit on Inbox.sol, url: "https://github.com/taikoxyz/taiko-mono/commit/4ce354ddf0a517a5b8d5b704519163112cc568e8"}, status: "partially_audited_without_major_findings"}.
