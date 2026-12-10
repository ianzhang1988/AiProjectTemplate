# <项目名>

> AI 项目模板。开新项目时复制本目录，替换占位内容（`<尖括号>` 部分）。

**使用方法**：

1. 复制本目录为新项目根目录。
2. 全局替换项目名（目录名、本文件、AGENTS.md、project_object.md）。
3. 填写 `project_object.md`（目标层）与 `doc/design/`（设计层）。
4. 代码放入 `src/`（语言不限），测试放入 `tests/`。

## 目录说明

```
├── project_object.md   # 项目目标与核心概念（目标层，先填这个）
├── AGENTS.md           # 给 coding agent 的工作约定
├── doc/                # 设计文档与测试原则
│   ├── design/         #   设计文档（00-index.md 为路由表）
│   └── testing-guidelines.md
├── investigation/      # 线上问题调查：runbook + 案例
├── src/                # 代码（空，待填）
├── tests/              # 测试（空，待填）
├── scripts/            # 一次性/辅助脚本
├── data/               # 运行时数据（gitignore）
└── logs/               # 日志（gitignore）
```

## 架构

<!-- TODO: 用 mermaid 画架构简图，参考：在线流程 / 离线流程 / 数据层 -->

## 当前实现要点

<!-- TODO: 3-6 条要点，随项目演进更新 -->
