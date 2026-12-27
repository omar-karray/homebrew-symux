# homebrew-symux

The Homebrew tap for **symux**, a command line to see and drive every Claude session, project, worktree, stack and
server on your Macs. This repository holds only the formula and the built command; symux's source is not published.

```bash
brew install omar-karray/symux/symux
symux --version
```

Update with `brew upgrade symux`. Requires a Mac with Apple silicon and macOS 27, and `tmux` and Claude Code on each
machine where you open sessions.

## Documentation

Start with the [command documentation](docs/README.md). The most useful pages:

- [Overview](docs/overview.md): what runs on your machines and what waits for you.
- [Sessions](docs/sessions.md): open, stop and restore a session.
- [Machines](docs/machines.md): add your machines and check them.

Releases and what changed in each: see the [releases](https://github.com/omar-karray/homebrew-symux/releases).
