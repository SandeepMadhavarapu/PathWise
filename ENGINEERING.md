# PathWise engineering guide

Decision systems · TypeScript · [Project overview](README.md) · [Review the evidence](pathwise-app/lib/engines)

## What happens when a student’s evidence is incomplete?

Deterministic checks keep each finding tied to evidence. Missing jurisdiction coverage should produce an explicit unknown.

```mermaid
flowchart LR
 A["Dated rule packs"] --> B["Rule engines"] --> C["Cited result"]
```

PathWise can return “Unable to verify” for missing evidence or unsupported rules. Its deterministic engines rely on dated rule packs, so results depend on the jurisdiction and coverage.

## Evidence and scope

The verification table records 456 assertions across six suites. Coverage varies by jurisdiction. This is a project snapshot. Use the repository’s Actions history for recent automated checks.

## Reproduce a check

[Configure a Codespace](https://codespaces.new/SandeepMadhavarapu/PathWise) · [Clean runner logs](https://github.com/SandeepMadhavarapu/SandeepMadhavarapu/actions/workflows/reproduce.yml)

From the repository root, use Node 24 and a Bash shell. Codespaces runs the installation line during setup. Check your account quota before starting a workspace.

```sh
(cd pathwise-app && npm ci)
cd pathwise-app && npm test && npm run typecheck
```

The test command runs the rule fixtures and type checker from the app directory.

Add boundary fixtures for supported and unsupported jurisdictions. Check dates and citations. Change runtime packs in pathwise-app, not archived snapshots.

## Reviewing a change

Include the original behavior, a minimal example, the expected result and the command output in the pull request. Flag environment-specific checks you could not run. Use only public or synthetic examples and remove credentials from logs.

[Contribution notes](CONTRIBUTING.md) · [Report a security issue](SECURITY.md)
