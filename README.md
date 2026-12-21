# CarWake

面向小米 CarWith（`com.miui.carlink`）的 LSPosed / Xposed 模块，当前版本 **v2.20**，适配 CarWith 4.0.25。

## 功能

- **语音唤醒改道**：CarWith 新版把 `VoiceService` 改为不导出，跨进程启动被拒，导致“唤醒车机端小爱”失效。模块在 carlink 进程内注册桥接接收器，由 voicetrigger 侧发广播，再在进程内启动服务，效果等同点击车机上的小爱图标。
- **音乐卡片封面修复**：部分播放器下 CarWith 把封面地址拼成 `kugou://song/<hash>`，图片无法解码。模块改为使用 MediaSession 提供的真实封面地址。
- **歌词与封面切换修复**：修正歌词区点击的放行逻辑，封面模式与歌词模式可以双向切换；封面模式下点击歌词区域也能切回封面。
- **浅色模式歌词配色**：非深色模式下把不可见的歌词默认色替换为可读的深色。
- **启动项（上车自动打开应用）**：修复 CarWith 4.0.25 改混淆后内部类名从 `p6.i0` 变为 `q6.i0`，导致启动项里“音乐”步骤报 `ClassNotFoundException` 而失效的问题（已兼容两个类名）。

模块作用域只有三个包：`com.miui.voiceassist`、`com.miui.voicetrigger`、`com.miui.carlink`。

## 环境要求

- 已 Root 并安装 LSPosed（或 API 93 以上的 Xposed 框架）
- Android 8.0（API 26）及以上
- 小米 CarWith 4.0.25（其他版本的内部类名可能不同，未测试）

## 安装

1. 安装 `CarWake.apk`。
2. 在 LSPosed 中启用 CarWake，作用域勾选上面三个包（模块已声明默认作用域，通常只需确认）。
3. 强行停止 CarWith 后重新连接车机。

卸载或停用模块后，CarWith 恢复原始行为。

## 从源码构建

工程的主体是手写的 smali，不需要 Android SDK 或 Gradle。

依赖：python3、[smali](https://github.com/google/smali) 汇编器（`smali` 在 PATH 中）、JDK（`jarsigner`、`keytool`）。

```sh
python3 tools/build.py
```

产物为仓库根目录的 `CarWake.apk`。版本号在 `tools/make_axml.py` 顶部的 `versionCode` 和 `versionName` 中修改。

`build.py` 默认会生成一个测试用签名密钥，这样签出的 APK 与发布版签名不同，不能覆盖安装发布版，需要先卸载。要沿用已有密钥，设置以下环境变量：

```sh
CARWAKE_KEYSTORE=/path/to/keystore.jks \
CARWAKE_KEY_ALIAS=carwake \
CARWAKE_STOREPASS=*** CARWAKE_KEYPASS=*** \
python3 tools/build.py
```

发布版使用的签名密钥不在本仓库中。

## 目录结构

```
AndroidManifest.xml   清单的可读版本（仅供阅读，构建时由 make_axml.py 生成二进制清单）
apktool.yml
assets/xposed_init    模块入口类
res/values/arrays.xml 模块作用域
smali/com/eta/carwake/
  CarWakeHook.smali   全部 hook 逻辑
  SettingsActivity.smali / ConfigProvider.smali
  CarWakeHook$Nn.smali 各 hook 的回调
tools/make_axml.py    生成二进制 AndroidManifest.xml
tools/build_arsc.py   生成 resources.arsc
tools/build.py        组装并签名 APK
docs/v1.65-analysis.md 最初对 v1.65 原版 APK 的逆向分析记录
```

## 已知限制

- 仅在 CarWith 4.0.25 上验证过，CarWith 升级后可能需要重新适配。
- v2.19 的封面/歌词切换在手机单机模拟投屏环境下验证通过，真车环境下的表现以实际使用为准。
- 深色模式下的歌词配色未做调整。

## 说明

本项目通过分析 CarWith 的内部实现与之交互，与小米官方无关。CarWith 及相关名称归其所有者所有。
