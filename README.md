# k-etl-source

K0742 · 输入连接器 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

内存换行整数数据源，按批读取、CRLF、末行无换行和可恢复的字节偏移，单批 128 行以内。

## 架构与安装

公开接口与实现位于 [`etl_source.k`](etl_source.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_source;`：

```sh
k add kense-labs/k-etl-source --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_source.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：8 个可能出错的位置和 1 至 8 行批次大小组合，核对失败不消费。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
