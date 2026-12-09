### Step 2: Audit Migrations (0–100 Score) Before Deploy

Run `schemadock_audit_migration` (or command **SchemaDock: Audit Active Migration SQL**) to catch destructive patterns before shipping:

- `DROP_TABLE` & `DROP_COLUMN` (expand-and-contract replacement plan)
- `TYPE_NARROWING` & `NOT_NULL_WITHOUT_DEFAULT`
- `UNINDEXED_FOREIGN_KEY` & `UNBOUNDED_UPDATE_DELETE`
