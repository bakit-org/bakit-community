# ba-do

Route a plain-language request into the Community workflow.

## Use When
- The user describes BA work in free text.
- The user is unsure which command to use next.

## Community Scope
Supported flow:

`input -> intake -> backbone -> stories -> srs-lite`

Supported outputs:
- `PROJECT-HOME.md`
- `intake.md`
- `backbone.md`
- `user-stories.md`
- `srs-lite.md`

If the request exceeds Community scope, stop and direct the user to `docs/upgrade.md`.

## Routing
- Raw idea or brief input -> `ba-start`
- Wants the next recommended step -> `ba-next`
- Wants current artifact/status summary -> `ba-status`

## Response Style
- Keep guidance short.
- Prefer the next single action.
- Stay markdown-first and solo-first.
