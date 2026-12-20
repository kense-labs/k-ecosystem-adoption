# k-ecosystem-adoption

K1999 · 下游引用统计 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

下游消费方引用去重统计器，按 (consumer_id, pkg_id) 去重统计指定目标库的独立下游引用仓库数，排除自引用。

## 架构与安装

根门面 [`ecosystem_adoption.k`](ecosystem_adoption.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_adoption;`：

```sh
k add kense-labs/k-ecosystem-adoption --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_adoption.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：重复引用、自引用排除与目标包过滤共 16 组下游引用统计验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
