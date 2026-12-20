# k-binaryfmt-core

K1173 · 进程转储元数据 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

进程核心转储（ELF PT_NOTE）解析器，按 4 字节对齐步进遍历所有 note 条目并确保名称与描述载荷不越界。

## 架构与安装

根门面 [`binaryfmt_core.k`](binaryfmt_core.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_core;`：

```sh
k add kense-labs/k-binaryfmt-core --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_core.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：note 名称/描述长度对齐与截断样本共 24 组核心转储注释解析。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
