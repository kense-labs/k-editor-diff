# k-editor-diff

K1275 · 并排差异视图 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

并排代码差异视图行对齐器，计算左右变更块的视觉对齐行数及填充空槽数，保证左右总高度相等。

## 架构与安装

根门面 [`editor_diff.k`](editor_diff.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import editor_diff;`：

```sh
k add kense-labs/k-editor-diff --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](editor_diff.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：左块行数、右块行数与上下文行数共 48 组并排差异对齐验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
