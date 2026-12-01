# linux-package-builder

从已暂存的文件树构建 Debian 二进制包，保留包控制信息并验证输出元数据。

运行 `./run.sh staging package.deb`，staging/DEBIAN/control 指定包名、版本、架构及依赖。SOURCE_DATE_EPOCH 控制归档时间。CI 实际生成并解包执行测试包。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
