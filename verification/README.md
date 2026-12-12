# 有限域契约验证

- 实现提交 `5ab0ecde2ed422713126d8bd9efe509c6d3351c9`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.rfc-editor.org/rfc/rfc4648 的 URL 安全字母表编码与严格解码。可选填充及四字符组对齐的 CRLF 折行，解码可接受混合换行。拒绝普通 Base64 专属字符与非零尾位，返回一基行列。未提供 URL 百分号转义。
- [独立判据及枚举](model.k) 生成 204 个观察值，期望为真的有 136 个，为假的有 68 个。
- 输入边界为两种填充方式与 0–16 字节消息、六种折行设置。逐项对照 Python urlsafe_b64encode 与固定行宽分割结果，核对往返、非法宽度和失败不追加。另测专属字符、非零尾位、特殊字符和行列。
- 契约文件 SHA-256 为 `09132af6144b5b2dd31a80a3b0f207cc48d996a59a6743955ef642bdcd1d55b7`。

## 结果

```text
states: 407 generated, 204 distinct, 0 left on queue, depth 2
actions (times enabled): Done=203 Evaluate=203
VERDICT: PASS
states: 409 generated, 205 distinct, 0 left on queue, depth 2
actions (times enabled): Done=204 Evaluate=204
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `wrap > 0 && col > wrap` 改为 `wrap > 0 && col >= wrap` 后，第 7 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
