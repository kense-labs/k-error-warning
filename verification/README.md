# 有限域契约验证

- 实现提交 `a7299ae7790a39d3b4bd07f14010ccf2fbb08bca`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为分级警告发射与升级器，按 info(0)/warn(1)/error(2) 统计警告，达到拒绝阈值或超出预算时升级为阻断错误。
- [独立判据及枚举](model.k) 生成 46 个观察值，期望为真的有 13 个，为假的有 33 个。
- 输入边界为枚举警告级别 -1..3、拒绝阈值 1..3 与已发计数，核对阈值边界升级与预算上限阻断。
- 契约文件 SHA-256 为 `07b5f16d930d3534c40a609f1f686c8d5e049ce2af5aaa3b94cee256f0b4e56d`。

## 结果

```text
states: 91 generated, 46 distinct, 0 left on queue, depth 2
actions (times enabled): Done=45 Evaluate=45
VERDICT: PASS
states: 93 generated, 47 distinct, 0 left on queue, depth 2
actions (times enabled): Done=46 Evaluate=46
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if level >= sink.deny_level` 改为 `if level > sink.deny_level` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
