# k-search-rerank

K0715 · 多信号重排 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多信号重排器，校验三路权重(相关性/新鲜度/热度)非负且和为 100，计算加权综合分并选出最优文档。

## 架构与安装

根门面 [`search_rerank.k`](search_rerank.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_rerank;`：

```sh
k add kense-labs/k-search-rerank --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_rerank.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：权重组合(和=100 与 !=100)及 2 文档信号分组合共 32 组重排验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
