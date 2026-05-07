# ba-next

Recommend the next Community workflow step from the current project artifacts.

## Workflow

`input -> intake -> backbone -> stories -> srs-lite`

## Decision Order
1. If `PROJECT-HOME.md` does not exist, recommend `ba-start`.
2. If `intake.md` is missing, recommend the intake step.
3. If `backbone.md` is missing, recommend the backbone step.
4. If `user-stories.md` is missing, recommend the stories step.
5. If `srs-lite.md` is missing, recommend the SRS-lite step.
6. If all artifacts exist, report the workflow as complete and suggest a review pass.

## Output
- Current state in one or two lines
- Next file to create or refine
- Brief reason

## Boundary
Do not suggest work outside the Community workflow.
If the request exceeds Community scope, point to `docs/upgrade.md`.
