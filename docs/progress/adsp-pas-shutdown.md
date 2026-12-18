# ADSP PAS 关停调查

状态为未解决，专项真机试验已暂停。设备为一加 Ace 6（PLQ110），测试使用 System03，系统构建号为 23G90。主 ADSP 的 PAS 关停在延后停止时反复收到 SCM `INTERRUPTED`，耗尽调用预算。第 67 轮验证了 SSCTL 的成功应答和独立的 shutdown-ready 事件，仍未取得主 DSP 和 DTB 的关停确认。该结果必须作为失败继续传播，相关资源保留到固件确认释放或整机复位。扬声器低音量播放已另行验收，完整退出仍待验证。[播放验收](ace6-status.md#system03-扬声器播放验收)

## 原始资料

从工作区根目录索引 `hakios/ios26-work/ace6-23g90-resident/hardware-system03-speaker-<轮次>*` 可找到第 01–53 轮，从 `build-env/artifacts/system03-speaker-<轮次>*/hardware` 可找到第 54–67 轮。第 58 轮另有 `58b` 补测。`host.txt` 记录启动、USB 和回到 Android 的结果，`runtime-log-*.txt` 记录 XNU 阶段，部分轮次另有退出快照。镜像、固件、原始控制台和设备身份仅在本地保留。

表中「无终态」表示现存日志未捕获 PAS 成功或超时。返回 Android、收到 STOP_ACK 和收到 SSCTL ready 各有独立含义，PAS 成功以主 DSP 与 DTB 的实际关停应答为准。

## 第 01–64 轮

| 轮次 | 现场记录 |
| --- | --- |
| 01、02、03、04、05、06 | 各轮均通过运行态 USB，回到 Android。无 PAS 终态。 |
| 07、08、09、10 | 各轮均通过运行态 USB，回到 Android。无 PAS 终态。 |
| 11 | 主动退出，扬声器退出摘要为 `phase=0 ready=0 PAS=0/0 safe=1`。本启动未走到 PAS 关停。 |
| 12 | AOSS `load_state`、ADSP READY 和 GPR 就绪均有记录。无 PAS 终态。 |
| 13、14 | 两轮 STOP 均未确认。主 PAS 各调用 64 次，结束时仍为 `INTERRUPTED`。 |
| 15、16、17、18、19 | STOP_ACK 分别为 42、38、38、45、45 ms，主 PAS 仍失败，调用次数分别为 64、64、55、54、51。第 16 轮的主机记录未确认 Android 回连。 |
| 20 | 跳过 GPR，45 ms 收到 STOP_ACK，55 次调用后主 PAS 仍失败。 |
| 21、22 | 改变续调用节奏，仍收到 STOP_ACK。主 PAS 分别调用 1,204 和 740 次后失败。 |
| 23 | 早停基线。主 DSP 和 DTB PAS 分别调用 38 和 5 次，均成功。 |
| 24 | 保留资源。收到 STOP_ACK，主 PAS 调用 234 次后失败。 |
| 25 | 禁用深度空闲。收到 STOP_ACK，主 PAS 调用 219 次后失败。 |
| 26 | 延长调用预算。确认 STOP_ACK，无 PAS 终态。 |
| 27 | Wi-Fi 先处理。确认 STOP_ACK，无 PAS 终态。 |
| 28 | SSCTL shutdown-ready 已收到，主 PAS 调用 707 次后失败。 |
| 29 | 独立停止，捕获 SSCTL shutdown-ready，无 PAS 终态。 |
| 30 | 对齐代理资源接管释放时序。接管和 SSCTL ready 均完成，主 PAS 调用 54 次后失败。 |
| 31 | 记录主 PAS 入场和返回，调用 56 次后失败。 |
| 32 | 使用 SCM A6 续调用，主 PAS 调用 52 次后失败。 |
| 33 | 主 PAS 前追加 DDR 投票，调用 54 次后失败。 |
| 34 | 观察 SMP2P awake，主 PAS 调用 57 次后失败。 |
| 35 | 记录 sleep stats，主 PAS 调用 54 次后失败。 |
| 36 | 系统运行时长对照。记录 AOSS 应答，无 PAS 终态。 |
| 37、38 | 两轮关闭 Wi-Fi，均看到 STOP_ACK，均在未观测到接管时失败。主 PAS 分别调用 53 和 52 次。 |
| 39 | 关闭 Wi-Fi 并固定 CPU0，主 PAS 调用 1,569 次后失败。 |
| 40 | 重复早停基线。主 DSP 和 DTB PAS 分别调用 45 和 11 次，均成功。 |
| 41 | Crypto 资源循环对照，主 PAS 调用 1,535 次后失败。 |
| 42 | 不提交 `rproc_ddr` 的早停对照。主 DSP 和 DTB PAS 均成功。 |
| 43 | 仅去掉 `LP0` 的早停对照。主 DSP 和 DTB PAS 均成功。 |
| 44 | 去掉 `LP0` 后保留完整启动流程，主 PAS 调用 61 次后失败。 |
| 45 | 去掉 `LP0` 后延迟停止，主 PAS 调用 54 次后失败。 |
| 46 | 延迟停止并保留代理资源，主 PAS 调用 53 次后失败。 |
| 47 | 延迟停止的 IPCC 对照，主 PAS 调用 54 次后失败。 |
| 48 | 延迟停止的启动 CPU 对照，主 PAS 调用 633 次后失败。 |
| 49 | 接管后很快停止。捕获主 PAS 进入，无 PAS 终态。 |
| 50 | 同镜像 READY 后约 1 ms 启动独立停止。主 DSP 和 DTB PAS 均成功。 |
| 51 | 同镜像 READY 后约 4,008 ms 启动独立停止，主 PAS 调用 1,512 次后失败。 |
| 52、53 | READY 后约 52 ms 观测到接管后立即停止。分别释放和保留代理资源，主 PAS 各调用 1,521 和 1,484 次后失败。 |
| 54、55 | 尝试捕获 SCM IRQ 和关停窗口。均通过运行态 USB 并回到 Android，无 PAS 终态。 |
| 56 | 初始化取证记录 `wifi=0 lowdma=0/0`。无 PAS 终态。 |
| 57 | 接管后、启动播放前停止。STOP_ACK 为 45 ms。主 PAS 调用 55 次，约 509 ms 后仍为 `INTERRUPTED`。采样未观察到 GIC 994 活动。 |
| 58、58b | 第 58 轮无启动日志。补测允许最多 8 s，捕获主 PAS 进入，设备已回 Android，实际调用总时长及终态未知。 |
| 59 | 确认按 VCD 提交 `rproc_ddr` 释放，主 PAS 调用 58 次后仍失败。 |
| 60 | 不启动 GPU 的对照，主 PAS 调用 56 次后仍失败。 |
| 61 | 尝试读取 DRV2 低功耗槽。探针沿用 8 条命令上限，快照被跳过。主 PAS 调用 56 次后失败。 |
| 62 | DRV2 版本 `0x30800`、配置 `0x800c8104`，实际每槽 16 条。sleep 槽 3–4 和 wake 槽 5–6 在采样点均空闲，命令掩码为零。主 PAS 调用 54 次后超时。 |
| 63 | 改为 `rproc_ddr`、AOSS `load_state=on`、代理电源轨的顺序。AOSS 应答先于代理轨请求，主 PAS 调用 1,497 次后超时。 |
| 64 | ADSP 请求改用 100 字节 QMP 帧并校验邮箱边界。AOP 消费帧，ADSP 接管并给出 STOP_ACK，主 PAS 调用 55 次后超时。 |

## 第 65–67 轮补充验证

| 轮次 | 现场记录 |
| --- | --- |
| 65 | USB 双向各 64 KiB，GPU 到阶段 23，WLAN 14 条 PDC 被消费。在 ADSP `rproc_ddr` 确认后失去运行态 USB，未捕获 ADSP QMP 或 PAS 终态。 |
| 66 | WLAN 成功后保留公共 AOSS 通道。AOP 消费 ADSP 的 100 字节请求，代理轨接管和 GPR 就绪。主 PAS 在 501 ms 内返回 54 次 `INTERRUPTED`，WAITQ 计数为零。 |
| 67 | 校验 SSCTL 服务来源、事务号、消息长度和 QMI result TLV，并分别记录成功应答与关停就绪。事务端口随事务结束释放，GLINK 保留到 PAS 完成。主 PAS 在 501 ms 内返回 52 次 `INTERRUPTED`，WAITQ 计数为零，主 DSP 与 DTB 仍未确认关停。 |

三个补充轮次均确认 Android A 槽重新启动。第 67 轮的 USB 停止请求触发退出流程，按键和触控在请求关停 ADSP 前停用。回到 Android 后，InputManager 重新枚举了触屏、电源键及 GPIO 按键。

此前的完整音频包已校验固件容器内 58 个文件，初始化两路 TFA9866，并完成 4 个静音 PCM 缓冲。退出时播放图关闭、DSP 侧缓冲映射解除、GLINK 音频通道关闭，SSCTL 报告 ready。主 PAS 在 509 ms 超时，AP 侧 SMMU 映射和 DMA 保留。

第 47 轮在主 PAS 前完成 1 次 GLINK 和 5 次 SMP2P 通知处理，IPCC 队列读值为 `0xffffffff`。关闭 Wi-Fi 且跳过音频客户端时，另有对照在 STOP_ACK 后读到 SMEM 606 和 613 均为零，仍超时。第 62 轮分别在启动资源投票前、接管代理释放前后及主 PAS 前后读取 DRV2。采样点的切换序列 busy 和 complete 均为零。

## 已确认的缺陷和排除范围

- AOSS 两个调用方的握手、帧边界和邮箱消费确认不一致，WLAN 还会在 PDC 完成后提前关闭共享通道。统一状态机，按客户端协议发送帧，保留已提交但未确认的消息和通道所有权。第 66 轮确认 WLAN 和 ADSP 可以先后使用同一通道。
- RPMh 固定容量会影响可用性判定，TCS 的完成需要核对已发送命令的状态，BCM 同一 VCD 需要以末条命令提交。正式公共代码按硬件配置和 CMD_DB 元数据校验，并保留未确认的请求。
- SCM 调用方此前各自实现部分传输协议。公共传输保留 A6 续调用、WAITQ、标准调用忙重试、扩展参数和未结束会话，延续实际错误。第 66–67 轮的超时没有出现 WAITQ 返回码。
- SSCTL 必须分别确认 QMI 应答与 shutdown-ready 并管理事务端口。第 67 轮已验证该等待链路，改动随扬声器移植纳入内核。完整 PAS 关停仍待验证。
- 第 15–22、28 和 67 轮说明，缺少 STOP_ACK 或 SSCTL 确认都不是触发已观察超时的必要条件。第 20、37–39、57、60 轮分别表明 GPR、Wi-Fi、播放或 GPU 活动并非相应失败现场的必要条件。第 44–48、52–53 轮说明，单独去掉 `LP0`、保留代理资源、改 IPCC 或改变调用 CPU 均未消除所测失败。第 23、40、42、43、50 轮证明早停在对应状态可以完成。

## 恢复调查的切入点

1. 由第 50–53 轮的时间分界出发，对齐原厂和移植端在 READY、接管、STOP_ACK 到主 PAS 入口的状态。比较电源域引用、代理轨、时钟、互连请求和固件可见的共享状态，记录首个差异。
2. 按同一 DRV 和客户端核对原厂 wake/sleep 投票的提交与撤销，先确定电源域过渡时序与所有权。第 62 轮空槽仅提供采样时刻的状态。
3. 独立确认原厂实际 SCM IRQ 的使能与投递条件，并核对 `INTERRUPTED` 原调用寄存器和 A6 延续上下文。现有采样未证明 IRQ 994、WAITQ 或安全固件内部的具体阻塞点。

原厂对照固定到 OnePlusOSS SM8750 的 `affd9c73e846c6a0e4c8d564f5baedd448a65570`。[AOSS](https://github.com/OnePlusOSS/android_kernel_oneplus_sm8750/blob/affd9c73e846c6a0e4c8d564f5baedd448a65570/drivers/soc/qcom/qcom_aoss.c) · [RSC](https://github.com/OnePlusOSS/android_kernel_oneplus_sm8750/blob/affd9c73e846c6a0e4c8d564f5baedd448a65570/drivers/soc/qcom/rpmh-rsc.c) · [BCM voter](https://github.com/OnePlusOSS/android_kernel_oneplus_sm8750/blob/affd9c73e846c6a0e4c8d564f5baedd448a65570/drivers/interconnect/qcom/bcm-voter.c) · [SCM](https://github.com/OnePlusOSS/android_kernel_oneplus_sm8750/blob/affd9c73e846c6a0e4c8d564f5baedd448a65570/drivers/firmware/qcom_scm-smc.c) · [Q6V5 PAS](https://github.com/OnePlusOSS/android_kernel_oneplus_sm8750/blob/affd9c73e846c6a0e4c8d564f5baedd448a65570/drivers/remoteproc/qcom_q6v5_pas.c) · [SysMon](https://github.com/OnePlusOSS/android_kernel_oneplus_sm8750/blob/affd9c73e846c6a0e4c8d564f5baedd448a65570/drivers/remoteproc/qcom_sysmon.c)
