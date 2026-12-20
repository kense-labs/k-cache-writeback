# k-cache-writeback

K0692 · 延迟回写 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

写回缓存脏页刷盘器，按 max_flush 上限批量回写脏条目并清除脏标记，保持干净条目计数不变。

## 架构与安装

根门面 [`cache_writeback.k`](cache_writeback.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_writeback;`：

```sh
k add kense-labs/k-cache-writeback --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_writeback.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最大回写数 0..3 与 3 槽位脏标记全部 8 种组合共 32 组回写。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
