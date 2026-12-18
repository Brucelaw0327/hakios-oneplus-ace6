# 移植状态

验证设备为一加 Ace 6（PLQ110），系统基线为 iOS 26.6.2（23G90）。

| 子系统 | 真机验证范围 |
| --- | --- |
| 启动与退出 | 从 RAM 引导进入桌面，五指长按返回 Android |
| 显示与触控 | Direct Metal 桌面滑动、电源键与音量键组合截图、相册显示、QQ 球球人动画 |
| 存储 | UFS System 切根、APFS Data 挂载和退出时回写 |
| USB | iOS 运行态双向各 65,536 字节校验，之后通过分块传输安装本地 IPA |
| 应用 | 酷安与 QQ 安装及启动。已测试范围包括 QQ 球球人页面，其他页面与应用仍按场景验证 |

QQ 球球人修复通过缓冲区完成状态决定何时可复用 Metal 缓冲区，保留零拷贝和异步提交。第 33 轮真机观察及 183 个独立采样帧均未出现此前的错位频闪。[Metal 缓冲区实现](https://github.com/iidamie/hackios-xnu-userland/blob/cde2c82209311da20afe65b4e696e3c9ab20a9f7/userland/src/metal/annibalemetal_completion.inc)

[设备文档](https://github.com/iidamie/hackios-xnu-kernel/blob/bb5596d4b187def95ebc5303380de9f4c45dfaa0/devices/ace6/README.md)保留历次 bring-up 记录。上述为迁移前的真机结果。源码重组后的宿主结果见[构建与回归](source-migration.md)。
