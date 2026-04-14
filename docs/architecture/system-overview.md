# System Overview

## Goal

Build a task OS on top of Hermes that preserves the UX you built on the VM:

- one primary agent for daily interaction
- one frontstage group for humans
- one coordination group for internal work
- subordinate agents with separate memory, access, and runtimes
- policy-driven delivery and delegation

## Core Rule

User experience can be surface-first.

Architecture must be task-first.

That means:

- users speak in a surface like `primordial-waters`
- the system creates and tracks a `task`
- agents work against the task
- surfaces only project task state

## Recommended Agent Mapping

- `Ra`
  - primary controller
  - interprets requests
  - creates tasks
  - routes assignments
  - reports back to humans
- `Osiris`
  - implementation and app-building worker
  - owns code, backend, deployment, publishing
- `Bastet`
  - creative and interface worker
  - owns copy, writing, visual direction, UX refinement
- `Anubis`
  - research, verification, and boundary worker
  - owns sandbox review, browsing, testing, validation, publication safety

## Surface Model

- `primordial-waters`
  - frontstage
  - human-facing
  - concise status, blockers, final deliverables
- `house-of-maat`
  - coordination
  - visible planning, assignment, checkpoints, verification
- direct messages
  - sensitive setup, approvals, credentials, private clarification

## System Diagram

```text
                          +---------------------------+
                          |       Workspace           |
                          |         djwhyp            |
                          +-------------+-------------+
                                        |
                     +------------------+------------------+
                     |                                     |
             +-------v--------+                    +-------v--------+
             | Surface:       |                    | Surface:       |
             | primordial-    |                    | house-of-maat  |
             | waters         |                    | coordination   |
             +-------+--------+                    +-------+--------+
                     |                                     |
                     +------------------+------------------+
                                        |
                               +--------v--------+
                               | Ra              |
                               | controller      |
                               | task ingress    |
                               +--------+--------+
                                        |
                         +--------------+---------------+
                         | Task Ledger / Assignment Bus |
                         +--------------+---------------+
                                        |
            +---------------------------+---------------------------+
            |                           |                           |
    +-------v--------+          +-------v--------+          +-------v--------+
    | Osiris         |          | Bastet         |          | Anubis         |
    | build/publish  |          | creative/UX    |          | verify/research|
    +-------+--------+          +-------+--------+          +-------+--------+
            |                           |                           |
            +-------------+-------------+-------------+-------------+
                          |                           |
                  +-------v--------+          +-------v--------+
                  | Artifact Store |          | Memory Scopes  |
                  | apps/files/url |          | workspace/task |
                  +-------+--------+          | surface/agent  |
                          |                   +----------------+
                          |
                  +-------v--------+
                  | Delivery Layer |
                  | publish/project|
                  +-------+--------+
                          |
         +----------------+----------------+
         |                                 |
 +-------v--------+                +-------v--------+
 | primordial-    |                | house-of-maat  |
 | waters result  |                | audit trail    |
 +----------------+                +----------------+
```

## Unix Analogy

- `Ra` is `init` plus shell
- each subordinate is a daemon with its own user, home, and workspace
- `task` is the process primitive
- `assignment` is a child process or job
- `surface` is a TTY or terminal projection
- `artifact` is a filesystem object
- `policy` is ACL/capability enforcement
- `memory_scope` is a mounted state directory

## Implementation Boundary

Keep the architecture split into two layers:

- Hermes core
  - gateway
  - provider runtime
  - terminal/browser tooling
  - model execution
- Task OS overlay
  - workspace registry
  - task ledger
  - surface projector
  - assignment router
  - policy engine
  - memory scopes

Do not fork Hermes deeply unless a hook is impossible any other way.

## What Belongs In Hermes vs Overlay

Inside Hermes:

- gateway hooks for surface detection
- lifecycle/status hooks
- task id propagation
- channel-aware delivery controls

In the overlay repo:

- workspace definitions
- agent definitions
- surface definitions
- policy files
- task ledger
- projection rules
- deployment templates
- ops tooling

