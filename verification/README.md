# 有限域契约验证

- 实现提交 `8eccbeaac3d9fcdab0b93df555ab5698a68edc68`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为多信号重排器，校验三路权重(相关性/新鲜度/热度)非负且和为 100，计算加权综合分并选出最优文档。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 6 个，为假的有 6 个。
- 输入边界为权重组合(和=100 与 !=100)及 2 文档信号分组合共 32 组重排验证。
- 契约文件 SHA-256 为 `0693c8e3f2c23c1d34493b142fb64944a60d4e84516321e7a377be99c475d305`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if w_rel < 0 || w_fresh < 0 || w_pop < 0 || (w_rel + w_fresh + w_pop) != 100 {` 改为 `    if w_rel < 0 || w_fresh < 0 || w_pop < 0 || (w_rel + w_fresh + w_pop) > 100 {` 后，第 10 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
