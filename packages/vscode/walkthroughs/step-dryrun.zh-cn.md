### 第 3 步：在自动回滚的 Savepoint 事务沙箱中安全试跑 SQL

基于 Node.js 内置 `node:sqlite` 执行零污染事务干跑：

- 按外键拓扑顺序自动生成合成测试数据（`schemadock_generate_seed`）
- 全程包裹在 `SAVEPOINT schemadock_dryrun ... ROLLBACK TO schemadock_dryrun` 中执行
- 返回 `affectedRows`、事务前后行级 Diff 与 `EXPLAIN QUERY PLAN` 全表扫描告警
