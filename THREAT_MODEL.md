# Threat Model: safe-git

## Problem Statement
Coding agents running with developer shell access inherit cached Git credentials and SSH keys. Prompt-based guardrails ("never run git push") are probabilistic and fail under indirect prompt injection.

## Trust Boundary
`safe-git` sits between an untrusted or semi-trusted AI coding agent and the host `git` binary, enforcing deterministic allow/deny policy at the execution boundary.

## Threats Mitigated
1. **Unauthorized Code Exfiltration / Pushes:** Blocks `push`, `remote`, `send-email`, and `archive`.
2. **Command Execution via Git Config Injection:** Blocks `-c`, `--config-env`, and dangerous keys (`core.sshCommand`, `core.fsmonitor`, `core.pager`) that turn read-only Git commands into arbitrary shell execution.
3. **Credential Harvesting:** Blocks `credential*` and `config` subcommands.

## Non-Goals
Does not replace OS-level sandboxing (containers/seccomp) if the agent can invoke `/usr/bin/git` or `$PREFIX/bin/git` directly by absolute path.
