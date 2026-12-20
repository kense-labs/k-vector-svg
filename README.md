# k-vector-svg

K1442 · 可缩放图形读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K SVG 文档头与路径指令解析器，校验 <svg> 与 </svg> 闭合、viewBox 合法正尺寸并统计 M/L/C/Z 指令数。

## 架构与安装

根门面 [`vector_svg.k`](vector_svg.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_svg;`：

```sh
k add kense-labs/k-vector-svg --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_svg.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：SVG 闭合、viewBox 宽高与路径指令序列共 24 组 SVG 解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
