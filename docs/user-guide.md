# 体验说明

## 1. 确认设备与输入

当前设备配置对应一加 Ace 6（PLQ110）和 iOS 26.6.2（23G90）。从 PC 通过 USB 发送本地构建的 stage1 与 RAM 启动包。[构建入口](development.md)

## 2. 选择启动配置

RAM 根配置适用于从本地镜像引导。使用已有 UFS 部署时，先核对只读 System 和 APFS Data 的布局、容量与部署记录，再配置启动包。[UFS 部署](https://github.com/iidamie/hackios-xnu-kernel/blob/bb5596d4b187def95ebc5303380de9f4c45dfaa0/devices/ace6/ufs/README.md)

## 3. 日常使用与返回

用按键组合截图并在照片 App 中查看。启用 TrollStore 的 UFS 包可从文件管理器或运行态 USB 安装本地 IPA。使用完后五指同时长按约 1.5 秒，等待系统完成退出并回到 Android。[应用安装与返回](https://github.com/iidamie/hackios-xnu-kernel/blob/bb5596d4b187def95ebc5303380de9f4c45dfaa0/devices/ace6/ipa/README.md)
