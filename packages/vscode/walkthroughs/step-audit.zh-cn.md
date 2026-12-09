### 第 2 步：上线前 0–100 分迁移风险护盾审计

调用 `schemadock_audit_migration` 或在编辑器执行 **SchemaDock: 审计当前迁移 SQL 文件风险**：

- 拦截 `DROP_TABLE`、`DROP_COLUMN` 并生成 Expand-and-Contract 分阶段下线步骤
- 拦截 `TYPE_NARROWING`、`NOT_NULL_WITHOUT_DEFAULT`、`UNINDEXED_FOREIGN_KEY` 与无 `WHERE` 条件的 `UPDATE`/`DELETE`
