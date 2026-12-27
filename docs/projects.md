# Projects: `repos`, `project`, `worktrees`, `records`, `backlog`, `files`, `file`, `boards`, `kicad`

These commands change nothing on a machine. On this computer, only `kicad` writes a file: the one you name.

`<repo>` or `<project>` is a repository's name or its path under `~/DevRepos`.

## `symux repos`

A table: which repository is cloned on which machine, and where a session runs.

```
symux repos [--json] [-m <machine> ...]
```

```bash
symux repos
```

## `symux project`

One project on every machine: its sessions, worktrees, stack, servers, records and links.

```
symux project [--json] [-m <machine> ...] <repo>
```

```bash
symux project atlas
```

## `symux worktrees`

Each worktree with what is left in it, its size and its agent, then the leftover folders git no longer knows.

```
symux worktrees [--json] [-m <machine> ...] [--sort project|size|age] [--safe-to-remove] [<repo>]
```

`--safe-to-remove` keeps only those merged, clean and with nothing running. symux removes none of them.

```bash
symux worktrees atlas --sort size
symux worktrees --safe-to-remove
```

## `symux records`

A project's records: plan step, decisions, journal, trackers, knowledge, spec.

```
symux records [--json] [-m <machine> ...] [<project>]
symux records <project> journal [--from <n>] [--limit <n>]
symux records <project> decisions
symux records <project> decision <n>
symux records <project> plan | lessons
```

The second form and those after it read one record in full, on the default machine or the one `-m` names (once).
`journal` is newest first: `--from` is the row to start at (1 is the newest), `--limit` how many (20, at most 200).
Keys and tokens in the text are masked.

```bash
symux records atlas
symux records atlas journal --limit 50
```

## `symux backlog`

Each project's open tickets and pull requests on GitHub, and who works on each. It is read through the machine's own
`gh` sign-in; it does not use `symux github`'s token ([github.md](github.md)).

```
symux backlog [--json] [-m <machine> ...] [--waiting] [<project>]
```

`--waiting` keeps the tickets that carry a « waiting for the owner » label.

```bash
symux backlog --waiting
```

## `symux files`

What a project's folder holds, its rules first (`AGENTS.md`, `CLAUDE.md`, the spec), with git's mark on each file:
`M` changed, `A` added, `D` deleted, `?` not tracked.

```
symux files [--json] [-m <machine>] <project> [<folder>]
```

`--json` gives every file under the folder.

```bash
symux files atlas docs
```

## `symux file`

One file's text, with keys and tokens masked. For a file that is not text, what kind it is.

```
symux file [--json] [-m <machine>] <project> <path>
```

Never read: a path out of the project, git's own folder, environment files (`.env`), key files and credentials. At
most 512 KB of a file is read.

```bash
symux file atlas docs/PLAN.md
```

## `symux boards`

The project's KiCad projects: board, sheets, KiCad version and what git says of them. It looks for `.kicad_pro` files
in the project's folder and up to three folders down (not in `.git`, `node_modules` or worktrees).

```
symux boards [--json] [-m <machine>] <project>
```

```bash
symux boards atlas
```

## `symux kicad`

Copy one KiCad file of a project to a file you name.

```
symux kicad [-m <machine>] <project> <path> --out <file> [--ref <ref>]
```

It reads `.kicad_pro`, `.kicad_sch`, `.kicad_pcb`, `.kicad_dru` or `.kicad_prl`, at most 30 MB. `--ref` reads it as a
branch, tag or commit has it. It never writes over an existing file, and never writes on the machine. It has no
`--json`.

```bash
symux kicad atlas hardware/atlas.kicad_pcb --out atlas.kicad_pcb --ref main
```

## Exit status

0 done · 1 failed (no such repository, the read failed, `--out` file already there) · 2 wrong usage · 3 a machine you
named cannot be reached (`project` instead
prints « could not say » for that machine, and ends with 1 when no machine that answered has the repository).
