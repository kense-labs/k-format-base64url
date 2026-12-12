# k-format-base64url

K0348 · 网址安全编码 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc4648 的 URL 安全字母表编码与严格解码。可选填充及四字符组对齐的 CRLF 折行，解码可接受混合换行。拒绝普通 Base64 专属字符与非零尾位，返回一基行列。未提供 URL 百分号转义。

## 使用与验证

在消费项目运行 `k add kense-labs/k-format-base64url` 和 `k lock`，然后在源码中使用 `import format_base64url;`。

[实现](format_base64url.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两种填充方式与 0–16 字节消息、六种折行设置。逐项对照 Python urlsafe_b64encode 与固定行宽分割结果，核对往返、非法宽度和失败不追加。另测专属字符、非零尾位、特殊字符和行列。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
