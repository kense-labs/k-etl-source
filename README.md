# k-etl-source

K 语言的输入连接器库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

内存换行整数数据源，按批读取、CRLF、末行无换行和可恢复的字节偏移，单批 128 行以内。

## 使用

```k
import etl_source from "kense-labs/k-etl-source@main";
```

[实际接口](etl_source.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 个可能出错的位置和 1 至 8 行批次大小组合，核对失败不消费。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
