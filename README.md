# <项目名>

> AI 项目模板。开新项目时复制本目录，替换占位内容（`<尖括号>` 部分）。

**使用方法**：

```bash
scripts/init_project.sh <项目名>   # 在当前目录生成 ./<项目名>/（已替换项目名、已删 .git 与本脚本）
```

（也可手动复制本目录并自行替换项目名。）

1. 填写 `project_object.md`（目标层）与 `doc/design/`（设计层，各篇分工见 doc/design/README.md）。
2. 代码放入 `src/`（语言不限），测试放入 `tests/`。

文件内的 `<尖括号>` 占位与 `<!-- TODO -->` 注释即待填项，随填随删。

## 目录说明

```
├── project_object.md   # 项目目标与核心概念（目标层，先填这个）
├── AGENTS.md           # 给 coding agent 的工作约定
├── need_improve.md     # 改进任务清单（驱动迭代）
├── finished_improvement.md  # 已完成改进归档
├── review/             # 系统性代码审查
│   └── do_review.md    #   流程文档（入库，含"过程文件不提交"约定）；执行审查可选，但目录与 .gitignore 白名单请保留
├── doc/                # 设计文档与测试原则
│   ├── design/         #   设计文档（层次与各篇分工见 doc/design/README.md）
│   └── testing-guidelines.md
├── investigation/      # 线上问题调查：runbook + 案例
├── src/                # 代码（空，待填）
├── tests/              # 测试（空，待填）
├── scripts/            # 一次性/辅助脚本
├── data/               # 运行时数据（gitignore）
└── logs/               # 日志（gitignore）
```

## 架构

<!-- TODO: 对外速览的 mermaid 简图（数据/控制如何流动），一句话能讲清即可。
     内部细节（组成部分、关键链路）放 doc/design/01-birdseye.md，两处不要重复维护。 -->

## 当前实现要点

<!-- TODO: 3-6 条要点，随项目演进更新 -->
