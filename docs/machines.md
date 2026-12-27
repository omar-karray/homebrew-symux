# Machines: `symux machines`

symux's list of machines. It is kept on this device; changing it changes nothing on a machine.

## `list` (the default)

The machines, online or not, their system, the tools they have (`tmux`, `git`, `docker`, `claude`, `tailscale`) and
their trusted host key.

```
symux machines [list] [--json] [<machine>]
```

## `tailnet`

The devices your Tailscale lists, and which are in symux's list. Read-only.

```
symux machines tailnet [--json]
```

## `add`

Add a machine by its name on your tailnet or its `ssh` alias (its host and user come from `~/.ssh/config`), then
check it. The first machine added is the default. An iPhone or iPad is not added here: it joins by linking to a Mac,
in the app.

```
symux machines add [--json] <name>
```

```bash
symux machines add mac-mini-1
```

## `remove`

Remove a machine from the list. **Asks first**; `-y` or `--yes` answers for scripts. The machine is untouched.

```
symux machines remove [--yes] <machine>
```

## `rename`, `default`, `move`

```
symux machines rename <machine> <display-name>    # the name symux shows
symux machines default <machine>                  # where symux <repo> opens
symux machines move <machine> <place>             # its place in the list, 1 is first
```

```bash
symux machines default mac-mini-2
symux machines move mac-mini-2 1
```

## `check`

Log in to each machine and read its host key, system and tools. Changes nothing on them.

```
symux machines check [--json] [<machine> ...]
```

It says what to do next, with the command when there is one. A host key symux does not know yet is compared with what
a machine that already has access has on file; when they match, symux **trusts it without asking** and logs it.
Nothing vouches for the first machine: compare its key yourself, then `trust` it.

```bash
symux machines check mac-mini-2
```

## `trust`

Trust the host key a machine presents. Check the fingerprint first, from a device that already reaches the machine:

```bash
ssh mac-mini-2 'for k in /etc/ssh/ssh_host_*_key.pub; do ssh-keygen -lf "$k"; done'
symux machines trust mac-mini-2 SHA256:…
```

```
symux machines trust [--json] [--yes] <machine> <SHA256:…>
```

It **asks first when it replaces** a key already trusted (only do that when you know why it changed, such as a
reinstall). `--yes` answers for scripts.

## Exit status

0 done, or kept on a no · 1 failed, or a question with no terminal · 2 wrong usage (unknown machine, already in the
list, a bad place or fingerprint) · 3 `list` or `add`: the machine cannot be reached (after `add` it stays in the
list); `check`: a machine needs you (host key, SSH off, key refused, cannot be reached). A machine that is offline or
lacks a tool does not fail `check`.
