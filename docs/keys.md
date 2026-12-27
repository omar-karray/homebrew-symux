# Keys: `symux keys`

Each device has its own SSH key, made in its Secure Enclave. The private half can never be read, even by symux.
Another machine lets the device in when the key's public line is in its `~/.ssh/authorized_keys`.

## `show` (the default)

This device's public key line and its fingerprint.

```
symux keys [show] [--json]
```

## `create`

Make this device's key. It does not ask, and does not replace a key that is there.

```
symux keys create [--json]
```

## `grant`

Let this device log in to a machine. It shows the line and the exact command, **asks**, then runs it through your own
`ssh` (`ssh <machine> …`), adds the line once and checks that symux's key logs in.

```
symux keys grant [--json] [--print] [--yes] [--through <machine>] <machine>
```

| Option | |
|---|---|
| `--print` | only show the line and the command; nothing runs |
| `-y`, `--yes` | run without asking (scripts) |
| `--through <machine>` | add the line through this machine of yours, which already logs in to the other |

Without a terminal, or with `--json`, and without `--yes`, nothing runs.

```bash
symux keys grant mac-mini-2
symux keys grant mac-mini-2 --print
symux keys grant mac-mini-2 --through mac-mini-1
```

## `who`

Every key that may log in to a machine, by label and fingerprint; this device's and those not made by symux are
marked.

```
symux keys who [--json] <machine>
```

## `remove`

Delete a key's line from a machine's `authorized_keys`, or a device's line from every machine. **Asks first**;
`--yes` answers for scripts.

```
symux keys remove [--yes] <machine> <fingerprint>
symux keys remove [--yes] --everywhere <device>
```

The fingerprint is the one `who` shows. With `--everywhere`, a machine that does not answer keeps the line until you
remove it there.

```bash
symux keys who mac-mini-1
symux keys remove mac-mini-1 SHA256:…
```

## Exit status

0 done, shown, or kept on a no · 1 failed (no key yet, the line was not added or not removed everywhere, a question
with no terminal for `--through` and `remove`) · 2 wrong usage · 3 `who`: the machine could not be read.
