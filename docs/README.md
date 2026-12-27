# The symux command

symux is a command line that shows the Claude sessions, repositories, worktrees, agents, stacks and servers on your
machines, over SSH.
It opens, stops and restores Claude sessions in `tmux`.
Every view also prints JSON (`--json`), the same facts the symux app reads.

## Install

With Homebrew:

```bash
brew install omar-karray/symux/symux
symux --version
```

Later, `brew upgrade symux` brings a newer version.

Or from the Mac app: Settings › General › Command line › « Install the symux Command ». It installs
`~/.local/bin/symux` for your account only, with no administrator password. If `~/.local/bin` is not on your `PATH`,
Settings shows the line to add. A `symux` file there that the app did not write is left as it is.

Use one or the other. When Homebrew installed symux, Settings says « Installed by Homebrew » and shows
`brew upgrade symux`, with no Install button; the app leaves it as it is.

symux needs a Mac with Apple silicon and macOS 27 (Homebrew refuses an older system). On each machine where you open
sessions: `tmux` and Claude Code (`claude`). Your repositories are folders under `~/DevRepos`.

## First steps

Add your machines. A name is a device of your tailnet or an alias of `~/.ssh/config`. The first machine added is the
default.

```bash
symux machines tailnet           # the devices your Tailscale lists (read-only)
symux machines add mac-mini-1    # add it, then check it
```

symux recognises the computer you are on by its Tailscale name, and reads it without SSH or a key. Every other machine
needs this device's key:

```bash
symux keys create                # once per device
symux machines add mac-mini-2    # ends with status 3 until symux can log in there; the machine stays in the list
symux keys grant mac-mini-2      # shows the line and the command, asks, runs it through your own ssh
symux machines check mac-mini-2  # says what is still missing, such as trusting its host key
```

`keys grant` and entering a session on another machine use your own `ssh` with the machine's name, so
`ssh mac-mini-2` must already work. See [machines.md](machines.md) and [keys.md](keys.md).

If you used `claude-tmux`, symux imports its list of machines (`~/.config/claude-tmux/macs`) on the first run.

Look, open a session, leave it:

```bash
symux                            # every machine: its sessions, what waits for you first
symux atlas                      # open the repository ~/DevRepos/atlas on the default machine
symux mac-mini-2 atlas           # the same on mac-mini-2
```

Inside a session, press **Ctrl-b** then **d** to leave it. It keeps running; `symux atlas` rejoins it.

After a restart or a power cut:

```bash
symux restore                    # bring back the sessions the restart stopped
```

## Commands

| Page | Commands |
|---|---|
| [overview.md](overview.md) | `symux`, `symux <machine>`, `attention` |
| [sessions.md](sessions.md) | `symux [<machine>] <repo>`, `new`, `stop` (`close`), `restore` |
| [reading-sessions.md](reading-sessions.md) | `agents`, `messages`, `image`, `tasks`, `screen` |
| [projects.md](projects.md) | `repos`, `project`, `worktrees`, `records`, `backlog`, `files`, `file`, `boards`, `kicad` |
| [servers.md](servers.md) | `stacks`, `ports`, `links` |
| [claude.md](claude.md) | `claude`, `playbooks` |
| [machines.md](machines.md) | `machines` |
| [keys.md](keys.md) | `keys` |
| [github.md](github.md) | `github` |
| [mcp.md](mcp.md) | `mcp` |

`symux help <command>` shows a command's help.

## Common rules

- `<machine>` is a name from symux's list. Without it, the default machine.
- `<repo>` (or `<project>`) is a folder under `~/DevRepos`: its name, or its path, in quotes when it has a space.
- `-m <machine>` or `--machine <machine>` limits a command to that machine, where its usage lists it.
- `--json` prints the data as JSON.
- Colours are off with `NO_COLOR` or when the output is not a terminal.
- symux keeps its own files (machine list, what it last read, action log) in `~/.config/symux/`, or under
  `$XDG_CONFIG_HOME`.
- Opening, stopping and restoring sessions, changing the machine list, and making, granting or removing keys are
  written to the action log.

## Exit status

| Status | Meaning |
|---|---|
| 0 | done (also when you answer no to a question) |
| 1 | failed; the reason is on stderr |
| 2 | wrong usage: unknown machine or option, missing argument |
| 3 | a machine you named cannot be reached |
| 4 | not available yet: a GitHub command before `symux github connect` |

On a view of every machine, a machine that cannot be reached is a line in the output, not a failure. What symux read
from it earlier is shown « as of » that time.
