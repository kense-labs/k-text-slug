# 有限域契约验证

- 实现提交 `19d9afc18a0bbc8df44e0a93817e6003a3b3504d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为网址短名生成器，将 ASCII 字母转小写、折叠连续分隔符、剔除首尾分隔符并按最大长度安全截断。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 6 个，为假的有 18 个。
- 输入边界为分隔符 -/_/非法空格 与最大长度 0..16 的组合，核对参数校验、长度上界及输出仅含合法小写字母数字与单分隔符。
- 契约文件 SHA-256 为 `c6875bd55a7475c83e13f884d5617df7302f144e320ed6105cd84fc22358a83e`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if max_len < 1 || max_len > 128` 改为 `if max_len < 0 || max_len > 128` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
