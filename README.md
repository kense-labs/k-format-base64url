# k-format-base64url

K0348 · 网址安全编码 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc4648 的 URL 安全字母表编码与严格解码。可选填充及四字符组对齐的 CRLF 折行，解码可接受混合换行。拒绝普通 Base64 专属字符与非零尾位，返回一基行列。未提供 URL 百分号转义。

## 架构与安装

根门面 [`format_base64url.k`](format_base64url.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import format_base64url;`：

```sh
k add kense-labs/k-format-base64url --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](format_base64url.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两种填充方式与 0–16 字节消息、六种折行设置。逐项对照 Python urlsafe_b64encode 与固定行宽分割结果，核对往返、非法宽度和失败不追加。另测专属字符、非零尾位、特殊字符和行列。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
