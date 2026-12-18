# 一加 Ace 6 更新日志

## 源码仓库重组

- 主仓库固定内核、用户态和 TrollStore 三个子模块。各组件从官方上游建立 Ace 6 分支。
- 板级、Direct Metal、AIR 和 TrollStore 的既有适配归入组件源码。Mesa、XNU、FreeBSD LinuxKPI 和 Linux ath12k 的外部构建补丁继续随各自构建入口维护。
- 延续第 33 轮的 GPU 缓冲区完成状态修复、零拷贝和异步提交。历史故障分析与真机验证见[进度记录](docs/progress/ace6-status.md)，本次宿主验证见[源码迁移](docs/progress/source-migration.md)。
