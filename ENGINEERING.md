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

Start in the repository root after completing the README setup. Run npm ci inside pathwise-app first.

```sh
cd pathwise-app\nnpm test\nnpm run typecheck
```

Add boundary fixtures for supported and unsupported jurisdictions. Check dates and citations. Change runtime packs in pathwise-app, not archived snapshots.

## Reviewing a change

Include the original behavior, a minimal example, the expected result and the command output in the pull request. Flag environment-specific checks you could not run. Use only public or synthetic examples and remove credentials from logs.

[Contribution notes](CONTRIBUTING.md) · [Report a security issue](SECURITY.md)
