# Sessions: open, `new`, `stop`, `restore`

A session is a `tmux` session on a machine, with Claude Code in it. Its name is the repository folder's name, with
dots and colons turned into underscores.

## Open: `symux [<machine>] <repo>`

```
symux [--json] [--detached] [<machine>] <repo>
```

It does the first of these that applies:

1. A session of that name runs: rejoins it. If Claude was quit and the session sits at an empty shell prompt, symux
   may start Claude again there.
2. Otherwise it starts a session in the repository's folder, with the folder's last conversation, or a new one when
   the folder has none.

Then it enters the session (`tmux` here, `ssh -t <machine>` elsewhere). **Ctrl-b** then **d** leaves it running.
It does not ask before acting.

| Option | |
|---|---|
| `--detached` | open the session without entering it |
| `--json` | print the action as JSON; the session is not entered |

When the input or output is not a terminal, symux does not enter the session: it prints the command that does.

A name is looked for at the top of `~/DevRepos`, then as a git repository up to two levels down. A path is taken from
`~/DevRepos`.

It refuses when:

- the folder's last conversation is open in another window (VS Code, another terminal): close it there, or use
  `symux new`;
- a session of that name runs in another folder.

```bash
symux atlas
symux mac-mini-2 "Side Projects/atlas" --detached
```

## `symux new`

Open a repository with a new conversation.

```
symux new [--json] [--detached] [<machine>] <repo>
```

It refuses when the session already runs: rejoin it (`/clear` in it starts a new conversation), or stop it first. It
does not ask before acting.

```bash
symux new atlas
symux new mac-mini-1 atlas --detached
```

## `symux stop` (`symux close`)

Close a session. Claude and the agents it runs stop; the conversation stays, and opening the repository brings it
back.

```
symux stop [--json] [-y -y] [<machine>] <repo>
```

**It asks twice**, and the second answer must come within a minute of the first. For scripts, give `--yes` twice
(`--yes --yes`); once alone is refused. Without a terminal and without both, nothing stops.

On a session that a restart stopped, `stop` **forgets** it instead: `restore` no longer brings it back. The
conversation stays. It asks twice too.

```bash
symux stop atlas
symux stop mac-mini-1 atlas --yes --yes
```

## `symux restore`

After a restart or a power cut: bring the stopped sessions back, each in its folder, with the folder's last
conversation.

```
symux restore [--json] [<machine>]
```

It brings back, from three sources, each session once:

- the sessions this device saw stop: it had read them running earlier, and they are gone after a restart, or all at
  once (`tmux` itself ended);
- the sessions the machine recorded itself: each time symux opens, starts, restores or closes a session there, it
  writes that machine's list of sessions in `~/.local/state/symux/sessions` (names and folders only). So
  `symux restore` run on the restarted machine itself knows them, even when no other device was watching;
- the sessions `claude-tmux` remembers on that machine as stopped by a restart.

The machine's own list starts with symux's first action there: a session started by hand with `tmux new` is not in
it. A session that runs again is not counted as stopped. In `--json`, a stopped session says where symux learned it
(`stopSource`: `seenByThisDevice`, `recordedOnTheMachine` or `claudeTmux`).

It does not ask before acting. It enters none of them. Each session gets a line:

- `opened: …` it is back;
- `running: …` it already runs;
- `left: …` it was not restored, with the reason (folder gone, or conversation open in another window);
- `… could not be restored: …` it failed.

```bash
symux restore
symux restore mac-mini-1
```

## Exit status

| Status | open, `new` | `stop` | `restore` |
|---|---|---|---|
| 0 | done | closed, forgotten, or kept on a no | done, or nothing to bring back |
| 1 | refused, failed, or the machine cannot be reached | no such session, no terminal to ask, or failed | a session failed |
| 2 | wrong usage, or several repositories of that name (they are listed) | wrong usage, or `--yes` given once | wrong usage |
| 3 | | the machine cannot be reached | the machine you named cannot be reached |
