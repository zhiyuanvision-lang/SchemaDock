### Step 3: Dry-Run SQL Inside a Rolled-Back Savepoint

Execute candidate SQL/DML safely inside Node.js built-in `node:sqlite`:

- Automatic FK-topological synthetic seed data (`schemadock_generate_seed`)
- Runs inside `SAVEPOINT schemadock_dryrun ... ROLLBACK TO schemadock_dryrun`
- Reports `affectedRows`, before/after row diffs, and `EXPLAIN QUERY PLAN` full-scan warnings
