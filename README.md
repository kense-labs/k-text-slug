# k-text-slug

K0040 · 网址短名生成 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

网址短名生成器，将 ASCII 字母转小写、折叠连续分隔符、剔除首尾分隔符并按最大长度安全截断。

## 架构与安装

根门面 [`text_slug.k`](text_slug.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_slug;`：

```sh
k add kense-labs/k-text-slug --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_slug.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：分隔符 -/_/非法空格 与最大长度 0..16 的组合，核对参数校验、长度上界及输出仅含合法小写字母数字与单分隔符。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
