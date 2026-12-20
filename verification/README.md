# 有限域契约验证

- 实现提交 `fcc17e71a3a83dfe181265962eb14446d3f813f9`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为冷启动分段测量器，基于单调检查点时间戳分解各阶段耗时并识别最慢启动瓶颈阶段。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 5 个，为假的有 4 个。
- 输入边界为4 个启动检查点单调/逆序组合共 24 组冷启动分段分析。
- 契约文件 SHA-256 为 `b1071c3fbefc2bb18250687174194cc1a78cabdc1a52db2ce280f96708cd636d`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if dur > slow_dur {` 改为 `        if dur >= slow_dur {` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
