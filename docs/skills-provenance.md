# Matt Pocock's skills — provenance

Installed into this project on 2026-12-02 so the workflow is reproducible and auditable.

| | |
| --- | --- |
| Source | https://github.com/mattpocock/skills |
| Commit | `fe3b143` (2026-11-30) |
| License | MIT — copy in `docs/matt-pocock-skills-LICENSE.txt` |
| Installed to | `.opencode/skills/{engineering,misc,productivity}/<id>/SKILL.md` |
| Count | 31 skills |

## What was installed

- `engineering/` — 20: ask-matt, code-review, codebase-design, diagnosing-bugs, domain-modeling,
  grill-with-docs, implement, implement-spec, improve-codebase-architecture, pr, prototype,
  research, retro, setup-matt-pocock-skills, tdd, to-spec, to-tickets, triage, wayfinder, wizard
- `productivity/` — 7: grill-me, grilling, handoff, teach, to-questionnaire, wait-what,
  writing-for-agents
- `misc/` — 4: git-guardrails-claude-code, migrate-to-shoehorn, scaffold-exercises, setup-pre-commit

## What was not installed

- `skills/in-progress/` — 7 experimental skills (writing-*, chief-of-staff, software-factory, …).
  Add later with:

  ```sh
  rsync -a <clone>/skills/in-progress/ .opencode/skills/in-progress/
  ```

- `skills/deprecated/` — no `SKILL.md` files, nothing to install.

## Known overlaps

`code-review` and `tdd` already exist as built-in skills. OpenCode precedence puts project
`.opencode/skills` above built-ins, so Matt's versions win. That is intentional here (they are the
reason for installing), but worth remembering when a built-in behaves differently than expected.

## Notes

- `grill-me` is a 157-byte stub that forwards to `grilling`; use `grilling` directly.
- `disable-model-invocation: true` skills (ask-matt, grill-me, handoff, implement, implement-spec,
  improve-codebase-architecture, retro, setup-matt-pocock-skills, teach, to-questionnaire,
  to-spec, to-tickets, triage, wayfinder, wait-what) are not advertised automatically; load them
  by ID.
- `setup-matt-pocock-skills` expects a per-repo setup (issue tracker, triage labels,
  `GLOSSARY.md`, `docs/adr/`) before the engineering workflow skills are useful. Not run yet.

## Updating

```sh
npx skills@latest add mattpocock/skills -a opencode   # official installer
# or, by hand:
git clone --depth 1 https://github.com/mattpocock/skills.git /tmp/mp-skills
rsync -a /tmp/mp-skills/skills/{engineering,misc,productivity}/ .opencode/skills/
```
