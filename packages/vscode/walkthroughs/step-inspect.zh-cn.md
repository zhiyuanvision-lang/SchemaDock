### 第 1 步：解析 SQL / Prisma / Drizzle 生成交互式 ER 关系图

在智能体对话框或 SchemaDock Studio 中直接扫描当前仓库的表结构定义：

```text
用 schemadock_inspect 扫描当前仓库的 Schema，生成 ER 图并检查缺失的外键索引
```

- 原生支持 **SQLite / PostgreSQL / MySQL DDL**（`.sql`）、**Prisma**（`schema.prisma`）与 **Drizzle ORM**（`.ts`）
- 自动提取主键、外键关联、唯一约束与复合索引，无需连接线上或本地外部数据库
