# AGENTS.md — <项目名>

<!-- 本文件给 coding agent 看：项目约定、命令、工作流。项目演进时同步更新。 -->

## 设计文档

设计细节以 `doc/design/` 为准（project_object.md 是目标层）。
查询动线：先 `doc/design/00-index.md` 路由表定位到「篇名#节号」，只取该节阅读；
首次接触或跨领域任务先读 birdseye/overview 篇。禁止整篇通读除非任务需要。
改代码动了设计契约时，同步更新对应节，并自查路由表仍指向正确章节。

## 测试

写/改测试前必读原则 doc/testing-guidelines.md。

```bash
# TODO: 填入实际测试命令
```

<!-- TODO: 预期耗时与超时设置（避免 agent 误判超时被杀） -->

## 实际运行调查

调查线上运行问题先读 `investigation/runbook.md`。
案例报告放 `investigation/cases/`（目录结构见 `investigation/README.md`）。

## 工作流约定

- 改进任务由 `need_improve.md` 驱动；完成后更新该文件与 `finished_improvement.md`。
- **提交前需用户明确指示**。
<!-- TODO: 日志规范、分支策略、并行约定等项目特有条款 -->
