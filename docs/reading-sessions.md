# Reading sessions: `agents`, `messages`, `image`, `tasks`, `screen`

These commands only read. What they read is read on the machine when you ask, and not kept.

`<session>` is the session's name as symux shows it (its Claude name works too), or a conversation id. It is on the
default machine, or on the machine named before it: `[<machine>] <session>`.

## `symux agents`

The agent tree: each machine, its sessions, their agents and the agents those launched.

```
symux agents [--json] [-m <machine> ...] [--all] [<machine>]
symux agents [--json] [<machine>] <session>
```

`--all` adds idle sessions, and agents that ended in the last 24 hours. With a session: every subagent of its
conversation, finished ones too, with its type, description, model, depth, times, messages and state.

```bash
symux agents --all
symux agents mac-mini-1 atlas
```

## `symux messages`

A session's messages, the last 20 unless you choose otherwise. `#1` is the first message of the conversation
(`--json` counts from 0).

```
symux messages [--json] [--last <n> | --all | --since <time> | --from <n>]
               [--detail text|tools|full] [--agents] [--agent <id>] [<machine>] <session>
```

| Option | |
|---|---|
| `--last <n>` | the last n messages |
| `--all` | every message |
| `--since <time>` | from `14:02` (today, else yesterday), `2026-12-26` or `2026-12-26T14:02`, in this device's time zone |
| `--from <n>` | from message #n to the end |
| `--detail` | `text` (default): the words; `tools`: plus one line per tool call and error; `full`: plus inputs and results |
| `--agents` | each subagent's messages, indented under the call that started it |
| `--agent <id>` | one subagent's conversation (ids: `symux agents <session>`) |

With `--json`, `--all`, `--since` and `--from` print one document per page, one per line.

```bash
symux messages atlas --last 50 --detail tools
symux messages mac-mini-1 atlas --since 14:02
```

## `symux image`

One image of a conversation: a picture you pasted, or one Claude viewed.

```
symux image [--json | --out <file>] [--agent <id>] [<machine>] <session> <message> <n | tool id>
```

`<message>` is the number `symux messages` shows. `<n>` is the n-th picture you pasted in that message (1 is the
first). A tool id (`toolu_…`, shown with `--detail full`) picks the picture a tool call gave back.

Without `--out` or `--json` it says the image's type and size. `--out` writes a new file and never over an existing
one. `--json` prints the bytes as base64. At most 8 MB.

```bash
symux image atlas 12 1 --out picture.png
```

## `symux tasks`

The session's todo lists, tasks, background agents and background commands.

```
symux tasks [--json] [<machine>] <session>
```

```bash
symux tasks atlas
```

## `symux screen`

The last lines of the session's Claude pane.

```
symux screen [--json] [--lines <n>] [<machine>] <session>
```

`--lines`: how many, 20 by default, at most 40.

```bash
symux screen mac-mini-1 atlas --lines 40
```

## Exit status

0 done · 1 failed (no conversation to read, no Claude in the pane, the read failed, `--out` file already there) ·
2 wrong usage, or no such session (the machine's sessions are listed) · 3 the machine cannot be reached.
