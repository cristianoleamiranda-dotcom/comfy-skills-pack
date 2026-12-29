# Usage system for the comfy-cli skills

This folder holds a small system for the ComfyUI skills that came with
comfy-cli (v1.33.0). Each skill is a directory under `skills/` with a single
`SKILL.md` file, in the same frontmatter format the comfy CLI uses:

```
---
name: <skill-name>
description: "..."
---
```

The skills in this folder are the ones relevant to packaging a ComfyUI
environment (build) and running a release (deploy), plus their reference
skills:

- `comfy-build` — build a ComfyUI environment (init, push, release) on the
  Comfy developer platform.
- `comfy-deploy` — run a green release as a serverless deployment.
- `comfy-build-authoring` — authoring a `comfy-build.yaml` by hand.
- `comfy-build-pins` — deciding what belongs in `pipDependencies`.
- `comfy-build-failures` — reading failed builds, advisories and error codes.
- `comfy-deploy-failures` — mapping `deploy_*` error codes.

The same skills are also available from the CLI:

```
comfy skills show <name>
```

## Commands

- `./skill list` — list the skill names (one per line, sorted).
- `./skill show <name>` — print the `SKILL.md` of a skill.
- `./skill path <name>` — print the path of a skill directory.

Run from this folder.

## Tests

`./test/run-tests.sh` checks that every skill directory has a `SKILL.md`
with a valid frontmatter (`name` matching the folder, a `description`), that
`./skill list` prints exactly the expected skill names, and that
`./skill show <name>` prints the file.
