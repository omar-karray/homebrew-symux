# Overview: `symux`, `symux <machine>`, `attention`

These commands only read.

## `symux`

What waits for you, then every machine with its sessions and their state.

```
symux [--json] [-m <machine> ...]
```

`symux list` and `symux ls` do the same.

```bash
symux
symux -m mac-mini-1 -m mac-mini-2 --json
```

## `symux <machine>`

One machine: its sessions, its repositories under `~/DevRepos`, its stacks and its listening servers.

```
symux [--json] <machine>
```

```bash
symux mac-mini-1
```

A word that is a machine of your list shows that machine; any other word is a repository to open
([sessions.md](sessions.md)).

## `symux attention`

What waits for you across every machine, for example a session waiting for an answer, a session a restart stopped, a
machine that cannot be reached, an unhealthy stack, or a link left behind. When a command answers an item, it is
printed beside it. With nothing to show: « Nothing waits for you. »

```
symux attention [--json] [-m <machine> ...]
```

```bash
symux attention
```

## Exit status

0 done · 1 failed, for example when no machine is in the list · 2 wrong usage · 3 a machine you named cannot be
reached.
