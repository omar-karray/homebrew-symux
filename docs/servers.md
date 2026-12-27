# Servers: `stacks`, `ports`, `links`

These commands only read.

## `symux stacks`

The Docker Compose stacks: health, where each runs from, ports and public name. Containers outside any stack are
listed after them.

```
symux stacks [--json] [-m <machine> ...] [<machine>]
```

The public name comes from the project's `.env`: `WEB_PUBLIC_URL`, else `APP_DOMAIN` with `HTTP_PORT`.

```bash
symux stacks mac-mini-1
```

## `symux ports`

Every listening server: its port, its process, how it can be reached and, when known, the folder it runs from.
Grouped by projects, model servers, apps, system and unknown.

```
symux ports [--json] [-m <machine> ...] [<machine>]
```

```bash
symux ports
```

## `symux links`

Every link you were given: served by Tailscale, or a Claude artifact. Each is traced to its project and session.

```
symux links [--json] [-m <machine> ...] [--alive | --left-behind]
```

| Option | |
|---|---|
| `--alive` | something listens behind it, or a conversation named the artifact in the last 14 days |
| `--left-behind` | nothing is behind it, or its work is done |

Give one of the two, not both.

```bash
symux links --left-behind
```

## Exit status

0 done · 1 failed · 2 wrong usage · 3 a machine you named cannot be reached.
