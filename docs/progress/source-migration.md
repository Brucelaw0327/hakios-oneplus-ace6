# 源码迁移与宿主验证

## 1. 组件来源

| 组件 | 官方基线 |
| --- | --- |
| HakiOS 内核 | 63fc2b4633bac3af8e57dadab9f5a8d4cb940438 |
| HakiOS common | f6255b626910bede2f147b91f763af359119fd9f |
| HakiOS 用户态 | 2573c4a8d80ed143e534d16b5a386efa5b06ccbb |
| TrollStore | 88424f683b2a08f34a3f88985f790f97d84ce1df |

common 的官方历史合并进内核组件。TrollStore 的既有 K90 兼容提交按原作者记录重放到 opa334 的提交历史上，Ace 6 适配随后的源码提交单独记录。顶层 Markdown 布局参考 K90 仓库的 6356a5a01bd401c6b66f2792350189247134e3cb，原 MIT 版权声明保留在 [许可证目录](../../licenses/)。

## 2. 构建和测试

| 项目 | 结果 |
| --- | --- |
| 有效源码对照 | 五种内核配置共核对 735 份文件，覆盖 159 个不同路径。Metal 五种缓存配置逐文件与旧构建对照 |
| XNU | common 从清理了构建产物的 XNU 工作树编译链接。Direct Metal RAM、带 Wi-Fi 的桌面内核和诊断内核分别编译 52、71、72 个编译单元 |
| 用户态 | 构建 AIR/Mesa、Metal 库和插件、UFS init、截图输入桥、触控脚本播放器及 Wi-Fi 配置 |
| 固件与无线网络 | 构建带 128 MiB 低位 DMA 预留的 loader、Mu-Silicium、USB stage1 和 Linux ath12k |
| TrollStore | 构建 arm64e 应用、helper 和 USB inbox，核对包元数据、签名结构与文件摘要 |
| UFS 启动包 | 生成含 APFS Data、NVRAM、Wi-Fi、TrollStore 的 Direct Metal 包，校验 SHA256SUMS |
| 离线回归 | 25 项性能分析测试、1,276 项 UFS 模拟测试及 CPU 调频和调度测试通过 |

本轮使用宿主构建及离线回归。第 33 轮真机结果详见[移植状态](ace6-status.md)。缓冲区完成状态、零拷贝和异步提交均保留在当前源码中。
