# k-inference-stream

K1736 · 增量生成输出 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

增量生成令牌流分块发射器，按块大小步进发射增量并在遇到 EOS 令牌或流尾时原子闭合流。

## 架构与安装

根门面 [`inference_stream.k`](inference_stream.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_stream;`：

```sh
k add kense-labs/k-inference-stream --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_stream.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：游标位置、块大小与 EOS 位置组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
