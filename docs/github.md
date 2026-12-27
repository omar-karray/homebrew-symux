# GitHub: `symux github`

symux reads GitHub with a token you create on GitHub. It writes nothing to GitHub. The token is kept in this device's
Keychain, sent only to GitHub and never printed.

The token: fine-grained, with read access to Issues, Pull requests, Projects and Metadata. A Project of a personal
account needs a classic token with `read:project`.

## Connect

```
symux github [status] [--json]      # connected as whom, permissions, rate limit left, what you follow
symux github connect [--json]       # paste the token when asked (not shown), or pipe it in
symux github disconnect [--yes]     # asks first; what you follow is kept
```

```bash
symux github connect < token-file
symux github status
```

The token is never a command argument, so it stays out of your shell's history.

## Follow

```
symux github follow <owner/repo> [--project <n>]
symux github unfollow <owner/repo>
```

`--project` is the number of the GitHub Project (same owner) that is the repository's board. Neither asks.

```bash
symux github follow example/atlas --project 3
```

## Read

```
symux github backlog [--json] <owner/repo>        # the followed Project's columns, or the open issues
symux github prs [--json] <owner/repo>            # open pull requests: branch, review, checks
symux github releases [--json] <owner/repo>       # releases, newest first, with their files
symux github release [--json] <owner/repo> <tag>  # one release: files, sizes, notes
```

```bash
symux github prs example/atlas
symux github release example/atlas v1.2.0
```

`symux backlog` ([projects.md](projects.md)) is another command: it uses each machine's `gh`, not this token.

## Exit status

0 done, or kept on a no · 1 failed · 2 wrong usage (not `owner/repo`, no token read) · 4 not connected yet: run
`symux github connect`.
