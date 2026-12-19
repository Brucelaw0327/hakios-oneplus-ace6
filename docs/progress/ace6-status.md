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

## System03 Wi-Fi 下行验证

- PLQ110（23G90）原版局域网 HTTP 下载为 4.31–4.42 Mbps。启用 Block Ack 后仍会间歇掉速。实测 VHT Operation 字段为宽度 1、中心段 42 和 50。驱动只使用了主 80 MHz 的中心，却在关联请求中声明支持 160 MHz。HT 请求还带有静态空间复用省电标志，限制了双流接收。
- 按 Linux 7.0.14 的 mac80211 关联流程处理新旧 160 MHz 编码，逐个检查 20 MHz 子信道，按实际调谐宽度填写 VHT 能力。修正 SMPS 声明后，固件开始记录双流帧。带宽匹配后，真机在主频率 5200 MHz、中心频率 5250 MHz 下收到 160 MHz 数据帧，TID 0、5、6 均建立 64 帧窗口。
- 宿主 ASan/UBSan 覆盖 33 组信道选择及关联请求、Block Ack 默认值与显式覆盖。Wi-Fi 内核完整构建 77/77。真机在关联后和约 4 分钟后各做三段 20 Mbps UDP 下行，驱动入口估算均为 19.98–20.01 Mbps。提高发送速率后，三段估算为 49.96、79.86、49.91 Mbps。计数按阶段汇总，个别阶段比发送数多 1，不能据此推算精确丢包率。
- 无插桩内核通过 RAM 启动和 USB 双向各 65,536 字节校验。手机端使用临时 RAM 测试程序，每轮通过局域网 HTTP 下载和上传各 4 MiB，三轮下载为 153.64、117.22、148.36 Mbps，上传为 15.42、25.35、20.17 Mbps。公网测速待复核。
- 移除临时测速程序后用相同内核重新启动。设备自动连回 160 MHz，USB 双向各 65,536 字节校验通过，8 次 1400 字节 ICMP 均收到应答。
