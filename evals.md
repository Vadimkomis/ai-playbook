# Evals

This file defines stable evaluation contracts and their automated test mappings.
Test runners and CI are the authoritative source for pass/fail results.

## Capability distribution

- Name: Autonomous task guidance
- Description: Both generated agent formats include the complete autonomy rule in interactive, starter and replacement installations.
- Test mapping: `tests/cli.test.js`; `tests/fixtures/autonomous-guidance.md`
- Notes: Generation checks verify distributed instructions, not actual agent compliance; existing custom guidance is preserved on ordinary reinstall.

- Name: CI check selection
- Description: Human documentation avoids the platform matrix; executable guidance and unknown paths retain it. Selection checks the complete change range, treats renames as deletion plus addition, fails whitespace errors and runs all checks for manual requests or absent or zero baselines.
- Test mapping: `tests/ci-changes.test.js`; `.github/workflows/test.yml`
- Notes: Local Git fixtures verify selection; remote run inspection verifies GitHub triggers and job execution.

- Name: Homebrew installation
- Description: The installed command creates the portable core, reports unfinished setup, preserves customized docs and installs all optional assets from the packaged source.
- Test mapping: `Formula/ai-playbook.rb` (`brew test`); see [Homebrew delivery](docs/development/homebrew.md).
- Notes: The archive is pinned by Git revision and SHA-256. Homebrew tests are separate from the Node test matrix.

- Name: Bounded Homebrew verification
- Description: Candidate verification enables metadata updates, stops on failure, kills stalled process groups and retains diagnostic output.
- Test mapping: `tests/homebrew-install.test.js`; `.github/workflows/test.yml`
- Notes: Controlled processes test the supervisor, not Homebrew's network behavior. The macOS job uses a fresh download cache; the public tap requires a separate release check.

- Name: Portable guided setup
- Description: The default installation asks for missing project information and writes three editable Markdown docs without selecting an agent or stack. Cancellation, dry runs and incomplete answers are reported honestly.
- Test mapping: `tests/cli.test.js`
- Notes: Generated instructions require one sentence per PR in memory and default to commit-and-push after checks and review; explicit Git choices and existing docs remain authoritative. Unknown noninteractive answers remain unfinished.
  Review generated workflow guidance separately; installer tests do not prove agent compliance.

- Name: Review existing project policies
- Description: Existing projects can keep rules or answer policy questions, preview edits and confirm saving without replacing unrelated instructions. Cancellation leaves files unchanged; concurrent edits abort safely.
- Test mapping: `tests/review-setup.test.js`; `tests/cli.test.js`
- Notes: `--yes` skips review. Headless runs require `--yes`; script-driven agents must arrange an interactive terminal for the conversation. Tests do not establish agent compliance with the resulting policies.

- Name: Native skill and agent installation
- Description: Only explicitly selected workflows and native integrations are installed; the portable core remains available with no selected platform.
- Test mapping: `tests/cli.test.js`; `tests/capabilities.test.js`
- Notes: Combined mode installs both selected layouts. Generated Claude instructions are standalone; reinstallation preserves independent edits. Layout version 3 tracks installation without storing project policy.

- Name: Compatibility-safe legacy migration
- Description: Version-2 selections survive migration; missing shared docs and selected native files are added without deleting legacy or user-owned files.
- Test mapping: `tests/cli.test.js`
- Notes: `--force` opts into whole-file replacement; confirmed interactive reviews update only their policy sections.

- Name: Skill activation metadata
- Description: Every canonical skill has unique valid metadata and representative direct, indirect, incomplete, and negative activation prompts.
- Test mapping: `tests/capabilities.test.js`; `tests/fixtures/skill-activation.json`
- Notes: Fixtures define the stable activation corpus; they do not call a hosted model.

- Name: Agent safety boundaries
- Description: Reviewer agents are non-editing, writer agents have explicit workspace scope, and no agent pins a model.
- Test mapping: `tests/capabilities.test.js`
- Notes: Independent validation has a separate fresh-agent boundary check.

- Name: Cross-stack performance benchmarking
- Description: The performance benchmarking skill routes known and unknown stacks, rejects incomparable evidence, approval-gates production and reusable-skill edits, and persists project-local learning.
- Test mapping: `tests/capabilities.test.js`; `tests/cli.test.js`; `tests/fixtures/skill-activation.json`
- Notes: Installation checks cover Codex and Claude reference files; deterministic content contracts cover fallback, approval, and inconclusive-result semantics. Hosted-agent pressure testing requires separately authorized delegation.

## Explicit state modeling

- Name: Portable state modeling and optional formal checks
- Description: Both native layouts preserve the workflow, examples, model, configuration and runner.
- Test mapping: `tests/cli.test.js`, `tests/capabilities.test.js`, `tests/fixtures/skill-activation.json`
- Notes: Run the [TLC example and negative check](.agents/skills/explicit-state-modeling/references/tla.md) separately when changing the model.

## Independent validation

- Name: Contract-valid candidate outcomes
- Description: Assignment and result documents enforce immutable revisions, command authorization, evidence coverage, outcome precedence, and deterministic failure signatures.
- Test mapping: `tests/independent-validator-contracts.test.js`
- Notes: The schema and semantic checker jointly define validity.
