# 有限域契约验证

- 实现提交 `561def73519fe86508c92d1d22d2b24369d68a64`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为2..36 任意进制有符号整数转换器，解析大小写字母数字输入并输出规范大写目标进制串，往返转换完全可逆。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 24 个，为假的有 16 个。
- 输入边界为源/目标进制 {1,2,10,16,36,37} 与正负及非法数字串组合，核对进制范围校验与往返可逆性。
- 契约文件 SHA-256 为 `ec1d6bcdca630e79a8c206ce59a448c6a0db1f584aa6dd3c0d1481186230889e`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if from_base < 2 || from_base > 36 || to_base < 2 || to_base > 36` 改为 `if from_base < 2 || from_base > 16 || to_base < 2 || to_base > 36` 后，第 8 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
