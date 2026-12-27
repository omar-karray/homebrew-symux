# For a Claude session: `symux mcp`

Serves symux to a Claude session over MCP, on stdin and stdout. It has See and Read tools (look only) and Act tools
(open, new, stop, forget, restore, send).

```
symux mcp
```

Add it to Claude Code once, for every project:

```bash
claude mcp add --scope user symux -- symux mcp
```

Claude Code asks you before each Act tool; stop and forget ask twice. Every action is written to symux's action log,
by « master session ».

It runs until the client closes the connection. Exit status: 0 the client closed · 1 it stopped on an error ·
2 wrong usage.
