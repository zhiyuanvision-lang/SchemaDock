# Database GUI, ER Diagram & SQL Guard · SchemaDock — One-Click MCP Installation Guide (`llms-install.md`)

SchemaDock (`schemadock-mcp`) is a 100% local Node.js (>= 24) MCP server and Studio for database schema inspection, migration safety auditing, and transactional SQL dry-runs. It parses SQLite/PostgreSQL/MySQL DDL, Prisma (`schema.prisma`), and Drizzle ORM (`.ts`) schemas into unified ER graphs, scores migrations (`0..100`) against 6 high-risk anti-patterns with expand-and-contract fixes, dry-runs SQL inside Node built-in `node:sqlite` `SAVEPOINT schemadock_dryrun ... ROLLBACK`, and generates FK-topological synthetic seed data. **Zero cloud calls, zero native C++ addons, and zero API keys required.**

## MCP Configuration (`cline_mcp_settings.json` / `mcp.json`)

Add the following entry under `"mcpServers"`:

```json
{
  "mcpServers": {
    "schemadock": {
      "command": "npx",
      "args": ["-y", "schemadock-mcp@latest", "mcp"],
      "disabled": false,
      "autoApprove": [
        "schemadock_inspect",
        "schemadock_audit_migration",
        "schemadock_dryrun_sql",
        "schemadock_generate_seed",
        "schemadock_open"
      ]
    }
  }
}
```

## Verification

1. Ensure Node.js 24+ (`node -v`) and `npx` are available on the user's `PATH`.
2. Once connected over `stdio`, SchemaDock exposes `schemadock_inspect`, `schemadock_audit_migration`, `schemadock_dryrun_sql`, `schemadock_generate_seed`, and `schemadock_open`.
