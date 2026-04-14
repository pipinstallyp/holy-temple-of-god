# Holy Temple of God

This repo is the source of truth for a task-oriented multi-agent layer on top of Hermes.

Hermes is attached directly in this tree as an upstream submodule:

- `hermes-agent`

That keeps the task-OS overlay separate from Hermes core while still making this repo runnable out of the box.

The naming is mythic at the workspace layer:

- `Ra` = primary controller (`djWhyP`)
- `Osiris` = builder and publisher
- `Bastet` = creative, UX, and writing specialist
- `Anubis` = research, verification, and security gatekeeper
- `house-of-maat` = coordination surface
- `primordial-waters` = frontstage human-facing surface

The implementation should stay boring and Unix-like:

- surfaces are terminals
- tasks are processes
- artifacts are files
- policies are permissions
- memory scopes are mounts

Do not hardcode mythology into the internal abstractions. Keep the codebase centered on:

- `workspace`
- `surface`
- `task`
- `assignment`
- `run`
- `artifact`
- `policy`
- `memory_scope`

Start with:

- [System Overview](docs/architecture/system-overview.md)
- [Repo Layout](docs/architecture/repo-layout.md)
- [Workspace Config](config/workspaces/djwhyp.yaml)

## Out Of Box

Bootstrap:

```powershell
.\scripts\bootstrap.ps1
```

Run Hermes through the overlay:

```powershell
.\scripts\temple.ps1 model
.\scripts\temple.ps1 gateway run --replace
```

Upgrade attached Hermes:

```powershell
.\scripts\update-hermes.ps1
```

The runtime lives under `.state/` and uses:

- `.state/hermes-home`
- `.state/venv`

This repo stays the overlay/control plane. Upstream Hermes stays in `hermes-agent`.
