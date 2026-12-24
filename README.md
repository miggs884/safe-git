# safe-git

A minimal, deterministic Git execution wrapper designed to restrict AI coding agents from abusing cached credentials, injecting malicious Git config flags, or pushing unreviewed changes.

## Usage
Place `safe-git` ahead of `git` in the agent's `PATH` (or alias `git` inside the agent's execution environment). Blocked attempts are logged to `$PREFIX/tmp/safe-git-audit.log` and exit with code `126`.

## License
MIT
