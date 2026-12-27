# Claude's setup: `claude`, `playbooks`

These commands only read.

## `symux claude`

Per machine: the Claude Code version, the number of sessions (and how many run an older version) and of skills, and
each MCP server with its status.

```
symux claude [--json] [-m <machine> ...]
```

```bash
symux claude
```

## `symux playbooks`

The skills on each machine with their versions, the playbook repositories, what each project declares it follows, and
what is behind the newest version seen.

```
symux playbooks [--json] [-m <machine> ...]
```

```bash
symux playbooks -m mac-mini-1
```

## Exit status

0 done · 1 failed · 2 wrong usage · 3 a machine you named cannot be reached.
