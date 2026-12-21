# 警告分级接口草案

建议导入名为 `error_warning`。以下为讨论用伪签名，未承诺 K ABI。

```text
emit_warning(sink, code, level, escalated) -> i64
remaining_budget(sink) -> i64
has_escalated(sink) -> bool
level_name(level) -> const u8[:]
set_werror(sink, enabled)
reset_sink(sink)
warning_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 结构化错误，首个夹具使用「为警告分级构造最小有效结构化错误，调用 emit_warning。对照组覆盖单层和三层嵌套失败」 |
| 成功 | 返回可追溯诊断，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少位置时仍能读取原始原因 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
