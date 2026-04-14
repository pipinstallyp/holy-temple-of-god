# Repo Layout

## Principle

Keep names thematic at the config layer and neutral at the implementation layer.

Bad:

- `underworld_router.py`
- `maat_scrolls.py`

Good:

- `router.py`
- `task_store.py`
- `surface_policy.py`

## Suggested Layout

```text
holy-temple-of-god/
  README.md
  .gitmodules
  docs/
    architecture/
      system-overview.md
      repo-layout.md
  config/
    workspaces/
      djwhyp.yaml
    agents/
      ra.yaml
      osiris.yaml
      bastet.yaml
      anubis.yaml
    surfaces/
      primordial-waters.yaml
      house-of-maat.yaml
    policies/
      channels.yaml
      delegation.yaml
      memory-scopes.yaml
      publication.yaml
  ops/
    README.md
  runtime/
    hermes-home-template/
      config.yaml
      .env.example
      memories/
        MEMORY.md
  scripts/
    bootstrap.ps1
    bootstrap.sh
    temple.ps1
    update-hermes.ps1
  deploy/
    server/
      systemd/
        hermes-agent@.service.example
  hermes-agent/
```

## Directory Responsibilities

- `config/workspaces`
  - one file per workspace
  - which surfaces, agents, and policy sets belong together
- `config/agents`
  - identity, capability, allowed delegation, memory scopes, runtime hints
- `config/surfaces`
  - platform ids, roles, message contract, projection rules
- `config/policies`
  - reusable safety and behavior policies
- `ops`
  - control-plane scripts like `agentctl`, `task_packet`, `surface_post`
- `runtime/hermes-home-template`
  - tracked default Hermes home for this workspace
- `scripts`
  - bootstrap, run, and upgrade wrappers
- `hermes-agent`
  - upstream Hermes attached as a git submodule
- `deploy/server/systemd`
  - service templates for VM deployment

## Recommended Runtime Separation

Repo should describe desired state.

VM should hold live state.

Repo:

- configs
- docs
- templates
- tooling
- attached upstream Hermes reference

VM:

- tokens
- `.env`
- service instances
- task database
- live memory state
- artifacts
