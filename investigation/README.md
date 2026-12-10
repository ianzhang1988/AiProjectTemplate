# investigation/ — 线上问题调查

调查"实际运行中出了什么问题"（质量、召回、延迟、异常）的工作区。

## 目录结构

```
investigation/
├── runbook.md      # 调查手册：日志事件链、工具用法、对比方法
├── cases/          # 案例报告（日期-主题命名，如 20261204-recall-honesty.md）
└── scripts/        # 调查工具（一次性脚本，不入正式测试）
```

## 用法

1. 遇到问题先读 `runbook.md`，按手册定位。
2. 做成案例的，在 `cases/` 按 `YYYYMMDD-<slug>.md` 命名写报告，格式见 `cases/README.md`。
3. 一次性调查脚本放 `scripts/`，注明用途与日期。
4. 调查结论若触发代码/设计改动，走 `need_improve.md` 流程。
