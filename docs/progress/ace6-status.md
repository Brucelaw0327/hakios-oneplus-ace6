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

上表为源码迁移前的真机结果。源码重组的宿主结果见[构建与回归](source-migration.md)，历次 bring-up 记录见[设备文档](https://github.com/iidamie/hackios-xnu-kernel/blob/bb5596d4b187def95ebc5303380de9f4c45dfaa0/devices/ace6/README.md)。

## System03 公共平台层验收

- AOSS、RPMh 和 SCM 按 OnePlus SM8750 源码复核。宿主测试覆盖 QMP 回收、TCS 应答、BCM 聚合、SCM 续调用和 WAITQ。Wi-Fi 开启及关闭的内核分别完整编译并链接 72 和 54 个编译单元。
- PLQ110 的 23G90 RAM 启动确认 USB 双向各 65,536 字节、AOP 消费 WLAN 14/14 条 PDC、无线接口注册、A830 阶段 23、SpringBoard Metal 命令完成与 9 张非黑帧、按键及触控驱动就绪、UFS System 只读切根和 APFS Data 读写挂载。
- USB 请求退出后，WLAN 复位，Data 同步及刷新返回零且请求列表已恢复。设备回到 Android A 槽。UEFI 最终日志与复位原因未取得，与原 System03 退出对照的日志覆盖范围一致。此轮验证覆盖无线初始化，关联与吞吐未测。
- ADSP PAS 关停超时保持未解决，暂停新增专项实机试验。扬声器、完整 PAS 关停和硬件 WAITQ 未纳入本次公共层验收。[ADSP 调查](adsp-pas-shutdown.md)

## System03 扬声器播放验收

- PLQ110 的 iOS 26.6.2（23G90）RAM 启动使用 K90 的 AudioReach 异步播放链路、Ace 6 的 LPASS 映射及双 TFA9866 功放。用户确认低音量实际出声。
- HAL 记录播放 110.01 秒，写入未丢帧。AudioReach 提交和完成各 5,557 个周期，排空时积压、在途和完成错误均为零，功放随后下电。
- Wi-Fi 开启及关闭的内核分别完整编译并链接 77 和 61 个编译单元。当前真机配置为 Wi-Fi 开启，并核对了 USB 双向各 65,536 字节。PAS 关停专项继续暂停。
