# k-error-warning

K0080 · 警告分级 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

分级警告发射与升级器，按 info(0)/warn(1)/error(2) 统计警告，达到拒绝阈值或超出预算时升级为阻断错误。

## 架构与安装

根门面 [`error_warning.k`](error_warning.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_warning;`：

```sh
k add kense-labs/k-error-warning --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_warning.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举警告级别 -1..3、拒绝阈值 1..3 与已发计数，核对阈值边界升级与预算上限阻断。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
