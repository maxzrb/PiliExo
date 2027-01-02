# PiliExo AI 工作状态

- [v27.1.2.1](https://github.com/maxzrb/PiliExo/releases/tag/v27.1.2.1) 已于 2027-01-02 19:42（北京时间）发布为 GitHub Latest，同步到 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/files)。标签对象 `b707f2b4d2adef7d90849e6fcc29af4ac366be89`，对应源码 [`91743ab844532e7e1c015f8854bc3e9c9dd2a336`](https://github.com/maxzrb/PiliExo/commit/91743ab844532e7e1c015f8854bc3e9c9dd2a336)。Android 版本为 27.1.2+1，versionCode 66。 Release ID 为 507549774。
- 修复外链返回后全部动态空白、切换分 P 继承旧进度。同步 PiliPlus 12 项，其中 2 项部分适配，新增分 P 顺序播放、独立下载质量偏好和动态详情等页面的分栏拖动。PiliNara 本轮无新增。
- ARM64 复用荣耀 MEP-AN00 上候选包 `b29e969994b1ec9ac0567de7128e36540adff9b6-sync-link-test-d00ead0b9140` 的覆盖安装、冷启动、外链返回、分 P 连播和缓存页往返验收，手机回读 SHA-256 为 `4860c0ff1b149718ada633aa34d9f834ea8ce8f3ccd19df89e10f8b8bbbb172e`。对比 2,162 个候选输入文件，仅两处版本字段变化。正式包使用相同证书，DEX、原生库和资源与候选包逐项一致，清单仅版本字段变化，其他差异限于重新编译的 AOT 和签名清单。两版发布信息不同。按项目规则未重装正式包，ARMv7 未上机。
- 本机 Flutter 3.50.3 和 JDK 21 构建。全量 Flutter 测试 693 项通过，正式元数据下另跑版本与更新测试 14 项，上一版更新逻辑对照新清单 6 项通过。静态分析 lib、test、tool、packages，0 错误、0 警告、166 条提示。Android 40 项、工具 28 项和原生策略 7 项沿用同轮已验记录。两个架构均核对 AOT 版本、源码提交和更新说明，原证书 V2 签名、16 KB 对齐、插件注册和定制原生库检查通过。
- GitHub 三项资产的 digest 与本地一致。ModelScope 两个 APK 的 HEAD 长度、X-Linked-ETag 以及校验清单内容均与本地一致。GitHub Actions 保持禁用。
- 后续查新从 PiliPlus `c7f709048`、PiliNara `d93e3e9d7` 继续。候选和暂缓项见[上游同步台账](../上游同步台账.md)。
- [PiliExo_android_v27.1.2.1_arm64-v8a.apk](https://github.com/maxzrb/PiliExo/releases/download/v27.1.2.1/PiliExo_android_v27.1.2.1_arm64-v8a.apk) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v27.1.2.1/PiliExo_android_v27.1.2.1_arm64-v8a.apk)，33,279,983 字节，SHA-256 `b7611d321eb1c7dfbbab871b1f02d0a91b279aff1dad358e8166f2f2645ea09c`。
- [PiliExo_android_v27.1.2.1_armeabi-v7a.apk](https://github.com/maxzrb/PiliExo/releases/download/v27.1.2.1/PiliExo_android_v27.1.2.1_armeabi-v7a.apk) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v27.1.2.1/PiliExo_android_v27.1.2.1_armeabi-v7a.apk)，33,392,204 字节，SHA-256 `9116a489a1981d652c81ff0093d9fcc16532e9851425e147000cfa8fcca6a002`。
- [SHA256SUMS.txt](https://github.com/maxzrb/PiliExo/releases/download/v27.1.2.1/SHA256SUMS.txt) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v27.1.2.1/SHA256SUMS.txt)，SHA-256 `602940990a4c6a18fededa110fdbf9879d8e39beecbbe4a2d619576f60e87c77`。

- 2026-12-31 19:50（北京时间）[v26.12.31.1](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.31.1) 已发布为 GitHub Latest，Release ID 为 505294850。[ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.31.1) 修订为 `bfaabe43d4ce94fc568b4cd06ce91369f0f53b28`。应用 26.12.31+1，Android versionCode 65。标签对象 `9e12400cc700681c225b1703551e98f329121771`，标签源码与两个 APK 的 AOT 均为 `3fe607dcfd44cefa78f29a7f0bedd9e2b5ac1348`。
- 发布 17 个独立上游适配主项，含 P13、N01 两项部分适配。另有推荐页头像首帧裁剪、离线进度保护及静音后台播放提示。荣耀测试机上静音直接回桌面仍可能冻结，亮屏画中画或保持一格音量的短时对照均可连续播放。
- 荣耀 MEP-AN00（API 37）已从候选包覆盖安装 arm64 正式包。设备端 APK 哈希与本地一致，首次安装时间不变。系统记录两次冷启动（289 和 258 毫秒），未见插件注册异常。手机在截取首页前切出，正式包未复核首页交互。首页操作、离线续播和后台播放沿用候选包 `7527b039ae12102445a5ab845827e3743c6a2252-wifi-test-4673caf72e30` 的记录。两次构建的应用源码、依赖、ARM64 DEX 和 10 个原生库一致，版本与内嵌发布说明不同。ARMv7 未上机。
- 本机 Flutter 3.50.3、原证书。全量 Flutter 测试通过 681 项。静态分析范围为 lib、test、tool 和 packages，0 错误、0 警告、165 条提示。带正式元数据运行版本与更新测试 14 项，上一版更新逻辑配合本版清单另测 7 项，均通过。未执行真实旧版应用内在线升级。签名、AOT、29 个原生插件、DEX 注册、音频 JNI、定制 mpv、FFmpeg、R8 和 16 KB 对齐检查通过。
- GitHub 三个资产 digest、ModelScope 两个 APK 的 HEAD 长度和 X-Linked-ETag、镜像校验清单均匹配。Latest 和三个公开下载链接均返回 200，默认分支 README 已核对。Actions 保持关闭。
- 后续查新从 PiliPlus `214d29025`、PiliNara `d93e3e9d7` 继续，旧候选和暂缓项见[上游同步台账](../上游同步台账.md)。
- [PiliExo_android_v26.12.31.1_arm64-v8a.apk](https://github.com/maxzrb/PiliExo/releases/download/v26.12.31.1/PiliExo_android_v26.12.31.1_arm64-v8a.apk) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.12.31.1/PiliExo_android_v26.12.31.1_arm64-v8a.apk) · 33,268,457 字节，SHA-256 为 `043012ae435fec45c46653248b45859281e448b30e8056867a05428bf5f337a2`。
- [PiliExo_android_v26.12.31.1_armeabi-v7a.apk](https://github.com/maxzrb/PiliExo/releases/download/v26.12.31.1/PiliExo_android_v26.12.31.1_armeabi-v7a.apk) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.12.31.1/PiliExo_android_v26.12.31.1_armeabi-v7a.apk) · 33,369,655 字节，SHA-256 为 `db1aa57e43e345d31d36b0af56facb813a98daccaf00e33eaa995cf6877d9061`。
- [SHA256SUMS.txt](https://github.com/maxzrb/PiliExo/releases/download/v26.12.31.1/SHA256SUMS.txt) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.12.31.1/SHA256SUMS.txt) · 220 字节，SHA-256 为 `f7308255ce6439f6716da2861d6592220eda6c5a0a39e13276bb5c589a16f983`。

- 2026-12-29 12:52 [`v26.12.29.1`](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.29.1) 已发布为 GitHub Latest，Release ID 为 501880386。[ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.29.1) 已同步，修订为 `53a49de673d7f4aa034b7223333b482e39e89569`。版本 26.12.29+1，Android versionCode 64。标签对象 `94e71c84b77f1238d1f4308cd59a2ad5af3a3bf9`，源码与两个 APK 的 AOT 均为 `e3f0d0a5c98b4f2f2502fade8b29defc4d073aa5`。
- 发布两轮上游适配的 20 项修复和 7 项功能，以及本地 mpv 原生分轨音频续传、重新取址、音频设备恢复和动态超时。默认入口恢复原生，保留显式选择和自定义配色。对外版本记录、内嵌说明与 GitHub 正文均未列出主题变化。
- 沿用已验收的 ARM64 RC `adaptive-audio-test-3ec4930031a0`，设备 APK 摘要 `0225009bb9bd0837378b010e244502536d92ea707d79f7b8a49e59681b90cecd`。荣耀 MEP-AN00、Android 17。RC 覆盖安装、首页、续播及长按 2 倍复速已核验，曾观察到短暂起播缓冲。同 AOT、同 libmpv 的诊断包完成 8 次动态超时故障恢复和 2 次固定超时对照，全程静音，未验听感。正式版播放代码和每架构 10 个原生库与 RC 相同。按用户授权跳过正式包覆盖安装及冷启动，新增图标与启动页行为仅由自动测试和包内资源检查覆盖，ARMv7 未上机。
- 本机 Flutter 3.50.3、原正式证书。Flutter 609 项、Android 38 项、上游同步工具 7 项通过。静态分析限定 lib、test、tool 和 packages 后 0 错误、0 警告、166 条提示。双 ABI 检查通过，涵盖 29 个原生插件、DEX 注册、音频 JNI、R8、FFmpeg、定制 mpv、内嵌说明、启动入口、V2 签名和 16 KB 对齐。GitHub 三个资产 digest、镜像两个 APK 的 HEAD 长度和 X-Linked-ETag、镜像清单均匹配。公开 Latest 和三个下载链接均返回 200，远端首页 README 与本地一致。Actions 保持关闭。
- 后续沿用[上游同步台账](../上游同步台账.md)。两轮已核对 118 笔，保留候选、暂缓及部分适配的范围。第二轮 P02 列表重载回顶仍暂缓。
- [PiliExo_android_v26.12.29.1_arm64-v8a.apk](https://github.com/maxzrb/PiliExo/releases/download/v26.12.29.1/PiliExo_android_v26.12.29.1_arm64-v8a.apk) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.12.29.1/PiliExo_android_v26.12.29.1_arm64-v8a.apk) · 33,251,290 字节，SHA-256 为 `94ea2aa78d2bb56cb5ba4b5258af1cfd4cd161f689016f5cff8ac1c02947ef42`。
- [PiliExo_android_v26.12.29.1_armeabi-v7a.apk](https://github.com/maxzrb/PiliExo/releases/download/v26.12.29.1/PiliExo_android_v26.12.29.1_armeabi-v7a.apk) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.12.29.1/PiliExo_android_v26.12.29.1_armeabi-v7a.apk) · 33,348,995 字节，SHA-256 为 `b0d34c21106bd27af2a7d21b200d9e85f9a38643fea3330003134b61cb07e4b2`。
- [SHA256SUMS.txt](https://github.com/maxzrb/PiliExo/releases/download/v26.12.29.1/SHA256SUMS.txt) · [镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.12.29.1/SHA256SUMS.txt) · 220 字节，SHA-256 为 `017c473d7c5aad7773cf8cca2ddc045ab01abbe656db057d3b9f510159be192f`。

- 2026-12-26 15:01 `v26.12.26.1` 已设为 [GitHub Latest](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.26.1)，同步到 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.26.1)。应用 26.12.26+1，Android versionCode 63。标签对象 `1e36f5c41ea3ed7a7488d40ae0f2ed89b03362fd`，标签对应的源码与两个 APK 的 AOT 均为 `a894100a72b1171b9185a5952c84932fd49a1b95`。GitHub Release 498137016，镜像修订 `f0d7b1348a7c36e68ceb65de70fdc70c15ed88c6`。
- 评论区可选自动、全宽或头像右侧缩进，一级评论按设置折叠。Android mpv 长按时根据实际音画进度调整倍率，复速阶段继续按需要跳过非参考帧。圣诞图标及原生图标选择不变。新节日以独立图标 ID 和祝福语进行一次预览确认，拒绝和关闭都不切换。发布流程已记录新增方案时保留旧资源与默认入口的要求。
- 本机构建并使用原证书签名。Flutter 504 项、Android 27 项、原生 Python 7 项及输出时序 FATE 41 条通过。静态分析 0 错误、0 警告、94 条提示。双 ABI 均核对 29 个插件、DEX 注册、AOT 提交与离线说明、libmpv、FFmpeg、R8、V2 签名、16 KB 对齐及圣诞启动资源。GitHub 三项摘要、镜像三项摘要均与本地一致，公开 Latest 和两个 GitHub APK 链接返回 200。镜像两包 HEAD 的长度与 X-Linked-ETag 匹配，清单回读一致。Actions 保持关闭。
- 按用户要求免重复设备验收。沿用 `e76d055` 候选版的 4K60 HEVC 长按实测和评论测试记录，播放器、原生播放库和评论实现未变。该候选版在低性能测试机上长按 2.2、9、15、30 秒均未复现持续丢帧，另一台已确认首页，布局切换此前在 `c9e53c8` 验证。正式版新增的节日确认逻辑由 9 组 FATE 样例覆盖，未再次覆盖安装或实机冷启动本次正式包。无新增待同步上游事项。
- `PiliExo_android_v26.12.26.1_arm64-v8a.apk`（33,142,143 字节）SHA-256 为 `e0398065ad5fd91ae14007c4f5d9d74bdd97b943e33c52009a47222b101a50ae`。
- `PiliExo_android_v26.12.26.1_armeabi-v7a.apk`（33,236,373 字节）SHA-256 为 `f8fd09b0de1b4bf1bf326add6c99b231f25d142ca092310147c5f82d36c77e71`。
- `SHA256SUMS.txt`（218 字节）SHA-256 为 `45ae953a79bf16ffe05815a7c8c032f5c606551b8a907bbcb63be3d4e403acaa`。

- 2026-12-25 20:39 `v26.12.25.2` 圆形启动图标修订已覆盖安装到手机，并同步替换 [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.2) 和 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.2) 的双架构 APK 及校验清单。当前 AOT 源码为 `8cd6264226e9e3f09c54f54b14c5d8dd9d42743f`，标签仍在 `2a6e005e362b98a38e3e88ad61b869fbdeb00dd3`。版本 26.12.25+2，Android versionCode 62。

- 2026-12-25 15:12 `v26.12.25.2` 已在 [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.2) 和 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.2) 同版本覆盖。Git 标签仍指向首批源码 `2a6e005e362b98a38e3e88ad61b869fbdeb00dd3`，现有两个 APK 的 AOT 源码为 `76b2ca743c24fdd6ae8249191b9b049b7d19f2f2`。Android 版本仍为 26.12.25+2，versionCode 62。已安装首批包的用户可手动下载同架构包覆盖。

- 2026-12-25 14:42 `v26.12.25.2` 圣诞特别版已发布。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.2) 已设为 Latest，[ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.2) 已同步。标签和两个架构的 AOT 对应 `2a6e005e362b98a38e3e88ad61b869fbdeb00dd3`，版本 26.12.25+2，Android versionCode 62。用户已核验 ARM64 候选 `6a4329c72d`，按用户要求未再次安装或真机验收正式包。Flutter 501/501 和 Android 26/26 通过。

- 2026-12-25 13:26 `v26.12.25.1` 已正式发布。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.1) 已设为 Latest，[ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.1) 已同步。版本 `26.12.25+1`，Android `versionCode=61`，标签和双架构 AOT 对应 `9f43310e0ff9da12324dc603f78d3cdec0cb1fff`。用户已核验 ARM64 候选 `f7c7d72dd4`，按用户要求跳过正式包再次安装和设备验收。Flutter 499/499 通过，两个渠道各三份文件的校验均通过。

- 2026-12-25 13:08 本地候选 `f7c7d72dd4`（`fix/offline-video-entry-261225`）修复离线视频首次黑屏和快速切集，进入“查看缓存”时走播放页暂停逻辑，缓存面板支持下载进度、网速、暂停、继续与重试。包含上轮更新检查修复。Flutter 全量 499/499，两架构同签名本地包已核验。无线调试未连接，未安装、未真机验收、未发布。正式版仍为 `v26.12.24.1`。

- 2026-12-24 23:36 本地候选 `92862ff51a`（`fix/release-rate-limit-261224`）已修复无依据的 GitHub 限流提示，增加本版日志离线显示和 Android 更新校验清单备用路径。仅本地验证，未构建新 APK、未安装、未推送。当前正式版仍为 `v26.12.24.1`。

- 2026-12-24 23:16 [`v26.12.24.1`](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.24.1) 已发布并设为 Latest，[ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.24.1) 已同步。应用 `26.12.24+1`，Android `versionCode=60`，标签及 AOT 对应源码 `6270e087418cd6cf5d17ca9c6d5e653564ff092b`。基线 `3b4d692ce6`，另修复全范围 PQ 暗部抬升。两架构均已本地构建并核验正式签名，ARM64 真机覆盖、冷启动、列表、播放和返回手势通过。后续测试继续沿用该版本号。GitHub Actions 保持禁用。

- 2026-12-20 17:08 四批合并审查修复覆盖包（已安装，同版本覆盖 58/26.12.12）：补齐 Flutter 3.50 下弹幕屏蔽 FAB 显式加号图标（child 缺省不再渲染默认加号），并恢复上游缓存列表“听音频”（AudioController 离线本地分 P 队列、上一/下一首、本地 SponsorBlock 与媒体通知），抽出 OfflineAudioIndex.resolve 并加 FATE 回归。源码提交 `f89799f20b70e2e48202c704e7978d7dc84ed6ff`。Flutter 全量 448/448（新增 7 项离线索引测试）、全量 analyze 0 error / 0 warning（79 条既有 info）、mpv 长按倍速 13 项回归通过。arm64 覆盖包 `33,193,647` bytes / `9b28a8531537377e7e77347dd60b99a4136bdc6496e83d7020e7392f5adae61b`，`verify_release_apk.py` 确认 AOT 提交与版本一致、单 ABI、定制 mpv；V2 正式证书 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`、16 KB 对齐通过。已覆盖安装 NTH-AN00，冷启动到「推荐」页可正常加载。边界：设备无缓存条目，「听音频」实机路径未跑通（仅有静态与单测证据）；弹幕屏蔽加号为 Flutter 源码与静态确认，未进入规则页实机点按；长按倍速代码本次未改，沿用此前真机复测。本轮为同版本覆盖，未新建标签、未推送发布。

- 2026-12-12 19:25 `v26.12.12.1` 已正式发布并设为 GitHub Latest。源码、annotated tag 指向 `b801439bf809042691becdc2fb01e1f85676b495`，tag object `40660f59b24521e6df758a85ae9f554c47ca26fc`；应用 `26.12.12+1`、Android `versionCode=58`。Flutter 全量 406/406、源码作用域 analyze 0 error / 0 warning（65 条既有 info）、双 ABI 本机构建和正式证书校验通过。arm64 `33,007,633` bytes / `c4a6329771646c571fcc1e95ddb1456306aa285cfe10feb8f822817f17d3f143`，v7a `33,072,775` bytes / `ce6b112f72af8a8bb33a4a9e6fa934cf0bc58f2892cbc1b124ffbcc4737e7d97`。GitHub 三资产 digest 与本地一致，ModelScope `releases/v26.12.12.1/` 上传 3/3，两个 APK HEAD 长度和 `X-Linked-ETag` 一致。最终 arm64 已覆盖安装 MEP-AN00，设备哈希一致，用户明确完成核验；Actions 保持关闭。

- 2026-12-10 14:52 Media3/mpv 响度对齐与 mpv 200% 重载修复（已安装）：Media3 输出到 AudioTrack 属正常实现，mpv 才使用 OpenSL ES/AAudio，两者输出后端不同。响度差的主因是 mpv `volume` 为三次方曲线而 Media3 之前用线性曲线；现在 Media3 的 0–100% 也改为三次方，超过 100% 继续用 `LoudnessEnhancer` 的三次方增益。mpv 的 200% 改为一次性安装带标签的 `alimiter`，拖动音量时用 `af-command` 更新 `level_in`，不再每次 0.5 dB 重建整条 `af` 链；第一次跨入或离开 100% 时仍可能有一次极短链切换。设置页已注明“音量均衡仅 mpv 路线应用，Media3 HDR 不使用”。171/171 Dart 测试、格式与 diff-check、作用域 analyze 0 error / 0 warning（9 条既有 info）通过；全量 Release 构建 178.4 秒成功，候选 32,996,734 字节，SHA-256 `b3ffd40c4d875cbf68e26c547613dc8f5157ecfbd641f9938440dc43f84ebee0`，AOT 含 `af-command` / `piliexoVol` / `level_in`；14:53 覆盖安装 Success。未启动、未抓日志，响度与重载表现待用户核验。未提交、未推送、未发布。

- 2026-12-10 14:26 Media3 HDR 应用内音量 PCM 链移除（候选已安装）：用户确认默认 Media3 HDR 已恢复播放，但开启应用内音量后立即失败回退，证明无条件的自定义 PCM 处理器仍是故障点。现在彻底移除 `AppVolumeAudioProcessor` 和自定义音频 sink，0–100% 直接使用 ExoPlayer 原生音量；超过 100% 改用系统 `LoudnessEnhancer`，沿用 mpv 三次方曲线（200% 为 +18 dB），增强不可用时只影响增益、不影响播放。新增 `MODIFY_AUDIO_SETTINGS` 权限。171/171 Dart 测试、格式与 `git diff --check`、作用域 analyze 0 error / 0 warning（9 条既有 info）通过；Android debug 单测因本机缺 debug Flutter embedding 未运行。Flutter 3.47.9 标准全量 Release 构建 177.3 秒成功，候选 32,996,303 字节，SHA-256 `a1d7842e36029722944e990acafc67e0db85427739c31f3cb9b6d2abad04b891`；`verify_release_apk.py`、V2 正式证书、16 KB 对齐通过，DEX 含 `LoudnessEnhancer` 且不再含 `AppVolumeAudioProcessor`。14:33 覆盖安装成功（输出 Success），未启动、未抓日志，应用内音量尚待用户核验。未提交、未推送、未发布。

- 2026-12-10 12:49 Media3 HDR 渲染器接管回归修复候选（未发布）：你在 10:34 候选上确认洞察码率正常，但 Media3 HDR 路线无法播放、始终回退兼容路线。对照 `v26.11.26.2`（最后确认可用）与 `v26.11.27.1`，原生 HDR 的唯一差异是后者新增了无条件的 `AppVolumeAudioProcessor` 和自定义音频 sink：即使应用内音量关闭，PCM 音频链仍被接管。现在应用内音量关闭时直接走 `DefaultRenderersFactory` 的默认音频 sink，蓝牙补偿关闭时也不替换默认视频渲染器；Dart 将两个真实开关传入原生，原生会话创建成功后才挂平台视图。真实解码/容器错误仍会回退，原始错误码与消息会保留在洞察和回退历史中，不再只剩“已切换”。171/171 定向测试、格式与 `git diff --check` 通过，作用域 analyze 0 error / 0 warning（9 条既有 info）；标准全量 Release 构建成功，候选 32,996,037 字节，SHA-256 `dc7706d7a304009d9c1bcf111bdb6fca996cb68ea398f46f96c5caa1cc5b48d7`。未安装、未真机验收、未发布。

- 2026-12-10 10:35 播放器洞察 HDR 码率兜底修复（未发布）：旧截图里的 393/3 kbps 来自 mpv `demux-bitrate`，旧 HDR 原生路线先展示轨道估算，清单 `bandWidth` 实际被放在后面；媒体消耗带宽也因此回落到 396 kbps。现在 HDR/mpv 的视频与音频码率、媒体消耗兜底统一以 `dataSource` 声明值为先，Media3 `Format.bitrate` / mpv 估算只在声明缺失时使用，HDR Representation 回退和音频切轨同步更新。播放器目录 166/166、作用域 analyze 0 error / 0 warning（9 条既有 info）、`git diff --check` 通过。arm64 候选已用正式底包替换本次 AOT 并原证书重签，`verify_release_apk.py` 通过；已覆盖安装 MEP-AN00、设备哈希一致。你随后确认洞察码率正常，但同一包上 Media3 HDR 始终回退兼容路线，另行处理。工作区未提交、未推送、未发布。

- 2026-12-10 09:35 播放器洞察码率修复（未发布）：Media3 `inputFormat` 的 `Format.bitrate` 会把 DASH 清单中的正确码率覆盖成 300 kbps / 3 kbps；现在统一改为服务端 `bandWidth` 优先，容器/解复用估算只在声明值缺失时兜底，并覆盖 HDR 表示回退与音频切轨。播放器全目录 165/165 测试通过；作用域 analyze 0 error、0 warning（9 条既有 info）。当前 Release 不输出码率字段，ADB 连接间歇断开，尚未装机验收；改动未提交。

- 2026-12-08 13:26 直播协议设置已收口为最终粒度：画质 > 协议 > 编码，6 项协议，自动跟随服务端，显式协议按“同协议其他容器 → 其他协议/未知协议”回退；播放器内手动线路只作用于当前房间。全量 376 项测试通过。r2 候选 `d6398de2…f05175bb` 已覆盖安装 MEP-AN00，设备哈希一致；安装后已启动应用进程，设备随后进入 Doze，观感核验交给用户。

- 2026-12-08 12:39 直播设置已补“直播优先线路（协议 + 编码）”预设，并明确画质优先：原画没有 HEVC 时留在原画用 AVC，不因编码偏好掉到超清。FLV 增加 2 秒无首帧 CDN 回退；一次性 HLS→FLV/AVC 迁移已移除。候选 `6bde791d…428a` 已安装，等待真机核验。

- 2026-12-08 11:45 HLS 起播慢的真实根因已定位到 CDN 主节点拉 m3u8 冷启动约 3 秒，不是解码。新增 HLS 多 CDN 并发探测与清单预热后，trace 从进入直播间到首帧 **1.337 秒**（媒体打开到首帧 0.756 秒）。非 trace 的 HLS 候选已构建安装，等待用户主观确认。

- 2026-12-08 10:44 直播 FLV/AVC 迁移 trace 已确认慢点：旧 HLS/TS/HEVC 从 `page.init` 到首帧 5.907 秒，新 `http_stream/flv/avc` 为 1.629 秒，媒体打开到首帧 5.675 → 1.359 秒。设置迁移与预置静音生效，等待用户主观确认直播速度和点播色块遮罩。

- 2026-12-08 10:29 用户核验 `surface-false` 候选后反馈：普通视频起播再次出现全播放器色块，直播仍明显加载慢。已改为“首帧尺寸+播放位置稳定后再撤遮罩”，直播改为预置静音而不重挂音轨，并构建安装带 `PILIEXO_LIVE_START_TRACE` 的 arm64 候选；等待用户打开一次直播后读取日志。

- 2026-12-08 10:05 直播 Surface 回退候选已用 Flutter 3.47.9 本机构建并覆盖安装 MEP-AN00；设备端哈希 `3603b394…38f2` 与本地一致，版本 `26.12.7 / 55`，等待用户自行核验。改动未提交、未发布。

- 2026-12-08 09:47 直播起播慢的根因已定位到 `v26.11.24.1` 将 `androidAttachSurfaceAfterVideoParameters` 全局设为 `true`，现按上游恢复为 `false`；蓝牙延迟查询不再阻塞默认建流。8 项定向测试通过，静态分析无错误或警告；真机起播速度尚未复验，改动未提交、未发布。

- 2026-12-07 20:39 `v26.12.7.1` 已公开并设为 GitHub Latest，ModelScope 镜像和两处完整回读均通过。发布源码为 `f5677bfa5`，annotated tag object 为 `3cfb58635`；`v26.12.6.2` 标签保持不动，Actions 仍关闭。正式双 ABI 包为 `26.12.7 / 55`，363 项 Flutter 测试通过。

- 2026-12-06 23:38 开始发布 `v26.12.6.2`。该版本汇总 PRTS 空降助手动作兼容、关于/社区入口和 Android 直播首帧后放声修复，应用版本 `26.12.6+2`、Android versionCode 54，发布构建与真机验收待完成。
- 2026-12-06 23:11 Android 视频直播改为首帧合成后再放声，362 项 Flutter 测试通过，MEP-AN00 已覆盖安装并核对哈希。试机包安装后的观察窗口内设备息屏，未采到同一直播间的新首帧与出声记录。

- 2026-12-06 22:41 PRTS 官网、社区和动作适配完成，直播画面挂载已提前到起播前。Flutter 360 项通过，arm64 试机包已覆盖安装到 MEP-AN00 且哈希一致，直播实播待验。

- 2026-12-06 16:33 `v26.12.6.1` 已发布并设为 GitHub Latest，ModelScope 镜像同步完成。双 ABI、校验清单、正式包真机冷启动和两处远端完整回读均已通过，356 项测试通过。

- 2026-12-06 15:17 MEP-AN00 上已修复 AAudio 时间戳持续不可用导致的有声无画。原片诊断包复现，原生回调重放的延迟从 135.984 秒降至 20 毫秒。arm64 修复包已覆盖安装并通过原片播放与暂停续播，ARMv7 核心通过静态检查。源码与候选包待提交和发布。

- 2026-12-06 15:01 MEP-AN00 在正式版 v26.11.28.1 再现暂停续播后有声无画。已核对装机包含前次 AAudio 补丁。音频重启后约 136 秒内，播放器位置停在 46.079 秒，HEVC 随后恢复约 30 帧/秒。现场缺少 mpv 内部音视频时钟和分轨缓存数据，根因待确认。

- 2026-11-28 13:49 `v26.11.28.1` 已发布并设为 GitHub Latest，ModelScope 镜像同步完成。双 ABI 和校验清单在两处均已核验，355 项测试通过。按用户要求本次未操作手机。

- 2026-11-28 13:36 预测性返回增加系统浮层中断后的恢复。应用失焦或重新收到触摸时取消残留预览，恢复当前页交互。两个回归均有修复前失败对照，355 项 Flutter 测试通过。本轮按用户要求未操作手机。

- 2026-11-28 13:29 Android mpv 的 AAudio 暂停续播冻结已定位并修复。MEP-AN00 原视频上，诊断候选两次挡住超过 16 秒的错误延迟估计，最终 arm64 试机包已覆盖安装、冷启动并通过两次续播。ARMv7 已重链并完成静态校验。353 项 Flutter 测试通过。改动未提交、未发布。

- 2026-11-27 12:49 `v26.11.27.1` 已发布并设为 GitHub Latest。正式版包含画质与音质二级菜单、应用内音量、视频 CDN、高能进度条、推荐过滤、播放手势和在线字体；README 已在「特色功能」逐项列出，并新增一次 PiliNara 鸣谢。353 项测试通过，双 ABI 和两处远端资产已核验。沿用用户已确认的候选包真机验收，正式包按用户要求未再次装机。

- 2026-11-27 12:24 画质与音质已移入二级页，视频 CDN 加入 PiliNara 地区节点、自定义域名及测速。6.8 MB 萝莉体第二版 ZIP 已上传 ModelScope 并通过应用下载加载测试。arm64 候选包已覆盖安装 MEP-AN00，确认冷启动后 Flutter 前台渲染。353 项 Flutter 测试通过，真机字体点选及在线 CDN 试播待验。

- 2026-11-27 12:02 PiliNara 功能 arm64 候选包已覆盖安装 MEP-AN00，通过哈希回读与冷启动窗口检查。ModelScope 回退了原字体上传，应用保留本地字体导入。用户补充的新字体文件通过 Flutter 加载并完整覆盖 GB2312 的 6,763 个汉字。

- 2026-11-27 11:11 已完成一轮 PiliNara 播放与推荐功能适配，工作区尚未提交。Flutter 348 项、双 ARM Release Kotlin 编译和 Media3 音量处理的 2 项 JUnit 测试通过，待真机验收。公开字体数据集 `AerithDream/PiliExo-Fonts` 已创建，萝莉体第二版待取得可公开分发的来源。

- 2026-11-26 16:19 `v26.11.26.2` 已设为 GitHub Latest，ModelScope 镜像同步完成。双 ABI APK 和校验清单的远端长度及哈希一致。沿用用户已完成的 arm64 试机验收。

- 2026-11-26 16:00 用户确认 Media3 配音试机包真机验收完成，并要求直接发布。已选定新标签 `v26.11.26.2` 和 Android versionCode 50，正式 APK 不重复真机安装。

- 2026-11-26 15:56 Media3 HDR 已支持同画面配音原地切轨。342 项 Flutter 测试及 MEP-AN00 PCM、视频出帧和回跳探针通过。arm64 试机包已覆盖安装并核对哈希，登录后的 B 站配音与听感待验。

- 2026-11-26 15:31 mpv 兼容和原生 HDR 支持同一视频资源的配音原地切换。342 项 Flutter 测试通过，MEP-AN00 分轨探针切轨及切轨后后跳通过，arm64 试机包已覆盖安装并核对哈希。登录后真实配音听感待验。

- 2026-11-26 15:10 已将统一 CC 图标和统一「翻译与字幕」面板的试机包安装到 MEP-AN00。新视频和分 P 默认原声。339 项测试通过。

- 2026-11-26 14:50 「翻译与字幕」双栏试机包已覆盖安装 MEP-AN00，合并按钮位于「自动」左边。337 项测试通过。

- 2026-11-26 14:33 底栏详情更新和配音紧邻字幕的试机包已覆盖安装 MEP-AN00，设备哈希一致。

- 2026-11-26 14:14 配音语言试机包已覆盖安装 MEP-AN00，设备 APK 哈希一致并启动应用进程。登录后的配音试播待验。

- 2026-11-26 12:56 配音语言已接入播放器更多菜单。竖屏和窄窗口只使用更多入口，空间充足的横屏保留底栏快捷键。335 项测试通过，登录账号下的实际配音待真机验证。

- 2026-11-26 12:34 `v26.11.26.1` 已发布。双 ABI APK 与 SHA-256 清单已上传 GitHub 和 ModelScope 并核对远端内容。沿用用户刚验过的 arm64 试机结果。

- 2026-11-26 10:36 Media3 杜比音频扩展已和 mpv 使用同一份 FFmpeg 9.1.git 源码。双 ABI 解码重置与 Media3 HDR 分轨三次跳转通过，arm64 试机包已安装到 MEP-AN00 并核对启动。

- 2026-11-26 10:07 mpv 原生 HDR 已共用在线分轨回跳适配，原生和兼容路线使用相同的文件级选项。arm64 试机包已覆盖安装 MEP-AN00。Media3 1.11.0 在同一 HDR10 分轨样本的三次跳转中均恢复播放。

- 2026-11-26 09:51 Android mpv 三条 PCM 输出跳转时平滑衔接。MEP-AN00 上用独立探针验证 AudioTrack、OpenSL ES 和 AAudio 的 PCM 过渡及分轨回跳。双 ABI 核心已重链，arm64 试机包已覆盖安装并核对哈希。系统报告主 Activity 已在前台，USB 间歇断开，Flutter 冷启动标记未读回。扬声器听感待确认。

- 2026-11-26 09:20 分轨回跳适配已移到 PiliExo 的 mpv 层，FFmpeg 跳转补丁已删除。原 FFmpeg 9.1.git 链接两 ABI 核心，arm64 包在 MEP-AN00 覆盖安装和启动回读通过。真机固定分轨的本地和 HTTP 对照通过。

- 2026-11-26 08:48 已定位并修补 FFmpeg 单轨 fMP4 的分片索引游标跳过问题。MEP-AN00 独立 mpv 原地回跳约 0.50～0.56 秒后采到同步推进，双 ABI 核心已重链，arm64 包已覆盖安装并读回新启动与 8K 首帧记录。临时自动重开逻辑已撤除。

- 2026-11-26 08:32 MEP-AN00 上用独立 mpv 进程和本地 fMP4 分轨样本自动复现跳转回旧位置、视频断供、音频断供。8K 兼容大跨度跳转改为从目标重开，试机包已覆盖安装、哈希和启动标记回读通过。用户无需重复手动复测，本轮已跑 157 项播放器测试。

- 2026-11-26 08:21 8K 兼容分轨跳转恢复包已装到 MEP-AN00。手动复测触发 4 次重开，4 次均采到声画时间重新同步推进。故障时有缓存耗尽和仍有缓存两种表现，底层根因继续待定位。

- 2026-11-26 08:09 兼容纹理挂载修复包已覆盖安装 MEP-AN00。新版仍复现跳转后缓冲或只剩声音。采样确认一次前向缓存耗尽，另有跳转后音频与视频时钟落在不同位置，后续重点查兼容路线分轨跳转及数据补充。

- 2026-11-26 07:56 用户在能硬解的 MEP-AN00 上复现 HDR 切画质并进入 mpv 兼容后视频停滞。arm64 诊断包已覆盖安装，设备端 APK 哈希一致，启动标记已从设备文件读回。待用户手动复现并回收整段日志。

- 2026-11-26 01:02 NTH-AN00 手测复现 mpv 兼容路线 8K 拖动后有声无画，随后再次拖动偶发回到同一时刻。已查明进度条回读 mpv 的时间，老机有 8K 硬解初始化失败记录。原生跳转与送显故障待进一步区分，本轮仅交付分析。

- 2026-11-26 00:44 HDR 切到 mpv 兼容时用切换前画面衔接，点播拖动进度后缓冲提示显示跳转时刻。153 项播放器测试通过，arm64 试机包已覆盖安装到 NTH-AN00 并冷启动，交互和恶性丢帧待手动复测。

- 2026-11-26 00:22 已修正 mpv 实际输出丢帧漏报。洞察属性随播放及视频重配置事件刷新，输出重置时同步清零主动替换计数。双 ABI 核心已重建，本机回归和 26 项 Flutter 定向测试通过。arm64 试机包已装机并核对哈希，8K 样本待手动复测。

- 2026-11-25 23:59 `v26.11.25.2` 已发布，标签和 annotated tag object 分别为 `c9fc4142b`、源码 `68f996ff0`。双 ABI APK 与 SHA-256 清单已上传 GitHub/ModelScope 并完成远端哈希回读。

- 2026-11-25 20:14 倍速洞察排除 Android MediaCodec 前确认的非参考跳帧。双 ABI 候选静态验证通过，已开始准备同版本替换包，真机验收通过后更新两处下载源。

- 2026-11-25 20:03 `v26.11.25.1` 已发布，标签 `74b52f37a`。arm64 32.90 MB、ARMv7 32.96 MB，GitHub 和 ModelScope 哈希一致。最终 arm64 已在 MEP-AN00 覆盖安装并由用户手动冷启动验收。

- 2026-11-25 19:46 v26.11.25.1 默认 Android 音频输出为 OpenSL ES → AudioTrack → AAudio。32.83 MB arm64 试机包已覆盖安装 MEP-AN00，哈希回读一致，已采集手动启动 Activity 事件。双 ABI 核心静态检查通过。正式包冷启动和发布待完成。

- 2026-11-25 19:20 预测性返回最底层使用应用深色主题的页面底色，AMOLED 纯黑关闭为黑灰、开启为纯黑，浅色主题下同样适用。移除霞鹜文楷 Lite 下载项并在启动时清理旧缓存。29 项测试通过，32.82 MB arm64 候选已覆盖安装到 MEP-AN00，设备回读一致，滑动观感待手测。

- 2026-11-25 18:56 App字体设置新增可下载的 MiSans 可变字体和霞鹜文楷 Lite 常规，保留 HarmonyOS Sans SC 下载与已有缓存。未安装显示下载，安装后显示删除字体，删除当前字族回到系统字体。arm64 候选 32.83 MB，已覆盖安装 MEP-AN00 并回读核对哈希。26 项定向测试、官方下载与渲染、下载和删除按钮切换均通过，手机端交互待手测。

- 2026-11-25 18:29 arm64 轻量候选从 49.90 MB 降至 32.82 MB，已覆盖安装到 MEP-AN00 并核对哈希。包体增量来自三个内置 HarmonyOS Sans SC 字重，改为在 App字体设置直接从华为官方下载完整 2.400 字体，首次约 17.1 MB，之后读设备缓存。25 项定向测试和官方字体下载、字节与渲染验证通过，手机端的下载入口仍待手测。

- 2026-11-25 18:01 HDR 预测性返回封面闪烁候选已装到 MEP-AN00，设备回读哈希一致。两条 HDR 路线并行暂停和抓帧，拿到有效冻结帧后才切换原生画面，抓帧超时或快速提交手势时跳过封面。41 项定向测试和 APK 校验通过，49,898,773 字节，真机侧滑观感待手测。

- 2026-11-25 17:54 HDR 预测性返回去重影候选已覆盖安装到 MEP-AN00，哈希回读一致。冻结请求发出后即隐藏原生 HDR 并停止合成原视频层，背景位移露出的边缘使用实色底。默认改为跟手方向、70% 位移、0% 渐隐，已保存值优先。候选 49,898,773 字节，比上一正式 arm64 小 25,491 字节。40 项 Flutter 定向测试通过，HDR 实际侧滑观感待用户验收。

- 2026-11-25 17:47 两条 Android HDR 路线在预测性返回开始时请求冻结帧并暂停，取消时恢复画面及原播放状态。静态复核升级时修正 FFmpeg Android CA 目录优先级和部分解析失败处理。arm64 Release 候选为 49,894,677 字节，较 v26.11.24.1 小 29,587 字节，已覆盖安装至 MEP-AN00、哈希一致，MainActivity 启动事件用时 284 ms。HDR 两条路线的取消和提交由用户稍后手动验收。

- 2026-11-25 16:42 FFmpeg 已验证可独立于 mpv 源码升级。本轮固定到 `master@bf11bea4dcb4578b53906d1f5290f5b6bcae2dc2`（`9.1.git`），新增 `commit` 清单字段，重新生成动态 HDR 补丁，并让构建入口支持独立源码、安装前缀、Meson 输出目录和固定版本字符串。mpv 0.42.0 源码无需改动，arm64 核心重新链接成功；55 个导出、16 KB、无 RPATH/RUNPATH 和 ABI 门禁通过。APK 为 49,894,677 字节，SHA-256 `71cd70e0b6974398fb04e0a053eb9073048ec3979475dcab73fe5e83e3dd30ee`，已覆盖安装到 MEP-AN00且设备端回读一致。实际起播已确认，约 71 fps、0 丢弃；seek、倍速、HDR/SDR 和三大页首切仍待用户手动验收。
- 2026-11-25 14:56 已整理完整的 mpv 与 FFmpeg Android 升级流程，新增 `docs/mpv与FFmpeg升级流程-2026-11-25.md`。同时修正 libplacebo 清单为 v7.387.0，清除旧电脑 FFmpeg 路径和 `--cross-prefix` 隐患，将本地构建入口纳入可跟踪范围，并删除错误候选、诊断包、重复补丁、旧核心二进制和含账号参数的原始日志。最终 arm64 候选哈希仍为 `0a1735eaa88f40ef52bed7512e48de73a154d83bb8390f0ef71c06feb18dfd43`。
- 2026-11-25 14:44 mpv 0.42.0 首轮候选的“视频加载中”已定位并修复。0.42 将 `tls-verify` 默认改为 `yes`，而 FFmpeg mbedTLS 没有默认 CA 链，HTTPS 因 `BADCERT_NOT_TRUSTED` 打开失败。新增 Android 系统 CA 目录加载补丁后，MEP-AN00 诊断包已实际完成 HTTP 206、HEVC 硬解、AudioTrack、1920×1080 首帧和约 60 fps 持续渲染。最终 arm64 APK 为 51,086,613 字节，SHA-256 `0a1735eaa88f40ef52bed7512e48de73a154d83bb8390f0ef71c06feb18dfd43`，已安装且设备回读哈希一致；HDR/SDR、seek、倍速和三页冷启动仍待人工验收集。
- 2026-11-25 10:21 已修复跟手方向下背景页固定从左侧归位的问题。左右边缘回归和定向测试 14/14 通过，已覆盖安装到 MEP-AN00，息屏时完成安装，手动滑动观感待确认。

- 2026-11-25 10:11 预测性返回圆角版已覆盖安装至 MEP-AN00，哈希回读一致，15 项定向测试通过。圆角最大 32 dp，随手势过渡。最新包刚安装时设备息屏，实际圆角观感待看。

- 2026-11-25 10:07 逐帧调度候选已安装且用户反馈效果不错。MEP-AN00 手势期间 EGL 提交间隔中位数 21.92 ms 降至 10.85 ms（各取一段），系统同步约 10.94 ms。已接续处理用户提出的预测性返回圆角。

- 2026-11-25 09:58 MEP-AN00 已测过渡组件复用候选。系统和手势约 90 Hz，Flutter 拖动阶段实测约 45 帧/秒。已补逐帧调度且仅在拖动时启用，14 项定向测试通过，逐帧候选构建中。

- 2026-11-25 09:42 MEP-AN00 前台可达 90 Hz。已修复预测性返回开始及取消时整页子树重新挂接，并移除逐次手势事件的重复状态更新。回归及路由定向测试 11 项通过，改动尚未装机。

- 2026-11-25 09:18 已改成按三大页卡片实际裁切所需像素解码，复用同一份图。11 项测试通过，本机 arm64 候选已覆盖安装于 MEP-AN00，回读哈希一致。设备息屏，页面级冷启动及清晰度、切页手感待验。

- 2026-11-25 08:18 已修复三大页共用图片组件在成功显示时绕过缩略图缓存、可能重复解码与纹理上传的问题。回归样例修复前显示 512×512，修复后复用 80×80。11 项定向测试及静态分析通过，真机表现待复测。

- 2026-11-25 08:10 MEP-AN00 追踪已通过网络 ADB 完整取回并核对 SHA-256。两次冷启动后的触摸区间记录到 43～170 ms 栅格帧，最长一帧等待 165 ms，两段等待均由正在上传图片纹理的 Flutter I/O 线程唤醒。优先排查上传与绘制并发，页面及图片归属待确认。本轮只分析和更新记录。

- 2026-11-25 07:58 已按用户复测结果撤回发布后的三大页卡顿尝试，恢复 v26.11.24.1 切页逻辑并保留关于页更新日志。27 项定向测试和相关文件分析通过。查到首次挂载与计时同帧，模拟验证了长帧会放大位移。MEP-AN00 手动试切未明显复现，设备侧追踪已保存，ADB 断开待取回，卡顿根因待确认。

- 2026-11-25 00:15 已定位并优化切三大页（尤其切动态页）滑动中的偶发卡顿，同时将关于页 Build Time 条目点击改为弹出 Release Notes。27 项定向测试与静态分析通过，工作区未提交、未真机验证。

- 2026-11-24 23:56 已发布 `v26.11.24.1`，标签对应 `abdc2e076`。GitHub 和 ModelScope 两个 ABI 包及校验清单一致。MEP-AN00 覆盖安装并冷启动至首页。

- 2026-11-24 23:30 v15 已覆盖安装。主标签滑动减小末段残余位移，目标页到零位后的下一帧再隐藏离场页。切页定向测试通过，真机尾段观感待确认。

- 2026-11-24 23:22 v14 已覆盖安装。Android 14 起，预测性返回对未保存设置的用户默认开启，效果为缩小渐隐。洞察透明度从 33% 起调，切回首页立即检查未读数。17 项定向测试通过。

- 2026-11-24 22:42 v13 候选已覆盖安装。三大页切换结束再刷新首页搜索词和未读数。原生 HDR 取消预测返回时复用同一个 Surface 继续播放。15 项定向测试通过，真机切页和取消手势观感待确认。

- 2026-11-24 22:22 v11 候选已覆盖安装。mpv 兼容在纹理定尺寸后接入视频输出，两条原生 HDR 路线在预测返回时尝试冻结当前帧，三大页切换复用底栏项目并只启用选中页的组件 ticker。30 项定向测试通过，手机息屏，实际观感待验收。

- 2026-11-24 21:36 v10 候选已覆盖安装。底栏全程实时模糊，首页标签以保留页面状态的方式直接滑动。普通进页保持背景稳定，mpv 兼容路线沿用首帧底色，滑动预测返回松手后背景连续归位并轻微回弹。10 项定向测试通过，真机观感待验收。

- 2026-11-24 21:19 v9 候选已覆盖安装。HDR 起播显示封面，详情页入场结束后再挂载原生输出。首页标签切换期间暂停底栏实时模糊，预测性返回保留已保存的 0% 渐隐值。14 项定向测试通过，两条 HDR 路线的起播观感和首页切换流畅度待真机确认。

- 2026-11-24 18:42 预测性返回已改为最多半屏并叠加渐隐，新增“缩小渐隐”，松手后从当前预览位置接续完成。全量测试 307/307；v3 候选已安装到 MEP-AN00，冷启动 425 ms。五种效果待真机验收，工作区未提交。

- 2026-11-24 17:38 已有播放和设置改动已提交至本地 `d9b00df0b`。随后在工作区接入 Android 预测性返回，覆盖 GetX 页面路由和全屏图片。Flutter 测试 304/304，定向分析无问题。预测性返回尚未打包和真机验证。

- 2026-11-24 16:52 v14 候选已覆盖安装至 MEP-AN00。蓝牙补偿改用普通设置共用的 SetSwitchItem，开关位于右侧，断开置灰并保留已开启状态。定向测试 18/18、定向分析和 APK 校验通过。手机息屏，页面冷启动待确认。

- 2026-11-24 16:45 v13 候选已覆盖安装至 MEP-AN00，冷启动 474 ms 且窗口可见。内置 HarmonyOS Sans SC 更新为华为 NEXT 官方 2.400；蓝牙开关跟随全局列表主题。22 项定向测试、定向分析及 APK 内字体核对通过。

- 2026-11-24 16:19 v12 候选已覆盖安装至 MEP-AN00。新增蓝牙断开时灰色开启状态、洞察背景透明度、Android mpv 纹理首帧前黑底、默认 HarmonyOS Sans SC。39 项定向测试、定向分析、APK 与字体内置检查通过。手机息屏，页面冷启动与偶发闪灰待真机播放验证。

- 2026-11-24 15:39 蓝牙额外补偿范围改为 ±250 ms，零点居中，步进 5 ms。v11 已覆盖安装到 MEP-AN00，定向测试 17/17，定向分析与 APK 校验通过。手机息屏，页面待真机查看。

- 2026-11-24 15:27 蓝牙额外补偿 v10 已安装至 MEP-AN00。滑杆铺满弹窗内容区，两端用小字标注，范围 −100～+250 ms，步进 5 ms。v9 真机校准在额外补偿归零时的五次闪动均按 +191 ms 安排。v10 定向测试 17/17、静态 APK 校验及覆盖安装通过，设备息屏时进程已启动，页面绘制待确认。

- 2026-11-24 15:04 蓝牙额外补偿 v9 已安装至 MEP-AN00。校准预览使用自动估值和待保存微调，按钮按“声音先到”减 5 ms、“声音后到”加 5 ms。音频按采样帧固定为每 3 秒一声，Flutter 按原生预告时间闪动，音频写入独立工作线程。定向测试 17/17、静态 APK 校验及真机冷启动通过。实际看听节拍和同步待用户验收，工作区未提交。

- 2026-11-24 12:51 蓝牙校准“约 10 秒一串提示音”修复（v4 已安装）：设备日志确认 v3 的 AudioTrack 每次提示音都会 started/stopped，链路在两次提示之间进入空闲；蓝牙侧会把短音频缓冲/合并，表现为约 10 秒才听到一组重复提示音。v4 改为校准期间持续写入 20 ms 零电平静音，保持 A2DP 流活跃，3 秒提示音直接插入同一条流，不再反复启动/停止。提示音仍为 660 Hz、160 ms、立体声、峰值 0.42、3 秒间隔。全量 297/297 通过，arm64 v4 SHA256 `75c4ba20…`/32,805,245 字节已覆盖安装，lastUpdateTime 12:51:31；未做实际听感验收、未提交或发布。

- 2026-11-24 12:43 蓝牙补偿交互/提示音第三轮候选（已安装）：一级视频设置只保留入口；二级页按使用场景重写文案，去掉“默认关闭”等防御性说明。额外补偿弹窗的提示音改为每 3 秒一次，并改为显式首选当前 A2DP 设备的 48 kHz 立体声 AudioTrack：160 ms、660 Hz、峰值 0.42、12 ms 淡入/40 ms 淡出、AudioTrack 音量 1.0。上一版运行日志已确认音轨建立并路由到 A2DP/LHDC，但仍无声，故本次补齐单声道/低增益/短脉冲这几个可能因素。全量 297/297 测试通过；arm64 v3 SHA256 `b687e848…`、32,805,080 字节已覆盖安装，未做实际耳机听感验收，未提交或发布。

- 2026-11-24 11:57 蓝牙补偿交互与提示音修订（候选已安装）：一级视频设置只保留“蓝牙延迟补偿”入口，开关、输出状态、编码和额外补偿全部收进 `/bluetoothLatencySetting` 二级页；原独立“额外补偿”与“现场校准”合并为一个“额外补偿”弹窗，内含滑杆、柔和提示音和闪屏校准。提示音从系统 `ToneGenerator` 改为预热 `AudioTrack` 的 660 Hz 正弦脉冲（10 ms 淡入、衰减、25 ms 淡出，低振幅），修复无声并避免刺耳。全量 297/297 测试通过；arm64 候选 `3805db9e…`/32,804,868 字节已覆盖安装到 MEP-AN00（versionCode 45，首次安装时间保持），未做实际听感验收、未提交或发布。

- 2026-11-24 11:34 蓝牙延迟补偿与现场校准候选（未发布）：参考 FFF Player `f09aa3757` 的协议/编码区间和“屏幕延迟 - 蓝牙延迟 - 额外提前量”模型，在视频设置新增默认关闭的蓝牙延迟补偿。Android 插件识别 A2DP/HFP/LE Audio、设备、刷新率和输出缓冲；支持自动/手动编码与 ±100 ms 微调，mpv 通过 `audio-delay`、Media3 HDR 通过自定义视频渲染器推迟帧；新增提示音+闪屏现场校准。Flutter 3.47.9 全量 297/297 通过；arm64 Release 候选 SHA256 `1e881e2a…`、32,806,708 字节，包名/版本/原证书/插件注册校验通过。新候选未安装、未做真机蓝牙听感验收、未发布。

- 2026-11-24 09:32 竖屏全屏白带修复（未发布）：完整 fetch 后 `main` 从 `a5a6154bc` 快进到 `507b53caa`（v26.11.22.1，260 个提交），当前工作分支 `codex/fix-vertical-fullscreen-white-edge`。定位到全屏视频头仍继承页面残留滚动偏移而收缩，详情区又处于 `Offstage`，底部因此露出浅色 Scaffold；现将全屏视频头固定为完整视口高度，并把三个全屏布局的底层设为黑色。定向 2 个测试文件 4/4 通过，改动文件 Analyze 无问题；本机 Flutter 3.47.7 与仓库要求的 3.47.9 不一致，全 player 目录 109 项通过、3 个既有文件未加载。未构建、真机验收或发布。图二竖屏 9:16 内容扣除顶部系统安全区后，上下留白接近相等，属于当前持续显示比例的预期观感。

- 2026-11-15 分支整理：main 已合并 v26.11.14.1 发布源码（merge `ba4f987e5`）；删除已合并的本地/远端 `codex/readme-*`、`codex/mpv-native-hdr`、`merge/upstream-2.1.4-20260913` 及旧 backup 分支；未合并的 audiotrack 实验已归档为 `archive/2026-11-15/audiotrack-native-20261018`。旧工作树已移除，远端保留 `main/dev/dom`。README、插件注册和定制 libmpv 门禁通过；清单见 docs/codex/分支归档-2026-11-15.md。

- 2026-11-14 12:24 已正式发布 v26.11.14.1：应用 26.11.14+1/code44，发布源码/annotated tag 指向 8d0888d1ddb8da7364fdf186b9032605bc9f942d。修复部分构建误打包 stock libmpv 导致 mpv 原生 HDR 不可用并自动回退 ExoPlayer：删除 media_kit 三个预编译 JAR 内的 stock libmpv，arm64/v7 改用已验定制核心（080829d5…/4be63462…），新增构建前 JAR/核心检查与发布 APK 选项门禁。262项Flutter测试通过；全目录分析仅命中 dist 历史备份2个错误，lib/test/tool 范围0 error、1项既有未使用导入warning、75条info。双ABI原证书V2/16KB通过；arm64 32795357字节 SHA256 b1e777bda9666bf946962033b2cd38cd054b50f1f9200507f7ab625262a1ed7f，v7 32795944字节 SHA256 03b6dc4cb3d46e9fa8c001bd282cfc5b56060b1abc56d6f40080663fcc23d88b。GitHub Release公开、非草稿/非预发布、latest，三资产digest/长度与本地一致；ModelScope releases/v26.11.14.1/ 三文件上传3/3，两个APK HEAD 200且Content-Length/X-Linked-ETag一致。ADB在正式包安装前断开，未执行覆盖安装/冷启动/HDR实播验收，不标记为真机通过。未使用GitHub Actions。

- 2026-11-13 23:05 已正式发布 v26.11.13.1：应用 26.11.13+1/code43，发布源码/annotated tag 指向 e89aa7c5d7279a897fbcad636a1bd3a6346202d5，tag object 82c6056c5。新增动态页关注 UP 模糊搜索；修复 Live Photo 从小图进入黑屏、静态切动态首帧闪块和切页后才播放，保留相邻页预热并在离开预加载范围后释放资源。262项Flutter测试通过；改动文件Analyze无问题，lib/test为0 error、1项既有未使用导入warning。双ABI原证书V2/16KB通过；arm64 32772506字节 SHA256 c3da7b98aae2b69c1dc8a013bd278b6a955eefd61d0ee24b1818a8bad1b6f9f4，v7 32814022字节 SHA256 b3196ae9dc76e765321bae9bcb4ca65d1269e7b5f7ee15e3fb21083485b9d08d。GitHub Release公开、非草稿/非预发布、latest，三资产digest/长度与本地一致；ModelScope releases/v26.11.13.1/三文件上传3/3，两个APK HEAD 200且Content-Length/X-Linked-ETag一致，SHA256SUMS回读SHA256一致。默认main README提交d9439d32c已推送。ADB在正式包安装前断开，用户明确要求直接发布，因此未执行正式包覆盖安装/冷启动验收，不标记为真机通过。未使用GitHub Actions。

- 2026-11-11 17:29 充电专属限制核查：用户无对方样本，未知修改版手法未复现。检查真实播放入口与展示标记，新增4项input/reference固定拒绝响应回归；test/http/video_url_test.dart共14项通过。无平台请求/账号凭据/实播/破解APK，不据此认定权限漏洞或修改生产逻辑。

- 2026-11-11 11:57 已将启动页事故和更新误报写入发布事故清单，并新增APK发布静态门禁及AGENTS约束。tool/verify_release_apk.py已通过当前双ABI正式包：插件注册、AOT提交、必要原生库齐全。

- 2026-11-11 11:54 已修复并覆盖 v26.11.11.1：根因是隔离构建遗漏GeneratedPluginRegistrant，导致插件未注册和MediaKit启动死循环。强制跟踪该文件后arm64真机冷启动233ms通过。新安装默认设置按用户公开偏好更新，HDR默认mpv原生；buvid/WebDAV/设备派生值排除。AOT源码`ead9c3ec71ecce94304cc91f75a09eb5b35e042b`，双ABI原证书/16KB，GitHub与ModelScope完整回读一致。

- 2026-11-11 11:03 已按用户要求覆盖 v26.11.11.1 修订包：版本仍26.11.11+1/code41，源码修订 `030fcd7224d810dc12acda42b829745ec794031d`，标签不移动。修复更新检查误报；20项定向测试通过。双ABI原证书/16KB，GitHub与ModelScope三文件完整回读一致。arm64 `a0db3383…`，v7 `3739a23b…`；未做新包真机实播。

- 2026-11-11 10:46 已正式发布 v26.11.11.1：应用26.11.11+1/code41，源码/annotated tag `dc38097120dabea3146e3c3fda9ad89011e451a9`。本机重编匹配双ABI FFmpeg/mpv及APK，原证书V2/16KB对齐；241项Flutter、Kotlin flush、C FATE、P5参考通过，源码Analyze无error/warning。GitHub公开/latest与ModelScope三文件完整下载回读一致，默认main首页26edd8450已同步。本轮未安装/实播设备；Actions保持禁用。

- 2026-11-11 10:27 当前任务：近期 mpv HDR 构建审查后的 5 项源码问题已按用户要求修复，另补迟到 JNI 回调保护。18 项 Flutter、1 项 Kotlin、C FATE 及双 ABI JNI 编译通过；尚未生成匹配的新正式 libmpv/APK。详见 docs/近期构建审查与修复-2026-11-11.md。工作树有本轮改动，未提交/发布；以下旧发布与实验条目为历史记录。

- 2026-11-11 10:00 已发布 v26.11.10.3：源码/annotated tag `8a323275e`，应用 26.11.10+3/code40。修复从评论详情或楼中楼返回视频页后偶发白屏：返回时恢复视频层隐藏标记，弹层局部返回不再隐藏下层视频，移除路由已离开后的重复隐藏。定位确认 mpv HDR 报错来自诊断通用包的未定制 libmpv，正式双 ABI 包已回填 v26.11.10.2 验证过的 strip 版 libmpv（55 个导出）。arm64 `db14dd6c…`/33,874,743 字节，v7 `0ba57aa3…`/33,489,741 字节，SHA256SUMS `7151399c…`；GitHub 公开/latest，ModelScope 三文件完整下载回读一致。默认 main README 已同步 `bd199eaf5`。26 项定向测试通过，改动文件 Analyze 0 error/0 warning（4 条既有 info）。按用户要求未再做真机覆盖安装；未使用 Actions。
- 2026-11-10 22:41 已发布 v26.11.10.2：源码/annotated tag `57987ca6473e771fd889e51e41edb47ace9aa494`，应用26.11.10+2/code39。修复mpv原生HDR返回首页迟钝：视频层立即隐藏，detach/release转后台。双ABI正式包strip libmpv，arm64 `b05d4bc0…`、v7 `bec1161f…`；GitHub公开/latest、ModelScope三文件完整回读一致。13项定向测试通过。设备已断开ADB，最终安装验收待补；未使用Actions。
- 2026-11-10 22:23 正在验证 mpv 原生 HDR 返回首页迟钝：`_hideVideoOutput` 不再等待 Kotlin worker 的 `detach` 完成，只等待一帧完成视图隐藏；原生 detach/release 转到后台。测试候选 `dist/integration/back-lag-20261110/`，arm64 `4c024e2a…` 已覆盖安装、回读一致，versionCode38/26.11.10，firstInstallTime保持，冷启动无检查范围异常；v7 `135d1d73…`。返回动画实际手感待用户测试；未提交/发布。
- 2026-11-10 21:48 已替换 v26.11.10.1 资产为 strip 后的 libmpv：包内无测试集；原45.4MB主要因定制libmpv含调试节（压缩后6.33→17.66MiB）。llvm-strip后libmpv 50.8→14.4MB、v7 42.6→12.8MB，55个mpv_*导出保留。新arm64 33,882,935字节 SHA `d6344c68…`，v7 33,493,837字节 SHA `b0e6640a…`；GitHub与ModelScope已覆盖并完整回读一致。设备已断开ADB，最终安装仍未完成。
- 2026-11-10 21:35 已发布 v26.11.10.1：源码/annotated tag `e7b55d26d6feaa35c58cd831163b7d53e0bd86c6`，应用 26.11.10+1 / code38。GitHub Release 已公开、latest，双APK资产 uploaded；ModelScope `releases/v26.11.10.1/` 三文件完整下载回读 SHA256/长度一致。238项测试、Analyze 0 error/0 warning。正式arm64包 SHA256 `83a6e3fe…`，v7 `7db2066f…`。设备锁屏导致覆盖安装被拒，最终安装/冷启动验收待用户解锁；正式资产已发布。
- 2026-11-10 21:23 当前候选：`PiliExo-ambient-hdr-arm64-v8a.apk` / `armeabi-v7a.apk`，为 mpv 原生 HDR SurfaceView 增加 PixelCopy 低分辨率取帧，状态栏虚化复用 Media3 的 ARGB→RGBA 函数；未新增生产 Kotlin 类。双ABI在 C 盘隔离树成功构建，本地 Maven 引擎源绕过 Google 下载；arm64 `6c7512dd…` 已覆盖安装、回读一致并冷启动通过。状态栏观感待用户实播确认。
- 2026-11-10 20:36 当前候选 v2：mpv 原生路线文案改为只保留“直出模式不支持 mpv 视频着色器”，不再描述关闭硬解后的 10 位 GPU 渲染。已重编译 AOT、替换并重签双ABI；arm64 `b86bd9e4…` 已覆盖安装且回读一致，v7 `9fdead9f…`。产物与verification-routes-anim-v2.json在dist/integration/mpv-hdr-gray-20261110/。未提交/推送/发布。
- 2026-11-10 20:30 当前候选：`PiliExo-dynamic-hdr-routes-anim-arm64-v8a.apk` / `armeabi-v7a.apk`，版本26.11.9/code37，原证书V2签名、16KB对齐。仅替换重编译并strip的`libapp.so`；`libmpv.so`/`libpiliexo_mpv_surface.so`逐字节不变。arm64已覆盖安装、回读SHA一致、冷启动无检查范围致命异常。Gradle在线解析停滞且离线误报引擎JAR未缓存，故在19:37候选底包上替换AOT后重签；详情见dist候选README与verification-routes-anim.json。未提交/推送/发布。
- 2026-11-10 20:02 当前任务：mpv 兼容路线恢复下拉评论时的视频缩小动画，Media3/mpv 原生 HDR 继续固定视频层裁剪；三条 HDR 路线设置说明精简为 1-2 句。定向 3 项测试通过、5 个 Dart 文件 Analyze 无问题；`test/plugin/pl_player` 全目录再次在加载阶段停滞，已中断且不计通过。未提交/推送/发布/构建。
- 2026-11-10 18:30 当前任务：修复mpv直出误回退。direct-fixed双ABI本机构建/原证书签名，arm64已覆盖且完整回读SHA8f80b2f3…；用户确认mpv原生HDR，系统原生4K硬解层BT2020_ITU_PQ/types1。详细VO诊断、灰度观感和回顶反馈待补；研究FFmpeg补偿未生效，选定核心不含它。25项定向测试、分析无error/warning；未提交/推送/发布。

- 2026-11-10 17:45 当前任务：HDR偏灰、硬解标签及评论区快速回顶修正。最终合并候选PiliExo-hdr-scroll-*已本机双ABI构建/原证书签名，arm64=8339bc6c…、v7=4dd0b5a2…；24项定向Flutter、GPU固定样例及7例MediaCodec字节解析通过。真机确认高通HEVC硬解（洞察旧版误报软解），Media3元数据=1、初版mpv硬解=0/软解=1，仅补MediaFormat后硬解仍=0；最终又补容器ff_decode_frame_props，尚未在新会话验证。手机现断开ADB，最终合并候选未安装，禁止宣称HDR观感或回顶已通过；详见docs/mpv-HDR偏灰修正与数值回归-2026-11-10.md。
- 历史实验阶段（2026-11-10，13:13候选；非本轮偏灰修正候选）：`codex/mpv-native-hdr`，基于77e7e0ffb，新增默认关闭的mpv原生HDR输出；正式mpv核心不替换。双ABI本机构建、原证书签名/覆盖安装和arm64实播通过；MEP-AN00已验证gpu-next/RGBA1010102/BT2020_PQ、HDR10/PQ、DV Profile8→PQ、固定P5软件RPU修正，以及字幕/弹幕/控制层。在线DV样本实际为Profile8，不能冒充P5验收。详见docs/mpv原生HDR迁移与P5验证-2026-11-10.md。
- 历史13:13候选（非本轮偏灰修正候选）：arm64 SHA256 04ffad8bc873137cefc03694af5fdf2dd9b24d7550781e74cf76c13eb64ed83f；v7 SHA256 43d45e7cb2af9f0a58be92f25ac11b9617fcfd63d7226b10d1f7898fb2eb2d87。产物/证据/README在dist/integration/mpv-hdr-20261110/。手机已装普通arm64候选，实验开关已恢复关闭；ADB reverse和本地服务器已清理。
- 本轮Git边界：无提交/推送/发布/改版；上游只读fetch至2dd24225b，不代表合并。旧调查文档和tmp保留。用户暂停手机后已明确回复“adb已连接”“已解锁”，现已恢复授权范围内ADB验证。

- 最近只读诊断：2026-11-10 ADB下采样核验完成；Media3为本机SDE/DPU缩小、mpv为4K纹理在Flutter内缩小；滤波核未被系统dump暴露。详见docs/视频下采样ADB核验-2026-11-10.md。

- 更新时间：2026-11-10 (+08:00)
- 当前发布：v26.11.9.1（2026-11-09已公开且为GitHub latest），正式源码959c3b825b67cc22ae8c8a9a7da2c0cc6fb3de2e，annotated tag固定。26.11.9+1/code37，原证书双ABI本机构建；GitHub三资产digest/长度与ModelScope完整下载回读SHA256一致。Actions保持禁用，本轮全程本机构建/签名；默认main的README更新dd3485a52已推送。
- 最近调查：上游c7ff9683c..86f4759d4新增34项，已一次性完成25项Android适用适配、9项平台/依赖/产品取舍排除；完整映射见docs/PiliPlus上游审查-2026-11-09.md。
- 当前任务：v26.11.9.1已完成正式发布、GitHub/ModelScope双端校验和MEP-AN00正式包冷启动验收，无待上传或待发布项；发布收尾文档随本次提交推送。新增离线字幕/看点、线程式评论、音频焦点修复、直播PiP控制、刷新指示器统一、seek清理、动态“全文”等。
- 当前源码：正式源码959c3b825b67cc22ae8c8a9a7da2c0cc6fb3de2e；功能源码5ff8a251e，基于49ded6f23，其中a73af2c12把audio_service定向固定到b531c62以支持PiP自定义动作。回退分支backup/pre-upstream-20261109固定49ded6f23。v26.11.9.1标签固定959c3b825，不要移动或重打。
- 当前工作分支：codex/mpv-native-hdr（基于77e7e0ffb）；正式发布源码仍为959c3b825，当前实验改动未提交/推送/发布。原tmp/保留未跟踪。
- 上游边界：已处理至86f4759d4。c7ff9683c..86f4759d4共34项：25项纳入、9项排除（iOS ab8baae38；桌面窗口bcb55d268/86f4759d4；桌面推荐源e3aff4435/4fce4bb5a；桌面FAB3997f132f；Linux niri依赖737163c53；批量依赖b94e1fc05；Windows键盘seek dc829bf26）。后续不重复应用这些来源。
- 已整合：离线字幕/看点及下载元数据毫秒迁移、线程式评论与折叠阈值、音频焦点/音频会话修复、音量>100%限幅、直播PiP刷新/弹幕、刷新指示器统一、seek统一入口、选集/看点定位、DLNA乐播旧地址、图文空卡片、动态“全文”、评论置顶过滤和分页修复。保留本地HDR双后端/FLAC/混合推荐/长按倍速/丢帧统计/正式签名策略。
- 统一验证：此前完整Flutter套件228/228通过；加入图片重试后新增1项固定样例通过，HDR/音频焦点/播放状态12项通过；Analyze 0error/0warning（74info），改动文件单独分析无问题。最后一次全量单进程复跑在测试文件加载阶段停滞，单独运行该文件通过，未计为全量通过。
- 正式发布产物：本机双ABI Release构建128.6s成功，包名com.maxzrb.piliexo、版本26.11.9/code37、compileSdk37；arm64包32222969字节/SHA256 97ec2e191420e5c0586a0976fd041bae732e1e67c9c36518599dd923e9ba8d17，v7包32340398字节/SHA256 5e5505519ee6411a2379ecaeb044135baa56ea27820f9c833706d0e8c99acffd，SHA256SUMS.txt 218字节/SHA256 edcee3b232a19ceeafd7336b0cf6376ba13f4e3691e583aad871d480f5fa8a42；两包均为原正式证书V2签名。产物在dist/release/v26.11.9.1/。
- 正式包设备验收：MEP-AN00/Android17/API37覆盖安装成功，versionCode37/versionName26.11.9，firstInstallTime保持2026-09-02 15:19:05，安装包完整回读SHA256与arm64正式包一致；强制冷启动Status ok、COLD、264ms、pid18071，首页97个语义节点，检查范围无FATAL/Unhandled/MissingPlugin/dlopen。未完成真实音频焦点抢占、线程式评论完整交互、离线播放及DLNA/HDR完整实播矩阵。
- 封面问题：两个偶发失败样本的接口封面URL及@1q.webp缩略图均返回200且可解码，不是死链；失败时显示TV占位图。已给NetworkImgLayer增加350ms/1.2s两次重试，成功后可恢复。首页滑动卡顿受连续ADB截图/UIAutomator/logcat干扰，未据此声称设备性能问题。
- 历史真机启动（2026-11-01，非本轮候选）：当时MEP-AN00正式包从26.10.31/code34保留数据覆盖到26.11.1/code35成功，包名与firstInstallTime保持一致（覆盖前UID未采集），首页可见52应用节点，进程存活，无检查范围内FATAL/Unhandled/MissingPlugin/dlopen异常。证据dist/release/v26.11.1.1/device-release-check.json及截图。未沿用上轮豁免或制作独立dev App。
- 历史HDR设备验收边界（2026-11-04，非本轮正式包）：仅Honor MEP-AN00 arm64/API37、3840×2160 Dolby Vision/23.976fps片源实播。7项切换均核对系统播放状态/进度/1.5x、洞察实际后端与截图正常画面；未测无HDR能力手机、HDR10/HDR Vivid、32位、字幕音轨切换、后台/PiP、音量音质/色彩精度、vivo/ChromeOS/会员课程权限或电视发现。最终安装APK完整回读SHA256匹配，appId10406及首次安装时间保留；日志未见检查范围内致命异常。测试播放已停止，临时USB常亮恢复原值0。
- 图标调查：原正式包与候选编译图标资源一致。手机资源随深浅正确解析，用户解锁后的原包桌面截图显示深灰底浅P/浅底深P正常切换，在图标可见时深色返回白天auto也正常。本轮未复现，不确定此前根因，不修改图标或清桌面数据；系统已恢复原auto。证据在dist/integration/upstream-20261031/icon-investigation/。此前“忽略图标”决定已被本轮用户重新调查请求替代。
- 历史候选产物（10-31，非当前发布）：dist/integration/upstream-20261031/，arm64 APK 33051087字节/SHA256 68522da5aa567fdb0811aa753119fdce846772b420b32d98f4e893d7accc27da；v7 APK 32670175字节/SHA256 3d51a5bc5cf4f6bfd453f5118d08c76b3e9a8c6fafed5e41b8d21885aa17ecf0。包含SHA256SUMS.txt、metadata.json、build-request.json、verification.json及日志；不是新Release，版本仍26.10.19+1/code33。
- 稳定播放基线：MpvAudioOptions/PlaybackRateCoordinator/AvSyncGuard源码与会话前一致；本轮每ABI全部7个非Dart原生库（含Flutter引擎/JNI/共享计数器、mpv/FFmpeg与media-kit辅助库）均与v26.11.1.1逐字节相同。arm64 mpv=e03d7145209d82791048674bd07cd95ce88115dd7cb77524b63bdf0ddf44ae98，v7=a310c26214decfa37a515a20b308ea512b002dab26bc16a8e7b76d4be9761f0d；本轮仅Dart AOT随源码更新。
- 保留用户验收的倍速路线：默认2倍/可自定义，不等待旧倍速回复；autosync=0，松手恢复基础倍速80ms后仅检查一次avsync，>1秒absolute+exact。保留起播/普通切速5帧容差与洞察历史总丢帧；按用户最新要求，长按松手后500ms恢复期全部排除，边界采样后立即恢复计数，再次长按/手动切速提前结清窗口。AAudio候选会话/媒体类型及AudioTrack候选参数、周期seek、跳帧/降倍率实验不恢复；音量差异未解决且不主动继续。
- 当前公开版本：v26.11.9.1（26.11.9+1/code37），源码959c3b825b67cc22ae8c8a9a7da2c0cc6fb3de2e，URL https://github.com/maxzrb/PiliExo/releases/tag/v26.11.9.1；双APK与SHA256SUMS在dist/release/v26.11.9.1/。原正式证书SHA256 b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51。历史发布和草稿保留。
- 工具链：Flutter3.47.9/Dart3.13.7独立SDK C:/Users/maxzr/.codex/vendor_imports/flutter-3.47.9，tag c197ca5199e9ee5661e865596c9c07294dfab51c，engine89c39edfdfae2949f6806e4a315c0c08522238b7；25个framework和Material1.9.0的9个补丁全部应用。NDK28.2.13676358、Java21。原3.47.7 SDK和旧C盘构建树不动。
- 构建/测试树与证据：本轮正式产物在dist/release/v26.11.9.1/，发布前候选在dist/integration/upstream-20261109/；3afd集成候选仅作历史诊断，历史发布和产物保留。
- 环境处理：本轮已在D盘执行flutter pub get --offline，package_config已对齐archive4.6.0，pubspec.lock未改；Windows仍提示插件symlink需要开发者模式，但分析/测试不受影响。文件选择器旧问题的C盘ignored junction保留，未改系统设置。Gradle引擎JAR来源身份仍按既有FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn处理；签名输入仅本机ignored文件，禁止Actions/未经指定的computer use。
- 官方B站画质/长按研究已保存（docs/原版B站画质策略调查-2026-10-19.md、docs/原版B站长按倍速逻辑调查-2026-10-19.md），含高帧率钳制/跳帧/2.4秒输出间隔等证据边界；这些仍仅调查，不据此改本地播放策略。功耗/GPU研究继续暂停。
## 当前上游同步结果（2026-10-14）

- 用户授权安全合并全部 Android 适用项，24 项已逐项处理至 `bd5e04e5d`：Android 修复/功能和工具链已落地，两个纯平台提交永久排除；Surface 撤回参数在本地原已满足，无须单独应用。完整映射见 `docs/PiliPlus上游审查-2026-10-13.md` 的“用户授权后的实际合并”。
- 已合入：下载整季遮罩/排序、搜索重试、课程横屏侧栏、文章跳评论与滚动、OGV 播放接口、截图/JNI/PiP、mpv 最终净修复、竖版封面、电竞、我的页卡片、buvid、共享图片/瀑布流及适用依赖。
- 保留 Media3/mpv 双后端、HDR 原生 SurfaceView/FLAC/FFmpeg、混合推荐、磨砂、文章分享、移动数据文案与独立发布规则；补齐 buvid 修改后已缓存登录/gRPC 元数据同步、OGV 无播放信息错误、我的页子控制器释放。
- 工具链升级至 Flutter 3.47.7 / Dart 3.13.5，material_ui 1.6.0；25 个 framework 与 9 个 Material Android 补丁全部应用。72/72 测试、Analyze 无 error/warning（114 info）、版本/README/29 个原生插件注册检查通过。
- Android Debug 首次因 dl.google.com DNS 失败；19b859718 将 io.flutter 从 Google/Maven Central 排除后，使用 Flutter 引擎仓库重建成功。包名/版本、arm64 Flutter 引擎、FFmpeg 和 DEX 注册检查通过。
- 回退分支 `codex/backup-before-upstream-20261014` 保留 d1ac90ca0。应用版本仍为 26.10.7+2 / code 28，未发布或改写正式标签；本轮提交仅在本地，尚未推送。

## Android 范围外永久排除：不再核验

用户明确要求 Android 无关提交纳入不再核验。下列原提交后续不再作为候选检查、试合或测试；只有用户改变平台范围，或后续新提交另含 Android 逻辑时才按新范围处理。共享 Dart/插件接口不能只因原问题发生在 Windows 就直接排除，本轮 3997a46fc 已作为共享改动适配。

| 上游提交 | 平台/原因 | 处理规则 |
| --- | --- | --- |
| `a035fbb5ae46516c7b7ca59a94810f8dc5d21b5f` | 桌面 tray_manager 迁移 | 永久排除、不再核验 |
| `5aa16d54e58db96ff843a15a260c5ad3cacbe811` | Darwin/iOS picker 依赖 | 永久排除、不再核验 |
| `75c83af892e8d9af05f0869cc699fe9753ee56f4` | 历史 Linux WebView/Cookie 支持 | 永久排除、不再核验原提交 |
| `682ada6c4d2592ff876ffec7bc2019935514c6b7` | 历史 iOS Geetest 补丁 | 永久排除、不再核验 |
| `2f4a50200fdb96e1bca161d7d1f1182fa95001fa` | 历史 Linux WebView 调整 | 永久排除、不再核验 |
| `a0e6148e928bf2d7f6e14599cab01bde2a0630f7` | 历史 iOS 音频类别 | 永久排除、不再核验 |
| `07e2906cd9552d7f0336c37cda389cf1f4bbdcde` | Linux MPRIS DesktopEntry/identity | 2026-11-04永久排除、不再核验原提交 |
| `9746fbc9cadd13fa1ce52763d058966f2bbade75` | macOS隐藏标题栏拖动 | 2026-11-04永久排除、不再核验原提交 |

历史已被用户要求合入的桌面/iOS 项（如 bdca06f2b、901dc2b9c、8f2af3c09）按既有本地映射视为已处理，不回滚也不重复核验。所有本轮已合入或适配的原提交同样不重复 cherry-pick，下一轮从 bd5e04e5d 之后开始。

## 上游复核（2026-10-14）

- 重新 pull/fetch/ls-remote：本地发布分支与 origin 同步，上游仍为 bd5e04e5d，较昨日 0 个新增提交；4ed5968f3 之后的 24 项仍全部待实施。复核补记在 docs/PiliPlus上游审查-2026-10-13.md 顶部。
- 三个小修复优先级不变。补充 e958c094d 的音频上下集 Future.sync 异常传播适配；本地保留 playOwner 归属逻辑。mpv 的 Surface 参数 false 已在本地存在，b2d6a5bef 不应单独合入，仅评估最终剩余 force-window=no。
- 已核对上游 PR 3224、回归问题 3238/3239 和图片问题 2685；图片原始问题为 Windows 窗口缩放场景，Android 本轮仍列可选低优先级。
- 七组无写入补丁预检全部通过。未新增测试、构建、真机验收、源码合并、版本更改或提交推送；仍只有报告/STATUS/中文进度三份文档未提交。

## 上游同步审查（2026-10-13，仅审查尚未合入）

- 实际已合入边界仍为 `4ed5968f3`；本轮审查至 `bd5e04e5d`，范围共 24 项，完整结论见 `docs/PiliPlus上游审查-2026-10-13.md`。不要将审查边界误当成合并边界。
- 优先共 11 个上游提交：三个小修复 `6830ec15c`/`c8a8a4100`/`a01318a22`；`e958c094d` 的截图/JNI/PiP 适用部分；文章 `e15497044`→`ed202131a`→`196ce4a38`；暂停画面 `661791240`+`b2d6a5bef` 最终净变化；OGV `583fd9d8d`→`e3ef282fa`。
- 暂停画面第一笔的 Surface 参数 true 已被后笔撤回；本地已经为 false，仅评估 mpv force-window=no，保留 HDR 后端和视图重挂载。OGV 要验证账户 Cookie、权限、续播及 HDR/音轨，未证实旧 API 已全面失效。
- 可选：竖版封面、PGC 标签、电竞卡片、图片/瀑布流迁移、我的页卡片和 buvid；图片 gaplessPlayback 需要新 Git 库 API，buvid 要保留本地混合推荐设置。Flutter 3.47.7/material_ui 1.6.0 与滚动补丁单独验证；桌面托盘和纯 iOS 依赖跳过 Android 批次。
- 验证仅静态审查与 git apply --check：三个小修复、文章整组、OGV 整组及暂停画面净 diff 通过。不代表运行验证通过；未测试、构建、真机验收或发布。

## 上游同步状态（2026-10-06 审查，后续已合入 41 项）

- `a30fcc310..4ed5968f3` 共 43 个提交，逐项审查结论与依赖持久化在 `docs/PiliPlus上游审查-2026-10-06.md`。
- 优先候选：`691d0307a`、`affb0bdd1`、`dbb92ef2c`、`55d89f55a`、`80b1db31b` + `951a91b53`、`858dba22d`。播放器相关提交需人工适配 Media3/mpv 双后端。
- 用户随后明确要求合入全部 41 项，已逐项完成；实际映射见审查文档的“用户指定全部 41 项后的实际合并”。排除本轮 README 和上游版本号两项，历史排除映射继续保留。

## 上游同步状态（已处理至 2026-09-28）

- 上轮已合入：`11e02b866`、`8b6abc07d`、`f1a41ed0f`、`7399f3507`、`08a9f5509`、`faf49b355`、`20b1cb5c0`、`df86de3ec`、`92c455be7`、`c876e5d8b`、`2408a7f4d`、`89fe1755f`；`e9008c8eb`、`41ccd5801`、`94e413ac0`、`1cf440ed9` 的相关播放状态/震动改动由本地 `1aede42d6` 人工适配，不应再整提交 cherry-pick。
- 本轮边界：`48f075758..a30fcc310`，22 个新增提交；`git fetch upstream main` 与 `git ls-remote upstream refs/heads/main` 均确认 `a30fcc310`。`git pull --ff-only` 显示本地发布分支已与 origin 同步。
- 已落地：逐提交映射见下方“2026-09-28（2.1.5）”；截图、搜索黑名单、旧版 WebView 登录、点赞消息、分 P、主页标签、收藏夹、初始倍速、画中画和播放通知状态均已纳入本版。
- 重新评估：此前 `c61777333` 因忽略自定义文本菜单而暂缓；现已与修复该问题的 `483a423be` 成对移植菜单逻辑，见文末 `v26.9.28.2` 发布记录。
- 继续暂缓：播放通知三笔提交的适用逻辑已移植，但 `df86852f3` 附带的 audio_service/audio_session 开发分支及 AGP/Kotlin 升级不合入；`682ada6c4`、`2f4a50200` 为 iOS/Linux，`a0e6148e9` 为 iOS；`acff988f1` 仅移除本地已无的 `openDevTools()`；`a30fcc310` 上游版本号与 PiliExo 规则不符。上轮暂缓的图片保存、SC 图片、tooltip、桌面端提交继续按既有理由暂缓。
- 发布后复审：`3d8711cb3`、`5f68384c4`、`e49209f82` 的适用依赖及补丁由本地 `0b0717212` 落地；`483a423be` 与 `c61777333` 的菜单部分随后由 `ca683a327` 独立落地。

## 上游同步轮次记录（2026-09-28，2.1.5）

边界 `48f075758..a30fcc310` 共 22 个提交，以下逐项记录落地情况。人工适配均在 `b74689840`，保留 PiliExo 的 Media3/mpv 双后端、既有播放状态 UI 与 Android 工具链。

| 上游提交 | 本地落地 | 结论 |
| --- | --- | --- |
| `682ada6c4` | — | 不合并：仅 iOS Geetest 补丁 |
| `e4185e5b1` | `b74689840` | 适配播放通知状态同步，不整搬 AudioService 重构 |
| `7abf4e7be` | `b74689840` | 适配视频/直播初始倍速与 Media3/mpv 状态 |
| `5c4693600` | `b74689840` | 适配截图弹窗重复点击修复 |
| `6ef5111c2` | `b74689840` | 适配播放状态改进与 Activity 销毁时不强停后台服务 |
| `38f851e03` | `2778e8c5f` | 直接合并点赞消息头像跳转 |
| `66a1225d3` | `c06e16712` | 直接合并综合搜索黑名单过滤 |
| `5f68384c4` | — | 暂缓依赖/material 补丁批量升级，需独立工具链验证 |
| `3d8711cb3` | — | 暂缓 Flutter 3.47.5；项目锁定已打补丁的 3.47.4 |
| `a0e6148e9` | — | 不合并：仅 iOS 音频类别 |
| `483a423be` | — | 暂缓：依赖上轮未合并的 `c61777333` 文本菜单改动，需成对评估 |
| `2f4a50200` | — | 不合并：Linux WebView 调整 |
| `acff988f1` | — | 无需合并：本地已无 `openDevTools()` |
| `f5118f4ac` | `b74689840` | 适配画中画按钮的 MediaButtonReceiver PendingIntent |
| `9d84da715` | `0fac2cd45` | 直接合并收藏夹倒序显示和批量操作顺序 |
| `473507187` | `b74689840` | 适配手动进入画中画后的参数同步 |
| `f4e598ab0` | `62fceead0` | 直接合并首次打开分 P 面板的索引修复 |
| `df86852f3` | `b74689840` | 适配播放通知状态收尾；不合并附带开发版依赖和 AGP/Kotlin 升级 |
| `e49209f82` | — | 暂缓锁文件依赖升级，随独立工具链升级评估 |
| `47ea33adf` | `006c4139a` | 直接合并用户主页标签防溢出 |
| `6a884d604` | `b74689840` | 适配旧版 Android WebView 的 Geetest JS 桥接 |
| `a30fcc310` | — | 不合并：上游版本 2.1.5 与 PiliExo 发布编号规则不同 |

本轮共 5 个直接合并、8 个定向适配、9 个未合并。`483a423be` 的修复消除了上轮阻碍，但不能脱离前置提交单独应用；后续如需要默认站内搜索按钮，再组合评估。未连接 Android 真机，尤其需回归播放通知、画中画与旧版 WebView 验证码登录。

### 发布后升级复审（2026-09-28）

- `3d8711cb3`：Flutter SDK/`.fvmrc`/`pubspec.yaml`/`pubspec.lock` 已定向升级至 3.47.5；官方 Windows 包 SHA-256 `0ccd71931f49c2fbe394b1eeb6d79af3d624058a043ea0d03d34160581624fb8`，24 个 framework 补丁逐项应用成功，旧 3.47.4 SDK 原样保留。
- `5f68384c4`：升级 `material_ui 1.1.0→1.4.0`、`cupertino_ui 1.0.2→1.1.1`、`vector_math 2.4.2→2.4.3`；上游 `tabs.patch` 原样对齐，另把 `scaffold.patch` 的 BottomSheet 默认值别名移到 1.4.0 文件末尾，九个 material Android 补丁全部应用。上游目标 `file_picker_darwin` 需随整个 `file_picker` 插件族升级，不能孤立升级。
- `e49209f82`：`image_picker_ios 0.8.13+8`、`octo_image 2.1.1` 已落地；`file_picker_darwin 2.1.2` 随 `file_picker 13.1.0`、Android 插件 `2.0.0` 及平台接口升级一并落地，Android 编译和现有调用静态分析通过。
- `483a423be`：现有 `SelectionText` 的默认 `_defaultContextMenuBuilder` 会保留普通工具栏；上游前置 `c61777333` 强制使用 `openUrlMenuBuilder`，会覆盖调用者自定义 builder，`483a423be` 改为默认参数使用它、`build()` 尊重传入 builder，修复该问题。可在未来把前置提交中的菜单逻辑与此修复成对窄范围移植；前置提交还包含无关的图片保存弹窗路由改造，不应整提交搬入。本轮只评估、不改变全部 `SelectionText` 的默认菜单行为。

## 上游同步持久化排除清单（2026-09-06）

以下提交已经在当前分支存在等价提交或 PiliExo 本地适配版，后续默认不再合并对应上游原提交；映射用于后续审计和避免重复检查。

| PiliPlus 上游提交 | 当前分支等价/适配提交 | 结论 |
| --- | --- | --- |
| `828de30e9e` | `51d744d16` | 不合并：字体字重迁移已有本地适配 |
| `5f9aa9ecf8` | `9ec0b62ec` | 不合并：已有等价提交 |
| `03dcaa746b` | `8eb143748` | 不合并：音频归一化已有本地适配 |
| `4b91b40012` | `db50d3e7f` | 不合并：已有等价提交 |
| `6d3541dcdc` | `df4ed3dc7` | 不合并：已有等价提交 |
| `628031d4da` | `82d299232` | 不合并：已有等价提交 |
| `adbf6f3f57` | `ae6c0fcc2` | 不合并：Provider authority 已在本地修复 |
| `f3f59775f1` | `4cf6f35c2` | 不合并：已有等价提交 |
| `95d299d302` | `fcbc0eb04` | 不合并：已有等价提交 |
| `315068bbea` | `3d64900e3` | 不合并：已有等价提交 |
| `c7458b1f3b` | `8ed0efe9a` | 不合并：已有等价提交 |
| `66d1f7d627` | `9573e5dcc` | 不合并：已有等价提交 |
| `adc9a4b94a` | `412fa733d` | 不合并：已有等价提交 |
| `42b6d59335` | `1afaa2909` | 不合并：已有等价提交 |
| `ea10b4559d` | `baca036cd` | 不合并：已有等价提交 |
| `99bf57b640` | `e7e7f44fc` | 不合并：已有等价提交 |
| `5a6f3feaea` | `7ac085960` | 不合并：已有等价提交 |
| `05cfb595dd` | `52d998d4c` | 不合并：已有等价提交 |
| `5c7cb99b68` | `f227938c4` | 不合并：关机倒计时已有本地适配 |
| `294aa71611` | `820d081a7` | 不合并：画质选择已有更稳健的本地适配 |
| `77dcc826cc` | `38ce113ba` | 不合并：已有等价提交 |
| `25ec0faa7f` | `ccdc722f2` | 不合并：已有等价提交 |
| `b181b6fe10` | `9d94979d4` | 不合并：已有等价提交 |
| `8a282c85e2` | `54cb2c66e` | 不合并：依赖/JNI 已按 PiliExo 包名和工具链适配 |
| `9cc3bb2c80` | `d0f3676ce` | 不合并：已有等价提交 |
| `837ef862fe` | `729ef2933` | 不合并：已有等价提交 |
| `4cc337b479` | `0c326a5af` | 不合并：已有等价提交 |
| `3e6ac82e06` | `6209b1380` | 不合并：已有等价提交 |

以下候选明确跳过并持久化原因：

- `f0e92f2ba6`：仅关闭 `pull_request` CI 触发；当前 fork 保留该触发约定，不合并。
- `4d66b7b638`：缺失画质修复已由本地 `820d081a7` 覆盖，当前空安全补拉逻辑更完整，不合并。
- `75c83af892`：Linux WebView/Cookie 支持不属于当前 Android 发布范围，暂不合并。
- `edf8c55e2e`：上游版本号 `2.1.3` 与 PiliExo 自定义 `vYY.M.D.N` 发布及全局 Android versionCode 规则冲突，不合并。

本轮安全同步并已落地的上游提交：`edf0bf2038` → 本地 `4b8689ea7`，`3c07a28d02` → 本地 `be0794152`。

## 上游同步轮次记录（2026-09-13，2.1.3/2.1.3.1/2.1.4）

本轮在合并分支 `merge/upstream-2.1.4-20260913` 上处理上游 `44680b8a4..ce17223a8` 共 67 个提交：30 个已有等价实现继续跳过（沿用上表），25 个已落地，其余 12 个按下方原因持久化跳过。

### 本轮已落地（上游 → 本地提交）

| PiliPlus 上游提交 | 本地提交 | 内容 |
| --- | --- | --- |
| `cd096d337d` | `0d191c97f` | flutter 3.47.3 |
| `d07da9861b` | `fbde62928` | flutter 3.47.4 |
| `d7fb17b91c` | `da4fa37b5` | media_kit 源切换至 `My-Responsitories/media-kit@native` + mpv args 与 native event loop |
| `47e94b33b1` | `0c19b1dd4` | gRPC proto 全量重生成（33 个 pb.dart） |
| `5aa7b02e35` | `fbf3df73e` | feat: page order |
| `879679fc63` | `83c16ad97` | add seek position（进度条 seekPosition/progress） |
| `9c9076a4c9` | `62cca0753` | refa dyn reaction（含 dyn_tab_bar 与 material tabs.patch） |
| `d7c6263c87` | `30435a140` | update position on seek |
| `9730d29a84` | `6f30cc285` | fix #2892 空降助手忽略最短片段 |
| `5b1e909d6c` | `1ac6eb236` | opt dyn repost item |
| `74203a89f8` | `5e27e67be` | pass uidOffset to dyn like list |
| `7a86daba85` | `cf86f83ce` | 评论区主列表 gRPC 迁回 cursor 模式 |
| `32538c4d7a` | `03ee3f3b1` | opt block segment edit panel |
| `1f1ac0fbea` | `6ff89cebd` | fix #2909 分享打开链接冲突（AndroidHelper.isDomainVerified/openUrl） |
| `b8eeeb78c4` | `f26420831` | improve emote tooltip |
| `3e030b202a` | `1d8487df6` | 收藏夹复制/剪切保持顺序 |
| `1a4bb7ba91` | `0fbdeb855` | feat: search all |
| `1525479416` | `1620e38f1` | refa load previous video |
| `21a0fc0693` | `a05446398` | 搜索热搜显示 showName |
| `2ddf574aa8` | `eb7b6c3a5` | fix #2956 侧边栏模式设置入口被挤出 |
| `04fe7be29d` | `1907bf256` | 仅定位视频时内部滚动 |
| `2b9fc8bf1d` | `81e6f9ee8` | fix #2950 直播二倍速耗尽缓冲 |
| `7c717237e0` | `0544471ce` | fix #2949 关闭收到的赞后仍有气泡 |
| `7f1792f647` | `abe63092d` | show search esports |
| `51a041a5bb` | `c7d252513` | opt search esports |

### 本轮新增持久化跳过（下次直接略过）

- `861ab3f91b`、`8795d06285`：上游 `opt ui` 界面微调，落在 PiliExo 已定制区域（磨砂/液态玻璃/底栏），收益低、冲突风险高，不合并。
- `444898e4f2`：`tweaks (#2889)` 上游杂项重构，与本地定制重叠，不合并。
- `68fb0e396b`、`827ee5d665`、`84a3b5ff23`：仅 `pubspec.lock` 层面的依赖升级，`flutter pub get` 会自然跟随，不手工搬运。
- `ce17223a83`：上游 `Release 2.1.4` 版本号提交，与 PiliExo `vYY.M.D.N` 规则冲突，不合并（同 `edf8c55e2e` 先例）。
- `78d266ae74`：Linux single instance 修复，不在 Android 发布范围，不合并。

### 本轮适配与验证要点（下次同步参考）

- `879679fc63` + `d7c6263c87` 与本地 Media3 改造冲突：保留 `positionStream` 并新增 `seekPosition`/`progress`，`_onPositionChanged` 移除 seek 期冻结 `position` 的守卫；`1f1ac0fbea` 的 import 冲突保留本地 `audio_track_selector` 与上游 `android_helper` 并存。
- material_ui 仍 pin `1.1.0`（本地 `96dde07ad`）；上游 `9c9076a4c9` 更新的 `lib/scripts/material/tabs.patch` 对 1.1.0 兼容，`git apply` 失败的根因是补丁文件被 autocrlf 检出为 CRLF，应用前需转 LF（CI 的 patch.ps1 已内置该归一化）。
- 本机 Flutter 3.47.4 SDK 位于 `D:\tools\flutter-3.47.4\flutter`，framework 24 个补丁已应用；`zip SHA-256 = 31173300481bd06e377fd55ee84214689648b1817563efd7b450b7b78bdf351a`（flutter-io.cn 镜像下载）。该分支本地构建/验证一律使用 3.47.4，不再使用 3.47.2。
- 验证：打补丁 SDK 下 `flutter analyze` 无 error/warning（55 条 info）；`flutter pub get` 通过。本轮未跑全量 `flutter test`、未构建 APK、未连接真机，合回 `feature/android-media3-hdr` 前建议补做。

## 已完成

- 添加 Media3 1.11.0、OkHttp 5.3.0 依赖及原生 `SurfaceView` 布局。
- 注册 `piliexo/media3_hdr_surface` Hybrid Composition PlatformView、MethodChannel 和 EventChannel。
- 实现 HDR 会话、分离 fMP4 音视频合并、请求头、主/备用 URL、Range 续传、字幕和 HDR 格式事件。
- Dart 播放控制器统一接入 Media3/mpv，支持 HDR 画质路由、状态恢复、原生字幕、倍速、画面模式和失败回退。
- HDR 模式禁用 Flutter 缩放/镜像/Anime4K/截图入口，保留 Flutter 控制栏和弹幕。
- 设置页加入“HDR 播放器”开关，默认启用 Media3 原生 HDR。
- 添加 Dart 路由测试和 Android 参数、403/5xx、Range、断流续传备用 URL 单测。
- 根据真机截图修复 HDR/SDR 切换时 `Obx` 构建期写状态导致的 Flutter 红屏，并为 SurfaceView 增加显式隐藏、清空和重新挂载恢复。
- 根据最新真机截图修复 HDR 返回播放列表时清屏时序过晚：HDR 路由退出前先拦截返回并发起 Surface 清理，原生隐藏改为 `GONE`。
- 应用标识、源码链接、问题反馈和 Release 更新入口切换到 `maxzrb/PiliExo`；ModelScope 镜像固定为 `AerithDream/PiliExo`。
- 更新检查改为按 `vYY.M.D.build` Release 标签比较，Android 下载先探测 ModelScope，失败后回退 GitHub Release 资产。
- 所有底栏和侧栏导航项统一使用 Android 原生可调振幅震动，设置页新增 1–255 强度调节。
- 新安装默认开启震动反馈，默认强度为 80；拖动强度滑块时即时震动，取消调节不保存临时值。
- 普通视频两个画质选择入口统一将 8K、HDR Vivid、杜比视界、HDR 真彩置于前列；“蜂窝网络”文案统一改为“移动数据”。
- 顶栏、底栏和普通页面 AppBar 增加磨砂半透明效果；浮动底栏继续使用原生 Flutter 渲染，不影响 HDR SurfaceView。
- Android Release 改为 `com.maxzrb.piliexo`，仅生成 `armeabi-v7a` 和 `arm64-v8a`；启用 R8、资源压缩和对应 ABI 下载选择。
- 关于页和应用元数据描述精简为“支持HDR的PiliPlus修改版”，并修正透明主题下浮动底栏的磨砂底色。
- 外观设置新增磨砂总开关与轻薄、标准、浓厚三档效果，配置变化会即时刷新顶栏、底栏、浮动底栏和特殊页面顶栏；关闭时恢复不透明底色。
- 根据真机截图移除顶栏与状态栏交界处的顶部边框，并降低轻薄档遮罩不透明度，使磨砂背景更通透。
- 移除主底栏和浮动底栏磨砂容器的顶部边框，避免底栏顶部出现突兀亮线。
- 修正震动反馈设置项初始开关显示为关闭的问题；新安装显示为开启，已有用户明确关闭的选择保持不变。
- 新增 `docs/发布流程.md`，记录测试阶段冻结版本号、发布时递增、双 ABI 构建、签名、GitHub/ModelScope 发布和回滚要点。
- 已创建 `maxzrb/PiliExo` fork、`AerithDream/PiliExo` 数据集并发布 `v26.8.28.1`。
- 按远端最新 Release `v26.8.28.1` 的 N+1 规则发布正式版 `v26.8.28.2`，GitHub 与 ModelScope 双源资产均已上传。
- 已从 PiliPlus 上游同步 3 个提交：`37ae9cf2d`、`4da811080`、`9058ac144`，分别修复下拉框下划线、补充移动端缓存 URI 复制入口和修正字体加载提示。
- 修正版本元数据：本机 `android/local.properties` 的旧 `flutter.versionCode=3` 与 Dart `SNAPSHOT` 默认值曾造成错误显示，现已恢复为 `26.8.28+2`；测试构建不再递增版本号，远端正式 N 仍为 2。
- 新增精简 FFmpeg 音频扩展 AAR，为 AC-3、E-AC-3/E-AC-3-JOC 和 Dolby TrueHD 提供硬件优先、软件回退路径；仅随 Android arm64/v7a 包发布。
- 已按官方 BiliPai 的实际实现核对环境背景方案：视频当前帧使用 96×54 小图采样，播放中约每 66ms 更新，状态栏顶部单独显示并做模糊与暗色遮罩；没有把模糊施加到播放器画面或做视频转场。
- 新增状态栏环境帧链路：SDR 从现有视频 RepaintBoundary 采样，HDR 从 Media3 `SurfaceView` 使用 Android `PixelCopy` 采样；HDR 播放仍保持原生 SurfaceView，不经过 SurfaceTexture、TextureView 或 Flutter Texture。
- 新增播放器洞察：参考 BiliPai 的概览、视频、音频、播放和事件信息，在视频页“更多设置 → 播放器洞察”打开，实时显示 Media3 HDR 或 mpv 已报告的解码器、格式、色彩、缓冲、首帧和掉帧信息。
- 中部上滑/下滑切换全屏时，在真正越过手势阈值并执行切换的瞬间复用统一振幅震动反馈。
- 播放器洞察不再受当前后端实例条件隐藏，视频页“更多设置”靠前固定显示；设置页“播放器设置”新增“显示 / 智能 / 不显示”三档，默认智能。
- 新增播放器洞察摘要 HUD：显示档常驻，智能档在起播首次拿到有效播放器数据或检测到新增掉帧时显示 5 秒并用 350ms 渐隐，不显示档关闭自动摘要；摘要已下移，点击摘要所在的黑色半透明 surface 后由同一层直接扩展为详情层，点击遮罩或关闭按钮收起，不再弹出二级对话框。
- 智能洞察同步监听播放器控制条状态：控制条/进度条呼出时优先接管显示并覆盖当前起播/掉帧事件窗口；控制条关闭时同步关闭洞察、收起详情并取消这次已被覆盖的事件窗口；未呼出控制条时，起播/掉帧事件仍独立显示 5 秒；显示和不显示模式不受该联动影响。
- 发布流程已明确正式标签按发布日期生成 `vYY.M.D.N`，日期变化时当天序号从 `.1` 开始；本次由远端 `v26.8.28.2` 正确推进为 `v26.8.29.1`，应用版本为 `26.8.29+1`。
- 已发布 `v26.8.29.1`：GitHub Release 与 ModelScope `AerithDream/PiliExo` 双源均包含 arm64-v8a 和 armeabi-v7a 资产。
- 已生成本地固定正式签名：`android/piliexo-release.jks`（PKCS12、RSA 4096、有效期 10000 天），`android/key.properties` 已接入 Gradle 且均被 Git 忽略。
- 修复播放器洞察详情跟随控制条隐藏逻辑被收起的问题：查看详情期间控制条状态变化只清理自动摘要，不再关闭详情。
- 调整全屏播放器洞察详情布局：详情沿用摘要的实际宽度和右上位置，仅向下扩展高度，避免详情面板铺满播放器。
- 底栏重复点击首页或动态触发刷新时，改为先显示对应现有下拉刷新动画，再执行原有刷新回调；滚动未到顶部时仍保持只回到顶部的行为。
- 为首页各内容 tab 和动态各 tab 的现有 `RefreshIndicator` 绑定程序化触发 key，未改变手动下拉刷新路径。
- 补齐播放器洞察“视频”详情分组中的视频码率展示，复用已有的 `videoBitrate` 数据，并增加回归测试。
- 已发布正式版 `v26.8.29.2`，应用版本为 `26.8.29+2`，发布提交为 `68b9a377f9dc13aabd99d265e67bcaec81f11207`；GitHub 与 ModelScope 均已同步双 ABI 资产。
- 修复播放器洞察视频码率数据链路：DASH 轨道码率写入播放器数据源，Media3 HDR、mpv 及 HDR 回退路径均使用该值补齐视频码率；概览和“视频”分组在有码率数据时都会显示。
- 按 BiliPai 的分档策略调整全屏播放器洞察摘要和详情位置/尺寸：摘要按屏幕宽度分档定位，详情固定在右侧并限制为约 42% 宽、最大 440×360，普通窗口布局不变。
- 检查更新的 Android 下载流程接入 Aria2-next 2.6.7：内置 ARM64 执行文件，使用 32 分片、断点续传和 SHA-256 校验，下载完成后自动唤起系统 APK 安装器；不支持 ARM64 时回退应用内 HTTP 下载。
- 将 Flutter 工具链统一锁定为 `3.47.2`：`.fvmrc`、`pubspec.yaml`、`pubspec.lock` 和实际 SDK 均由 `lib/scripts/verify_flutter.ps1` 校验，5 个 GitHub Actions 工作流统一从 `.fvmrc` 读取并在构建前校验。
- 将 Android Kotlin 跨盘缓存修复写入 `android/gradle.properties`：默认 `kotlin.incremental=false`；保留 `android.builtInKotlin=false` 和 `android.newDsl=false` 兼容开关，避免当前 Flutter Gradle 插件与 AGP 9 新 DSL 的类型冲突。
- 将固定 Flutter 工具链、跨盘构建约束和标准发布检查命令写入 `docs/发布流程.md`，并在本次 `v26.8.29.3` 发布中按该流程执行。
- 已发布正式版 `v26.8.29.3`，应用版本为 `26.8.29+3`，发布提交为 `4b3baa808180c40c6857b71f0701ee70e4bc3ec5`；GitHub 与 ModelScope 均已同步双 ABI 资产。
- 修正播放时画质/音质切换行为：只更新当前播放器，不再回写默认画质、移动数据画质、默认音质和移动数据音质；设置页手动修改仍正常持久化。
- PiliExo 应用层接管 Media3 明确视频解码/容器错误：同分辨率 Representation 优先按候选顺序切换 codec，全部失败后再降低清晰度；每个播放 session 记录失败候选，切换时恢复位置、播放意图和倍速，不对 DVH1 等轨道做设备能力预判，也不因黑屏主动降级。
- Media3 与 mpv/media-kit 播放路径统一写入 `PlaybackTelemetry`；播放器洞察详情补充实际视频/音频 Codec、Codec String、Profile/Level、Dolby Vision Profile/Level、HDR、格式、分辨率/帧率、解码器硬软解、码率、声道、CDN、带宽、掉帧和 Representation fallback 历史。
- 音频焦点接管设置默认开启；关闭时 `AudioSessionHandler` 忽略 interruption，不由 Media3 另行申请 Audio Focus，耳机/蓝牙音频断开仍沿用全局 `becomingNoisy` 自动暂停。
- 新增独立的“Android 液态玻璃”开关，默认关闭，Android 13（API 33）以下显示禁用和版本提示，开关即时生效且与磨砂设置相互独立。
- 通过 Kyant Backdrop 2.0.0 和 Android Compose PlatformView 接入三类紧凑控件：浮动/固定底栏、首页搜索胶囊和非播放器页面主悬浮按钮；导航交互、文字、语义和震动仍由 Flutter 保持。
- 修复 `BiliDocumentsProvider` authority 硬编码导致 Debug 包 `com.maxzrb.piliexo.debug` 与已安装 Release 包冲突的问题，改为使用构建变体 `${applicationId}.MTDataFilesProvider`。
- 修复液态玻璃启用后的崩溃风险：取样改为独立 Bitmap 快照，限制每个控件为单一 Kyant 渲染层，并增加启动探测保护；升级后已有开启状态先安全回退，异常后下次启动不重复创建原生视图。
- 原生层从混合合成的 `FlutterImageView` 取样，按 33ms 限流并在视图不可见、窗口失焦或应用暂停时停止；连续取样失败自动熔断回退现有磨砂，用户开关不清除。
- 新增液态玻璃 Dart/Android 单测及 Kyant Apache-2.0 许可说明；本轮保持 `26.8.29+3`，未创建新 Release。
- 更新下载弹窗的进度状态区固定在更新日志滚动区域下方、取消下载按钮上方，日志和下载反馈不再争抢滚动空间。
- 参考 BiliPai 的两路推荐并行请求、交错合并和视频去重方式，新增 Web/App 推荐混合模式；设置页用一条 Web～App 两端滑块按 10% 步进调整 App 占比，旧版 App/Web 开关会自动映射到 100%/0%。

## 验证

- 本轮 `flutter test --no-pub`：14/14 通过；液态玻璃测试覆盖默认关闭、持久化/即时同步、API 33 门槛、启动探测标记、状态复制和预设分支。
- 本轮目标文件 `flutter analyze --no-pub`：无问题；全量 `flutter analyze --no-pub --no-fatal-infos` 的项目既有提示未作为错误处理。
- Android `:app:testDebugUnitTest --tests com.maxzrb.piliexo.AndroidLiquidGlassPluginTest`：通过，覆盖原生参数合并、坐标换算、可见/焦点生命周期、33ms 限流常量和三次失败熔断。
- Android 默认 `android\gradlew.bat :app:compileDebugKotlin --console=plain`、原生单测与 `:app:assembleDebug --console=plain --warning-mode=none`：通过；最终 Debug APK `build/app/outputs/flutter-apk/app-debug.apk` 为 `214,432,947` bytes，SHA-256 `95FC380AD172C85F82EDB7AF9A4B29119F103DB2E1F59231AB918F9C8DE03A3A`，已核验包含 Kyant 许可资产。
- `git diff --check`：通过；工作区继续保留用户未跟踪目录 `tmp/`，本轮源码和记录改动尚未提交；Debug 合并 Manifest 已确认使用 `com.maxzrb.piliexo.debug.MTDataFilesProvider`，Provider 冲突已排除，但设备仍拒绝 USB 安装授权，未完成最终 Debug 包的 ADB 真机验收。

- `flutter test --no-pub`：通过，8 个测试全部通过，其中包含 Android ABI 资产选择测试；本机 SDK 为 3.47.1，而同步后的 `pubspec.yaml` 要求 3.47.2，普通 `flutter test` 因版本解析被阻止。
- Media3 1.11.0 + OkHttp 5.3.0 独立 Android API 工程：Kotlin 编译及 `HdrMedia3SourceTest` 通过（含 5xx、Range 和断流续传）。
- 目标文件定向 `flutter analyze`：无 error，仅有 lint info。
- 本轮播放器洞察修复后，目标文件 `flutter analyze --no-pub` 无问题，`flutter test --no-pub` 8/8 通过，`git diff --check` 通过；未生成 APK，未进行真机验收。
- 本轮底栏刷新动画改动后，11 个相关 Dart 文件 `flutter analyze --no-pub` 无问题，`flutter test --no-pub` 8/8 通过，`git diff --check` 通过；未生成 APK，未进行真机验收。
- 本轮播放器洞察码率修复后，相关模型和测试文件 `flutter analyze --no-pub` 无问题，`flutter test --no-pub` 9/9 通过，`git diff --check` 通过；未生成 APK，未进行真机验收。
- `v26.8.29.2` 发布构建：`flutter test --no-pub` 10/10 通过；定向 14 项 Dart 文件 `flutter analyze --no-pub` 无问题；`git diff --check` 通过。
- `v26.8.29.2` 双 ABI 正式 APK 已通过 `aapt2` 核验：包名 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=2`，分别只含 `arm64-v8a` 或 `armeabi-v7a`，且包含对应 `libffmpegJNI.so`。
- `v26.8.29.2` 两包均通过 `apksigner` V2 签名验证，签名证书 DN 为 `CN=PiliExo, O=AerithDream, C=CN`；arm64 `25,681,072` bytes，SHA-256 `E3988B841C173F8D3D2595299A639FC2EE2C1541CE1F80665832F3FB0A83BF92`；v7a `25,550,590` bytes，SHA-256 `D0876E6967C7DC5F182925E8083C4B5F2E62E0A92E1500715C018904489556E1`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.2>；ModelScope：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.2/PiliExo_android_v26.8.29.2_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.2/PiliExo_android_v26.8.29.2_armeabi-v7a.apk>。
- `v26.8.29.3` 发布验证通过：GitHub 两个资产状态为 `uploaded`，ModelScope 两个镜像地址 HTTP 200；arm64 SHA-256 `F127645D45EB69E74616FFD4937BA9A9D2EFD819842CA1FE4C066B3770B71224`，v7a SHA-256 `D9D871CC1C7F0C6EB6E0ABC42ABE301F6C5FDB7CCF818B1B65F7FA3D58136565`，镜像 `X-Linked-ETag` 与本地值一致。
- `v26.8.29.3` APK 已由 `aapt2` 核验包名 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=3` 和对应 ABI；两个包均通过 `apksigner` V2 签名验证。
- 本轮 Android Debug APK 已通过 Gradle `assembleDebug -Pkotlin.incremental=false`：包名/更新权限/FileProvider 已合并，APK 内含 `assets/aria2-next/arm64-v8a/aria2-next`（13,121,080 bytes）及许可证说明；APK `154,189,619` bytes，SHA-256 `AA47C5ADB927F328175D3BB757F3966AF8F5744E8BDAE37199DBF65995EA6FDC`。
- 本轮 `flutter test --no-pub`：11/11 通过；相关文件 `flutter analyze --no-pub --no-fatal-infos` 无 error，仅保留控制器既有 4 条 info；Android `:app:compileDebugKotlin -Pkotlin.incremental=false` 通过；`git diff --check` 通过。
- 本轮 Flutter 3.47.2 工具链校验通过；全量 `flutter test --no-pub` 11/11 通过；全量 `flutter analyze --no-pub --no-fatal-infos` 无 error，仅有项目既有 42 条 info。
- Android 默认 `android\gradlew.bat :app:compileDebugKotlin --console=plain` 在不追加 `-Pkotlin.incremental=false` 时构建成功；标准 `flutter build apk --debug --no-pub` 也成功，产物 `build/app/outputs/flutter-apk/app-debug.apk` 为 208,644,128 bytes，SHA-256 `EC4C6A6DAD3FDC5640E57F0E11A1229A38D96AAC707A1F4AB54EFE5F2793E3F7`，并核验包含 Aria2-next ARM64 资源、许可证说明和 FileProvider。
- ModelScope 两个路径回读后 SHA-256 与本地产物完全一致；发布工作区继续保留用户未跟踪目录 `tmp/`，未将其纳入提交。
- `git diff --check`：通过；仅报告仓库既有的 LF/CRLF 自动转换提示。
- 使用项目补丁脚本修复 Flutter 3.47.1 与项目 `material_ui` 的基线兼容后，Android `assembleDebug` 构建通过。
- APK 已生成：`build/app/outputs/flutter-apk/app-debug.apk`，201236035 bytes；最新 SHA-256 为 `ABCC62569508456C5B7872AB725F611BBF227B88B5AE5FDE95E9E3A9A44BCBDC`。
- 全量 `flutter test`：通过。
- Android `assembleRelease`：通过（缓存 Gradle、Media3 1.11.0、OkHttp 5.3.0）。
- Android `:app:testDebugUnitTest -Pkotlin.incremental=false`：通过（本轮加入 FFmpeg 音频扩展后复验）。
- Android Gradle 9.5 `:app:assembleRelease -Pkotlin.incremental=false -Psplit-per-abi=true -Ptarget-platform=android-arm,android-arm64`：通过；生成 arm64/v7a 测试包，均为 `versionCode=2`，并核验 `libffmpegJNI.so` 与对应 native ABI。
- AAR 与 release APK 核验通过：保留 `FfmpegAudioRenderer`，APK 不含 x86/x86_64；E-AC-3-JOC 软件路径以 PCM 出声为目标，不保证 Atmos 对象直通。
- 本轮测试 Release（未发布，版本保持 `26.8.28+2`）已生成：`build/app/outputs/flutter-apk/app-arm64-v8a-release.apk` 26,930,502 bytes，SHA-256 `D5A1FCEBBEA942A7A014BAAB5D7A2BB6377645800AF86B28EC935DBB5A16B42A`；`app-armeabi-v7a-release.apk` 26,808,350 bytes，SHA-256 `C4593E3357539BFE0CA454B1681C48DBE9747276B0F55DC4F54FBFC50D409183`。
- 本轮使用 `aapt2` 核验两包均为 `com.maxzrb.piliexo`、`versionName=26.8.28`、`versionCode=2`，且各自只含目标 ABI；`flutter test --no-pub` 8/8 通过，`flutter analyze --no-pub` 无 error，仅保留项目既有 42 条 info。
- 本轮包含新 HUD/设置/手势反馈的测试 Release 已重新生成：arm64 `26,932,238` bytes，SHA-256 `3FC08D7B22227B034F265D5AD67B48357731BD28AD494DBE029D2CB2E0DBBD28`；v7a `26,802,938` bytes，SHA-256 `1AB745AE2A5F235578BCB58090FE4412A6BBEE1FA65E02A020756EF5FA09E849`。
- 本轮洞察内联展开修复的测试 Release 已重新生成：arm64 `26,937,774` bytes，SHA-256 `CEB32DA13C25A00A3B7DD497B7BA9E545A7BA8C8F24A8B76AEDD0D5292B73B46`；v7a `26,807,498` bytes，SHA-256 `FCDC791140051CBB431FF0097C403B9E06589BEC0224A7FD2E7E797C3963FD46`。
- 本轮使用 `aapt2` 核验两包均为 `com.maxzrb.piliexo`、`versionName=26.8.28`、`versionCode=2`，分别只包含 `arm64-v8a` 或 `armeabi-v7a`；`flutter test --no-pub` 8/8 通过，`flutter analyze --no-pub` 无 error，仅保留项目既有 42 条 info。
- 本轮按 BiliPai 黑色半透明 surface 扩展逻辑重构后的测试 Release 已重新生成：arm64 `26,935,290` bytes，SHA-256 `5C3BD4F840C4442ECDDC2EDB96672ADE1D360D29FEC6C0564B00028EA77B73A7`；v7a `26,810,654` bytes，SHA-256 `B1B2F9639ECAEF5C40A99DB10A4D880DE4B96A7C2A152DFE696744A9F32688FC`。
- 本轮 `aapt2` 核验两包均为 `com.maxzrb.piliexo`、`versionName=26.8.28`、`versionCode=2`，分别只包含目标 ABI；`flutter test --no-pub` 8/8 通过，`flutter analyze --no-pub` 无 error，仅保留项目既有 42 条 info。
- 本轮智能模式控制条联动修复的测试 Release 已重新生成：arm64 `26,939,058` bytes，SHA-256 `05B3D22D020EF57558E0BE9BC7FE0C223A3C97C6FB3D69E1B348641FB138901F`；v7a `26,807,238` bytes，SHA-256 `788BD377A987C292BBC655E8E36825183461F564385527E550A7B14278D67A8B`。
- 本轮再次核验 APK 均为 `com.maxzrb.piliexo`、`versionName=26.8.28`、`versionCode=2`，分别只包含 `arm64-v8a` 或 `armeabi-v7a`；Flutter 单测 8/8、Flutter analyze 无 error、Gradle 9.5 Release 构建通过。
- 本轮修正智能模式可见性边界：未呼出控制条时起播/掉帧提示独立显示 5 秒；控制条打开时优先接管并覆盖事件提示，控制条关闭时同步关闭洞察并取消这次已被覆盖的事件窗口。测试 Release 已重新生成：arm64 `26,938,810` bytes，SHA-256 `B68176B0BFB53EF77AE49FFE708BB3D9233EF5529D7CF1FBA9C05DF40B97C95F`；v7a `26,807,554` bytes，SHA-256 `A35D54C62FA438441F9273AB5C6D5A3CBA7B4063160D9A0146F261C62B6A5BE9`。
- 本轮再次通过 `aapt2` 核验包名、`versionName=26.8.28`、`versionCode=2` 与双 ABI；`flutter test --no-pub` 8/8、`flutter analyze --no-pub` 无 error（仅项目既有 42 条 info）、Gradle 9.5 Release 构建通过。
- 本轮最终 Release 测试包包含智能洞察控制条优先级、事件窗口关闭语义和全屏摘要右移修正（全屏右侧内缩 36dp）；arm64 `26,939,018` bytes，SHA-256 `DB7EDEE5882ACB802040E2A48A75C197223AC089011A8A3E9AA167E792FEA49A`；v7a `26,807,566` bytes，SHA-256 `78D6B747E6CF5D9C90939F661B882E973E089532A3A71DB1499374E1B062223A`。
- 最终包再次通过 `aapt2` 核验 `com.maxzrb.piliexo`、`versionName=26.8.28`、`versionCode=2` 和单一对应 ABI；PiliPlus 上游 `main` 没有本地尚未同步的独有提交。
- Release APK：`dist/PiliExo_android_v26.8.28.1.apk`，68,793,128 bytes；SHA-256 为 `9D64CAD5C991485E4DCB323C2DAA8FA2DC5F8B300C97EA7DD8C71190B2D5664F`；包名保持 `com.example.piliplus`，显示名为 `PiliExo`。
- v26.8.28.2 arm64 Release APK：`dist/PiliExo_android_v26.8.28.2_arm64-v8a.apk`，26,601,707 bytes；SHA-256 为 `94EA78F3AA2458B9C56F264ED8A99BAF8971AD0390B010FABFD7C558C6B371A6`；包名为 `com.maxzrb.piliexo`，versionCode 为 2。
- v26.8.28.2 v7a Release APK：`dist/PiliExo_android_v26.8.28.2_armeabi-v7a.apk`，26,480,705 bytes；SHA-256 为 `E9234886FC779CBC424A8B6965AB256353753549FFE973EDEBAA8C18EE4B196C`；包名为 `com.maxzrb.piliexo`，versionCode 为 2。
- v26.8.28.2 Release 仅包含 `arm64-v8a`、`armeabi-v7a` 两种 native ABI；相较 v26.8.28.1 通用包，单包体积降低约 61%。
- v26.8.28.3 arm64 Release APK：`dist/PiliExo_android_v26.8.28.3_arm64-v8a.apk`，26,603,903 bytes；SHA-256 为 `2B13DAA38924C02708549A61F09AFF7AA2844425AD8BC79C994D6E9DE390E686`；包名为 `com.maxzrb.piliexo`，versionCode 为 3。
- v26.8.28.3 v7a Release APK：`dist/PiliExo_android_v26.8.28.3_armeabi-v7a.apk`，26,479,041 bytes；SHA-256 为 `45C3AC59CB541BE496CC85715A5D8342744308A667019F2EBD3F941D92E7E283`；包名为 `com.maxzrb.piliexo`，versionCode 为 3。
- v26.8.28.2 arm64 正式 Release APK：`dist/PiliExo_android_v26.8.28.2_arm64-v8a.apk`，26,603,631 bytes；SHA-256 为 `05E64EB063878F55DEE512B533BEB2BE1CCC6A39DC9CBB35A163DCA7A1FA027E`；包名为 `com.maxzrb.piliexo`，versionCode 为 2。
- v26.8.28.2 v7a 正式 Release APK：`dist/PiliExo_android_v26.8.28.2_armeabi-v7a.apk`，26,479,433 bytes；SHA-256 为 `05674F4765F134944B4E1B1DA3B63B192C2D85C025808D1BCBAFBC9E499EB0D1`；包名为 `com.maxzrb.piliexo`，versionCode 为 2。
- GitHub `v26.8.28.2` Release 资产状态为 `uploaded`；ModelScope `resolve/master/releases/v26.8.28.2/...apk` 两个地址实测 HTTP 200。
- `v26.8.29.1` 已用正式签名重新构建并覆盖 Release 资产；arm64 为 27,003,414 bytes、SHA-256 `BE8198C3B071EDF7A8E25E9E872996BDCEAA6F9066DFF37EED88F53722B67166`，v7a 为 26,869,934 bytes、SHA-256 `07A58BBBA2B9D557C375E80B6D21A14DF4ADC3195E7FEF25D8E72AC7C98804E4`。
- 正式签名版已通过 `aapt2` 核验 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=1`、对应 ABI 和 `libffmpegJNI.so`；`apksigner` V2 验证通过，证书 DN 为 `CN=PiliExo, O=AerithDream, C=CN`，证书 SHA-256 为 `43f72e53fa2eaf3bb6a689573659217064df8066a1987822d94c7f109fa0e982`，RSA 4096 位。
- `v26.8.29.1` ModelScope 两个地址已用正式签名版覆盖，均返回 HTTP 200，`X-Linked-ETag` 与上述新 APK SHA-256 一致；GitHub Release 说明已同步更新。

## 当前限制

- 完整 `flutter analyze --no-pub` 报告 42 条 info/lint，无 error；包含项目既有弃用提示和新增 HDR 文件的风格提示。
- 本机已准备并验证打补丁的 Flutter 3.47.2 SDK；当前发布包为 `v26.8.29.3`，后续构建应继续通过工具链校验脚本。
- 设备端安装权限确认仍由用户自行处理；代理未再次安装或启动 APK。
- 当前环境没有本轮 HDR/振动真机验收，SurfaceFlinger dataspace、HDR 屏幕模式、首帧、震动振幅、磨砂效果和长时间音画同步仍需实测。
- 当前正式密钥只保存在本机并被 Git 忽略；必须备份 `android/piliexo-release.jks`、`android/key.properties` 和密码。正式签名版替换了此前 Debug 签名的同版本资产，旧 Debug 包不能覆盖安装，首次迁移需卸载后安装。
- 正式版本现为 `v26.8.29.3` / `26.8.29+3`；后续测试包继续沿用该版本号，下一次正式发布按发布日期和当天正式发布次数重新计算。

## 下一步

- 用户自行按设备 ABI 安装正式签名版 `v26.8.29.3` APK；若设备已有被覆盖前的 Debug 签名包，先卸载旧包再安装。随后验收默认震动、滑块即时反馈、磨砂开关与三档效果、HDR10、Dolby Vision、HDR Vivid、横竖屏、前后台、画中画、拖动、字幕和 30 分钟连续播放。
- 复测 SDR↔HDR 切换红屏和返回播放列表残帧；确认无残留后再按 Release 标签继续迭代。
- 重点验收状态栏跟随视频模糊的边界、HDR PixelCopy 兼容性、暂停/播放更新节奏，以及播放器洞察实际解码器和色彩信息。
- 同时验收中部上下滑全屏震动、设置页三档洞察模式、智能档起播/掉帧提示与控制条覆盖关闭语义，以及“更多设置”中的手动详情入口。

### 2026-08-28 20:06 (+08:00)

- 根据用户截图确认顶栏与状态栏之间的视觉缝隙来自顶栏顶部边框；已将顶栏边框关闭，并将轻薄磨砂档透明度调为 0.64，使背景透出更多。
- 修正震动设置 `SwitchModel` 的默认值为开启，解决新安装或无历史设置时界面开关显示为关闭的问题；已有明确关闭值不被覆盖。
- 新增 `docs/发布流程.md`，明确测试阶段保持 `26.8.28+3` 不变，只有正式发布时推进版本号、生成 `vYY.M.D.N` 标签并填写 `[新增]`、`[更改]`、`[修复]`、`[同步]` 发布说明。
- 使用同一版本号重新构建并核验 v26.8.28.3 双 ABI APK：arm64 为 26,604,031 bytes，SHA-256 `426BE600CCA5AD02C740063BE2315984ED74C178A6665AAE580A963AA108A1A8`；v7a 为 26,479,661 bytes，SHA-256 `8590D4F9A77C13EBB5ED77B7CA6B68904DC3E1ACAD8A7DCEFDCAEF40C4947431`。
- `flutter test --no-pub` 8/8 通过，`flutter analyze --no-pub` 无 error/warning（42 条 info），Android 单测和 Gradle Release 构建通过；本轮未通过 ADB 安装或启动，v26.8.28.3 尚未发布。

### 2026-08-28 20:39 (+08:00)

- 根据用户反馈移除主底栏和浮动底栏 `FrostedSurface` 的顶部边框，磨砂材质保留，避免底栏上沿出现突兀亮线。
- 用户提供 `D:\read\gradle-9.5.0-all.zip` 后，已复制到 Gradle wrapper 标准缓存并确认 `Gradle 9.5.0` 可用；该缓存可供其它使用同一分发包的项目复用。
- Flutter 分包命令因插件 Kotlin 增量缓存跨 C/D 盘符失败；改用 `kotlin.incremental=false` 和 `split-per-abi=true` 的 Gradle 9.5 任务后构建成功。
- 测试版本继续保持 `26.8.28+3`，未递增版本号。v26.8.28.3 双 ABI APK 已重新核验：arm64 为 26,603,903 bytes，SHA-256 `2B13DAA38924C02708549A61F09AFF7AA2844425AD8BC79C994D6E9DE390E686`；v7a 为 26,479,041 bytes，SHA-256 `45C3AC59CB541BE496CC85715A5D8342744308A667019F2EBD3F941D92E7E283`。
- `flutter test --no-pub` 8/8 通过，Gradle 9.5 Release 分包构建成功；未通过 ADB 安装或启动，v26.8.28.3 尚未发布。

## Session Log

### 2026-08-28 16:22 (+08:00)

- 应用项目 Flutter 补丁脚本并恢复损坏的 `flutter_inappwebview_android` Git 缓存文件后，Android debug APK 构建成功。
- 用户设备 `MEP-AN00`（HONOR MEP-AN00，Android 16）在线；ADB `install -r -d` 和 shell 安装均返回 `INSTALL_FAILED_ABORTED: User rejected permissions`，判断为设备端安装授权未确认。
- 用户明确要求仅提供安装命令，不再由代理发起安装操作。

### 2026-08-28 16:53 (+08:00)

- 从设备 `/sdcard/Pictures/Screenshots/Screenshot_20260828_163030_com_example_piliplus_debug_MainActivity.jpg` 拉取并检查用户截图；红屏文本为 Flutter `setState() or markNeedsBuild() called during build`，涉及 `Obx`。
- 修复 `lib/plugin/pl_player/view/view.dart`：HDR 切换时的变换矩阵、还原按钮和原生画面模式同步改为 post-frame 执行，避免构建期间触发响应式更新。
- 修复 `lib/plugin/pl_player/backends/media3_hdr.dart`、`lib/plugin/pl_player/controller.dart` 与 `android/app/src/main/kotlin/com/example/piliplus/HdrMedia3Plugin.kt`：SurfaceView 脱离时先隐藏并清空视频 Surface，重新挂载时恢复可见，释放 HDR 后端前也执行清屏。
- 验证：全量 `flutter test`、定向 Flutter analyze（仅 lint/info）、Android 原生编译和 `:app:testDebugUnitTest -Pkotlin.incremental=false` 均通过。
- Git：仍处于 `feature/android-media3-hdr`，工作树包含本功能尚未提交的实现及记录文件；未创建提交。

### 2026-08-28 17:11 (+08:00)

- 从设备拉取并检查最新截图 `/sdcard/Pictures/Screenshots/Screenshot_20260828_165636_com_example_piliplus_debug_MainActivity.jpg`；确认残留的是整块独立 `SurfaceView`，覆盖在 HDR 播放列表页面上，而非播放器内部单帧残留。
- 修复 `lib/pages/video/view.dart` 和 `lib/plugin/pl_player/controller.dart`：Media3 HDR 播放时将路由返回拦截为手动返回，离开前立即发起 Surface 隐藏；首页返回和系统返回均覆盖，SDR 保持原有 `canPop` 行为。
- 修复 `HdrMedia3Plugin.kt`：隐藏时使用 `View.GONE`、清空视频 Surface 并将透明度置零，重新 attach 时恢复可见性与透明度。
- 验证：全量 `flutter test` 通过，目标文件定向 `flutter analyze` 无 error（仅 8 条既有 info），Android `:app:testDebugUnitTest -Pkotlin.incremental=false` 和 `:app:assembleDebug -Pkotlin.incremental=false` 通过。
- 新 APK：`build/app/outputs/flutter-apk/app-debug.apk`，201236035 bytes，SHA-256 `ABCC62569508456C5B7872AB725F611BBF227B88B5AE5FDE95E9E3A9A44BCBDC`；未通过 ADB 安装或启动，仍由用户自行安装验证。

### 2026-08-28 18:18 (+08:00)

- 新增 `HapticFeedbackPlugin`，所有底栏和侧栏导航通过 `MainController.setIndex` 触发，Android 使用 `VibrationEffect` 振幅 1–255；保留震动开关并新增强度设置。
- 应用改名为 PiliExo，说明定位为 fork 自 PiliPlus 的 Android HDR 第三方自用修改版；更新比较改用 GitHub Release 标签，Android 下载 ModelScope 优先、GitHub 兜底。
- GitHub fork、ModelScope 数据集和 `v26.8.28.1` Release 已创建并验证；Release 资产与镜像文件 SHA-256 均为 `9D64CAD5C991485E4DCB323C2DAA8FA2DC5F8B300C97EA7DD8C71190B2D5664F`。
- 保留 GitHub fork 创建时带入的上游 Flutter 3.47.2、主题、自定义字体和依赖更新，并在 `[同步]` 版本记录中标注。
- 验证：`flutter test --no-pub` 5/5 通过；`flutter analyze --no-pub` 无 error；Android `:app:testDebugUnitTest` 和 release 构建通过。未通过 ADB 安装或启动。

### 2026-08-28 18:58 (+08:00)

- 新安装默认开启震动并将默认振幅设为 80；新增滑块拖动即时反馈，取消对话框时恢复原值。
- 两个普通视频画质列表调整为 8K、HDR Vivid、杜比视界、HDR 真彩优先；“蜂窝网络”设置文案改为“移动数据”。
- 顶栏、底栏、普通页面 AppBar 和浮动底栏加入磨砂半透明背景；HDR 视频仍使用原生 `SurfaceView`，未引入 `SurfaceTexture`。
- Android 应用标识切换为 `com.maxzrb.piliexo`，Release 开启 R8/资源压缩并仅构建 `arm64-v8a`、`armeabi-v7a`；更新器按 `supportedAbis` 选择匹配资产，找不到时只回退通用 APK。
- 关于页描述精简为“支持HDR的PiliPlus修改版”；修正透明 NavigationBar 主题下浮动底栏的磨砂底色。
- 验证：`flutter test --no-pub` 8/8 通过；`flutter analyze --no-pub` 无 error；Android `:app:testDebugUnitTest -Pkotlin.incremental=false` 通过；Gradle Release 构建通过；`git diff --check` 通过。
- 成品：`dist/PiliExo_android_v26.8.28.2_arm64-v8a.apk`（26,601,707 bytes，SHA-256 `94EA78F3AA2458B9C56F264ED8A99BAF8971AD0390B010FABFD7C558C6B371A6`）和 `dist/PiliExo_android_v26.8.28.2_armeabi-v7a.apk`（26,480,705 bytes，SHA-256 `E9234886FC779CBC424A8B6965AB256353753549FFE973EDEBAA8C18EE4B196C`）；aapt 已核验包名、版本号和 native ABI。
- 本地没有 `android/key.properties`，所以本次构建使用 debug keystore 兜底签名，未上传为正式 Release。
- 未通过 ADB 安装或启动；当前改动仍在 `feature/android-media3-hdr` 工作树中，尚未提交或发布 v26.8.28.2。

### 2026-08-28 19:49 (+08:00)

- 新增外观设置“磨砂半透明”开关，默认开启；新增“轻薄 / 标准 / 浓厚”三档，分别调整模糊半径和透明度，切换即时生效。
- `FrostedSurface` 增加全局配置监听，主页顶栏、主底栏、浮动底栏、普通 `SimpleScaffold` AppBar，以及动态/WebView/日志特殊顶栏统一响应设置；关闭后不使用 `BackdropFilter` 并恢复不透明背景。
- 应用描述保持为“支持HDR的PiliPlus修改版”；修复透明 NavigationBar 主题下浮动底栏无底色的问题。
- 版本递增为 `v26.8.28.3`；`flutter test --no-pub` 8/8 通过，`flutter analyze --no-pub` 无 error/warning（42 条 info），Android `:app:testDebugUnitTest -Pkotlin.incremental=false` 通过，Gradle Release 构建通过，`git diff --check` 通过。
- 成品：`dist/PiliExo_android_v26.8.28.3_arm64-v8a.apk`（26,604,087 bytes，SHA-256 `2B2DEFDF6B4A8239CB0288CCFD9212279B41C256B5E719DA26FF6C06D05B01E1`）和 `dist/PiliExo_android_v26.8.28.3_armeabi-v7a.apk`（26,479,865 bytes，SHA-256 `F9E46227B2ED70E07BE03614524B0C981D8EB0160376244367A2FF763C849E9A`）；aapt 已核验包名、versionCode 和 native ABI。
- 未通过 ADB 安装或启动；当前改动仍在 `feature/android-media3-hdr` 工作树中，尚未提交或发布 v26.8.28.3。

### 2026-08-28 21:11 (+08:00)

- 按用户确认的版本规则，正式发布编号取远端最新 Release 的 N+1；远端最新 `v26.8.28.1`，本次发布 `v26.8.28.2`，测试包不占用编号。
- 提交 `1669ff368df0c12a72e92fe409c3b84737c925d5` 已推送到 `maxzrb/PiliExo` 的 `main`，标签 `v26.8.28.2` 已推送；GitHub Release 已创建并上传两个 ABI 资产。
- ModelScope `AerithDream/PiliExo` 已上传 `releases/v26.8.28.2/` 下的 arm64 与 v7a 资产，两个镜像地址均实测 HTTP 200。
- 正式 APK 哈希：arm64 `05E64EB063878F55DEE512B533BEB2BE1CCC6A39DC9CBB35A163DCA7A1FA027E`（26,603,631 bytes）；v7a `05674F4765F134944B4E1B1DA3B63B192C2D85C025808D1BCBAFBC9E499EB0D1`（26,479,433 bytes）。
- `flutter test --no-pub` 8/8、Gradle 9.5 Release 分包构建、aapt 包名/版本/ABI 核验通过；未通过 ADB 安装或启动。由于没有 `android/key.properties`，本次 APK 使用 debug keystore 兜底签名。

### 2026-08-28 23:07 (+08:00)

- 版本纠正：远端最新正式标签和 Release 仍为 `v26.8.28.2`；此前 `v26.8.28.3` 双 ABI 文件是测试构建，没有对应远端标签或 Release。`pubspec.yaml`、Dart 默认发布元数据和本机 `android/local.properties` 已恢复到 `26.8.28+2`，后续测试不得递增版本号。
- 同步上游 3 个提交：`37ae9cf2d` → `5935b03c1`、`4da811080` → `032847b1b`、`9058ac144` → `b4bed5166`；未直接合并上游主线，保留 PiliExo 的 Android HDR 改动。
- Android 新增仓库内 FFmpeg 音频扩展 AAR，基于 AndroidX Media 1.11.0 `decoder_ffmpeg` 与 FFmpeg 6.0，启用 AC-3、E-AC-3/E-AC-3-JOC 核心和 TrueHD，硬件优先、软件回退；仅包含 arm64-v8a/armeabi-v7a。
- Android 单测与 Gradle 9.5 R8 release 分 ABI 构建通过。新测试产物位于 `build/app/outputs/flutter-apk/`：arm64 `26,919,958` bytes，v7a `26,791,586` bytes；aapt 已核验包名 `com.maxzrb.piliexo`、versionName `26.8.28`、versionCode `2` 和单一对应 ABI，APK 内含 `libffmpegJNI.so`。
- 说明文案已统一为“支持HDR的PiliPlus修改版”；发布流程补充了 SNAPSHOT/本地版本覆盖排错、测试版本冻结和 FFmpeg AAR 验收要求。
- 本轮未创建或推送新标签、GitHub Release、ModelScope 资产；状态栏跟随视频模糊/变色与播放洞察按用户计划留待后续。
- 功能源码与 AAR 已提交为 `035314a79`（`fix: restore test version metadata and add Dolby fallback`）；本次最终交接记录补充提交为 `dbfbb1ecf`，本地 `pili_release.json` 已刷新到功能提交。

### 2026-08-29 00:09 (+08:00)

- 根据用户澄清，确认需求是“手机顶部系统状态栏跟随视频的模糊背景”，不是播放器画面或视频转场模糊；已参考 BiliPai 的 `PixelCopy`/低分辨率环境帧/约 66ms 采样实现落地。
- Android HDR 使用 Media3 `SurfaceView` 的 `PixelCopy` 读取 96×54 当前帧；SDR 使用现有 Flutter 视频区域的低分辨率 RepaintBoundary 采样；两条链路都只绘制到状态栏 inset，播放画面不变。
- 新增“播放器洞察”面板，按 BiliPai 的信息组织方式展示概览、视频、音频、播放和事件，并接入 Media3 HDR 与 mpv 已报告数据。
- 验证通过：`flutter test --no-pub` 8/8、`flutter analyze --no-pub` 无 error（42 条 info）、Android Kotlin 编译/单测、Gradle 9.5 R8 分 ABI Release 构建和 `aapt2` 包名/版本/ABI 核验；本轮未安装或启动 ADB，未创建新标签或 Release，版本保持 `26.8.28+2`。

### 2026-08-29 00:35 (+08:00)

- 中部播放器上滑/下滑全屏手势在越过阈值、实际调用全屏切换时加入统一振幅震动反馈；其它全屏入口行为不变。
- 修正播放器洞察入口：视频页“更多设置”不再等待 Media3/mpv 实例条件，固定在菜单靠前位置显示；设置页播放器设置说明同步加入“洞察”。
- 参考 BiliPai 的 `ALWAYS / ATTENTION / OFF` 洞察组织方式，新增 PiliExo 的“显示 / 智能 / 不显示”设置；智能模式按用户要求改为仅对新增掉帧显示 5 秒，再以 350ms 渐隐消失，重新掉帧重新计时；默认智能。
- 新增 `PlaybackInsightHud`，摘要可点击打开完整详情；关闭自动摘要不影响视频页手动打开详情。
- 验证通过：`flutter test --no-pub` 8/8、`flutter analyze --no-pub` 无 error（42 条 info）、Gradle 9.5 R8 双 ABI Release 构建、`aapt2` 包名/版本/ABI 核验；测试版本保持 `26.8.28+2`，未安装或启动 ADB，未创建新标签或 Release。
- 当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪；本轮功能改动已提交。

### 2026-08-29 00:57 (+08:00)

- 参考 BiliPai 的同层交互，将 `PlaybackInsightHud` 从右上角摘要改为可点击的播放器内联详情展开；展开时显示半透明遮罩，点击遮罩、关闭图标或关闭按钮均可收起，摘要点击不再调用二级 `showDialog`。
- 洞察摘要位置下移并增加右侧内缩；详情面板按播放器实际尺寸自适应，横屏最大宽度约为可用宽度的 42%、最大高度 360，竖屏最大高度 520。
- 将 `PlaybackInsightHud` 放到播放器控件绘制层之后，保证展开面板能够覆盖同层控制条并接收点击；保留视频页“更多设置 → 播放器洞察”的手动对话框入口。
- 测试版本继续保持 `26.8.28+2`，未创建标签或 Release。`flutter test --no-pub` 8/8、Gradle 9.5 双 ABI Release、`aapt2` 包名/版本/ABI 核验通过；未通过 ADB 安装或启动。
- 当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 01:09 (+08:00)

- 重新核对 BiliPai `VideoPlayerOverlay.kt`：洞察点击通过 `showInsightDetails` 切换同层状态，使用播放器范围的半透明黑色遮罩拦截背景点击，详情内容由 Overlay 中的 surface 承载；不使用 Dialog。
- 修正 PiliExo：删除独立右侧 `Material` 详情卡片，改为同一个黑色半透明洞察 surface 从摘要态扩展为覆盖播放器主要区域的详情态，详情直接显示五组诊断数据；遮罩、关闭图标和关闭按钮可收起。
- 智能模式增加起播窗口：首次获得有效播放器数据时显示 5 秒，后续新增掉帧继续显示 5 秒并重新计时；无数据时会重置起播状态，避免下一段视频不再提示。
- 测试版本继续保持 `26.8.28+2`，未创建标签或 Release。`flutter test --no-pub` 8/8、Flutter analyze 无 error、Gradle 9.5 双 ABI Release、`aapt2` 包名/版本/ABI 核验通过；未通过 ADB 安装或启动。
- 当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 01:19 (+08:00)

- 智能播放器洞察新增 `PlPlayerController.showControls` 监听：控制条/进度条呼出时主动显示洞察摘要，控制条自动隐藏或手动关闭时立即取消计时、隐藏摘要并收起详情。
- 起播 5 秒和新增掉帧 5 秒逻辑继续保留；当控制条处于显示状态时洞察不被计时器提前隐藏，控制条关闭后按用户要求同步隐藏。
- 测试版本继续保持 `26.8.28+2`，未创建标签或 Release。`flutter test --no-pub` 8/8、`flutter analyze --no-pub` 无 error、Gradle 9.5 双 ABI Release、`aapt2` 包名/版本/ABI 核验通过；未通过 ADB 安装或启动。
- 当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 01:28 (+08:00)

- 根据用户反馈修正智能模式的可见性边界：控制条/进度条呼出时主动显示，收起时只清除控制条触发的显示并收起由控制条打开的详情；起播和新增掉帧触发的 5 秒事件窗口不被控制条收起取消，因此即使控制条已经隐藏，提示仍能正常出现。
- 测试版本仍为 `26.8.28+2`，未创建新标签或 Release。`flutter test --no-pub` 8/8、`flutter analyze --no-pub` 无 error（42 条既有 info）、Gradle 9.5 双 ABI Release 和 `aapt2` 包信息核验通过；未通过 ADB 安装或启动。
- 当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 01:34 (+08:00)

- 根据用户进一步澄清调整智能模式：未呼出控制条时，起播和新增掉帧事件独立显示 5 秒；控制条呼出后由控制条状态优先接管并覆盖当前事件窗口，控制条关闭时同步关闭洞察、收起详情并取消这次已被覆盖的事件窗口，避免自动提示继续遮挡重要画面。
- 检查 PiliPlus 上游 `main` 至 `9058ac144`：`37ae9cf2d`、`4da811080`、`9058ac144` 三个提交在本地已有等价 cherry-pick（分别为 `5935b03c1`、`032847b1b`、`b4bed5166`），没有新的上游提交需要合并。
- 测试版本仍为 `26.8.28+2`，本轮尚未重新构建新增逻辑，未创建新标签或 Release；当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 01:38 (+08:00)

- 完成智能洞察最终交互：未呼出控制条时，起播/掉帧事件各自显示 5 秒；控制条呼出后优先接管并覆盖当前事件窗口，控制条关闭时同步关闭洞察、收起详情并取消这次已被覆盖的事件窗口，避免重要画面继续被遮挡。
- 全屏洞察摘要再向左移动 12dp，右侧内缩从 24dp 调整为 36dp；普通窗口位置不变。
- 复查 PiliPlus 上游 `main` 至 `9058ac144`：三个上游提交均已在本地以等价 cherry-pick 存在，没有新的独有提交需要合并。
- 测试版本仍为 `26.8.28+2`，未创建新标签或 Release。Flutter 单测 8/8、Flutter analyze 无 error（42 条既有 info）、Gradle 9.5 双 ABI Release 和 `aapt2` 核验通过；未通过 ADB 安装或启动。
- 当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 01:58 (+08:00)

- 按日期版本规则完成正式发布：远端最新 `v26.8.28.2`，本次发布日期为 2026-08-29，因此发布 `v26.8.29.1`，应用版本 `26.8.29+1`；发布提交为 `e29dc3dc987248e6cee5a6d4acd13cd656d98bbc`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.1>；两个资产状态均为 `uploaded`，arm64 SHA-256 `65845C055CA83D7354AA498B0E567F457BEB91AFC1AABC43BAD453BAEDFD8324`，v7a SHA-256 `97C08218F9C257F473E04FD2E773F02D2FD65D551E9588338074A7EEBBCACF40`。
- ModelScope 镜像已上传并实测可访问：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.1/PiliExo_android_v26.8.29.1_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.1/PiliExo_android_v26.8.29.1_armeabi-v7a.apk>；HTTP 200、Content-Length 正确，`X-Linked-ETag` 与本地 SHA-256 一致。
- `flutter test --no-pub` 8/8、Android `:app:testDebugUnitTest -Pkotlin.incremental=false`、Gradle 9.5 双 ABI Release 和 `aapt2` 核验通过；`flutter analyze --no-pub` 无 error，仅有项目既有 42 条 info。
- 因没有 `android/key.properties`，本次 APK 使用本机 Android Debug keystore；与上一正式包证书一致，可覆盖更新，但后续应配置固定正式签名，避免 keystore 丢失或切换密钥导致无法升级。
- 版本记录、Release Note 和发布流程已同步更新；当前测试包继续保持 `26.8.29+1`，当前工作树保留用户截图 `tmp/latest_frosted_gap.jpg` 未跟踪。

### 2026-08-29 02:08 (+08:00)

- 生成固定正式签名 `android/piliexo-release.jks`：PKCS12、RSA 4096、有效期 10000 天；`android/key.properties` 接入 Gradle，实际密钥与密码均未纳入 Git。
- 用正式签名重建 `v26.8.29.1` 双 ABI APK：arm64 `27,003,414` bytes，SHA-256 `BE8198C3B071EDF7A8E25E9E872996BDCEAA6F9066DFF37EED88F53722B67166`；v7a `26,869,934` bytes，SHA-256 `07A58BBBA2B9D557C375E80B6D21A14DF4ADC3195E7FEF25D8E72AC7C98804E4`。
- `aapt2`、`apksigner`、Gradle 9.5 核验通过；正式证书 SHA-256 为 `43f72e53fa2eaf3bb6a689573659217064df8066a1987822d94c7f109fa0e982`。
- 已原地覆盖 GitHub Release 和 ModelScope 两个 ABI 资产，并把签名迁移说明写入 `version/release-notes-v26.8.29.1.md`；同版本的旧 Debug 包需卸载一次，后续版本使用同一正式密钥即可覆盖更新。

### 2026-08-29 11:01 (+08:00)

- 根据用户反馈修复播放器洞察详情被隐藏逻辑收起的问题：智能模式下控制条显示状态变化不再关闭已打开的详情，仅清理自动摘要窗口。
- 调整全屏详情面板：沿用摘要的实际宽度、右侧位置和顶部位置，仅增加纵向高度，并限制在播放器可用高度内；普通窗口布局保持不变。
- 修改文件：`lib/plugin/pl_player/widgets/playback_insight.dart`。
- 验证：目标文件 `flutter analyze --no-pub` 无问题；`flutter test --no-pub` 8/8 通过；`git diff --check` 通过；未生成 APK，未进行真机验收。
- 环境：系统 PATH 未提供 `dart`/`flutter`，本轮使用 `C:\Users\maxzr\AppData\Local\Temp\flutter-3.47.1-sdk\flutter\bin\` 下的 SDK，并继续使用 `--no-pub`；`git pull --ff-only` 因当前分支未设置上游而未同步。
- Git：工作区保留用户未跟踪目录 `tmp/`；本轮新增播放器洞察源码改动及 HandShake 记录改动，尚未提交。

### 2026-08-29 11:13 (+08:00)

- 根据用户反馈，为底栏首页/动态刷新接入现有下拉刷新动画：点击当前导航项触发刷新时，通过对应 `RefreshIndicatorState.show()` 显示动画，再执行原有网络刷新回调。
- 首页推荐、热门、分区、直播、番剧、影视 tab，以及动态各 tab 均绑定独立刷新 key；手动下拉刷新逻辑保持不变，滚动未到顶部时仍只执行回到顶部。
- 修改文件：`lib/pages/common/common_controller.dart`、`lib/pages/main/controller.dart`、`lib/pages/home/controller.dart`、`lib/pages/rank/controller.dart`、`lib/pages/dynamics/controller.dart`，以及首页/动态刷新视图文件。
- 验证：11 个相关 Dart 文件 `flutter analyze --no-pub` 无问题；`flutter test --no-pub` 8/8 通过；`git diff --check` 通过；未生成 APK，未进行真机验收。
- Git：继续保留上一轮播放器洞察改动、本轮刷新动画改动及用户未跟踪目录 `tmp/`，尚未提交。

### 2026-08-29 11:30 (+08:00)

- 根据用户反馈补齐播放器洞察“视频”详情分组中的“视频码率”；视频/音频码率均继续使用播放器已采集的数据，不新增推测值。
- 新增 `test/plugin/pl_player/playback_insight_test.dart` 回归测试，确认视频码率和音频码率分别出现在对应详情分组。
- 验证：相关文件 `flutter analyze --no-pub` 无问题；`flutter test --no-pub` 9/9 通过；`git diff --check` 通过；未生成 APK，未进行真机验收。
- Git：工作区继续保留上一轮播放器洞察/底栏刷新改动和用户未跟踪目录 `tmp/`，本轮码率修复尚未提交。

### 2026-08-29 12:06 (+08:00)

- 按正式发布流程将播放器洞察和底栏刷新动画修复发布为 `v26.8.29.2`，应用版本 `26.8.29+2`；版本提交 `68b9a377f9dc13aabd99d265e67bcaec81f11207` 已推送至 fork `main`，并创建正式标签。
- GitHub Release 已发布：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.2>；两个 APK 资产均为 `uploaded`。ModelScope 数据集 `AerithDream/PiliExo` 已上传至 `releases/v26.8.29.2/` 对应目录。
- arm64 APK `25,681,072` bytes，SHA-256 `E3988B841C173F8D3D2595299A639FC2EE2C1541CE1F80665832F3FB0A83BF92`；armeabi-v7a APK `25,550,590` bytes，SHA-256 `D0876E6967C7DC5F182925E8083C4B5F2E62E0A92E1500715C018904489556E1`。
- 发布验证通过：`flutter test --no-pub` 10/10；定向 Dart analyze 无问题；`aapt2` 包名/版本/ABI/`libffmpegJNI.so` 核验通过；`apksigner` V2 正式签名核验通过；ModelScope 回读文件 SHA-256 与本地一致；`git diff --check` 通过。
- 构建环境使用本机 Flutter 3.47.1（项目声明 3.47.2），构建时以 `kotlin.incremental=false` 规避跨盘 Kotlin 缓存问题，并预下载且 MD5 校验媒体库依赖；未进行 ADB 真机安装或启动验收。
- 当前工作树仍保留用户未跟踪目录 `tmp/`，未提交发布产物目录和 `pili_release.json` 等忽略文件。

### 2026-08-29 12:49 (+08:00)

- 根据用户反馈再次修复播放器洞察视频码率：普通网络源、Media3 HDR 源和 HDR 失败回退均保存 DASH 视频/音频轨道码率；播放器实时快照在原生轨道未返回码率时使用数据源回退值，概览和“视频”分组均可显示“视频码率”。
- 按 BiliPai 的全屏覆盖层策略重做洞察全屏尺寸：摘要按屏幕宽度分档使用顶部/右侧内边距、48dp 最小高度和 12–14sp 字体；详情位于右侧、宽度约为播放器 42%（320–440dp）、最大高度 360dp，并在可用区域垂直居中；普通窗口不变。
- 检查更新的 Android 路径接入官方 Aria2-next 2.6.7 ARM64 二进制，启用 `--split=32`、`--max-connection-per-server=32`、断点续传、完整性和 Release SHA-256 校验；下载成功后通过 FileProvider 自动唤起系统安装器。非 ARM64 或 Aria2-next 不可用时保留应用内 HTTP 下载回退。
- 新增 FileProvider 配置、`REQUEST_INSTALL_PACKAGES` 权限、Aria2-next 许可证说明和 Android 更新 MethodChannel；Android 标准安装仍由系统显示确认，应用不会静默确认安装。
- 验证：`flutter test --no-pub` 11/11 通过；相关 Dart 文件 `flutter analyze --no-pub --no-fatal-infos` 无 error，仅有控制器原有 4 条 info；Android `:app:compileDebugKotlin -Pkotlin.incremental=false` 和 `assembleDebug -Pkotlin.incremental=false` 通过；APK 已核验更新权限、FileProvider、Aria2-next 资源；`git diff --check` 通过。
- 当前版本仍为 `26.8.29+2`，本轮未递增版本号、未创建新 Release；未进行 ADB 真机安装或启动验收。工作区继续保留用户未跟踪目录 `tmp/`，功能源码及记录尚未提交。

### 2026-08-29 13:24 (+08:00)

- 统一编译工具链：本机准备并验证 Flutter `3.47.2` SDK；`.fvmrc`、`pubspec.yaml`、`pubspec.lock` 和实际 SDK 均通过 `lib/scripts/verify_flutter.ps1` 校验，5 个 GitHub Actions 工作流改为从 `.fvmrc` 读取版本并在构建前校验。
- 修复 Android/Kotlin 增量缓存跨盘问题：`android/gradle.properties` 固定 `kotlin.incremental=false`，本地和 CI 不再需要追加 `-Pkotlin.incremental=false`；保留 `android.builtInKotlin=false`、`android.newDsl=false`，因为当前 Flutter Gradle 插件与 AGP 9 新 DSL 直接组合会触发类型冲突。
- 发布流程文档已补充固定工具链校验、跨盘构建约束和标准检查命令；本轮不递增 `26.8.29+2`，未创建新 Release。
- 验证通过：Flutter 工具链校验、`flutter test --no-pub` 11/11、全量 `flutter analyze --no-pub --no-fatal-infos` 无 error、默认 `android\gradlew.bat :app:compileDebugKotlin --console=plain`、标准 `flutter build apk --debug --no-pub` 和 `git diff --check`。
- Debug APK：`build/app/outputs/flutter-apk/app-debug.apk`，208,644,128 bytes，SHA-256 `EC4C6A6DAD3FDC5640E57F0E11A1229A38D96AAC707A1F4AB54EFE5F2793E3F7`；已核验包含 Aria2-next ARM64 资源、许可证说明和 FileProvider。
- 标准 ARM 双 ABI Release 构建成功：arm64 `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`（31,662,862 bytes，SHA-256 `72E7F5FE88BAFA2CD07EE83D6CDE30B49FD6556607590753FBF70BD6F72E21BA`），v7a `build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk`（31,536,514 bytes，SHA-256 `923102E4C35B626B0B9F5C5448274506B436D6AAE927CEAE2DFA9EB6F201D5D9`）；`aapt2` 核验包名 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=2` 和对应 ABI，`apksigner` V2 验证通过。
- 当前工作区保留用户未跟踪目录 `tmp/`，本轮源码、工作流和记录改动尚未提交；未进行 ADB 真机安装或启动验收。

### 2026-08-29 13:53 (+08:00)

- 按同日正式发布规则将版本递增为 `v26.8.29.3`，应用版本为 `26.8.29+3`；发布提交 `4b3baa808180c40c6857b71f0701ee70e4bc3ec5` 已推送至 `maxzrb/PiliExo` 的 `main`，并创建、推送带注释标签。
- GitHub Release 已发布：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.3>；arm64 与 armeabi-v7a 两个资产状态均为 `uploaded`。
- ModelScope `AerithDream/PiliExo` 已同步：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.3/PiliExo_android_v26.8.29.3_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.3/PiliExo_android_v26.8.29.3_armeabi-v7a.apk>；两个地址 HTTP 200，`X-Linked-ETag` 与本地 SHA-256 一致。
- arm64 APK：31,663,011 bytes，SHA-256 `F127645D45EB69E74616FFD4937BA9A9D2EFD819842CA1FE4C066B3770B71224`；armeabi-v7a APK：31,536,321 bytes，SHA-256 `D9D871CC1C7F0C6EB6E0ABC42ABE301F6C5FDB7CCF818B1B65F7FA3D58136565`。两个包均通过 `aapt2` 和 `apksigner` V2 核验。
- 本轮发布前已通过 Flutter 3.47.2 工具链校验、`flutter pub get`、`flutter test --no-pub` 11/11、全量 analyze 无 error、标准 ARM 双 ABI Release 构建和 `git diff --check`。
- 当前工作树仅保留用户未跟踪目录 `tmp/`；本次发布后的 HandShake 收尾记录已写入，准备提交，不修改或提交该目录。

### 2026-08-29 14:06 (+08:00)

- 根据用户反馈修正播放时画质/音质切换：删除播放器底栏和视频页顶部控件对四个默认画质/音质配置键的回写，仅保留当前播放器的画质、音质和播放位置切换。
- 设置页“默认画质”“移动数据画质”“默认音质”“移动数据音质”的手动保存逻辑保持不变；`播放器设置仅对当前生效` 仍继续控制其它播放器设置。
- 修改文件：`lib/plugin/pl_player/view/view.dart`、`lib/pages/video/widgets/header_control.dart`。
- 验证通过：两个目标文件 Flutter analyze 无问题，`flutter test --no-pub` 11/11 通过，`git diff --check` 通过；本轮未打包、未创建新 Release。
- 当前版本仍为 `v26.8.29.3` / `26.8.29+3`；工作区保留用户未跟踪目录 `tmp/`，本轮代码与记录改动尚未提交。

## 2026-08-29 16:48

- 根据设备崩溃日志定位并修复液态玻璃的实际 Java 异常：ComposeView 挂载到 FlutterView 时找不到 `ViewTreeLifecycleOwner`，此前会在 Flutter 平台视图 JNI 检查处升级为 SIGABRT；现在由 `LiquidGlassViewTree` 在 Activity decor 根视图和 ComposeView 挂载前绑定 FlutterActivity 生命周期，宿主不兼容时创建透明回退视图。
- 补充 `androidx.lifecycle:lifecycle-runtime-android:2.9.4` 依赖，并继续保留 TLHC/Virtual Display 回退、SurfaceView 局部 PixelCopy、原生异常兜底和液态玻璃安全版本探测。
- 验证通过：Flutter 全量测试 14/14、液态玻璃定向 analyze、Android `:app:testDebugUnitTest`、Kotlin 编译、Debug APK 构建和 `git diff --check`。
- 最新 Debug APK：`build/app/outputs/flutter-apk/app-debug.apk`，`214,432,460` bytes，SHA-256 `41A9157489B9F214D822C386E47F53B7434CA64F44C3A413743B08B1DE3D9184`。
- 设备当前仍处于锁屏状态，安装最新包仍被系统返回 `INSTALL_FAILED_ABORTED: User rejected permissions`，因此尚未完成最新包的真机启动确认；不创建新 Release，工作区继续保留用户未跟踪目录 `tmp/`。

## 2026-08-29 17:02

- 设备已成功安装并启动上一版 Debug APK，确认 `ViewTreeLifecycleOwner` 问题已消失；新日志进一步暴露 ComposeView 要求 `ViewTreeSavedStateRegistryOwner`，因此新增与 FlutterActivity 生命周期同步的轻量 SavedStateOwner，并将其安装到 FlutterView、Activity 根视图和 ComposeView。
- 原生视图树兼容代码改为 Java 辅助层，显式覆盖 FlutterView 根节点；新增 `androidx.savedstate:savedstate-android:1.4.0` 依赖。Android 原生单测、Kotlin 编译和 Debug APK 构建均通过。
- 最新 Debug APK：`build/app/outputs/flutter-apk/app-debug.apk`，`214,432,460` bytes，SHA-256 `032F54C849001705F1590DB5E25C7FD9DF4F06160CCAF8D1344F8C0823BE3B7E`。
- 当前设备上的 16:53 包仍是上一构建，最新 17:02 包尚未完成设备安装确认；不创建新 Release，工作区继续保留用户未跟踪目录 `tmp/`。

## 2026-08-29 17:04

- 增加液态玻璃平台视图挂载后的二次 ViewTree owner 绑定：覆盖创建时 FlutterView 尚未进入 Activity 视图树的时序，避免首次 measure 时再次缺少 Lifecycle/SavedState owner。
- 验证通过：Android `:app:testDebugUnitTest`、Kotlin 编译、Debug APK 构建和 `git diff --check`；最新 Debug APK：`build/app/outputs/flutter-apk/app-debug.apk`，`214,432,460` bytes，SHA-256 `276BEEE7CFAAC3DD7DB7EFB0B3DFB44024C9EF36C43001041CB24B8DF1EF9D75`。
- 设备端覆盖安装仍返回 `INSTALL_FAILED_ABORTED: User rejected permissions`，最新包尚未完成真机启动确认；不创建新 Release，工作区继续保留用户未跟踪目录 `tmp/`。

## 2026-08-29 17:28

- 对照 BiliPai 与 Kyant 官方示例修复液态玻璃视觉退化：原生表面从 `drawPlainBackdrop` 恢复为带 `Highlight`、`Shadow`、`InnerShadow` 的 `drawBackdrop`，底栏选中胶囊增加独立 lens、深度折射和色散层，按压缩放调整为轻量弹性。
- 扩大 Flutter 背板局部取样窗口并保留真实坐标，避免把目标矩形截图拉伸后丢失周围像素；通过显式 padding 让 Kyant lens 能访问折射边缘的取样内容。继续使用 TLHC/Virtual Display、SurfaceView PixelCopy、30 FPS 限流和现有异常熔断策略。
- 新增取样窗口边界与目标 inset 单测；Android `:app:testDebugUnitTest`、Kotlin 编译、Debug `assembleDebug`、目标 Dart analyze 均通过。
- 新 Debug APK：`build/app/outputs/flutter-apk/app-debug.apk`，SHA-256 `DB484BEC24F9CC0D7637541671E6374ADBF406D768C37C36DE9D4C14DC4470DC`；设备仍处于锁屏/通知遮罩，覆盖安装返回 `INSTALL_FAILED_ABORTED: User rejected permissions`，因此未完成真机视觉回归。
- 当前版本仍为 `v26.8.29.3` / `26.8.29+3`，不创建新 Release；工作区继续保留用户未跟踪目录 `tmp/`，源码和记录尚未提交。

## 2026-08-29 17:37

- 按用户要求撤回 Android Kyant 液态玻璃方案：移除 Compose/Kyant 依赖、原生 PlatformView/取样实现、Flutter 包装层、设置开关、许可证和对应 Dart/Android 单测。
- 已恢复浮动/固定底栏、首页搜索胶囊和普通页面悬浮按钮的原有 Flutter/磨砂渲染；播放器、HDR SurfaceView、播放器洞察及此前其它修复保持不变。
- 保留 `BiliDocumentsProvider` 的 `${applicationId}.MTDataFilesProvider` 修复，以避免 Debug/Release Provider 冲突；保留用户未跟踪目录 `tmp/`，未执行整仓回退。
- 验证：Flutter `test --no-pub` 11/11 通过；Flutter 全量 analyze 无 error（仅项目既有 info）；Android `:app:compileDebugKotlin` 从 `android` 目录通过；`git diff --check` 通过。
- 当前版本仍为 `v26.8.29.3` / `26.8.29+3`，不创建新 Release；回退后的源码和记录尚未提交。

## 2026-08-29 18:11

- 修复播放器洞察摘要点击区域过小的问题：摘要点击层改为不透明命中，黑色 surface 的留白区域也可进入详情；智能摘要开始渐隐后的 350ms 内继续保留点击能力。
- 新增播放器洞察交互回归测试，覆盖摘要留白点击和智能摘要渐隐期间点击展开详情；保留此前 Provider authority 修复。
- 按同日版本规则将正式版本准备为 `v26.8.29.4` / `26.8.29+4`，发布说明已写入 `version/release-notes-v26.8.29.4.md`；等待正式双 ABI 构建和发布。
- 验证：Flutter 工具链 3.47.2、`flutter pub get`、全量 `flutter test --no-pub` 12/12、全量 analyze 无 error（仅项目既有 info）、`git diff --check` 通过。

## 2026-08-29 18:19

- 已发布正式版 `v26.8.29.4`，发布提交为 `ae6c0fcc286a2a99cd97b403a5b0a1dedea555ff`，已推送至 `maxzrb/PiliExo` 的 `main` 并创建带注释标签。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.4>；两个 ABI 资产状态均为 `uploaded`。
- ModelScope：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.4/PiliExo_android_v26.8.29.4_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.4/PiliExo_android_v26.8.29.4_armeabi-v7a.apk>；均返回 HTTP 200，长度和 `X-Linked-ETag` 与本地产物一致。
- arm64 APK：`31,662,286` bytes，SHA-256 `2F93405EC16B18C054DD65899754FDD193AAF7F995EFF610EF1CF334407A5110`；armeabi-v7a APK：`31,536,417` bytes，SHA-256 `39CC232BE1BE933A2EC64586E4BF8E37325E8F58FF7B6D71F737B5328691F616`。
- 发布验证：Flutter 3.47.2 工具链校验、`flutter pub get`、`flutter test --no-pub` 12/12、全量 analyze 无 error、双 ABI `aapt2` 包名/版本/ABI/FFmpeg 资源核验、既有正式证书 V2 签名核验、`git diff --check` 全部通过。
- 当前版本为 `v26.8.29.4` / `26.8.29+4`；正式构建使用既有 `CN=PiliExo, O=AerithDream, C=CN` 4096 位 RSA 签名，工作区仅保留用户未跟踪目录 `tmp/`，不纳入版本控制。

## 2026-08-29 18:46

- 改进自动/手动更新下载交互：发现新版本后沿用同一个更新弹窗，点击下载后弹窗切换为下载状态，显示当前阶段、进度条和已下载/总大小，不再关闭弹窗后仅显示无交互的加载提示。
- Android Aria2-next 下载通过更新 MethodChannel 按约 250ms 回传文件大小；非 ARM64 的 Dio HTTP 回退使用 `onReceiveProgress`，两条路径都支持已知 Release 资产大小和未知大小的不确定进度。
- 增加弹窗内“取消下载”操作，取消会终止 Aria2 进程或 Dio 请求，不回退到浏览器，也不会安装未完成文件；关闭更新弹窗时同样取消正在进行的下载。
- 修改文件：`lib/utils/update.dart`、`android/app/src/main/kotlin/com/example/piliplus/AndroidUpdatePlugin.kt`、`test/utils/update_asset_test.dart`。
- 验证通过：Flutter `test --no-pub` 14/14；全量 `flutter analyze --no-pub --no-fatal-infos` 无 error（保留项目既有 42 条 info）；Android `:app:assembleDebug --console=plain --warning-mode=none` 成功；`git diff --check` 通过。
- 当前版本仍为 `v26.8.29.4` / `26.8.29+4`，本轮不递增版本号、不创建新 Release；工作区保留用户未跟踪目录 `tmp/`，三处源码/测试文件及本记录尚未提交。

## 2026-08-29 19:00

- 按用户要求不递增版本，已将更新下载弹窗交互修复覆盖到正式版 `v26.8.29.4`；源码提交为 `7a2edd7c9fd1ee9aaaf71e5052301ed04b60c5e2`，同名标签已强制移动到该提交。
- GitHub Release 已原地替换同名双 ABI 资产并更新说明：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.4>。
- ModelScope 同路径资产已覆盖：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.4/PiliExo_android_v26.8.29.4_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.4/PiliExo_android_v26.8.29.4_armeabi-v7a.apk>。
- 新 arm64 APK：`31,666,544` bytes，SHA-256 `0828E730F59173416761ECE5467907F625BD1B51487F502D7F7277BF6C1CA359`；新 armeabi-v7a APK：`31,542,223` bytes，SHA-256 `A54C25EE33934229554ADB1B012748AFF9E44CA05425D729A4243D09F4892197`。GitHub digest 与 ModelScope `X-Linked-ETag` 均已回读一致。
- 发布包核验通过：包名 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=4`、双 ABI、正式证书 `CN=PiliExo, O=AerithDream, C=CN` 4096 位 RSA、V2 签名；Flutter 测试 14/14、Android Release 构建均通过。
- 当前工作区已推送 `origin/main`，仅保留用户未跟踪目录 `tmp/`；发布记录已提交，不修改用户未跟踪目录 `tmp/`。

## 2026-08-29 19:34

- 以 `04f32f4ca` 为回退基线建立本地分支 `backup/pre-upstream-font-sync-20260829`，未修改或提交用户未跟踪目录 `tmp/`。
- 按 PiliPlus 上游顺序引入 `6ee11d392`（字体页面重构）、`1f43c60d8`（默认字体回退）、`85803c196`（选择区域补丁）、`db77169b4`（字体设置存储重构）、`32a39e466`（依赖升级）和 `4667f5f53`（字体设置保存修复），均无冲突；对应本地提交为 `b2458d7ef`、`28c9c204a`、`61a436178`、`aa2ab3dde`、`66a33702b`、`5e72218ce`。
- 为避免已有用户自定义字体在存储模型切换时丢失，新增旧版 `customAppFont` 索引到 `customFont.otf` 的启动迁移，并保留旧索引/文件以支持回退；自定义字体保存改为等待文件写入完成。
- 依赖升级将 `flutter_html` 切换到上游 Git `dev` 分支，锁定解析提交 `e33a789a4dce561267a995d3bc48c638c3950e02`；其余锁文件更新按上游提交保留。`flutter pub get` 已完成依赖解析，但因 Windows 未启用开发者模式的插件符号链接检查返回非零；未产生额外锁文件改动。
- 验证通过：固定 Flutter 3.47.2 下 `flutter test --no-pub` 14/14、全量 `flutter analyze --no-pub --no-fatal-infos` 无 error（保留项目既有 42 条 info）、Android `:app:compileDebugKotlin --console=plain --warning-mode=none` 和 `:app:assembleDebug --console=plain --warning-mode=none`。
- 当前版本仍为 `v26.8.29.4` / `26.8.29+4`，Release 标签未改动，本轮未递增版本、未发布、未推送；工作区源码和记录已完成本地提交，仍保留 `tmp/` 未跟踪目录。

## 2026-08-29 19:45

- 按用户要求将上游字体页面重构、字体设置迁移保护、选择区域补丁和依赖升级发布为 `v26.8.29.5`，应用版本为 `26.8.29+5`；发布提交 `7f4595a2e51c0b1303ea92fd8b12ad05be4426bb` 已推送至 `maxzrb/PiliExo` 的 `main`，标签已创建并指向该提交。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.5>；两个资产状态均为 `uploaded`。
- ModelScope：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.5/PiliExo_android_v26.8.29.5_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.5/PiliExo_android_v26.8.29.5_armeabi-v7a.apk>；均返回 HTTP 200，`Content-Length` 与 `X-Linked-ETag` 和本地产物一致。
- arm64 APK：`31,641,310` bytes，SHA-256 `0AFDF2C4F537BE138A3F75CDBDED051D9909DFA5165D096AD0B65670D0CAB3BA`；armeabi-v7a APK：`31,514,507` bytes，SHA-256 `A2AC73058AA1118AFA495DDDCBE8A162A28715E4C66FD1267FAB73FB6E508533`。
- 发布包核验通过：包名 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=5`、双 ABI、每包均含对应 `libffmpegJNI.so`；两个包均通过 `apksigner` V2 验证，正式签名证书保持不变。
- 发布前验证通过：Flutter 3.47.2 工具链校验、`flutter pub get`、`flutter test --no-pub` 14/14、全量 analyze 无 error、Android `compileDebugKotlin`、Debug `assembleDebug` 和双 ABI Release 构建；`git diff --check` 通过。
- 当前版本为 `v26.8.29.5` / `26.8.29+5`，本轮已发布并推送；工作区仅保留用户未跟踪目录 `tmp/`，未纳入版本控制。

## 2026-08-29 20:23

- 修复更新弹窗下载进度被放在更新说明滚动区域末尾的问题：下载状态区现在固定在滚动内容之外，进度条无需滚动即可看到；更新说明仍可独立滚动。
- 修复控制条/进度条隐藏后关闭播放器洞察详情时摘要闪现的问题：详情期间不再启动摘要渐隐点击计时，关闭时按当前可见状态直接移除隐藏摘要层；新增对应 widget 回归测试。
- 修复提交 `8f15d8547146d799ffa8d92138cdbea5e55b8623` 已推送至 `maxzrb/PiliExo` 的 `main`；同名标签 `v26.8.29.5` 已从 `7f4595a2e` 覆盖移动到该提交，GitHub Release 资产和说明已更新。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.5>；arm64 APK `31,641,652` bytes，SHA-256 `D3DE77320FDE29C988E215EADFC887C0F646B327283A5026BEE2E94AA3C85E7E`；armeabi-v7a APK `31,514,355` bytes，SHA-256 `271D167B11E1A3741D5A43686E376DDE4E36A94A7A0233729E938418FC849CCC`。
- ModelScope 同路径资产已覆盖，两个地址均 HTTP 200，`Content-Length` 和 `X-Linked-ETag` 与上述本地产物 SHA-256 一致。
- 验证通过：固定 Flutter 3.47.2、`flutter test --no-pub` 15/15、全量 analyze 无 error（42 条既有 info）、Android Debug/双 ABI Release 构建、包名/版本/ABI/`libffmpegJNI.so`/正式签名 V2 校验和 `git diff --check`。
- 当前版本仍为 `v26.8.29.5` / `26.8.29+5`，本轮为同版本资产覆盖，不递增版本号；工作区仅保留用户未跟踪目录 `tmp/`。

## 2026-08-29 20:32

- 按用户要求发布更新机制测试版本 `v26.8.29.6`，应用版本为 `26.8.29+6`；发布提交 `6ea847e367ee7c39e0d08239238a0f1ba25aefbe` 已推送至 `maxzrb/PiliExo` 的 `main`，标签已创建并指向该提交。
- Release 说明明确标注本版本用于验证更新检测、版本比较、ModelScope 优先下载、GitHub 兜底和安装流程；Release 为正式发布状态（非草稿、非预发布），便于 `v26.8.29.5` 实际检测升级。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.6>；双 ABI 资产状态均为 `uploaded`。
- ModelScope：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.6/PiliExo_android_v26.8.29.6_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.29.6/PiliExo_android_v26.8.29.6_armeabi-v7a.apk>；均返回 HTTP 200，`Content-Length` 与 `X-Linked-ETag` 和本地产物一致。
- arm64 APK：`31,641,669` bytes，SHA-256 `229C4208DF487805B697E31A7D0BFC1C6EBDA09517711E5CE16B49D529DBC9B2`；armeabi-v7a APK：`31,514,450` bytes，SHA-256 `7993E28E1B468C7CDE77ECA003CB10E80640183AC42464059688CE88C208FD62`。
- 发布包核验通过：包名 `com.maxzrb.piliexo`、`versionName=26.8.29`、`versionCode=6`、双 ABI、对应 `libffmpegJNI.so`、正式签名 V2；发布前 Flutter 3.47.2、`flutter pub get`、`flutter test --no-pub` 15/15、全量 analyze 无 error、Android Debug/Release 构建和 `git diff --check` 均通过。
- v26.8.29.6 已完成同版本 Release 覆盖；用户未跟踪目录 tmp/ 保留不变，未纳入发布提交。

## 2026-08-29 21:25

- 完成更新弹窗进度布局修复：更新日志保持独立滚动，下载状态、进度条和已下载大小固定在日志下方，取消下载按钮位于其下方。
- 完成首页 Web/App 推荐混合模式：0% 为纯 Web、100% 为纯 App，中间按 10% 步进加权交错两路推荐并按 bvid/avid 去重；单路请求失败时使用另一侧结果，保留原有纯 Web/纯 App 请求路径。
- 推荐设置改为“首页推荐来源”滑块，显示 Web 推荐和 App 推荐两个端点；旧版 `appRcmd` 布尔设置兼容映射，选择结果写入 `appRcmdRatio`，保持原设置的重启生效约束。
- BiliPai 参考：其首页推荐合并策略同时请求 Web 与移动端接口、交错合并并去重；本地实现进一步加入可调比例。
- 验证通过：`flutter test --no-pub` 19/19；全量 `flutter analyze --no-pub --no-fatal-infos` 无 error，仅保留项目既有 42 条 info；`flutter build apk --debug --no-pub` 成功，Debug APK 为 `154,168,037` bytes，SHA-256 `52DBB53B46813315C05DB198BBBB3906457AC8BE159794376F4018189555EFB7`；`git diff --check` 通过。
- v26.8.29.6 已完成同版本 Release 覆盖；用户未跟踪目录 tmp/ 保留不变，未纳入发布提交。

## 2026-08-29 21:48

- 将更新弹窗进度布局和 Web/App 推荐混合比例设置提交为 3e9e80949，补充发布记录修正提交 9dea9e7da、a576d369；提交已推送至远端 main。
- 按用户要求保持 26.8.29+6，将标签 v26.8.29.6 移动到 a576d369216a885fc31bd60dc65bd989c3275919，并覆盖同名 GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.6>。
- GitHub 双 ABI 资产已覆盖：arm64-v8a 31,646,652 bytes，SHA-256 5A456E6F0B0C62F1EA2DAF7C75C042DC9E5FC5DAC7AD7977B20709703B4C4C97；armeabi-v7a 31,519,008 bytes，SHA-256 2C1013E0BE56604D404AC08DABBDA5C41D02802AA2E6AE69A0D7B7E5A73553C5。
- ModelScope AerithDream/PiliExo 的 releases/v26.8.29.6/ 双 ABI 资产已覆盖；远端 HTTP 200、Content-Length 和 X-Linked-ETag 均与本地产物一致。
- 发布校验通过：固定 Flutter 3.47.2、flutter test --no-pub 19/19、全量 analyze 无 error（42 条既有 info）、Debug/双 ABI Release 构建、aapt2 包名/版本/ABI/FFmpeg 资源核验、两个 APK 的 apksigner V2 签名核验和 git diff --check。
- 本轮未递增版本、未改变播放器渲染后端，未处理用户未跟踪目录 tmp/。

## 2026-08-29 22:13

- 修复首页推荐来源设置状态：混合比例说明仅在设置刚变更且尚未刷新时显示“下次刷新生效”，首页刷新成功后自动清除，后续再次进入设置页只显示当前比例。
- RcmdController 改为每次推荐请求动态读取最新比例，设置保存后无需重启，下一次下拉刷新即可应用；新增待刷新状态存储键和回归断言。
- 发布提交 2381922ada34af2cc8cd674c166196314d81dd11 已推送至远端 main，并创建正式标签 v26.8.29.7。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.29.7>；arm64-v8a APK 31,647,323 bytes，SHA-256 3C3C75CD209698B1C270401258F275FEEAA81ABD25E9658E384079554F767629；armeabi-v7a APK 31,519,676 bytes，SHA-256 D240C537DA0A0B317A4854E4E21556FAE86ED025D0D8F15FA31408ED6C9BFF2C。
- ModelScope AerithDream/PiliExo 的 releases/v26.8.29.7/ 双 ABI 资产已同步；两个地址 HTTP 200，Content-Length 和 X-Linked-ETag 与本地产物一致。
- 发布校验通过：Flutter 3.47.2、flutter test --no-pub 20/20、全量 analyze 无 error（42 条既有 info）、双 ABI Release 构建、aapt2 核验 versionCode=7/对应 ABI/FFmpeg 资源、两个 APK 的 apksigner V2 签名核验和 git diff --check。
- 本轮公开 Release 说明未加入额外用途描述；版本号为 26.8.29+7，播放器渲染后端未改变，用户未跟踪目录 tmp/ 未处理。

## 2026-08-29 22:39

- 重构根目录 `README.md`：顶部补充 PiliExo 的 Android 定位、HDR 播放器、播放器洞察、更新下载、推荐混合、默认画质/音质和字体重构等实际改动，以及当前构建与下载说明。
- 在“以下为原项目readme内容”分隔标记后保留 PiliPlus 上游 `main` README，来源基线为 `9624c37255837412e8677a6b9d69fdfac720b68a`；仅清理 3 处徽章链接尾随空白。
- 本轮未修改版本号、未构建或发布新 Release；`git diff --check` 通过，用户未跟踪目录 `tmp/` 未处理。

## 2026-08-30 00:42

- 从上游 `main` 同步 `9624c37255837412e8677a6b9d69fdfac720b68a` 和 `06b88943ca5fa787ff797dfa51af0147bee76ca9`；分别落为 `6540ae5e6`、`8ee4f83d6`，再合入发布提交 `31c000054bbfab05af9addac864c287f5dbe8469`。
- `9624c37` 在动态页和播放器控制器产生冲突：保留 PiliExo `FrostedPreferredSize`、动态页主题色和 Media3 HDR 画中画分支，同时吸收其余上游改动；`06b8894` 的日志信息复制修复和 `catcher_2` 锁定提交更新无冲突应用。
- 验证通过：Flutter 工具链 `3.47.2`、`flutter pub get`、`flutter test --no-pub` 20/20、全量 analyze 无 error（42 条既有 info）、Android Debug 构建、双 ABI Release 构建、`aapt2` 包名/版本/ABI/FFmpeg 资源校验、`apksigner` V2 正式签名校验和 `git diff --check`。
- `v26.8.30.1` APK：arm64-v8a `31,632,512` bytes，SHA-256 `320495B4189ABA65D98D5B310D35EE5B10164929FD52A561FD9E4E921BDA8A10`；armeabi-v7a `31,507,528` bytes，SHA-256 `1AF660424FD534A2413837AD02908D1C538B03E8202352188F53D3C458B1B05B`。
- 已推送 `main` 和标签 `v26.8.30.1`；GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.30.1>，状态为正式发布，双 ABI 资产均 uploaded。
- ModelScope `AerithDream/PiliExo` 已同步 `releases/v26.8.30.1/` 双 ABI 资产；两个地址 HTTP 200，Content-Length 与 X-Linked-ETag 均与本地产物一致。
- 本轮未执行真机交互回归；本地回退分支 `backup/pre-upstream-9624-20260830` 保留，用户未跟踪目录 `tmp/` 未处理。

## 2026-08-30 01:10

- 定位并修复 `v26.8.30.1` 无法覆盖 `v26.8.29.7` 的原因：前者错误地将日期发布序号 `1` 同时作为 Android `versionCode`，被系统判定为低版本。
- 新增 `android/version.properties` 作为全局 Android 版本号来源，本次 `v26.8.30.2` 使用 `versionCode=8`；Gradle 不再接受 `android/local.properties` 中过期的 `flutter.versionCode` 覆盖正式版本号。
- `pili_release.json` 分离 `pili.code`（Android `versionCode`）和 `pili.releaseBuild`（标签末段）；更新检查、关于页面和 Release 标签继续使用 `v26.8.30.2` / `26.8.30+2`。
- 发布流程已明确：日期变化时标签末段可从 1 重新开始，但每个新 Release 的 Android `versionCode` 必须在上一正式包基础上加 1；同名 Release 资产覆盖才可保持原值。
- 验证通过：Flutter 3.47.2 工具链、`flutter pub get`、`flutter test --no-pub` 21/21、全量 analyze 无 error（42 条既有 info）、Gradle Debug/双 ABI Release 构建、`aapt2` 包名/版本/ABI、`apksigner` V2 签名和 `git diff --check`。
- `v26.8.30.2` 发布提交 `bee12ddbddefca9527839629ba69f11ed932a0392` 已推送到 `maxzrb/PiliExo` 的 `main` 并创建正式标签；GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.30.2>。
- arm64-v8a APK：`31,630,867` bytes，SHA-256 `04C9B1AB3C078B8D585725333BD9C8E47575FF3BF2919FF987574037CE0448D5`；armeabi-v7a APK：`31,509,357` bytes，SHA-256 `39AB66AF59353FFA13DF4EAA7594D31211105C829B85306E447543CD11823A12`；两个包均包含对应 `libffmpegJNI.so`，正式签名 V2 校验通过。
- ModelScope `AerithDream/PiliExo` 已同步 `releases/v26.8.30.2/` 双 ABI 资产；两个地址 HTTP 200，Content-Length 和 X-Linked-ETag 与本地产物哈希一致。
- 本轮未执行真机交互回归；用户未跟踪目录 `tmp/` 保留不变，未纳入版本控制。

## 2026-08-30 10:18

- 修复自动音轨选择：目标音质实际存在时继续优先使用目标；目标不存在时按 Hi-Res、Dolby Atmos（30250）、Dolby Audio（30255）、192K、132K、64K 的明确优先级选择可用音轨，不再按 audio ID 数值大小判断，也删除目标缺失时强制回退 192K 的分支。
- 下载、视频播放和音频播放三条选轨路径统一使用 `AudioTrackSelector`；未识别音轨仅按服务端顺序兜底。Media3 原生 Dolby 优先和 FFmpeg 软件解码 fallback 未修改。
- 新增 6 项选轨回归测试，覆盖目标命中、完整优先级、普通音质顺序、两种 Dolby 顺序、仅 Dolby 音轨以及未知音轨兜底；新增测试 `flutter test --no-pub test/utils/audio_track_selector_test.dart` 全部通过，相关 4 个 Dart 文件定向 `flutter analyze` 无问题。
- 全量 `flutter test --no-pub --reporter compact` 和全量 `flutter analyze --no-pub --no-fatal-infos` 仍被仓库未改动的 Flutter API 兼容错误阻断（如 `DraggableScrollableSheetState`、`PageView` 参数和文本渲染扩展）；本轮未引入目标文件错误。未修改版本号、未构建或发布 Release。
- `git diff --check` 通过；工作区保留用户未跟踪目录 `tmp/`，源码和本记录尚未提交。

## 2026-08-30 12:55

- 完成 Media3 Representation fallback 与统一播放 Telemetry：应用层仅在 Media3 明确报告视频解码器/容器格式错误后切换候选；候选失败列表按 session 维护，切换不重复尝试并尽量恢复播放位置、播放意图和倍速。
- 完成播放器洞察详情数据扩展和展示：视频/音频实际格式、Codec String、Profile/Level、Dolby Vision 信息、HDR 类型、分辨率/帧率、解码器及硬软解、码率、声道、当前 CDN、带宽估计、累计/近 30 秒掉帧、状态和 fallback 历史均接入统一模型。
- 完成“音频焦点接管”设置：默认开启；关闭时只忽略 Audio Focus interruption，耳机/蓝牙断开事件仍由全局 `AudioSessionHandler` 暂停；Media3 保持 `handleAudioFocus=false` 且关闭自身 becoming-noisy，未新增第二套焦点控制。
- 新增/更新 Dart 与 Android 测试：Telemetry/洞察字段、Representation 候选不循环/同清晰度顺序/位置恢复、音轨回归和音频焦点设置持久化覆盖；Android `:app:compileDebugKotlin` 及 `HdrMedia3SourceTest`（6 项）通过，Telemetry 与音轨定向测试 9/9 通过。
- 完整 Flutter 测试仍被仓库既有 Flutter API 与当前 SDK 不匹配阻断（`DraggableScrollableSheetState`、`PageView` 参数、`WidgetSpan.rawText` 等），未发现本轮目标文件新增 error；未构建或发布 Release。
- 本轮未提交源码；用户未跟踪目录 `tmp/` 保留不变。

## 2026-08-30 13:38

- 发布提交 `840f195bc83b3f45b43d9c494659b134c712b8da` 已推送到 `maxzrb/PiliExo` 的 `main`，并创建正式标签 `v26.8.30.3`；应用版本为 `26.8.30+3`，Android `versionCode=9`。
- 验证通过：Flutter 3.47.2 工具链、`flutter test --no-pub --reporter compact` 31/31、全量 `flutter analyze --no-pub --no-fatal-infos` 无 error（46 条既有 info）、Android `HdrMedia3SourceTest` 6 项、双 ABI Release 构建、`aapt2` 包名/版本/ABI/FFmpeg 资源校验、`apksigner` V2 正式签名校验和 `git diff --check`。
- arm64-v8a APK：`31,656,238` bytes，SHA-256 `D5E4EA6B6608574BEA728ADA44146D2F5BAC91A7CBAD253CCE0279C32B034CD3`；armeabi-v7a APK：`31,535,439` bytes，SHA-256 `6A068DD422CDE32B2036F3A3E2CF3EB4F4CC34DEB424183B3B9EB8CFAEE865D2`；两个包均包含对应 `libffmpegJNI.so`，使用 `CN=PiliExo, O=AerithDream, C=CN` 的正式 V2 签名。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.30.3>；双 ABI 资产状态均为 `uploaded`，GitHub digest 与本地 SHA-256 一致。
- ModelScope `AerithDream/PiliExo` 已同步 `releases/v26.8.30.3/` 双 ABI 资产：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.30.3/PiliExo_android_v26.8.30.3_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.30.3/PiliExo_android_v26.8.30.3_armeabi-v7a.apk>；两个地址 HTTP 200，Content-Length 和 `X-Linked-ETag` 与本地产物哈希一致。
- 为兼容项目现有 Flutter 私有 API，按发布流程安全应用 Flutter 3.47.2 本地补丁并保留其工作区修改；本项目源码与发布记录已提交，用户未跟踪目录 `tmp/` 保留不变且未纳入版本控制。本轮未执行真机交互回归。

## 2026-08-30 14:59

- 已按用户要求先创建回退检查点提交 `4b1414a5d`，包含此前播放器洞察修复、起播摘要 3 秒调整和统一 Release Tag 流程；未将用户未跟踪目录 `tmp/` 纳入提交。
- 新增播放器侧滑刻度震动：音量使用右侧滑动，亮度使用左侧滑动；按连续手势累计跨越的百分比刻度触发，不会每 1% 震动。刻度范围为 1%–20%，默认 3%，一次跨越多个刻度最多触发一次并保留剩余距离。
- 设置页将原“震动反馈/震动强度”收拢为“震动调节”二级弹窗，集中配置底栏/侧栏点击震动、震动强度、音量滑动震动、亮度滑动震动及两者刻度；默认音量滑动震动开启、亮度滑动震动关闭，强度沿用原底栏震动强度。
- 亮度调节未改动原有亮度逻辑，仅在开启对应选项且全局震动反馈开启时提供刻度震动；其他音量入口、亮度入口和横向进度手势不增加震动。
- 验证通过：侧滑震动与设置持久化测试 5/5；全量 Flutter 测试 38/38；全量 Analyze 无 error（50 条既有 info）；`git diff --check` 通过。
- 当前 HEAD 为回退检查点 `4b1414a5d` 加上未提交的侧滑震动改动；未修改版本号、未构建或发布 Release。用户未跟踪目录 `tmp/` 继续保留。

## 2026-08-30 14:27

- 优化播放器洞察展示：概览移除冗长的“当前 Representation”行，Representation 数据仍保留在统一 Telemetry 和 fallback 历史中，视频/音频详情继续展示拆分后的实际字段。
- Media3 洞察进度改为按 `playWhenReady` 每 100ms 刷新，缓冲阶段也会继续更新前向缓冲和带宽；用户暂停或播放结束时停止带宽采样与刷新，并保留暂停前的带宽估计值。
- 硬/软解判定优先读取 Android 10+ 实际 `MediaCodecInfo` 的 `isHardwareAccelerated` / `isSoftwareOnly` 标记，低版本回退到 Media3 codec 能力标记；解码器初始化回调同时使用最近格式和播放器当前格式，避免回调顺序导致始终未知。
- 智能模式下起播摘要显示时间调整为 3 秒；掉帧事件仍显示 5 秒，显示/不显示模式和控制条联动逻辑不变。
- 发布流程已写入统一 Tag 规则：Git tag、GitHub Release 目标 tag/标题、Release Note 文件名和 ModelScope 目录必须统一为同一个 `vYY.M.D.N`，不得添加 `PiliExo` 前缀或省略 `v`。
- 验证通过：全量 Flutter 测试 32/32；洞察相关 Dart 测试 9/9；全量 Analyze 无 error（47 条既有 info）；Android `:app:compileDebugKotlin` 与 `HdrMedia3SourceTest`（8 项）通过；`git diff --check` 通过。
- 本轮未修改版本号、未构建或发布 Release；当前正式版本仍为 `v26.8.30.3`。用户未跟踪目录 `tmp/` 保留不变，源码和记录尚未提交。

## 2026-08-30 15:36

- 已将音量/亮度侧滑刻度震动及“震动调节”二级设置提交为 `482a2405c`，随后将版本发布提交 `fc95ec99b` 推送到 `maxzrb/PiliExo` 的 `main`；用户未跟踪目录 `tmp/` 未纳入提交。
- 正式版本为 `v26.8.30.4`，应用版本 `26.8.30+4`，Android 全局 `versionCode=10`；创建并推送 annotated tag `v26.8.30.4`，tag 解引用对象为 `fc95ec99b08a940b0765f530d763edf54af2a538`。
- 发布前使用官方 Flutter 3.47.2，并按项目 `lib/scripts/patch.ps1 android` 应用 Flutter/material_ui 补丁；`flutter pub get`、全量 Flutter 测试 38/38、全量 Analyze 无 error（50 条 info）通过。
- Android `:app:testDebugUnitTest` 通过；双 ABI Release 构建成功。aapt2 核验包名 `com.maxzrb.piliexo`、`versionName=26.8.30`、`versionCode=10` 和对应 ABI；两个 APK 均包含对应 `libffmpegJNI.so`，Release 映射保留 `FfmpegAudioRenderer`；apksigner V2 正式签名校验通过。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.30.4>，状态为正式版、两个资产均 `uploaded`。arm64 APK `31,660,715` bytes，SHA-256 `7A4A6386D23A16B712D31131FB0CB9B160ECC3B7D47CF476180BCCBAECA23238`；armeabi-v7a APK `31,542,511` bytes，SHA-256 `A64EA15F64DA21FFE1D70F400BEA4AC71B1E994E0A5B8D5A7744EB610A900E8B`。
- ModelScope `AerithDream/PiliExo` 已同步 `releases/v26.8.30.4/` 双 ABI 资产：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.30.4/PiliExo_android_v26.8.30.4_arm64-v8a.apk>、<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.30.4/PiliExo_android_v26.8.30.4_armeabi-v7a.apk>；均返回 HTTP 200，长度和 `X-Linked-ETag` 与本地产物 SHA-256 一致。
- 发布后工作区仅保留用户未跟踪目录 `tmp/`；`pili_release.json`、构建目录和本机 Flutter SDK 均未纳入版本控制。本轮未执行真机交互回归，后续需按发布流程验收音量/亮度震动默认值及播放器功能。

## 2026-09-01 21:07

- 完成播放器洞察“带宽估计偏高”静态诊断：HDR/Media3 路径的 `DefaultBandwidthMeter` 同时通过 Media3 自动注入和项目自定义 `bandwidthTransferListener` 计入同一网络传输；自定义监听又把字节回调转发给同一个 meter，播放期间会造成字节数近似重复累计，约 150 Mbps 的实际吞吐可能显示为约 300 Mbps。
- Media3 的估计本身按传输字节/耗时并用滑动百分位更新，300 Mbps 不是项目中的硬编码；当前 HDR 代码的采样门控只包住自定义监听，自动注入的 meter 仍会在暂停期间接收回调，因此门控也没有完全生效。
- 普通 mpv 路径读取 `cache-speed`（缓存与下层网络之间的 I/O 读取速度），按字节/秒乘 8 后显示为比特/秒；该指标是预取/缓存吞吐，不等于视频实际码率或稳定链路容量，出现高值属于另一种口径问题。
- 本轮仅诊断未修改源码、版本号或发布资产；已核对 Media3 1.11.0 依赖、相关提交和官方 Media3/mpv 实现。未连接 Android 真机，暂未采集运行时原始回调/数值。工作区仍只有用户未跟踪目录 `tmp/`。

## 2026-09-01 21:50

- 修复 HDR/Media3 带宽统计重复计数：新增 `GatedBandwidthMeter`，让 Media3 自动注入的唯一 `TransferListener` 统一经过播放状态门控；移除 OkHttp 工厂上的第二个自定义监听器，避免同一传输的字节回调被 `DefaultBandwidthMeter` 近似计算两次。
- 修复普通 mpv 带宽估计偏高：`cache-speed` 改为按 1 秒采样并计算 5 个样本的滚动平均，缓存空闲的 `0` 纳入平均，非法值仍保留当前平滑结果；预取峰值不再长期占据显示值。
- 新增/更新 Android 与 Dart 回归测试；Android `:app:testDebugUnitTest` 通过，Flutter 全量 `flutter test --no-pub` 45/45 通过，`flutter analyze --no-pub` 无 error（51 条既有 info），`flutter build apk --debug --no-pub` 通过。
- 本轮未修改版本号、未生成正式 Release、未使用 GitHub Actions，也未连接 Android 真机；正式版本仍为 `v26.8.30.6`。`tmp/` 保持原样。
- 工作区仍为 dirty：源码、测试及 HandShake 记录有改动，用户未跟踪目录 `tmp/` 保留；提交前请先复核后执行 `git add` / `git commit`。

## 2026-09-01 22:27

- 按用户决定取消 5 秒/5 样本平滑：新增 `BandwidthEstimateSampler` 作为 Media3 与 mpv 共用的刷新节拍，统一每约 1 秒取值并直接展示最新有效原始估计。
- Media3 原生事件只更新最新比特/秒输入，由公共定时器刷新洞察；mpv 由同一定时器每约 1 秒读取一次 `cache-speed`，避免两个后端因事件频率不同导致界面刷新时快时慢。
- 播放、暂停、结束、切换媒体和释放时统一启停/清空刷新状态；暂停不再读取 mpv 属性，非法值保留最近有效值，零值直接显示为 0。
- 验证通过：Android `:app:testDebugUnitTest`；Flutter 全量测试 46/46；`flutter analyze --no-pub` 无 error（51 条既有 info）；`flutter build apk --debug --no-pub`；`git diff --check`。
- 本轮未改版本号、未发布新 Release、未使用 GitHub Actions；正式版本仍为 `v26.8.30.6`，未连接 Android 真机。`tmp/` 未修改、未纳入提交。

## 2026-09-01 22:47

- 按本机发布流程完成 `v26.9.1.1`；应用版本 `26.9.1+1`，Android 全局 `versionCode=13`，发布提交为 `ec91663ca97ca1c34900c90c6d5b6ec0df0d2363`，origin/main 和 annotated tag 均已推送。
- Flutter 3.47.2 本地双 ABI Release 构建成功；`pili_release.json` 的 `pili.hash`、`pili.name=26.9.1`、`pili.releaseBuild=1` 和 `pili.code=13` 与发布提交/版本元数据一致。产物固定在 `dist/release/v26.9.1.1/`，未写入 `tmp/`。
- 双 ABI 校验通过：包名 `com.maxzrb.piliexo`、`versionName=26.9.1`、`versionCode=13`、对应 ABI、`libffmpegJNI.so` 均正确；两个 APK 的 apksigner V2 正式签名有效，Release mapping 保留 `FfmpegAudioRenderer`。
- arm64-v8a：`31,665,039` bytes，SHA-256 `9fb96ba982c5424f53d4c803cd39b19e8f755d4d24beba4b1691d212ab775ba5`；armeabi-v7a：`31,548,164` bytes，SHA-256 `b15b55c4ce6c7b7c22c09a10c9616aefc7cd26b0c683ad95311f2b27c9cc7936`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.1.1>，正式版且两个资产均为 `uploaded`，GitHub digest 与本地 SHA-256 一致。
- ModelScope 资产：<https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.9.1.1/PiliExo_android_v26.9.1.1_arm64-v8a.apk> 和 <https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.9.1.1/PiliExo_android_v26.9.1.1_armeabi-v7a.apk>，均 HTTP 200，Content-Length 与 `X-Linked-ETag` 和本地产物一致。
- 发布前验证通过：Flutter 工具链 3.47.2、`flutter pub get`、Flutter 全量测试 46/46、Analyze 无 error（51 条既有 info）、Android `:app:testDebugUnitTest`、`git diff --check`；未使用 GitHub Actions，未连接 Android 真机。
- 已 fetch 到 PiliPlus `upstream/main` 的后续提交未混入本次 Release；工作区仅保留用户未跟踪目录 `tmp/`，未纳入提交。

## 2026-08-30 16:39

- 修复播放器侧滑音量震动偶尔漏触发：20ms 节流期间累计全部位移，下一次更新或手势结束时一次性应用，避免被丢弃的位移导致实际音量和震动刻度不同步；手势开始时清理上一轮节流状态。
- 刻度判断增加极小浮点误差容忍，保留用户设置的默认 3% 和自定义刻度范围，不改为每 1% 震动；新增接近边界时的单元测试。
- 更新下载在应用内备用下载回退时按当前实际地址显示“正在使用 ModelScope 镜像源下载”或“正在使用 GitHub 源下载”，移除无区分度的“普通 HTTP 下载”提示；新增 ModelScope、GitHub 和未知地址文案测试。
- 验证通过：定向更新/侧滑震动测试 14/14、全量 Flutter 测试 41/41、全量 Analyze 无 error（51 条既有 info）、`git diff --check`。
- 本轮未修改版本号、未构建或发布 Release；工作区仅保留源码/测试/记录改动，用户未跟踪目录 `tmp/` 继续保留。

## 2026-08-30 17:41

- 修复普通视频播放器洞察缺少带宽估计：通过 media-kit 暴露的 mpv `cache-speed` 属性按 250ms 最小间隔采样，将字节/秒转换为统一 Telemetry 的比特/秒；暂停或播放结束后冻结最近一次有效值，切换媒体时清空。
- 普通 mpv 洞察补充状态流刷新：前向缓冲、持续时间、实际音视频参数、轨道和视频尺寸变化都会触发快照更新；音频优先使用解码输出参数，检测到 `hw-pixelformat` 时显示硬解，未有可靠标记的硬/软解继续留空，不根据名称猜测。
- 审计 HDR/普通视频差异：Media3 的 Representation、Profile/Level、Dolby Vision 结构化信息、硬/软解判定、掉帧统计和 fallback 历史来自 Media3/AnalyticsListener；mpv/media-kit 当前公开模型没有等价可靠字段，保持空白属于后端能力差异，不伪造数据。
- 新增 mpv 带宽采样器测试，验证节流、暂停冻结、无效值保留和重置；全量 Flutter 测试 44/44、Analyze 无 error（51 条既有 info）、`git diff --check` 通过。
- 本轮未修改版本号、未构建或发布 Release；保留用户未跟踪目录 `tmp/`，此前音量震动和更新源状态改动仍在同一工作区待提交。

## 2026-08-30 18:22

- 发布 `v26.8.30.5`，发布提交为 `fd56cd6a6e2f8c5fe8f36ba919ef2dfefbb47e77`；应用版本 `26.8.30+5`，Android 全局 `versionCode=11`。`main`、annotated tag、GitHub Release 标题和 ModelScope 目录均统一使用 `v26.8.30.5`。
- 发布前验证通过：Flutter 3.47.2、`flutter pub get`、全量 Flutter 测试 44/44、全量 Analyze 无 error（51 条既有 info）、Android `:app:testDebugUnitTest`、`git diff --check`。Flutter 补丁脚本按流程执行时显式设置 `FLUTTER_ROOT` 和 `GITHUB_WORKSPACE`，避免跨盘环境变量缺失。
- 双 ABI Release 构建命令为 `flutter build apk --release --split-per-abi --target-platform android-arm,android-arm64 --dart-define-from-file=pili_release.json --no-pub`；aapt2 核验包名 `com.maxzrb.piliexo`、`versionName=26.8.30`、`versionCode=11`、对应 ABI 和 `libffmpegJNI.so`，Release 映射保留 `FfmpegAudioRenderer`，apksigner V2 正式签名校验通过。
- arm64-v8a：`31,663,821` bytes，SHA-256 `3d029bb144147f0de86e26918ab124c37edbaffc882df0644bb271e7d7434d9b`；armeabi-v7a：`31,546,308` bytes，SHA-256 `2e2f8f7289327e69e340d7696616cbccaf68641c5a15f34c2117839146dae4ad`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.30.5>，两个资产均为 `uploaded`；ModelScope 资产为 <https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.30.5/PiliExo_android_v26.8.30.5_arm64-v8a.apk> 和 <https://modelscope.cn/datasets/AerithDream/PiliExo/resolve/master/releases/v26.8.30.5/PiliExo_android_v26.8.30.5_armeabi-v7a.apk>，均 HTTP 200，长度及 `X-Linked-ETag` 与本地产物一致。
- 本轮未执行真机交互回归；普通 mpv/media-kit 仍仅展示其公开且可靠的带宽/参数数据，Media3 专属 Representation、Profile/Level、Dolby Vision 结构化字段和完整硬/软解信息不伪造。构建目录、`pili_release.json` 和 `dist/` 未纳入版本控制，用户未跟踪目录 `tmp/` 保留不变。

## 2026-08-30 22:38

- 已获取并安全合并 PiliPlus `upstream/main` 至 `2.1.2.3`，合并提交为 `d13923597336c63c89b8160b6bc216d569b5f04e`；合并前创建备份分支 `backup/pre-upstream-2.1.2.3-20260830`，冲突已逐项保留 PiliExo 的 HDR/Media3、字体迁移和播放控制器定制。
- 上游 `merge-base` 之后 14 个提交中 10 个已与本地补丁等价，实际保留并接入 4 个非等价提交：列表/保存面板等重构 `9624c3725`、评论底部面板回调修复 `adb659938`、字体默认字重修复 `932b95ccb` 和动态 URI 解析修复 `44680b8a4`。
- 验证通过：Flutter 3.47.2 工具链校验、`flutter pub get`、全量 Flutter 测试 44/44、全量 Analyze 无 error（51 条既有 info）、Android `:app:testDebugUnitTest`；`git diff --check` 通过。
- 已将 Flutter SDK 固化到 `D:\tools\flutter-3.47.2\flutter`，压缩包 SHA-256 为 `37934f2128a55d77a38baba12fd611157ed23a47bf7d2b7d17e9e84da118409d`；新增 `docs/本机发布工具链.md`，正式产物固定到 `dist/release/<releaseTag>/`，不使用 `tmp/`。
- 已完成 `v26.8.30.6` 发布元数据：`pubspec.yaml` 为 `26.8.30+6`、Android 全局 `versionCode=12`，并新增 `version/release-notes-v26.8.30.6.md`；双 ABI 正式资产已构建并发布。

## 2026-08-30 22:52

- 按本地发布流程完成 `v26.8.30.6`，发布提交为 `8a81fd8980e56ddb10449a77299983cbafa3eec5`；`origin/main` 和 annotated tag 均已推送，tag 解引用到该提交。
- Flutter 3.47.2 本地 Release 构建成功；`pili_release.json` 记录 `pili.hash=8a81fd8980e56ddb10449a77299983cbafa3eec5`、`pili.name=26.8.30`、`pili.releaseBuild=6`、`pili.code=12`。构建产物固定于 `dist/release/v26.8.30.6/`，未写入 `tmp/`。
- 双 ABI 校验通过：包名 `com.maxzrb.piliexo`、`versionName=26.8.30`、`versionCode=12`、对应 ABI、`libffmpegJNI.so` 均正确；两个 APK 的 apksigner V2 正式签名均有效。
- arm64-v8a：`31,663,357` bytes，SHA-256 `12f1d3f14a45da0a5aca4021224b851b04d86ce777f9164be75a51119a669b43`；armeabi-v7a：`31,544,192` bytes，SHA-256 `3c6464c170e991a58fbe213d10bbeecbb37bf653d58f357409f031cad3a22ef3`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.8.30.6>，正式版且两个资产均 `uploaded`；ModelScope 双 ABI 资产已同步至 `releases/v26.8.30.6/`，两个固定 URL 均 HTTP 200，远端长度和 `X-Linked-ETag` 与本地一致。
- 未使用 GitHub Actions；发布过程使用本机 Flutter/Gradle、正式签名文件、GitHub CLI 和 ModelScope CLI 完成。构建目录、`pili_release.json`、`dist/` 和用户未跟踪目录 `tmp/` 均未纳入版本控制。

## 2026-09-02 11:41

- 已在 `C:\Codex Program\piliexo` 从 `origin/main` 建立工作区；当前为 `main` 分支、HEAD `c01f61463`，仓库源文件未改动。
- 已固定 Flutter 3.47.2（Dart 3.13.2）至 `C:\tools\flutter-3.47.2\flutter`，Android SDK 至 `C:\Android\Sdk`，Java 至 Microsoft OpenJDK 17.0.20.1+1；Android 37.0、Build Tools 37.0.0、NDK 28.2.13676358 和许可证均可用，桌面目标按项目定位关闭。
- 已按项目脚本应用 24 个 Flutter framework 补丁，并按同一补丁集应用 `material_ui` Android 补丁；依赖使用 `flutter pub get --offline` 完成。Windows 长路径导致的 `flutter_inappwebview_android` Git 缓存缺失文件已补齐，媒体 JAR 已按 MD5 校验后缓存。
- 验证通过：Flutter 全量测试 46/46；`flutter analyze --no-pub --no-fatal-infos` 无 error（51 条既有 info）；`flutter build apk --debug --no-pub` 成功；Debug APK 为 `build/app/outputs/flutter-apk/app-debug.apk`，154,122,291 bytes，SHA-256 为 `970badf32710f243f5fd40ed96811ec99222966b1c693d7702d5b77d62a6ec66`；未连接 Android 真机。
- 已审计仓库和用户备份目录 `C:\Users\maxzr\Downloads\piliexo`，均未找到正式签名文件。项目约定文件名为 `android/piliexo-release.jks`，配置为 `android/key.properties`，别名为 `piliexo`；未生成新密钥、未执行正式 Release 构建。
- 本轮未修改版本号；仅更新本状态记录和 `version/工作进度.md`，未自动提交。构建产物、SDK 和 Pub/Gradle 缓存均在项目外或被忽略。

## 2026-09-02 12:35

- 由于仓库和用户备份中均没有旧正式签名密钥，已在 `android/piliexo-release.jks` 生成新的 JKS release 密钥；别名为 `piliexo`，RSA 4096，配套密码配置保存在 `android/key.properties`。两个文件均被 `.gitignore` 忽略，未把密码写入交接记录；需由用户上传至网盘私人空间或加密备份，不要公开分享。
- 新签名与旧签名不同，同包名的旧签名安装包不能直接覆盖升级；正式分发新签名包前需安排卸载重装或数据迁移。
- 修复播放器洞察带宽估计偶尔显示的问题：播放器缓存空闲时返回的 `0` 不再覆盖最近一次有效带宽估计；首次只有零值时仍保持未测量，非法值也不会清空已有结果。新增零值回归测试。
- 验证通过：Flutter 全量测试 47/47；Analyze 无 error（51 条既有 info）；release APK `build/app/outputs/flutter-apk/app-release.apk` 构建成功，大小 72.0 MB；`apksigner` V2 校验通过且证书与新 JKS 指纹一致。未连接 Android 真机，未发布新版本，未自动提交。

## 2026-09-02 13:03

- 已添加并 fetch PiliPlus 上游远端 `https://github.com/bggRGjQaUbCoE/PiliPlus.git`；`upstream/main` 为 `adc9a4b94`，相对共同基线 `44680b8a4` 有 14 个上游独有提交。`git merge-tree --write-tree` 显示整批文本合并无冲突，但未直接合入当前分支。
- 隔离验证通过的候选：账户删除防回写、请求 Cookie 绑定、WBI 视频详情接口、登录切换、弹幕下载并发限制（`6d3541dcd`、`628031d4d`、`f3f59775f`、`95d299d30`、`315068bbe`）全量测试 48/48，Analyze 无 error；关注分组排序 `c7458b1f3` 测试 46/46；音频均衡 `03dcaa746` + `4b91b4001` 测试 46/46；账户优化 `adc9a4b94` 叠加账户组测试 48/48；发布面板 `66d1f7d62` 测试 46/46。
- 整批 14 个提交隔离测试未通过：字体提交 `828de30e9` 与 PiliExo 已有字体迁移代码发生 `String?` 到 `String` 的编译错误（`lib/utils/font_utils.dart:46`）；因此整批合并不安全。`adbf6f3f5` 的 Android provider authority 已由 PiliExo 现有 `${applicationId}` 配置覆盖，无需重复合并；iOS 元数据和 CI workflow 变更不适用于当前 Android 发布目标。
- 当前分支仍为 `main`、HEAD `c01f61463`；工作区保留 4 个未提交文件（本轮带宽修复/测试及两份 HandShake 记录），未合入任何上游源码，未改版本号。上游审查用临时 worktree 已清理；建议先提交当前本地修复，再按候选分批 cherry-pick 并做真机回归。

## 2026-09-02 14:18

- 已创建回退分支 `backup/pre-upstream-selective-20260902`，保护本地改动后按依赖顺序无冲突 cherry-pick PiliPlus 上游 9 个提交：`03dcaa746`、`4b91b4001`、`6d3541dcd`、`628031d4d`、`f3f59775f`、`95d299d30`、`315068bbe`、`c7458b1f3`、`adc9a4b94`；未合入 `828de30e9`、`66d1f7d62` 及不适用于 Android 目标的提交。
- cherry-pick 后且恢复本地带宽修复后的最终验证通过：Flutter 全量测试 49/49，Analyze 无 error（51 条既有 info），`git diff --check` 通过；本地 stash 已干净弹回并删除，没有覆盖本地修改。
- 当前 Debug APK 构建尝试因 Gradle 依赖 HTTPS 下载无响应而中止，未发现代码编译错误；已确认没有残留 Java/Gradle 构建进程。此前本地 release APK 和新密钥 V2 签名验证仍有效。
- `828de30e9` 有中等价值，提供 `FontWeight` v2 存储/迁移和字体设置整理，但直接合并会在 PiliExo 现有 `font_utils.dart` 触发 `String?` 到 `String` 编译错误；它与播放器问题无关，建议后续单独适配后再合入。`66d1f7d62` 只有发布/评论输入面板的焦点和键盘体验收益，涉及 10 个 UI 文件，缺少真机键盘回归，当前 Android 播放器目标下暂缓。
- 当前 `main` 比 `origin/main` 超前 9 个提交，工作区保留 `docs/codex/STATUS.md`、`lib/plugin/pl_player/utils/mpv_bandwidth.dart`、`test/plugin/pl_player/mpv_bandwidth_test.dart` 和 `version/工作进度.md` 4 个未提交文件；未改版本号、未自动 commit/push、未连接 Android 真机。后续应重点回归登录切换/多账号 Cookie、视频详情、音频播放、弹幕下载、关注排序及播放器洞察。

## 2026-09-02 14:37

- 在回退分支 `backup/pre-font-publish-adaptation-20260902` 保护下，无冲突合入 PiliPlus `828de30e9`（字体字重 v2）和 `66d1f7d62`（发布/评论面板优化）；当前对应提交为 `51d744d16`、`9573e5dcc`。
- 字体适配提交 `630a0cfc1` 修复 PiliExo 自定义字体旧索引迁移的可空类型问题，保留旧版字体文件迁移，并将 v1 字重值迁移到 `appFontWeightV2`；异常索引会限制到 `w100`–`w900` 有效范围。新增 `test/utils/font_weight_setting_test.dart`，专项测试 3/3 通过；`463dbd419` 清理了新增的 FontWeight 弃用提示。
- 发布面板改动保持为上游原 10 个 UI 文件，统一了主题初始化、FocusNode 生命周期、键盘/表情/更多面板切换及回调签名；未把字体代码混入发布面板提交。中间 amend 过程已修正，另留 `backup/after-font-publish-amend-20260902` 作为回退参考。
- 最终工作区验证通过：Flutter 全量测试 52/52，Analyze 无 error（51 条既有 info），`git diff --check` 通过；stash 已安全恢复并删除。本轮未重新构建 APK，既有 Gradle HTTPS 依赖下载无响应问题仍需在网络正常时重试；未连接 Android 真机。
- 当前 `main` 比 `origin/main` 超前 13 个提交，工作区保留 4 个未提交文件（带宽修复/测试及两份记录）；未改版本号、未自动 commit/push。下一步应真机回归自定义字体迁移/字重滑块、动态发布、评论回复、弹幕输入和私信输入的键盘与面板切换。

## 2026-09-02 15:11

- 发布准备、版本递增和签名迁移提示已提交为 `9036dab1f8127f9475e46d24a3087af2e99ca10b`，并推送 `main` 与 annotated tag `v26.9.2.1`；发布前回退分支为 `backup/pre-release-v26.9.2.1-20260902`。
- 变更文件包括 `pubspec.yaml`、`android/version.properties`、`lib/utils/update.dart`、更新提示测试、播放器洞察带宽修复/测试、Release notes、版本记录和发布流程；密钥文件未进入提交。
- 发布命令使用用户范围 Microsoft OpenJDK 17.0.10.7、Flutter 3.47.2、`lib/scripts/build.ps1` 和本地正式签名；`pili_release.json` 的版本/Android code/提交哈希为 26.9.2/14/9036dab1f，完全对应发布提交。
- 双 ABI APK 已通过 aapt2 包名/版本/ABI/FFmpeg 检查和 apksigner V2 校验；GitHub Release 资产 digest、ModelScope HEAD 长度和 ETag 均与本地 SHA-256 一致。Flutter 全量测试 57/57、Analyze 无 error（51 条既有 info）、`git diff --check` 通过。
- 持久风险：新签名不能覆盖旧签名版本，应用更新弹窗和 Release notes 已明确要求备份、卸载旧版后重新安装；未完成 Android 真机交互回归。后续继续保管 `android/piliexo-release.jks`、`android/key.properties` 和密码，避免再次遗失。
- Git 状态：本轮开始pull --ff-only至78d5e8857，与origin同名分支同步。播放器两阶段实现、测试/工具/报告/工具链及进度记录尚未提交或推送；保留既有tmp/，忽略目录中的ADB数据/APK不提交，正式release/tag及版本未改。

## 2026-09-02 22:24

- 按用户对 VBR 实时变化的要求，播放器洞察不再把 `cache-speed` 或 Media3 原生下载吞吐当作“带宽估计”展示；概览标签改为“媒体消耗带宽”。
- 普通 mpv 路径使用当前 `demuxer-cache-state/fw-bytes` 与 `cache-duration` 的媒体缓存窗口估算码率；Media3 路径统计实际媒体数据读取字节，并按缓冲媒体时长增量计算短窗口媒体消耗码率；视频/音频轨道标称码率之和只作为动态数据尚未形成时的回退值。
- 新增 Dart 与 Kotlin 回归测试，覆盖轨道码率求和、mpv 缓存窗口变化、Media3 媒体字节/缓冲时长计算和 seek 基线重置。Flutter 全量测试 54/54、Analyze 无 error（51 条既有 info）；`app:compileReleaseKotlin` 离线编译成功。
- Android debug 单测因本机未缓存 Flutter `armeabi_v7a_debug`/`arm64_v8a_debug` 依赖而无法离线解析；在线任务因 Google Maven 下载长时间无响应中止，未发现源码编译错误。未改版本号、未发布 Release、未连接 Android 真机。

## 2026-09-02 22:57

- 按发布流程完成 `v26.9.2.2`，发布提交为 `76f38372a9b925ab742b2b307305cff926c935bd`；`main`、annotated tag `v26.9.2.2` 和 GitHub Release 均已同步。
- 应用版本为 `26.9.2+2`，Android 全局 `versionCode=15`；`pili_release.json` 生成值为 `pili.name=26.9.2`、`pili.releaseBuild=2`、`pili.code=15`，提交哈希与发布提交一致。
- 正式产物保留在 `dist/release/v26.9.2.2/`：arm64-v8a `31,671,998` bytes / SHA-256 `7342998a1ce374eab15e48c8e55544dfba0e31808cd125b10ffe00b5132071c0`；armeabi-v7a `31,548,912` bytes / SHA-256 `832bb381338af4ad4b3c84fc6bdd78c901786f9c15573b1f504f2f625112b51f`。
- 两包均核验包名 `com.maxzrb.piliexo`、`versionName=26.9.2`、`versionCode=15`、唯一目标 ABI、`libffmpegJNI.so` 和 apksigner V2 正式签名；签名证书为新 JKS 的 SHA-256 `B9:6D:CD:DF:19:E4:46:C3:91:C2:50:02:AC:1D:30:98:FB:FA:D0:24:8E:BE:6F:7A:23:84:B4:F6:7D:BB:8F:51`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.2.2>；两个 APK digest 与本地 SHA-256 一致，`SHA256SUMS.txt` 已上传，Release 为非 draft、非 prerelease。
- ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.9.2.2/`；两个固定 APK 地址均 HTTP 200，Content-Length 和 `X-Linked-ETag` 与本地哈希一致。
- 发布前 Flutter 3.47.2 工具链校验、`pub get --offline`、Flutter 全量测试 54/54、Analyze 无 error（51 条既有 info）和 `git diff --check` 均通过；`pub get` 首次在线尝试因依赖下载长时间无输出中止，补齐锁定版 `fl_chart-1.2.0` 缓存后离线解析成功。未连接 Android 真机，暂缺真实播放回归。
- Git 状态：本轮开始pull --ff-only至78d5e8857，与origin同名分支同步。播放器两阶段实现、测试/工具/报告/工具链及进度记录尚未提交或推送；保留既有tmp/，忽略目录中的ADB数据/APK不提交，正式release/tag及版本未改。

## 2026-09-04 21:46

- 按发布流程将当前上游同步、画质选择修复和 `material_ui 1.1.0` 兼容固定发布为 `v26.9.4.1`；应用版本为 `26.9.4+1`，Android 全局 `versionCode=16`。
- 发布提交 `bbf12d5eeb78dfa1f2e7eb71448ae233e5e44a08` 已推送至 `maxzrb/PiliExo` 的 `main`；annotated tag `v26.9.4.1` 已创建并推送，tag 解引用指向该发布提交。
- 发布前验证通过：Flutter 3.47.2 工具链、`flutter pub get`、Flutter 全量测试 59/59、全量 Analyze 无 error（55 条既有 info）、Android 原生单测、双 ABI Release 构建、aapt2 包名/版本/ABI/FFmpeg 校验、apksigner V2 正式签名和 `git diff --check`。
- 正式 APK 保存在 `dist/release/v26.9.4.1/`：arm64-v8a `31,692,091` bytes / SHA-256 `f08d23e3d7a491c4d366312183dd14f21a5d87b36e3968383f32d22ac5aa2d36`；armeabi-v7a `31,577,055` bytes / SHA-256 `0a25090691ef1798ac43104d7eb20001929df69c15508192d2543d7526a830d3`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.4.1>；两个 APK 与 `SHA256SUMS.txt` 均为 uploaded，GitHub digest 与本地 SHA-256 一致，Release 为正式版。
- ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.9.4.1/`；两个固定 APK 地址均 HTTP 200，Content-Length 和 `X-Linked-ETag` 与本地产物哈希一致。
- 本轮未连接 Android 真机；`android/piliexo-release.jks`、`android/key.properties`、`dist/` 和 `pili_release.json` 继续保持 Git 忽略；用户未跟踪目录 `tmp/` 保留不变，未纳入发布提交。

## 2026-09-06 16:09

- 接手 `feature/android-media3-hdr` 分支并定位两个问题：HDR 只在 Flutter 侧做一次性 `setResizeMode`，原生 `PlayerView` 在挂载/首帧/视频尺寸变化后可能回到默认 `fit`；画质切换用瞬时 `isPlaying` 推导播放状态，缓冲或切换 Surface 时会误判为暂停。
- Dart 端新增 `VideoFitType.hdrResizeMode` 映射；HDR 控制器保存并传递 resize mode，画面模式切换时立即同步原生端，HDR Session 在加载、挂载、首帧和视频尺寸变化后重复应用 `PlayerView.resizeMode`。
- 播放控制器新增独立的 `_playWhenReady` 用户播放意图，在 `play`、`pause`、完成、换源和 HDR 回退时维护；新后端初始化完成后直接 `await play()`，HDR/非 HDR 切换保持当前位置并自动续播。
- 新增 Dart 画面模式映射测试和 Android Media3 resize mode 映射测试；最终定向测试 3/3、Analyze 无 error（55 条 info），Android `:app:compileDebugKotlin` 通过，`git diff --check` 通过。
- 全量 Flutter 测试曾在主修复版本通过 60/60；最后同步细节后的冷缓存重跑受 Flutter `test_cache` 同名目标文件冲突影响，未据此判定源码失败。`flutter clean` 后 `pub get` 能生成依赖索引但返回 Windows symlink 支持提示；Android 单测重跑因 media-kit GitHub 依赖证书 `PKIX path building failed` 未完成。
- 未改版本号、未提交/推送、未连接 Android 真机；建议在真机上验证 HDR/SDR 互切、暂停状态保持、当前位置续播及“拉伸/裁剪/等宽/等高/自动”五个选项。首次 `git pull` 因当前分支无 tracking，显式从 `origin/main` 拉取又因 `.git/FETCH_HEAD` 权限被拒绝，未强行修改 Git 元数据。

## 2026-09-06 17:24

- 按发布流程完成 `v26.9.6.1`：应用版本 `26.9.6+1`，Android 全局 `versionCode=17`；发布提交 `409205974dd350fa6f1e9b57352a7cb1b273a470` 已推送到 `maxzrb/PiliExo/main`，annotated tag 已推送并指向该提交。
- 发布前验证通过：Flutter 3.47.2、全量 Flutter 测试 60/60、Analyze 无 error（55 条 info）、双 ABI Release 构建、aapt 包名/版本/ABI/FFmpeg 校验、apksigner V2 正式签名和 `git diff --check`。
- 正式 APK：arm64-v8a `31,739,500` bytes，SHA-256 `64cc11c317bfc1ef441ad308118a47db03a41967efeeb1014678050ab31ca3b4`；armeabi-v7a `31,622,272` bytes，SHA-256 `d72f49bf8e290867036455373143ec6b203018d19c9d734dc130eb4b389c38c0`；清单位于 `dist/release/v26.9.6.1/SHA256SUMS.txt`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.6.1>；两份 APK 与 `SHA256SUMS.txt` 均为 uploaded，GitHub digest 与本地 SHA-256 一致。
- ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.9.6.1/`；两份 APK 和清单均 HTTP 200，远端 Content-Length 与 `X-Linked-ETag` 与本地产物一致。
- 上游等价/本地适配提交排除映射已随发布提交持久化在本文件顶部；本轮只安全同步 `edf0bf2038`、`3c07a28d02`，后续不再重复合并已记录的原提交。
- 构建期间 Java 无法直接下载 media-kit GitHub 资产，已通过 HTTPS 下载并按插件声明 MD5 放入生成缓存后完成构建；该缓存不属于仓库源文件。未连接 Android 真机；`android/piliexo-release.jks`、`android/key.properties`、`dist/` 和 `pili_release.json` 继续保持 Git 忽略，`tmp/` 保留不变。

## 2026-09-06 17:29

- 根据用户约定，将本次发布说明中的自定义流程类标签改为已有的 `[修改]`；历史版本记录中的旧标签不改写。
- 后续发布要点继续使用已有标签；如需要新增标签，先征询用户意见。

## 2026-09-06 17:52

- `[修复]` 修复 HDR 后端切回 mpv 后端时播放器视图未重新挂载导致黑屏只剩声音的问题：新增视频输出就绪状态，mpv `open` 完成后通知播放页重新挂载视图；切换期间保留原有播放意图和位置恢复逻辑。
- `[修改]` HDR 播放器的 4:3、16:9 模式由 Flutter 外层 `AspectRatio` 约束；HDR PlatformView 使用独立 session key，避免与 mpv 纹理元素复用。
- 补充视频输出挂载策略及 HDR 固定比例/后端切换回归覆盖。
- Flutter 全量测试 62/62、Analyze 无 error/warning（55 条 info）、Android `:app:compileDebugKotlin`、Debug APK 构建和 `git diff --check` 均通过；未发布新 Release，未连接 Android 真机。

## 2026-09-06 18:48

- `[修复]` 修复 HDR 的 4:3、16:9 模式只把画面缩小到目标区域的问题：保留外层 `AspectRatio` 目标视口，并让 Media3 原生画面用 `fill` 填满该视口，实际应用目标显示比例。
- `[修改]` 更新 HDR 固定比例模式的原生 resize mode 映射，避免 16:9 视频在 4:3 视口中继续按源比例缩小显示。
- 已按正式发布流程完成 `v26.9.6.3`，发布提交 `eb5b4d06afb983dd56c390b621516dc25309ab0b` 已推送至 `maxzrb/PiliExo/main`，annotated tag 已推送。
- Flutter 全量测试 62/62、Analyze 无 error/warning（55 条 info）、双 ABI Release 构建、包信息/ABI/FFmpeg、apksigner V2 正式签名及 `git diff --check` 均通过。
- arm64-v8a APK 为 `31,695,249` bytes，SHA-256 `7af8a452ad17dbf42ee3abb0c40cf91988eb1779f60a78ecd0b72117fd4fae42`；armeabi-v7a APK 为 `31,575,261` bytes，SHA-256 `160992521f0cc0cd689cc540c8358f675b7271ce0e9d18c58b44fad53c60a24f`；清单位于 `dist/release/v26.9.6.3/SHA256SUMS.txt`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.6.3>；两份 APK 与 `SHA256SUMS.txt` 均为 uploaded，Release notes 仅保留 `[修复]` 要点。
- ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.9.6.3/`；三份资产均 HTTP 200，远端长度和 `X-Linked-ETag` 与本地产物一致。
- 未连接 Android 真机；正式签名文件继续保持 Git 忽略，`tmp/` 未纳入提交。

## 2026-09-14 22:39

- 从 `origin/merge/upstream-2.1.4-20260913` 执行 `git pull --ff-only`，结果为 Already up to date；开始和结束时均保留用户未跟踪目录 `tmp/`，未作修改。
- `[修复]` 定位到普通 UGC 播放页会在详情接口返回后预填 `VideoReplyController.count`，而影视/番剧的 PGC 初始化路径缺少同类逻辑，导致评论标签保持 `-1`，只有首次进入评论页并完成评论列表请求后才出现数量。
- 在 `lib/pages/video/introduction/pgc/controller.dart` 的 `onInit()` 中，复用 PGC 接口已返回的 `pgcItem.stat.reply` 初始化评论数量；评论关闭时不执行，统计缺失时与 UGC 逻辑一致回退为 0，不额外增加网络请求。
- 验证：目标文件 `flutter analyze ... --no-pub` 为 No issues found；完整 `flutter analyze --no-pub` 无 error/warning（55 条既有 info）；`git diff --check` 通过。`flutter test --no-pub` 并发运行在 8 个用例后长时间无输出而中止；改用 `--concurrency=1` 后前 2 个文件 9/9 通过，随后在第 3 个文件加载阶段再次卡顿并中止，属于当前 Windows Flutter 测试缓存/加载问题，未观察到测试失败。
- 环境更正：本机 Flutter 3.47.4 实际 SDK 根目录为 `D:\tools\flutter-3.47.4`，可执行文件位于其 `bin` 下；旧快照多写了一层 `\flutter`。
- Git 状态：本轮开始pull --ff-only至78d5e8857，与origin同名分支同步。播放器两阶段实现、测试/工具/报告/工具链及进度记录尚未提交或推送；保留既有tmp/，忽略目录中的ADB数据/APK不提交，正式release/tag及版本未改。

## 2026-09-14 23:49

- 按正式发布流程完成 `v26.9.14.1`：应用版本 `26.9.14+1`，Android 全局递增 `versionCode=21`；发布提交 `3883f36d282c639ed2b5d1467cedbd9c2d76b829` 已推送至 `origin/merge/upstream-2.1.4-20260913`，annotated tag `v26.9.14.1` 已推送并指向该提交。
- 本版修复影视/番剧播放页首次打开时评论标签不显示数量的问题，并补齐与当前 gRPC 生成代码匹配的 `protobuf 6.1.0` 锁定版本；评论数量直接取详情接口统计，不新增请求。
- 依赖准备阶段 `flutter pub get` 已完成依赖解析，但 Windows 未开启开发者模式导致 symlink 检查返回非零；随后使用既有发布缓存并补齐锁定的 protobuf 包完成测试与构建。在线 Gradle 构建因 Google Storage 下载 ARM 引擎依赖长时间无响应，最终将本机已有、版本完全一致的引擎 JAR 放入忽略目录下的临时本地 Maven 仓库，以 `--offline --no-daemon` 和独立项目缓存完成构建；未修改发布源码。
- 发布验证：Flutter 全量测试 62/62；Analyze 无 error/warning（55 条既有 info）；`git diff --check` 通过；双 ABI Release 构建成功。aapt 确认包名 `com.maxzrb.piliexo`、`versionName=26.9.14`、`versionCode=21`、单 ABI 内容，两个 APK 均包含 `libffmpegJNI.so`；R8 mapping 保留 `androidx.media3.decoder.ffmpeg.FfmpegAudioRenderer`；apksigner V2 验证通过，证书 SHA-256 为 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`。
- 产物位于 `dist/release/v26.9.14.1/`：arm64-v8a `31,548,971` bytes，SHA-256 `16116281ed38196092af0e27ca79b42e85f6492ec8480408e9a3df39c37eda60`；armeabi-v7a `31,467,686` bytes，SHA-256 `7c9fc50228d26872c3e43d6ab3b095a6c78a2ec8b129bcb7970865134fc6ec4c`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.14.1>；两个 APK 与 `SHA256SUMS.txt` 均为 uploaded，GitHub digest/大小与本地一致。
- ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.9.14.1/`；三份资产均 HTTP 200，两个 APK 的远端 `Content-Length` 和 `X-Linked-ETag` 与本地大小及 SHA-256 一致。
- 未连接 Android 真机；仍需在电影、电视剧和番剧播放页分别确认评论数量首屏显示。正式签名文件、`dist/`、构建临时文件继续保持 Git 忽略，用户原有未跟踪目录 `tmp/` 未作修改。

## 2026-09-15 09:12

- 本轮最初误在仍停留于 `v26.9.6.3` 的 `main` 上执行排查；经核对确认昨天成功构建双 ABI 的正确基线为 `origin/merge/upstream-2.1.4-20260913`，发布提交 `3883f36d2`、发布后记录提交 `381bf87f8`。已用可恢复 stash 保存补丁并迁移到该正确分支，stash 暂保留作为回退。
- 新增统一编码展示：HEVC、AVC、AV1、VP9、VP8 以及 AAC、AC-3、E-AC-3、Dolby TrueHD、Opus、Vorbis、FLAC、MP3 使用一致名称；原始 Codec String 不改写，仍在详情中展示。
- 定位偶发只显示分辨率的低概率原因：首次建立 Media3 EventChannel 时，Dart 广播订阅和原生 `onListen` 之间存在短暂空窗，原生端此前会静默丢弃先到的格式/解码器事件，而分辨率还能由媒体源初值补齐。Dart 改为先订阅会话事件再初始化，Android 端增加线程安全、容量 256 的有界 FIFO，在 EventChannel 连接后按序补发。
- 新增 Dart 编码归一化回归测试和 Kotlin FIFO 顺序/容量测试。先前在错误基线上的纯模型测试 6/6 与相关静态分析通过，不作为最新分支最终验证结论。
- 补丁迁移后使用当前可用工具完成播放器洞察模型测试 6/6，`git diff --check` 通过。当前设备没有项目锁定的 Flutter 3.47.4（记录路径 `D:\tools\flutter-3.47.4` 不存在，仅有 C 盘 3.47.2），因此完整测试/构建尚未执行；这不影响昨天已经完成并校验的 `v26.9.14.1` 双 ABI 产物。未改版本号、未发布、未连接真机。

## 2026-09-15 11:08

- 已按正式流程完成 `v26.9.15.1`：发布提交 `43d7bde9de4591a06a6aa6de4858827e9289ca21`，应用版本 `26.9.15+1`，Android `versionCode=22`；分支与 annotated tag 均已推送。
- 本版统一播放器洞察的常见音视频编码名称，并修复首次进入 HDR 时 EventChannel 连接前格式/解码器事件丢失、洞察偶发只显示分辨率的问题；原始 Codec String 继续保留。
- Flutter 3.47.4 全量测试 64/64 通过；Analyze 无 error/warning（54 条既有 info）；两个 Release APK 的包名、版本、单 ABI、`libffmpegJNI.so`、R8 `FfmpegAudioRenderer`、V2 正式签名均通过，证书 SHA-256 与上一版一致。Android 原生单测因冷缓存 Google Maven 下载耗时较长，按用户要求停止并直接完成正式 Release 构建。
- arm64-v8a APK：31,550,568 bytes，SHA-256 `3c51cc401c3a094dd3b026096b99d9fb254dbb535b2abb7f10795e02a4c81070`；armeabi-v7a APK：31,472,333 bytes，SHA-256 `433ab2f8169460844cfef545e02ff5851f4a89d7788b03251d8bdc1c77f746ef`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.9.15.1>；三个资产均为 uploaded，GitHub digest/大小与本地一致。ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.9.15.1/`，远端 HTTP 200、长度与 `X-Linked-ETag` 均校验通过。
- 对外 Release notes 与版本迭代记录未写 `versionCode`、ABI 数量等发布元数据；该约定已写入发布流程。未连接 Android 真机。

## 2026-09-20 15:22

- 从干净的 `merge/upstream-2.1.4-20260913` 分支执行 `git pull --ff-only`，结果为 Already up to date；抓取并核对 PiliPlus `upstream/main@48f075758`，自上次 2.1.4 边界 `ce17223a8` 后共有 40 个提交。
- 逐提交检查标题、受影响文件和关键 diff，并与 PiliExo 上次同步后的本地改动交叉比对；40 个提交涉及 90 个文件，其中 13 个文件与本地发布后定制重叠。
- 建议优先同步 App 推荐参数/解析、热门 API 请求头和搜索建议 WBI 新接口；其次同步外链选择器/搜索路由、多 P 分享、直播账户、电竞字段、自定义主题色和搜索历史布局。
- media-kit 升级后已被上游部分回退，播放器状态链路又与 PiliExo 的 Media3、洞察、震动和 wakelock 定制重叠，本轮不建议整批合并；Linux/Windows 专属提交不纳入 Android 发布范围。
- 对第一、第二优先级候选做无写入 `git apply --check` 预检：除需要前序上下文的搜索建议提交外，其余主要候选可直接应用；本轮没有合并源码、修改版本号、运行测试或构建 APK。
- 本次只更新 HandShake 审查记录和中文工作进度；工作树因此包含两份文档改动，建议若准备实施同步，先以独立文档提交保存本轮审查结论。

## 2026-09-28 12:19

- 补记上轮收尾：已将 12 个 PiliPlus 提交以本地 cherry-pick 落地，并以 `1aede42d6` 人工适配播放器状态/seek 震动时序；`e7cd043e6` 发布为 `v26.9.20.1`，annotated tag 指向该发布提交。GitHub Release 与 ModelScope `releases/v26.9.20.1/` 三份资产均已上传并校验；arm64-v8a SHA-256 `73ec1fae14718274a5b861762997d40465dc29cfc96995889e3ce53f7d11933f`，armeabi-v7a SHA-256 `9a0506f9ed2f3a4b13362c76666c4662502cb225b24d02a3c8aad38ea06151e1`。发布时 Flutter 全量测试 64/64、Android 原生单测、双 ABI Release 构建及签名/包体检查通过；无真机回归。
- 本次先执行 `git pull --ff-only`，结果 Already up to date，工作树起初干净；`git fetch upstream main` 与 `git ls-remote upstream refs/heads/main` 确认 PiliPlus `main@a30fcc310`（2.1.5），相对上次审查点 `48f075758` 新增 22 个提交。逐项查看提交文件和关键差异，并与当前登录、播放器、搜索、收藏夹、画中画实现对照；GitHub 2.1.5 Release 说明与提交主题相符。
- 候选和暂缓原因已更新于顶部“上游同步状态”。优先处理截图重复点击 `5c4693600`、综合搜索黑名单 `66a1225d3` 和旧版 Android WebView 登录 `6a884d604`；播放通知重构、开发版依赖和 Flutter 升级需要独立兼容性验证。原先选择文本菜单的暂缓理由因 `483a423be` 修复而需要重新评估。
- 本次只更新 `docs/codex/STATUS.md` 与 `version/工作进度.md`，未合并新增上游代码、未改版本、未运行构建或测试。完成记录后这两份文档为未提交改动；分支 `merge/upstream-2.1.4-20260913` 跟踪 origin，源代码仍为 `v26.9.20.1` 发布状态。下一步若用户要求同步，可先实施三项优先候选并做定向验证。

## 2026-09-28 12:57

- 响应用户要求，将审查范围明确扩展为 `48f075758..a30fcc310` 的全部 22 个上游提交，逐项对照后落地 5 个 cherry-pick 与 8 个本地适配，另 9 个按本文件顶部逐项记录为暂不合并。播放通知三笔提交只移植适合本地双播放器的状态、位置、倍速、音频恢复和后台服务生命周期逻辑，不升级开发版音频依赖及 AGP/Kotlin。
- 本版发布提交 `9356ceb222048e98cbe7935552cabc15f4f80b9d` 已推送到 `origin/merge/upstream-2.1.4-20260913`，annotated tag `v26.9.28.1` 已推送且指向该提交；应用版本 `26.9.28+1`、Android `versionCode=24`。GitHub Release <https://github.com/maxzrb/PiliExo/releases/tag/v26.9.28.1> 已公开，三份资产均为 uploaded，远端大小及 digest 与本地一致。
- arm64-v8a APK：31,550,646 bytes，SHA-256 `fe8d94c39ab6c6b13d5be4259ef2c565b7c6569d02f266d937918f1db4bcf6be`；armeabi-v7a APK：31,473,902 bytes，SHA-256 `e03ef02d0ac3b72f0ad5dbd7ebf09555faacef4c970185c303244fddabf92f1d`。产物在 `dist/release/v26.9.28.1/`；两包均为正式 V2 签名，证书与上一版一致，包名/版本/ABI/FFmpeg/R8 映射检查通过。
- Flutter 3.47.4 全量测试 64/64、新增播放状态定向测试 1/1、Android `:app:testDebugUnitTest`、Analyze 无 error/warning、双 ABI Release 构建和 `git diff --check` 均通过。未连接真机；仍需验证播放通知、后台恢复、画中画和旧版 WebView 验证码登录。
- ModelScope `AerithDream/PiliExo` 镜像上传因 `[E3021] User not logged in` 未执行成功，`modelscope whoami` 确认缺少 API token；已向用户请求在本机运行 `modelscope login`，不需发送 token。待登录后上传并校验 `releases/v26.9.28.1/` 三份文件。GitHub Release 已可独立下载，应用更新器有 GitHub 回退路径。

## 2026-09-28 13:35

- 用户确认在 pwsh 完成 ModelScope 登录后，`modelscope whoami` 确认账号 `AerithDream`；本轮开始前 `git pull --ff-only` 为 Already up to date，工作树干净。
- 执行 `modelscope upload AerithDream/PiliExo dist/release/v26.9.28.1 releases/v26.9.28.1 --repo-type dataset`，报告 3 个文件全部 committed、0 failed；两个 APK 经 LFS PUT 上传，校验清单正常提交，未启用删除同步。
- ModelScope 三个 `resolve/master/releases/v26.9.28.1/` 地址均 HEAD HTTP 200；arm64-v8a 的远端长度 `31,550,646`、`X-Linked-ETag=fe8d94c39ab6c6b13d5be4259ef2c565b7c6569d02f266d937918f1db4bcf6be`，armeabi-v7a 的远端长度 `31,473,902`、`X-Linked-ETag=e03ef02d0ac3b72f0ad5dbd7ebf09555faacef4c970185c303244fddabf92f1d`，均与本地大小和 SHA-256 一致；`SHA256SUMS.txt` 远端长度 216 bytes，GET 内容与本地完全一致。
- `v26.9.28.1` 的 GitHub 与 ModelScope 双源发布现已齐全，无需重建或改版本号；剩余风险仍为尚未进行 Android 真机回归。仅更新 HandShake 发布记录和中文进度，不修改发布标签或 APK。

## 2026-09-28 14:59

- 接续已发布分支，`git pull --ff-only` 为 Already up to date，起始工作树干净。用户要求安全升级 Flutter 3.47.5、批量依赖与 `material_ui` 补丁，并复审 `483a423be`/`e49209f82`；明确不自动发布新 Release。
- 从 Flutter 发布清单确认 3.47.5 Windows archive 的 SHA-256 `0ccd71931f49c2fbe394b1eeb6d79af3d624058a043ea0d03d34160581624fb8`，项目内下载校验后解压。SDK 24 个 Android framework 补丁逐项预检并应用；`material_ui 1.4.0` 的九个 Android 补丁逐项应用，其中 `tabs.patch` 采用上游 1.4.0 版本，`scaffold.patch` 为生成代码搬迁做本地适配。旧 3.47.4 SDK 未改动。
- 依赖定向更新为 `material_ui 1.4.0`、`cupertino_ui 1.1.1`、`vector_math 2.4.3`、`file_picker 13.1.0` 及其 Android/Darwin/Linux/Web/接口插件族、`image_picker_ios 0.8.13+8`、`octo_image 2.1.1`。`file_picker_darwin 2.1.2` 不能在本地旧 `file_picker 12.2.0` 约束下孤立升级，因此整体升级并用代码分析、Android 编译确认。
- `483a423be` 经源码对照可修复上轮 `c61777333` 覆盖自定义文本菜单的缺陷；建议未来将前置提交的默认站内搜索菜单部分与本修复成对窄范围移植，不带入其中无关的图片保存路由变更。本轮只复审，没有改变菜单行为；需用户另行决定是否增加默认搜索按钮。
- 验证：新 SDK `flutter --version` 为 3.47.5 / Dart 3.13.4；`verify_flutter.ps1` 通过；全量 `flutter analyze --no-pub --no-fatal-infos` 无 error/warning（55 条 info）；`flutter test --no-pub` 65/65 通过；Android arm64 `flutter build apk --debug --target-platform android-arm64 --no-pub` 成功；新持久路径下 `flutter pub get`、工具链校验、播放状态定向测试 1/1，以及 `:app:testDebugUnitTest --offline -Ptarget-platform=android-arm64` 均通过。`git diff --check` 通过。
- 环境注意：项目绝对路径含空格，`objective_c` 原生 hook 会截断命令，使用 `subst P:` 映射项目目录后验证成功。初次 Gradle 在线构建在 Google Storage 引擎构件下载停滞；通过 `FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn` 重试成功。直接离线单测未指定目标架构时缺少 v7a/x86_64 debug 引擎缓存，指定 arm64 后通过。用户索要的 Flutter 3.47.5 SDK 与三个 engine JAR 的 Google Storage 直链已在对话中提供；本轮不需要用户手动下载。
- SDK、压缩包和 Pub 缓存现在位于被 Git 忽略的项目内 `tools/`，避免 `flutter clean` 删除；`docs/本机发布工具链.md` 与 `docs/发布流程.md` 已更新。构建仅出现既有插件 compileSdk 覆盖及 `flutter_volume_controller` 未来 Built-in Kotlin 兼容提醒。未改应用版本号、未构建正式签名 Release、未做 Android 真机回归。
- 源码与流程提交 `0b0717212 build: upgrade Flutter 3.47.5 and material_ui 1.4.0`；本次 HandShake 记录另行提交。当前分支 `merge/upstream-2.1.4-20260913`，完成记录提交后推送 origin；`v26.9.28.1` 标签和既有产物保持不变。

## 2026-10-06 23:19

- 新环境/跨设备接手：初始本地为 9 月 14 日提交 `381bf87f8`，经 `git pull --ff-only origin merge/upstream-2.1.4-20260913` 同步到 `f79be53d9`。原有未跟踪 `tmp/` 保留。GitHub latest 与手机 dumpsys 版本均为 v26.9.28.2 / code 25，修正旧快照遗漏的发布状态。
- 用户复现 BV1tfei6MEMn 后抓取 `build/diagnostics/hdr-live.log`：`audio/flac` / 2 声道 / sample_rate=0，系统 c2.android.flac.decoder 实际输出 96000 Hz；多次 `InsufficientCapacityException: Buffer too small (32768 < 36693)`，随后 ExoPlayer Unexpected runtime error / IllegalArgumentException，整播放器回退 mpv。堆栈已混淆；sample_rate=0 对最终断言的影响为结合格式和源码作出的判断。
- 新增 `FlacFormatExtractorsFactory.kt`：在 Progressive 音轨的 TrackOutput.format 处读取有效 fLaC/STREAMINFO，恢复采样率和声道数，并按最大压缩帧预留输入缓冲；未知最大帧时按最大未压缩块加帧头计算。保留容器更大的 maxInputSize，非 FLAC、缺失/非法初始化数据不改动。接入 HdrMedia3Plugin 分离音轨，不改变视频 SurfaceView、音质选择或 FFmpeg 回退优先级。
- 官方 Media3 1.11.0 BoxParser.java 已核实 dfLa 初始化数据包含 fLaC + 元数据块头；保存于忽略目录 build/diagnostics。原生 :app:compileReleaseKotlin --offline（排除 Flutter 编译，使用 3.47.4 SDK Gradle 插件与既有 release 引擎缓存）通过，只有既有弃用警告。该验证不等同 Flutter 3.47.5 完整构建。
- 新增 4 项格式回归测试。原工程 debug 测试缺 Flutter debug 引擎缓存，release 单测任务未提供；独立临时 Android 工程复用相同修正源码，将测试运行器改为普通 JUnit（Android stub returnDefaultValues），4/4 通过。临时程序用于同类 96 kHz/24 bit FLAC 对比，APK 已生成但 ADB 安装失败 INSTALL_FAILED_ABORTED: User rejected permissions，未完成真机播放。
- 用户明确“到时候发布再验证”，因此不再构建或尝试安装。当前手机应用未被更新；后续发布需验证原视频 HDR + Hi-Res、HDR + AAC/E-AC-3、倍速/seek、暂停恢复和回退路径，并补跑原工程 Robolectric 测试。
- 环境：当前路径 D:/pyprogram/piliexo 不含空格，无需 subst；本机仅有 D:/tools/flutter-3.47.4/3.47.2，旧设备的项目内 tools/flutter-3.47.5 和 Pub 缓存未带过来。下载 3.47.5 官方镜像清单请求返回 404，未改 SDK 锁定。发现百度网盘生成 .baiduyun.uploading.cfg 混入 Android 构建中间目录导致 AAPT 读错文件；临时验证工程将 build/cache 放到 C:/Users/maxzr/AppData/Local/Temp/piliexo-flac-20261006 后构建成功，发布前建议排除构建缓存同步。
- 上游 fetch 到 `4ed5968f3`（2.1.6）；43 项标题、stat 与关键 diff 审查记录已输出。重点候选共 7 个上游提交；本轮未 cherry-pick、未 commit/push、未更改应用版本。
- Git：3 个原生源码/测试文件及 3 份记录为本轮改动，另有原有 tmp/。日志、临时 APK、验证工程均在忽略目录；实时 ADB 日志采集已停止。建议修复验证后独立提交，再实施上游候选批次。


## 2026-10-06 23:45 全部 41 项合并及发布准备

- 用户已授权合并全部 41 项并发布，且已完成 ModelScope 登录。逐项映射见审查文档新增实际合并表。
- 保留双后端倍速/截图/清屏、混合推荐和评论数刷新；补齐 iOS PiP 状态同步和桌面 PiP 尺寸定义。
- C 盘隔离源码避开百度网盘锁；D 盘旧 cherry-pick 状态将在最终同步时清理，仅撤销本轮未完成暂存变更。
- Flutter 官方 tag 工具链与配套补丁已就绪，原有 SDK 和签名保留；最终测试、APK 校验和上传结果待追加。


## 2026-10-07 00:12 发布完成与真机修复验收

- v26.10.6.1 曾完成发布，用户安装后报告卡在启动 Logo。根因为 Windows 符号链接失败导致 flutter pub get 未完成插件注入；旧 APK 的 DEX 没有 GeneratedPluginRegistrant。此前把“依赖已解析”当作可使用 --no-pub 构建是错误判断。
- 旧版本已设置为预发布并加问题说明，移出正式更新通道；标签和历史资产不重写。
- 在 Windows Android pub get 命令期间关闭桌面目标环境变量，成功生成 29 个原生插件注册项。新增 verify_android_plugins.ps1，预构建元数据脚本与 CI 都强制校验；patch.ps1 遇 pub get 失败立即停止并恢复环境变量。
- 新版本 v26.10.7.1 / versionCode=27 / source=df375e716：双 ABI APK 校验通过，DEX 内注册类存在，正式签名与此前手机包相同（SHA-256 b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51）。adb install -r 成功；手机首页与 AudioService 已正常。
- 原视频 BV1tfei6MEMn 用户确认正常播放、出声。日志显示 Media3 1.11.0，FLAC sample-rate=96000、max-input-size=37941；未见 Buffer too small 或播放异常，已播放超过两分钟。证据在 build/diagnostics/release-v26.10.7.1/。
- 67 项 Flutter 测试再次通过；插件注册缺失、不全、有效三种回归检查通过。完整项目原生 Robolectric 测试受 Debug embedding 离线缓存限制未跑完；4 项独立 FLAC 回归测试已通过且源码一致，不将其宣称为完整原生测试通过。
- GitHub Release latest、标题/标签、三个资产 SHA-256 核验通过。ModelScope 两份 APK 下载 HTTP 200，哈希一致。APK 与 SHA256SUMS 保留于 dist/release/v26.10.7.1/。

```text
f83eae8fd9bff174c4a6ce18a904d002000bbac38e923ac6cd13329ac40a49bb  PiliExo_android_v26.10.7.1_arm64-v8a.apk
6c4f9a658cecea463a4f97084dcc1f7e68bf6d87ecb8ee406636a1e071eb58be  PiliExo_android_v26.10.7.1_armeabi-v7a.apk
```


## 2026-10-07 00:17 输入缓冲依据复核与收尾

- 用户询问 37941 字节是否足够；复核 RFC 9639 §8.2（https://www.rfc-editor.org/rfc/rfc9639.html#section-8.2）和 Media3 1.11.0 MediaCodecAudioRenderer：maxInputSize 直接用于 codec max-input-size。
- 37941 是当前音轨元数据的最大压缩帧大小，并非固定常数。已知最大帧非零时取其与原 format.maxInputSize 较大者；未知时按最大未压缩块加 64 字节估算。其他音轨会独立计算，保留更大的既有值。
- 手机日志的 AidlBufferPool 显示 4 个缓冲共 151764 字节、单缓冲 37941，证实实际配置生效。当前合规音轨无需额外固定扩容；不能以本次短时间实播宣称任何损坏元数据都不会失败。
- 原工程成功执行 Flutter 3.47.6 pub get（命令环境暂时关闭桌面目标），Android 29 个原生插件注册完整，verify_flutter 通过；本机 android/local.properties 已改为持久 C 盘新 SDK。
- 已停止本轮 ADB 连续日志采集。正式 APK 不改动，最新正式 Release 仍为 v26.10.7.1。


## 2026-10-07 12:27 拉取前本地历史记录保留

以下为本地未提交的 2026-09-28 15:36 快照，恢复时保留作历史补记；当前版本、工具链与工作状态以文件顶部为准。

- 更新时间：2026-10-17 22:17 (+08:00)
- 工作分支：`merge/upstream-2.1.4-20260913`（跟踪 `origin/merge/upstream-2.1.4-20260913`）
- 分析基线：`f79be53d9`（`v26.9.28.2` 发布提交）；此前 `0b0717212` 升级工具链与依赖，`ca683a327` 定向移植文本选择菜单。
- 发布状态：`v26.9.28.2` 已发布 GitHub Release 与 ModelScope `AerithDream/PiliExo/releases/v26.9.28.2/` 镜像；两份正式 APK 和校验清单均已上传并核验。应用版本 `26.9.28+2`，Android `versionCode=25`。
- 当前工作：`c61777333` 的默认站内搜索菜单与 `483a423be` 的自定义菜单保留修复已成对定向移植；未带入前置提交中无关的图片保存弹窗路由变化。Flutter 3.47.5、`material_ui 1.4.0` 与相关依赖升级由先前的 `0b0717212` 一并进入新正式版。
- 当前验证：Flutter 3.47.5 全量测试 67/67；应用/测试目录 Analyze 无 error/warning（114 条 info），菜单定向分析通过；双 ABI Release 构建成功，包名、版本、单 ABI、FFmpeg、R8 映射与 V2 正式签名均通过，签名证书与上一版一致。尚未进行 Android 真机回归。
- 目标：PiliExo 仅 Android 在线 UGC/PGC HDR 使用 Media3 原生 SurfaceView；SDR、直播和离线保持 mpv；应用包名独立为 com.maxzrb.piliexo，外观磨砂效果可配置；暂不接入 Android Kyant 液态玻璃。Android `versionCode` 按正式 Release 全局递增，保留 `vYY.M.D.N` 标签格式；开发分支锁定 Flutter 3.47.5，当前正式版本为 `v26.9.28.2`。

## 2026-10-07 12:27 设置页状态栏图标颜色修复

- 起始分支 `merge/upstream-2.1.4-20260913` 位于 `f79be53d9`，仅 STATUS 有未提交改动；首次 `git pull --ff-only` 因远端同时修改该文件中止。定向 stash 后再次 pull 成功，快进到 `1a9b35bad`。恢复 stash 时只在顶部快照冲突，保留远端当前快照，将本地旧快照补入历史，其他本地修订正常恢复；stash 作为备份保留，没有遗留冲突或暂存文件。
- 原因：FrostedSurface 开启磨砂时将 AppBarTheme.backgroundColor 设为透明；AppBar 默认按该颜色 RGB（黑色）计算亮度，导致浅色设置页错误使用白色状态栏图标。
- 修改 `lib/common/widgets/frosted_surface.dart`：按实际不透明磨砂底色计算亮度，并设置透明状态栏及对应 Android/iOS 明暗样式；保留已有主题与 AppBar 的显式覆盖优先级。关闭磨砂时同样适配；设置首页、设置子页面和其他共用顶栏同步受益。
- 验证：现有项目内 Dart 3.13.4 执行 `dart analyze lib/common/widgets/frosted_surface.dart` 得到 No issues found；`dart format --output=none --set-exit-if-changed` 与 `git diff --check` 通过。未新增测试、未运行全量测试或 APK 构建；尚需真机检查浅色/深色及磨砂开关切换。
- 当前设备缺少远端记录的 Flutter 3.47.6 SDK 和 material_ui 1.5.0 缓存，仅保留项目内旧 SDK/依赖；使用 `subst P:` 指向当前工程，使旧 package_config 的项目缓存路径可用。没有修改版本锁定或依赖清单。正式发布仍为 v26.10.7.1，版本号保持不变。
- 收尾：更新 STATUS 与中文工作进度；三份文件为未提交改动，没有 commit/push 或发布操作。下一步使用锁定工具链并在手机上确认显示后提交修复。

## 2026-10-07 13:04 v26.10.7.2 工具链恢复与发布准备

- 用户明确要求查找既有 Flutter 3.47.6 后发布 Release，并选择“本次跳过真机验收，直接发布”；本轮不再以设备连接作为发布阻塞条件。
- 搜索当前电脑 C 盘用户目录、工具目录、项目目录与下载目录，只发现 3.47.2、3.47.4、3.47.5；此前发布设备的 D 盘与 C:/Users/maxzr/AppData/Local/piliexo-tools/flutter-3.47.6 均不在当前设备。已在项目 tools/flutter-3.47.6/flutter 从官方 tag 恢复同一提交 5fc346839b5d0eef006ed8404392afb4dfae428d，engine=692136cb6582dbfc5af3fb33c2515a069f2f66d0，实际版本校验为 Flutter 3.47.6 / Dart 3.13.5。
- 项目内 SDK 应用 25 个 Android framework 补丁；material_ui 1.5.0 缓存应用 9 个补丁并逐项反向检查。初次在父 Git 仓库的缓存子目录应用补丁被跳过，导致编译缺类型；改为在根目录指定 --directory 并以 UTF-8/LF 原始字节传入后已修正，未修改应用业务代码以绕过此问题。
- Pub Git 全量 fetch 曾停滞，改为补齐锁定提交；hive_ce 2.20.1 下载停滞，使用官方镜像补齐同一 archive，SHA-256 与锁文件一致。最终 flutter pub get --offline --enforce-lockfile 成功，pubspec.lock 无改动，29 个 Android 插件注册校验通过。SDK、Pub 缓存、日志均位于 Git 忽略的 tools/，命令使用 P: 映射。
- 验证：修正缓存后 flutter test --no-pub 为 67/67；flutter analyze --no-pub --no-fatal-infos lib test 无 error/warning（114 条 info）；版本与插件校验、git diff --check 通过。Android 引擎缓存正在准备，下一步构建 Release 并检查正式签名、包名、版本、单 ABI、FFmpeg 和 DEX 插件注册。
- 远端最新为 v26.10.7.1；本次正式编号 v26.10.7.2，pubspec=26.10.7+2，Android versionCode=28（上一正式包为 27）。版本迭代记录及发布说明已更新，尚未公开新 Release。

## 2026-10-07 13:24 v26.10.7.2 发布完成

- 发布源码 `88fdff0872ad81f23985c60d73f0883e89d0f9f6`；应用版本 `26.10.7+2`、Android versionCode=28；分支与 annotated tag 已推送，远端 v26.10.7.2 的 peeled tag 指向该源码提交，tag object 为 025c0f6eeefdd0325fb8089382abd2e2d3800494。
- Flutter 3.47.6 工具链校验与 29 个 Android 原生插件注册通过；67 项 Flutter 测试通过；lib/test 静态分析无 error/warning（114 条 info）；assembleRelease 成功，耗时 418 秒。没有为了构建改动版本锁文件或业务依赖。
- arm64-v8a APK 为 31,598,998 bytes，armeabi-v7a APK 为 31,523,517 bytes；包名 com.maxzrb.piliexo、版本 26.10.7 / code 28、单 ABI、libffmpegJNI.so、DEX 插件注册与 R8 FfmpegAudioRenderer 保留均通过。V2 正式签名证书 SHA-256 与上一版一致：b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51。初次校验脚本未适配 build-tools 37 的 V2 Signer 输出标签，修正摘要提取后校验通过，未改签名或重新签包。
- GitHub Release https://github.com/maxzrb/PiliExo/releases/tag/v26.10.7.2 已公开且为 latest；标题/tag 均为 v26.10.7.2，非预发布。先以 draft 上传全部三份资产，再完成镜像与远端哈希校验后公开；GitHub 三份资产均 uploaded，digest/大小与本地一致。Release 正文与 UTF-8 发布说明一致。
- ModelScope AerithDream/PiliExo 的 releases/v26.10.7.2/ 上传 3/3 成功、0 failed、0 deleted；两份 APK HEAD HTTP 200、Content-Length 和 X-Linked-ETag 与本地大小及 SHA-256 一致，SHA256SUMS 的 GET 内容哈希一致。
- 产物保留于 dist/release/v26.10.7.2/；构建/测试/分析/上传日志和验证报告在被忽略的 tools/。当前设备工具链路径已写入文档；SDK 从 Git 安装，tools/flutter-3.47.6/flutter-source-3.47.6.zip 是中断的备用源码下载，不用于恢复或构建。
- 按用户明确选择“本次跳过真机验收，直接发布”，未连接手机、未安装本版；仍需用户安装后确认设置页在浅色/深色和磨砂开关切换下的显示效果。收尾文档独立提交推送，正式标签及 APK 不再改动。

```text
ba3718264ed264f29f1dc8c15068e14e63d7fa758653fd1ca3ad7c1d82a1495d  PiliExo_android_v26.10.7.2_arm64-v8a.apk
be84b8113b0eb8504b204f481bab021ad45a75ef8d0c764f86486469a21982a7  PiliExo_android_v26.10.7.2_armeabi-v7a.apk
```


## 2026-10-08 17:33 README 更新及发布流程校验

- 用户要求此次更新 README，并将 README 更新加入后续发布流程。启动 git pull --ff-only 同步至 7a9c1269f，GitHub latest 已核实为 v26.10.7.2；应用配置 26.10.7+2，Flutter 3.47.6。本轮不构建 APK、不修改发布版本或标签。
- 原 README 仍是 v26.8.30.2 / Flutter 3.47.2；现已更新版本、工具链、发布源码分支、HDR FLAC、磨砂/状态栏、手势反馈、更新、离线合集缓存、文字选择菜单等已发布功能。
- 下方 PiliPlus README 快照对齐已审查提交 4ed5968f3，英文链接改为对应上游绝对地址，明确原项目平台范围。实际合入 41 项的映射不变。
- 新增 lib/scripts/verify_readme.ps1，核对 README 发布版本、Flutter 版本及当前 Release URL；lib/scripts/build.ps1 和 Android CI 都调用它。docs/发布流程.md 加入发布前 README 维护清单与发布后默认分支核对。
- 验证：当前 README 校验通过；旧版 README、旧 Flutter 版本、错误下载地址均正确失败；git diff --check 通过。本轮仅文档与发布脚本修改，不运行 Flutter/Android 构建。
- 默认分支 main 的独立文档提交 a5a6154bc 只改 README，未整合其他应用代码。将它并入发布分支以保留共同历史，再推送两边；发布分支与默认分支 README 内容应完全一致。
- 用户原有未跟踪 tmp/ 保留；本轮没有修改任何签名、SDK 或 APK。

- 2026-10-08 17:36 收尾核验：发布分支 98fdfb047 与 main a5a6154bc 已推送；通过 GitHub Contents API 确认两边 README 与本地提交完全一致。相对链接/截图路径检查、README 校验及 git diff --check 通过。工作区只保留原有 tmp/。


## 2026-10-13 16:33 每周上游审查

- 按用户要求检查值得合并的 PiliPlus 更新。读取上次 STATUS 与 2026-10-06 审查/实际合并映射；发现起始 main 仅含旧源码，先 git pull --ff-only 同步 README，再切换实际发布分支并快进到 d1ac90ca0。起始无已跟踪文件改动；原 tools/ 在发布分支已忽略。
- git fetch upstream --prune 抓取 bd5e04e5d；git ls-remote 核对远端一致，4ed5968f3..bd5e04e5d 共 24 项。逐项检查 diff、依赖关系及本地代码，输出完整报告 docs/PiliPlus上游审查-2026-10-13.md。
- 建议先合三个小修复，再定向移植截图/JNI、文章评论与滚动、mpv 暂停画面及 OGV。显式记录 Surface 参数已撤回、封面 SmartDialog 冲突、文章分享入口取舍、图片库 API 依赖和 buvid 混合推荐冲突。
- git cherry 的 24 项均为 +；七个单提交及文章/OGV/暂停画面三组最终 diff 的 git apply --check 通过。缺前置与本地定制导致的应用失败逐项注明，未将其误判为功能无价值。
- 未合并本轮源码、改版本、运行构建或测试、commit/push 或发布。仅审查报告、STATUS 与 version/工作进度.md 为未提交变更；当前分支仍与 origin 同步，建议实施前独立保存审查记录。


## 2026-10-14 10:33 上游审查复核

- 用户要求重新检查；重新获取远端并确认 upstream/main 仍为 bd5e04e5d，较昨日无新增，发布分支 d1ac90ca0 与 origin 同步。保留昨日三份未提交审查文档，没有 stash 或覆盖本地修改。
- 进一步对照截图/音频/JNI、mpv 初始化、课程侧栏和 OGV 请求；核对上游 PR 3224 以及问题 3238/3239/2685，补充回归原因和 Android 适用范围。
- 补充此前摘要未列出的通知上下集 Future.sync 改动；明确 b2d6a5bef 在本地为无效重复参数修正，不能因“11 项候选”而机械执行 11 次 cherry-pick。
- 三个小修复、文章、OGV、mpv 净变化和音频回调共七组 git apply --check 通过。未改源码/版本、未运行构建/测试或真机验收；收尾仅三份审查文档变更，建议实施前单独提交审查记录。


## 2026-10-14 12:03 安全合并上游 Android 适用项

- 用户明确授权合并全部值得合并的提交，并要求 Android 无关项不再核验。初始只有前两轮三份审查文档改动；先以 e3e9723a7 保存，再建立 codex/backup-before-upstream-20261014 保护 d1ac90ca0，未覆盖用户源码。
- 在现有发布分支逐项完成 21 个上游提交的应用或本地适配；Surface 参数撤回本地原已满足，两个纯平台提交永久排除。完整原提交映射在审查文档；后续审查起点 bd5e04e5d，不重复 cherry-pick 原提交。
- 显式保留 HDR SurfaceView/FLAC/FFmpeg、双后端播放状态、截图守卫、混合推荐、文章分享、移动数据文案和发布规则。我的页冲突按新接口解开，并补齐子控制器关闭；OGV 无数据返回业务错误；buvid 修改后同步全部已加载账户的 gRPC/header 元数据，并确保迁移写入成功后才删除旧值。
- Flutter 3.47.7 官方 tag 和实际 SDK 一致，25 个 framework Android 补丁、Material 1.6.0 九个补丁均应用。新版四份 hosted 包归档逐个对照锁文件 SHA-256，随后 flutter pub get --offline 成功，插件注册 29/29。新增 SDK 在 tools/flutter-3.47.7/reused-sdk，通过 P: 路径执行；旧 SDK/缓存/签名不变。
- 验证：flutter test --no-pub --concurrency=1 全量 72/72；Analyze 无 error/warning（114 info）；verify_flutter、verify_readme、verify_android_plugins 通过。新增五项离线请求回归验证 OGV POST/GET、JSON/csrf、续播/业务错误和 buvid 请求头一致性。
- Debug 首次被 Google Maven DNS 阻塞，构建修复 19b859718 限定 Flutter 组的仓库搜索后重建成功。Android arm64 目标 Debug APK 构建成功；包名 com.maxzrb.piliexo.debug / 26.10.7 / code 28，Flutter 引擎仅 arm64-v8a，FFmpeg JNI 与 DEX 插件注册存在。Debug 依赖包另含 v7a/x86_64 插件库，不将其宣称为 Release 单 ABI 验收。APK 123,917,243 bytes，SHA-256 e78f49b64ad414a93c850c35b1b56354674dbf1374219c7263bb4bb27ac4a9eb。
- 构建仅出现既有插件 compileSdk 覆盖、KGP 和 SDK XML 工具提示；本轮没有新真机连接，未跑独立原生单测或 iOS/桌面回归。当前未进行正式双 ABI Release 构建或发布，APK 仅用于本地编译验证。
- 应用保持 26.10.7+2 / Android versionCode 28，不修改既有 Release/tag，不更新版本迭代记录。已更新 STATUS、中文进度、完整合并/排除映射、工具链与发布流程；git diff --check 通过。源码与记录本地提交，未 push；收尾后工作树干净。


## 2026-10-14 12:10 v26.10.14.1 发布准备

- 用户明确要求发布 Release。远端 latest 为 v26.10.7.2，今日尚无版本，确定 v26.10.14.1；应用 26.10.14+1，Android 全局 versionCode 由 28 增至 29。
- 已准备 README、版本迭代记录、Release notes 和测试构建版本规则。已有正式密钥与上一版 APK 均存在，下一步构建并核验签名一致性。
- 当前 ADB 无设备；按发布流程先完成所有自动验证和待发布资产，真机验收状态在最终发布前明确处理。未公开新 Release。


## 2026-10-14 12:25 v26.10.14.1 双源发布完成

- 用户明确要求发布，并在双 ABI 正式包已完成自动校验后选择“跳过真机验收，直接发布”；该例外只用于本次发布，不能当作以后默认跳过。
- 发布源码 `9362263b273083221a3a31582a6414d76e56f9d8`，应用 26.10.14+1，Android versionCode=29；分支与 annotated tag 已推送，tag object=5aee690f4c543ee41183fd57d5b08ccd417b6d9d，解引用指向上述源码。版本迭代记录和 Release notes 已随源码提交，既有版本历史保留。
- 发布前 Flutter 3.47.7、README、29 个 Android 原生插件注册校验通过；pub get --offline --enforce-lockfile 成功，锁文件不变；Flutter 全量串行测试 72/72，lib/test Analyze 无 error/warning（114 info）。
- 双 ABI Release 构建成功，耗时 278.1 秒；两包均核对 com.maxzrb.piliexo / versionName 26.10.14 / code 29、唯一目标 ABI、FFmpeg JNI、DEX 插件注册和 R8 FfmpegAudioRenderer 保留。两包 V2 正式签名证书 SHA-256 为 b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51，与 v26.10.7.2 完全相同。
- PiliExo_android_v26.10.14.1_arm64-v8a.apk：31,620,633 bytes，SHA-256 `300a3a54a3ef609f92433a0a2b4eda4052eb2d3ab5c3cd834f80a6e17496bd80`。
- PiliExo_android_v26.10.14.1_armeabi-v7a.apk：31,538,346 bytes，SHA-256 `ef900c7afa3194f3f431d186948469a92c1fa9492a7218cdce40d214e20caaf4`。
- SHA256SUMS.txt：218 bytes，SHA-256 `e96e89593768201c0da8b255048714b9c1466d622b613ef66d783289e4a9970f`。
- GitHub Release：<https://github.com/maxzrb/PiliExo/releases/tag/v26.10.14.1>；先草稿上传并核验全部三份资产，随后公开并设为 latest。标题/tag 均为 v26.10.14.1，非预发布；资产 uploaded、size/digest 均与本地一致，Release 正文与 UTF-8 notes 内容一致（GitHub 使用 CRLF）。发布后再次核验 latest 和三份 digest。
- ModelScope AerithDream/PiliExo 的 releases/v26.10.14.1/ 三个文件 committed、0 failed、0 deleted；两个 APK HEAD 200，Content-Length/X-Linked-ETag 与本地一致，SHA256SUMS.txt 的远端内容哈希匹配。
- GitHub 默认分支 main 的 README 已用独立文档提交 ecadf414d 更新；将其合并回发布分支为 3df958bf7，保持共同历史。只有工作树/API 行尾差异导致 README 合并冲突，已验证正文完全一致后保留发布源码的规范化版本；相对发布源码无内容差异，不移动标签或重建包。
- APK 与校验清单保留在 dist/release/v26.10.14.1/；所有日志、校验 JSON 和临时脚本在 tools/，SDK/缓存/签名文件保持忽略。没有设备连接，按用户明确选择未安装或进行新一轮真机交互验收，不把离线请求测试描述成真实 B 站权限验证。
- 收尾：本记录和中文进度单独提交并推送；发布标签固定在源码提交不改写。版本、工具链、README、已合并/永久排除的上游清单和下一轮审查边界 bd5e04e5d 均已持久化。


## 2026-10-14 12:42 发布后清理临时 P 盘

- 用户指出发布后应移除临时盘符。此前漏做了清理，现已将它设为后续发布的必要收尾步骤。
- 确认 P: 为本次创建、映射到 C:/Codex Program/piliexo 的 subst 虚拟盘；在真实路径下为 SDK flutter_tools 和项目执行离线锁定依赖获取，恢复生成 package_config、插件路径和 android/local.properties 的真实 SDK 路径。依赖锁文件和业务源码未改动。
- 已执行 subst P: /d；subst 列表不再包含该映射，P:/ 不存在。移除后，从真实路径执行 flutter --no-version-check --version 成功，版本仍为 Flutter 3.47.7 / Dart 3.13.5。
- 发布流程和本机工具链文档明确：P 盘仅在构建需要时临时创建，结束后恢复本机配置并移除；保留用户原有盘符、项目文件、SDK、缓存、签名与发布产物。未重建或替换 v26.10.14.1 资产。
- 仅更新四份流程/状态文档；不新增测试或运行完整构建。收尾文档提交并推送，正式发布标签保持指向 9362263b2。


## 2026-10-15 20:30 长按倍速卡顿调查与方案

- 用户要求研究老手机长按加速的解决方案，并补充老手机持续卡顿明显、8e 新手机以切换顿挫和不跟手为主；用户认为松手后的追帧可能对应新手机体验。记录为待验证关联，不将两台设备判为同一已证实根因。
- 启动读取 HandShake、STATUS 与本机工具链记录；根目录无 AGENTS.md/INDEX.md，遵守用户给定 UTF-8 文件规则。git pull --ff-only 从 d1ac90ca0 快进至 78d5e8857；既有 tmp/ 未改动。
- ADB 初次启动曾短暂 unauthorized，后续正常授权。设备 NTH-AN00 / HNNTH、SM7325、Android 14，1080x2340、120Hz；现有正式安装包 26.10.14 / code 29，未覆盖安装或修改持久配置。
- 推荐视频《【胡闹战地】最好的老师-10发M417》为1080p60 HEVC，实际 c2.qti.hevc.decoder 硬解。两轮1x/长按3x/恢复采集，第二轮用手机epoch对齐：Done 60.05/84.83/84.93，Rendered 59.88/9.32/9.17，Discarded 0/75.54/75.67 帧每秒。松手后初期仍丢帧，后续确认最终恢复约60帧送显、0丢弃，未量出精确恢复时长。
- 初始化明确 frame-rate=30、format had no operating-rate；核实Android参数定义与FFmpeg解码选项。本机旧构建libmpv含0.41.0-dirty/operating_rate字符串，仍须实验包运行验证传参和效果，不能据此宣称修复。
- 复核锁定依赖：setRate先写Dart state再异步设置mpv；临时长按共用lastPlaybackSpeed；mpv洞察未填真实掉帧、60fps为源帧率；弹幕duration更新不等于清空全部文字缓存。环境帧、隐藏HUD重建和同步FFI是次要待测因素。
- 第一轮SurfaceFlinger名称括号引用错误，失败结果弃用；第二轮修正并取得合成层中位间隔约8.4ms，不能当视频帧率。gfxinfo仅2帧，不能评价Flutter视频；媒体会话buffered position=0不表示mpv缓存为零。
- 新增调查方案：operating_rate → 同步策略 → 状态与音频切换 → 附带降载 → 必要时Media3 SDR，附验收目标。未修改业务代码、未运行Flutter测试或构建，没有优化A/B提升结论。原始证据在忽略的 tools/diagnostics/long-press-20261015/。
- 最后确认应用暂停、speed=1.0。新增方案并更新两份记录，版本不变，未提交或推送。D:/pyprogram/piliexo为本轮目录，历史其他主机/SDK路径不当作当前事实。记录脚本首次因Windows Python缺少tzdata失败，未写入文件；改用明确UTC+8成功，无需安装依赖。

## 2026-10-15 22:19 第一阶段倍速对照与功耗研究

- 新增PlaybackRateCoordinator，基础/临时速度分离、最新请求合并、过时回执与generation隔离；控制器/视图接入暂停、完成、锁定和生命周期恢复。新增PlaybackExperiment及ADB脚本，默认构建不采样、不覆盖速率；两个编译开关后续拆分，方便关闭诊断做功耗对照。
- 本机恢复3.47.7和18个锁定hosted包，offline enforce-lockfile成功，25+9补丁、版本/README/29插件注册通过。0和180两个同签名同版本Release包构建、真机覆盖安装运行；arm64 libmpv/libflutter哈希相同。D盘网盘资源污染通过C盘隔离克隆解决，未关闭同步程序。
- 主对照三组各3轮，另加1次反向0复测。0/display长按Done84.74、送显9.29；0/audio送显9.24；180/display Done180.10、送显179.05，位置推进约3倍、恢复约60。无覆盖松手20秒仍约14.6秒偏差，180组恢复P95约0.44～0.57ms。包含初始seek的三轮pilot不作为主表基线。
- 边界：Codec送显不等于屏幕FPS；video-pts/mistimed不可用；2Hz采样不能证明150ms，FFI查询有开销。早期source事件无hwdec/fps不是软解证据。native仍有no operating-rate日志，不能声称最终参数接收已确认，待补180完整日志/正向确认。
- 核对上游#2411/#2814/#2832/#1320播放、后台和高刷反馈；#2832发帖者iPhone，不混同本机。USB充电时读到最高37.7°C/thermal2，未配对，不能归因或估算省电百分比。保留高刷/画质/弹幕，固定180仅实验；优先研究动态需求、不可见更新/闲置释放和额外GPU工作。核对本项目Media3 1.11.0具备fps×speed及setParameters运行中更新；mpv精确库等价接口未确认。
- 验证：80/80测试，lib/test分析0error/0warning、54info；拆开关后相关3文件analyze无问题、5文件format无变化；Python py_compile/help和git diff --check通过。脚本新增每轮电池/thermal上下文及断连清理，尚未真机跑新版本。
- 当前ADB断连；用户已收到重插/调试提示。最后0诊断包由脚本强停，原包备份完整在 tools/diagnostics/long-press-20261015/phase1/original-v26.10.14.1.apk，尚未恢复。不要记录设备解锁信息。
- 全部本轮变更未提交/未推送，版本/tag未变；建议补测/复核后git add/commit。不要加入tmp/、原始设备数据、签名配置或个人信息。

## 2026-10-15 23:25 设备重连、有效补测与恢复原包

- 手机ADB重新授权后恢复连接。补采180包CCodec/CCodecConfig DEBUG日志，仍有no operating-rate，原生最终接收机制没有得到证实。
- 第一次补测未产生任何加速手势且始终1倍速，明确排除；脚本新增手势/目标倍速校验与无效轮次标记/停止。按用户授权从观看记录进入原视频，支持--attach单轮接入，使用800,450坐标捕获完整3→1事件。
- 新有效补测起点约140秒，单列不并入60秒主表：Done179.79/Rendered177.79，位置2.996倍、avsync P95 10.718ms；恢复Rendered60、位置0.99996倍、avsync P95 0.340ms。温度36.9→37.3°C、thermal1→1、USB充电，不作为功耗结论。
- validation-audit.json回查既有主对照9轮、反向1轮和新补测1轮全部通过；第一次补测1轮无效。新脚本上下文采集/attach/校验已真机运行，py_compile/help通过；后续--attach只支持1轮以免停止后无法自动重新进入。
- 新出现第二台ADB设备，所有后续操作显式指定老机序列号，未操作其他设备。自动审批拒绝直接ADB打开视频链接且未给出详细原因；后续在用户明确授权下从手机UI观看记录进入，未重试被拒的启动命令。
- 已adb install -r恢复原备份，安装Success；从设备重新拉取base.apk SHA256=300a3a54a3ef609f92433a0a2b4eda4052eb2d3ab5c3cd834f80a6e17496bd80，与备份相同。包信息code29/name26.10.14；pidof无进程，手机息屏，数据保留。
- 两份报告/工具说明与状态更新；无新构建/发布/版本变更/提交推送。后续继续原生参数机制、动态需求、关闭诊断的功耗与实际呈现测量；8e待其自身实测。

## 2026-10-16 20:56 默认性能候选、HUD掉帧链路与功耗边界

- 用户要求继续性能优化，并强调隐藏HUD仍能提示新掉帧及PiliPlus相对官方约高0.5W的整体功耗。按既有授权继续实现，不重复征求方案确认。沿用HandShake，本次工作目录仍D:/pyprogram/piliexo，C盘隔离构建避免同步污染。
- 新增DecoderOperatingRate：解析十进制/有理数源帧率；Android硬解点播按fps×max(基础、长按)规划；将frameRate从源模型传入。默认开关-1为自动规划，0为关闭覆盖对照，正数为强制；文件局部选项在open前设置，未知/直播/音频/软解不覆盖。尚未实现运行中每次手势动态降速，不声称固定高需求无功耗代价。
- HUD隐藏只跳过setState，新掉帧/首次测量仍检测。补齐原mpv适配层缺失的真实掉帧，新增独立libmpv客户端订阅两种掉帧和缓存窗口，复用1Hz非阻塞读取，getter只读缓存；不可用显示暂不可用。暂停停采样、切源与主播放器销毁前释放客户端，普通seek不释放。缓存窗口本素材无有效码率时保留标称回退。
- 精确库mpv v0.41.0-dirty/FFmpeg n9.0.1及FFmpeg传参源码已核对。native日志仍不能证明厂商最终接收operating-rate，不扩大机制结论。默认自动规划完整诊断轮valid=true：正常60、长按177.26、恢复60/s，位置2.993倍、恢复avsync P95 0.555ms。切速瞬态仍有计数突增，已在报告披露；Codec送显不等于屏幕FPS，150ms呈现目标未验证。
- HUD真机截图证明隐藏→新掉帧76提示→再次淡出；日常包拖动07:24→01:03后长按仍显示新掉帧98，退出重进正常。未以降低画质/源视频帧率/屏幕刷新率/关弹幕获取改善。
- 最终关闭2Hz诊断和原生日志的arm64 Release构建成功，93/93测试通过，Analyze 0error/0warning、58info；Python编译与git diff --check通过。D盘首次全测编译停滞后中止；C盘首次因缺tools临时目录发生2个setup/teardown错误，创建目录后完整93项通过；最终源码再次93项通过。恢复真实路径工具链，无新依赖。
- 日常APK tools/diagnostics/long-press-20261015/phase2/PiliExo-performance-arm64-20261016.apk，31619315字节，SHA256=b3bc15204f5961e3c52b985545d3c59b18b4202c5b1fbb12ab8e8bd49dc635db；com.maxzrb.piliexo、code29/name26.10.14、唯一arm64-v8a，证书b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51与原包一致。install-r成功，回拉base.apk同哈希。原备份保留，当前不再恢复原包；应用停止/手机息屏。
- 关闭诊断实际日志0条PILI_PLAYBACK，production-resource-valid完整外部复测：正常59.996、长按177.929、恢复60.011/s；CPU单核等效104.5/210.4/110.3%。原包两段120.3/144.5%、长按送显9.25/s；恢复段因同步目录文件锁中断不纳入，其他超时或缺summary任务排除。位置不同/无ABBA，不算CPU改善百分比，不换算W。后续测量先写C盘再归档。
- 官方tv.danmaku.bili未安装，电流sysfs无权限、powerstats/batteryproperties没有可用能耗；USB充电电量不能测W。将整体输出合成、弹幕、环境帧66ms复制、后台和Media3 SDR对照列为后续归因。环境帧是PiliExo新增，不能归为PiliPlus共有成本。约0.5W未证实也未宣称消除。
- 20:40左右自动审批拦截含解锁/导航的批量ADB命令，仅blocked by policy。已向用户解释并请求手工播放；用户明确回复已播放并批准ADB后，后续操作在新授权下执行。没有重复尝试此前被拒的直接URL启动。全程显式指定老机，不保存解锁信息。
- 报告 docs/播放器性能优化与功耗复测-2026-10-16.md、tool/README及前阶段报告入口已更新；版本/release/tag不变，全部改动未提交/未推送。建议审阅后git add/commit，勿加入tmp/、签名、个人数据与忽略的设备日志。


## 2026-10-16 22:58 播放与界面功耗归因、采集纠正与设备恢复

- 用户继续授权功耗研究，补充界面功耗范围。延续HandShake和明确实验方向；AGENTS.md/INDEX.md不存在，遵循用户贴入的UTF-8/中文注释要求。此前pull --ff-only已同步78d5e8857；保留上阶段未提交改动和tmp/，没有提交推送或修改版本/release/tag。
- PlaybackPowerProbe默认关闭；mpv环境帧ABBA与关闭环境帧后的同步ABBA，每窗seek60秒并预热至实际68.000～68.500秒再测20秒。Media3 SDR仅研究同一主视频/音轨，无画质编码备选，非正式通用SDR路径。mpv8窗、Media34窗有效，1080p60、1倍、无缓冲、约60/s送显，视频Discarded及已提供掉帧稳态增量0。送显不等于屏幕真实FPS。
- mpv环境开/关CPU111.3743/106.2176%、栅格55.5380/51.2299%，差约5.16个百分点；环境帧为PiliExo新增，不能直接解释PiliPlus共有反馈。display-resample/audio CPU105.9159/105.8908%，不改默认同步。Media3环境开A两窗98.28/111.98波动大，关104.84%接近mpv106.22%，没有明确总CPU/功率优势，不切默认后端。
- 重要纠正：旧采集器混合同PID的AAC音频Rendered0与HEVC视频Rendered60，误报30/s。已向用户撤回并道歉；按精确视频解码器名与PID过滤，支持--video-decoder。用未改原始日志复算media3-corrected/summary.json valid=true，HEVC59.97～60.03/s、Discarded0。旧media3-rejected-30fps仅错误审计，纠正汇总含原始日志SHA256，不能再作为低FPS证据。初次Media3因缓冲瞬间isPlaying=false和线程退出竞态中止，已修正playWhenReady等待与部分stat；初次mpv固定墙钟预热pilot单列。
- UiPowerProbe与main/view显式入口PILI_UI_POWER_PROBE默认false，普通包不注册回调。推荐列表100↔550逻辑像素700ms单程+150ms间隔，10往返；静置/滚动分别磨砂开/关ABBA4窗20秒，起止100，fixed-path-abba共8窗valid=true。切页/后台取消，finally恢复内存磨砂和列表位置，不写持久偏好；不是实际触摸全场景验收。
- 界面静置开/关CPU0.1767/0.0570%，均0个Flutter帧、栅格0；独立日常亮屏30秒CPU0.0333%。只覆盖已加载推荐页，不外推其他页/动图/加载异常/整机显示功耗。固定滚动开/关CPU78.3545/72.7725%、栅格60.5568/53.2841%；同10往返，帧1697/1699与1700/1700。raster P95开7.701/7.863ms、关7.117/7.201ms；超8.333ms约2.68%与0.94%，不等价系统最终掉帧。未限帧或少移动。
- 新增ui_power_probe.py和ui_power_experiment.py，采集CPU/线程、显示/锁屏/前台、日志与截图。两次自动息屏初样排除；手势pilot因导航隐藏位置漂移与14/15次不齐，另一次误进视频采集主动中止，不入严格对照。analysis-selection.json记录选择原因；普通工具valid仅表示系统状态检查通过，页面与匹配仍需截图审核。
- 界面120Hz、自动亮度0.035134055，温度37.6→38.2°C、thermal1→1、USB；播放轮亮度0.21441004/120Hz。不能跨亮度比较功率。源码默认DisplayMode.auto，未发现默认强制120Hz。官方B站未安装、真实电流/能耗仍不可用，0.5W未验证，CPU不可换W。
- 官方文档支持继续研究模糊区域/非重叠分组、不可见Ticker/轮询及平台视图合成，但未证明本机全部原因。当前FrostedSurface已有裁剪。HCPP需API34+Impeller Vulkan且实验性；本项目仍关闭Impeller，不盲开，不把Surface必然省电当结论。保留视觉优化尚未落默认，不全局降帧/关弹幕/永久关磨砂。
- C盘隔离UI研究arm64 Release构建成功，签名与原包一致。新增研究入口后完整Flutter93/93，Analyze0error/0warning/58info；Python11项回归、py_compile、git diff --check通过。原始数据/APK在忽略目录tools/diagnostics/power-20261016/，UI数据在其ui/；临时先写C盘避免D同步锁。记录时间最初遇本机Python缺tzdata，改为显式UTC+08，不新增依赖。
- 已再次install-r恢复日常候选，回拉base.apk SHA256=b3bc15204f5961e3c52b985545d3c59b18b4202c5b1fbb12ab8e8bd49dc635db。磨砂原开启/标准，研究start originalFrosted=true且覆盖仅内存；临时屏幕超时600000ms已恢复读回120000ms。pidof无进程、屏幕OFF，不留研究包、不恢复旧正式包覆盖候选，不存解锁信息。
- 报告/README/STATUS与中文进度更新。待办：保留视觉的实际默认优化、不可见缓存页/动图/加载异常、暂停返回与后台/锁屏矩阵、真实W与官方同条件对照、8e及运行中解码动态需求。审阅后建议git add/commit，勿加入tmp/、个人截图/日志、APK与签名。
- 收尾补充：.gitignore既有test*规则会忽略tool下Python回归文件，已只为本轮三个测试源码增加例外，确保随代码审阅而不遗漏；未扩大其他忽略目录范围。


## 2026-10-16 23:59 环境光优化原型已构建，按用户要求稍后真机测试

- 用户“可以”授权按环境光→磨砂顺序实施。已pull --ff-only无新增，沿用HandShake和原未提交工作。随后用户“我在打电动，等会测”，已停止真机实验/后续构建，不自动继续，不创建定时任务。
- 新增models/ambient_frame.dart：环境光策略/纹理元数据、RGBA消息严格尺寸/行跨度校验与ImageDescriptor.raw解码释放。mpv原型复用现有textureId及布局/镜像/比例，不创建解码器，纹理有效时不启动66ms截图循环，监听纹理尺寸/ID和布局变化，切源/隐藏/生命周期清理。GPU路径仍需显式PILI_AMBIENT_GPU_TEXTURE=true，默认false。
- Media3原型保留PixelCopy/SurfaceView，增加format=rgba8888原始像素返回；getPixels明确ARGB整数字段转为预乘RGBA，避免Bitmap原生内存字节序假设，减少PNG编解码。旧PNG接口保留作对照/回退。AmbientFramePolicy.optimized当前源码默认true，Media3新路径尚待真机验证，不能据此发布日常包。
- 更新VideoStatusBarAmbient、pl_player/controller/view、pages/video/view与Media3桥接；纹理元数据按值去重，不按视频帧执行Dart重建。Framebuffer/Texture/HDR真实色彩、不同比例/镜像/暂停/全屏/切源需要真机验收，没有宣称功耗收益或默认启用GPU。
- PlaybackPowerProbe增加PILI_POWER_COMPARE_AMBIENT：四窗ABBA均开启效果，A原取图/B优化，mpv为GPU、Media3为RGBA，记录持续textureId。采集器支持阶段截图与GPU无截图/持续有效纹理校验，避免环境图没画出来被误算成省电。Python目标回归15项通过。
- 新增ambient_frame_test.dart，RGBA红绿顺序、行跨度、非法数据与纹理布局4项通过。第一次行跨度测试把原始读回误当紧密排列，改为核对两行实际像素后通过；不是修改实现绕过颜色错误。目标静态分析无error/warning，发现新增info后清理；完整测试/最终全量Analyze尚未在此次原型后执行，旧93项不能当成新源码最终验证。
- C盘隔离arm64 Release研究构建在用户暂停附近完成，264s成功；未安装、未启动对照。APK保存在C:/Users/maxzr/AppData/Local/piliexo-power-optimization-20261016/ambient-compare-prototype-arm64.apk，SHA256=d96d5aaf4a1992338ff79b6f91037b8e0bbab51d255db526c668b9a03c9a8709。编译开关PILI_POWER_PROBE=true、PILI_POWER_COMPARE_AMBIENT=true、PILI_AMBIENT_GPU_TEXTURE=true。这是研究包，不能留作日常包。不要误用先前UI实验的旧APK。
- 用户暂停后已恢复screen_off_timeout=120000并读回，force-stop应用、屏幕关闭。手机自始至终仍为b3bc1520日常性能候选，没有安装新原型；Java构建客户端已结束，仅空闲编译守护进程可能保留，不杀其他任务进程。临时恢复清单在C:/Users/maxzr/AppData/Local/piliexo-power-optimization-20261016/device-restore.json，不存解锁信息。
- 待用户继续：先运行mpv同片段4窗ABBA并核对环境背景、视频60/s、掉帧/音画同步、CPU与视觉；GPU若更贵不启用。然后Media3 PNG/RGBA同条件和HDR正确性；通过才构建关闭研究的日常候选。之后实施磨砂静态底色/滤镜复用，不能先关效果、降帧或把CPU换算W。0.5W来源仍未证实，8e与更多内容未验收。
- 本轮代码/文档未提交推送，正式版本/release/tag未改。此次收尾只保存成果和状态，未继续跑高负载测试；建议恢复后审阅阶段改动再提交。

## 2026-10-17 12:19（恢复环境光/磨砂优化，进行中）

- 已完成mpv纹理和Media3 RGBA各4窗对照；均保留效果、同素材约68秒起点。mpv视频60送显/秒、无新增可见掉帧，但总CPU/栅格工作方向不同；GPU纹理和RGBA默认false，不能声称省电。
- 首页跳过纯色滤镜两轮valid=true、结果方向相反；第一轮CPU78.475→79.298，复核78.176→75.677。不将第一轮失败数据删除。现增加RepaintBoundary缓存独立测试，不混合两实现。
- 第二原型3项目标像素/动态背景测试通过；此前完整100/100，Analyze 0error/0warning58info，Python增加GPU未知/加权比例回归后17/17。第二原型完整Flutter+Analyze正在session45346；UI设备采集session22538。
- C盘root=C:/Users/maxzr/AppData/Local/piliexo-power-optimization-20261017，隔离构建=C:/Users/maxzr/AppData/Local/piliexo-experiment-20261015。ui-boundary-prototype-arm64.apk已安装；daily-v1-not-installed.apk虽构建成功，但只跳过滤镜不稳定，未安装，不应误当已验收日常包。
- GPU gpubusy可读、频率节点拒绝；可选--gpu-busy仅整机滚动采样比例，非瓦数；原始数据/源码说明入报告。手机超时临时1800000，原值120000必须恢复。无提交、推送或版本更改。

## 2026-10-17 12:38（本轮功耗优化完成、日常候选已恢复）

- 最终实现：首页三个确认纯色背景的顶栏仅省去重复BackdropFilter并用RepaintBoundary缓存，底栏/动态背景仍磨砂。只跳过滤镜原型两轮方向不稳；增加缓存后两轮GPU采样均A约64→B约34→A约64，CPU基本持平，栅格超预算3.148→2.737%、复核3.974→2.971%。不是整机功率下降47%，频率节点拒绝。
- mpv GPU补测4窗valid，CPU111.196→108.156%，整机GPU采样40.479→43.350%；PILI_AMBIENT_GPU_TEXTURE默认false。Media3 RGBA四窗未见稳定收益且首末UI工作漂移，PILI_AMBIENT_RAW_RGBA默认false。既有倍速/隐藏HUD新掉帧提示逻辑保留。
- 最终完整100/100 Flutter测试，Analyze 0error/0warning58info（info使退出码1），Python17/17、py_compile、diff --check通过。lib/test/Kotlin与隔离构建源一致，manifest保留哈希；未新增依赖或更改发布版本。
- 已安装日常APK tools/diagnostics/power-optimization-20261017/PiliExo-power-optimization-arm64-20261017.apk，31621069字节，com.maxzrb.piliexo/code29/26.10.14/arm64，V2证书b96dcddf不变；SHA256 be24783463b2d8869a90e71771e8d66c39dd7f161c5c94fd7702e477e13d6481，回拉base一致。
- 日常功能复核正常/3倍速/恢复Codec送显60.000/178.775/60.029，discarded0/1.250/0；HUD记录2掉帧，仍存在长按瞬态丢帧，不能称零掉帧或测得精确恢复时延。暂停图标/静止像素、横屏2340×1080、返回竖屏、恢复、拖动进度、退出重进/环境光均复核。早期点击失败图保留，以functional-summary.json最终证据清单为准。
- 全部89份数据归档到ignored tools/diagnostics/power-optimization-20261017并逐文件验哈希；日常研究事件为空。手机应用停止、PID空，超时已恢复并读回120000ms，Dozing息屏。没有留下研究包；原b3bc1520仍可回退。
- 未验证：真实W、官方客户端差值、8e时延、HDR RGBA兼容。后续优先真实能耗/显示/VPU动态预留与其他动态界面，不能靠降全局帧率解决。Git仍在merge/upstream-2.1.4-20260913@78d5e8857，代码/工具/报告/进度未提交推送，保留tmp/，正式release/tag不变。

## 2026-10-17 17:44（正常播放硬解预留对照完成）

- pull --ff-only仍78d5e8857、分支与origin同步，保留全部既有脏改动/tmp，无提交推送或发布。
- 新增PILI_POWER_COMPARE_OPERATING_RATE（默认false，必须与POWER_PROBE组合且不混环境光对照）。同一进程180/60/60/180每窗前重建轨道，seek60预热68后20秒，普通1倍速；不是手势无缝调节。每窗验视频组件原生algo.rate最后配置，PID/TID/组件隔离，不能只信Dart回读或误采AAC。
- 两轮4窗valid=true：应用CPU112.177→116.559、112.466→114.768（180→60），GPU40.833→40.034、39.110→40.468，方向不一；首轮60第三窗输出掉帧3/Codecdiscarded0.167，复核0。未改日常预留或帧率，不认定180整机必然更省电，VPU功率不可测。
- 复核display快照四窗120.00001Hz/模式2、亮度0.21450275、前台解锁亮屏一致；热1→1、37.9→38.6℃。首轮热0→1、35.3→36.9℃且UI帧1660/1763/2011/1775不齐，不能把全部CPU差归于VPU。复核栅格54.880→54.924近持平，MediaCodec_loop7.629→8.783、HwBinder5.661→6.309，需调度追踪而非断言轮询。
- 已核对mpv v0.41.0源码：vd-lavc-o配置UPDATE_VD会触发视频链重建/seek，不能充当MediaCodec.setParameters接口；native trace跨参数窗出现多次初始化。在线人数轮询退后台/离路由已有停止路径，暂未发现漏跑，其他缓存动图/Ticker尚未真机覆盖。
- 最终100/100 Flutter，Analyze 0error/0warning59info（退出1），Python19/19、py_compile、diff --check通过。原型实际源码保留playback_power_probe.prototype.dart；之后追加取消间隙保护，仅代码/静态验证，未主动切源取消真机实验。没有新的日常实现/包版本改动。
- 归档tools/diagnostics/decoder-power-20261017含两轮原始日志、原生配置证据、每窗显示快照、APK和构建/验证日志；C盘原始root=C:/Users/maxzr/AppData/Local/piliexo-decoder-power-20261017，隔离构建仍C:/Users/maxzr/AppData/Local/piliexo-experiment-20261015。
- 已install-r恢复上一轮日常be24783463b2d8869a90e71771e8d66c39dd7f161c5c94fd7702e477e13d6481，回拉base一致；screen_off_timeout恢复120000，PID空，Dozing息屏，没有留下研究包。正式release/tag/版本不变，研究资料ignored，改动未提交推送。


## 2026-10-17 18:16（视频合成与解码调度补测）

- 日常be247834与Media3 traceOnly原型同段1080p60 HEVC，texture-A1/surface-B2/B3/texture-A4，22秒追踪去首尾1秒。四窗120.00001Hz/亮度0.21420749、ON解锁前台，USB温度38.0→39.6℃，不是精确68秒对齐，也不是瓦数测量。
- SF原文/FrameTimeline证据：mpv Flutter最终层DEVICE、usesClientComposition=false；Media3再有独立1920×1080/60Hz视频DEVICE层。mpv Thread-5约60次EGL提交/秒后Flutter再合成；传统HC将Flutter raster并到主线程，双全屏ImageReader合计约148次EGL提交/秒，不是148FPS。A应用CPU106.847/B111.135，SF59.832/59.128，HWC29.372/26.831，media.hwcodec20.528/19.844，整机GPU采样41.635/44.029，未见整体收益，不改日常后端。
- 四窗无ftrace/buffer data_loss；B2/B3有192/185个trace_sorter_negative_timestamp_dropped，未归因，不称零诊断或据此比较细微jank。FrameTimeline覆盖不同，mpv无应用条目不能当零丢帧。保留失败/暂停/64MiB覆盖样本并manifest明确排除。
- 非紧凑30秒自动长按4秒捕获wakers，PID8021/视频TID8456，Thread-6主要唤醒源，另CodecLooper/Thread-5/HwBinder与media.hwcodec回调；精确调用栈未有，不能断言忙轮询。正常/长按/松手/恢复Runnable P95约0.355/0.146/0.345/0.359ms，调入578.7/1908.1/856.5/575.2次每秒，无长期调度饥饿证据。释放首个约1秒输出49/丢弃74.9，之后约60/0；不是屏幕实际FPS或精确75帧可见丢失。android.log标记缺失，用REALTIME快照对齐独立logcat。
- 新tool/composition_trace.py（默认只读，可显式一次长按）、PILI_POWER_TRACE_ONLY（默认false，不挂ABBA/采样）。官方Flutter与本机SDK支持候选HCPP，但API34+Impeller/Vulkan，当前manifest禁用Impeller，需独立原型与HDR/画面/生命周期回归。没有改日常FPS/预留/HUD检测。
- 100/100 Flutter、19/19 Python；研究文件定向Analyze 0error/0warning1info，py_compile/diff --check通过。研究APK SHA256 7504c831413eb5523efd030c3741ec06a726b46538b6af9567a625d126de49b4，238份数据逐文件验哈希归档ignored tools/diagnostics/composition-20261017；原始C:/Users/maxzr/AppData/Local/piliexo-composition-20261017，官方trace_processor v57.2哈希已核验。
- 日常APK已恢复be24783463b2d8869a90e71771e8d66c39dd7f161c5c94fd7702e477e13d6481，回拉一致，screen_off_timeout120000，PID空，Dozing息屏。未提交推送、未改版本/正式release/tag；相对官方0.5W、VPU功率和8e精确时延未验证。


## 2026-10-17 22:17（用户暂停功耗研究，转倍速修复与上游发布）

- 用户明确暂停功耗研究，继续mpv兜底；随后授权安全合并PiliPlus近期值得合并提交，预备包经ADB验收后发布Release。不再启动GPU/HCPP/瓦数研究；保留默认关闭研究代码和历史证据。
- 新修复：倍速请求在media-kit操作锁取得后检查revision/generation/后端身份，等待seek/open期间已松手的旧加速不再下发；setRate(synchronized:false)只在已持同一操作锁内调用，互斥仍保持。补3项竞态测试。
- 发现Flutter已识别长按收到PointerCancel不保证触发onLongPressCancel/End，MouseInteractiveViewer透传原始取消，播放视图销毁也结束临时加速。新增实际触摸取消Widget回归，通过。
- 初次103/103全量Flutter通过；新增取消Widget定向1/1通过；定向Analyze无error/warning（4个旧info+已消除1个新cascade提示）。Python21/21通过，采集器修正按应用PID/视频组件隔离，避免混AAC。
- diagnostic-arm64已安装完成竖屏一轮10秒长按/20秒恢复：位置3.000倍，HEVC Rendered178.657/Discarded1.286，恢复60.053/0，恢复avsync P95 0.234ms；稳态边界不等于150ms呈现验收。取消修复发生在该包构建后，须进入后续预备包复测。
- ADB仍AEFUUT1715006716，原息屏120000暂改600000，诊断轮结束应用停止，最终必须安装无诊断预备/正式包并恢复息屏。数据C:/Users/maxzr/AppData/Local/piliexo-rate-fix-20261017。
- 已fetch上游main=88eca305d，bd5e04e5d之后20提交，接下来逐项审查/映射，不覆盖本地HDR/FLAC/磨砂/混合推荐/倍速修复。正式版本尚未递增。

## 2026-10-17 23:02 — 预备包与上游真机验收

- 倍速修复eb94aecaa、诊断隔离0543e6f5a；20项上游审查后12项合入，兼容收尾e2f9ebcd8。112/112 Flutter与21/21 Python通过；Analyze 0 error/0 warning、60 info。
- 预备包无研究开关，正常60.0、长按稳定175.775/秒，松手12秒窗口（去前2秒）60.01/秒、丢弃0；快速长按恢复60.6/秒、取消恢复60.75/秒，均丢弃0。Codec输出不等于物理屏幕帧率，加速/切速瞬间仍有丢弃，8e未验证。
- 真机覆盖安装、设置/取消对话框、基础1.5倍恢复、横竖屏/暂停恢复/seek/前后台、评论、4K Dolby Vision/BT.2020 HLG及FLAC 96000Hz、切1080P SDR/mpv通过。未发现本应用致命异常或FLAC缓冲错误；功耗0.5W问题不作已解决声明。
- 准备正式v26.10.17.1、应用26.10.17+1/code30；远端当天标签为空。正式双ABI构建和安装复核后才发布。原生FLAC测试依赖网络慢，用官方SHA1校验本地缓存，正在重跑。

## 2026-10-17 23:15 — v26.10.17.1 正式发布与双ABI真机验收

- 正式源码034fbe5c9，tag v26.10.17.1，code30；GitHub公开/latest，ModelScope两APK与校验和全部回读核验。README main独立提交8071d01f0，发布分支合入历史09d9c9589。
- 最终112项Flutter通过；C盘新工作树初次缺ignored tools目录导致setUp失败，补目录后全量重跑通过；无应用源码变更。原生FLAC4项通过，Robolectric大JAR网络受阻，官方SHA1校验后用仅单测的本地init脚本补依赖；正式构建不加载该脚本。
- 双ABI包原签名、版本、唯一ABI、插件/FFmpeg/DEX/R8、构建元数据commit全部通过；最终两包分别覆盖安装、首页/播放/长按恢复与回拉哈希通过，恢复60.075(v7)/60.175(arm64)，4个稳态样本均丢弃0。首次v7系统兼容提示已记录，确认后运行通过；arm64无提示，最终留arm64。
- arm64 SHA256：72fa7913d259c196717ec14577eb97cf1a4155dfac5689db7186de09ac6447e7（31639092字节）；v7：ca8e1d11630eb5a6ac6b04401e977213a8d5a760d822684e8dd8ac7c159b84f6（31565796字节）；SHA256SUMS：59219ce1f04bedd287dcd6572dde8bb69aaa043665b13fa0f1e716168aa2fa8f。
- 镜像新提交刚上传后短暂404，两次重试后3文件均回读通过，再公开GitHub草稿；未覆盖旧版、未跳过校验。
- 备用机恢复120000ms、测试进程停止并息屏。正式包dist持久保留；临时构建树归档前保存原生JUnit、mapping、元数据和门禁到ignored诊断目录。功耗研究保持暂停；8e/真实屏幕帧间隔和0.5W差未验证。

### 2026-10-17 23:16 — 收尾确认

- 受管release-20261017工作树已由Codex归档，list_artifacts返回archived_worktree。正式资产、构建metadata、原生JUnit、mapping与诊断证据已提前保存。GitHub API再次确认公开/latest、3资产digest正确，contents API验证main README与当前内容一致；raw站点一次502改用同源API复核通过。发布标签仍指向034fbe5c9，后续仅文档历史与记录。

## 2026-10-17 23:57 — 8e 切速过渡重新验收

- ADB仅MEP-AN00，MEP-AN00/SM8750/Android17/1264×2736，正式v26.10.17.1/code30、arm64，备份SHA与发布72fa7913一致。不沿用旧备用机解锁信息。
- 正式包M417复现：正常60/s，启动窗口约39.8/s，稳定3倍180/s；松手首窗Discarded62.7/s，之后恢复60/s。上一版稳态恢复不能覆盖启动/结束瞬态。
- 第一轮诊断三AO均真实切换；用户原ao列表audiotrack,opensles,aaudio。AudioTrack200ms松手新增71/72个输出掉帧，解码器掉帧0；OpenSL ES200ms69/70；AAudio200ms53/53，AAudio50ms40/40。音频PTS切速时反向跳变约0.7–1.27秒；不能归因于解码吞吐不足。
- 发现video-pts在本机mpv v0.41.0-dirty不可用，下一轮改采支持的time-pos，不能伪造物理视频PTS。20ms debugPrint高频超出限流，日志输出延后并导致首轮尾部未收全；保留已完整窗口，下一轮debugPrintSynchronously+40ms并按事件内时间计算。
- 三链路驱动缓冲对照诊断构建中，研究开关默认false、不改用户持久设置。受管工作树C:/Users/maxzr/.codex/worktrees/8e-transition-20261017/piliexo，证据C:/Users/maxzr/AppData/Local/piliexo-8e-transition-20261017。此前归档树restore提示snapshot missing，改建新受管树。USB安装需荣耀两级确认及用户指纹，不能把命令超时视为安装成功；安装后回拉哈希确认。


## 2026-10-18 00:36 8e 音频过渡与音调约束

- 用户澄清：允许不计入洞察的对象是切入/退出倍速的掉帧，不是稳定倍速抽帧；实际过渡卡顿必须消除，倍速不变小孩音。已撤销相反解释；原始计数保留，HUD规则当前未改。
- 三条AO对照、滤镜/采样率/PCM16对照、autosync对照完成。OpenSL ES驱动+通用20ms改善最明显；AudioTrack仍未修复。录屏确认AudioTrack切入约350～371ms停画，OpenSL20未见同级别停画，但录屏时仍有一次3帧退出丢弃，不能宣称完全解决。详见docs/8e倍速过渡音频对照-2026-10-18.md。
- MpvAudioOptions落地：按用户首选AO初始化低缓冲，不重排AO；音调校正yes，未采用常驻滤镜、PCM16或强制48k。116/116 Flutter测试通过，Analyze和无诊断候选构建待完成。
- 手机原设置：音频audiotrack,opensles,aaudio / autosync30 / screen_off_timeout60000。autosync已恢复30；诊断40ms包已force-stop、自建JSON已删除，现超时仍600000。候选需OS指纹安装；最终必须无高频诊断采样并恢复超时。
- 原始证据C:/Users/maxzr/AppData/Local/piliexo-8e-transition-20261017；构建树C:/Users/maxzr/.codex/worktrees/8e-transition-20261017/piliexo。新文件mpv_audio_options.dart、playback_transition_probe.dart和对应测试/报告必须纳入后续提交，勿遗漏未跟踪文件。功耗仍暂停，未发布新版本。


## 2026-10-18 11:56 洞察孤立帧规则、图标暂缓与本地 AudioTrack 实验

- 用户实测确认AAudio与OpenSL ES均可立即响应、音调正常；要求起播和切速结束附近的1～2个孤立丢帧不计入洞察。新增PlaybackDropAccounting：画面可用后/实际倍速确认后2秒窗口，窗口累计≤2帧豁免，≥3帧撤销该窗口全部豁免，重叠窗口共用额度；稳定播放掉帧不豁免。原始计数保留，功耗探针改读原始快照。复用原1秒采样，不加高频查询/定时器。
- 126/126 Flutter测试通过，针对性Analyze 0 error/0 warning、4项已有info。首轮测试因功耗探针声明类型PlaybackTelemetry无rawDroppedFrames getter编译失败，已改为向探针提供原始快照，重跑全套126通过。无诊断HUD候选arm64构建成功并覆盖安装，回拉SHA256=34b80dcb85d56304bc3de2441d245cb2827b207da54a91b3c4dc5b6de23cf675。手机息屏已恢复60000ms。原生AudioTrack库未替换。
- 用户报告桌面图标未随系统自动浅色刷新；核对最近播放器工作未改图标/自动主题，相关资源最近上游提交18cec3c75（2025-01-26）。用户明确要求暂时忽略该图标问题，停止排查，不修改图标逻辑；Magic11内测系统bug仅为用户假设，未证实。
- AudioTrack响应仍慢。新增默认关闭的原生补丁patches/mpv/audiotrack-low-latency-experiment.patch（低延迟请求、驱动buffer-ms、写入chunk-ms），已通过v0.41.0源码git apply --check；尚未完成编译/真机验收，不能声称修复。
- 曾创建并推送实验分支codex/audiotrack-native-20261018：f7ae86fbc实验CI/补丁、309d6f416补丁空白属性、e51613ef0移除CI。用户随后明确禁止GitHub Actions、要求本地构建。run39094773357已API取消且确认completed/cancelled，workflow已API禁用204并从远端分支和本地移除；以后不要再用GitHub Actions。该分支不含当前播放器/HUD改动，主工作分支仍a55f4708a，未发布新release。另一次existing build.yml验证失败39094770034未触发实际原生编译，与本地构建无关。
- 本地已有MSYS2 C:/msys64（UCRT Clang22.1.8/Meson1.11.2/Ninja1.13.2/GCC16.1），NDK28.2.13676358、CMake3.22.1。构建根C:/Users/maxzr/AppData/Local/piliexo-native-audio-20261018；mpv0.41.0/FFmpeg9.0.1与基线一致，源包SHA记录sources.json；libplacebo等子模块固定gitlink，mbedtls framework=457996474728cb8e968ed21953b72f74d2f536b2。原JavaVM兼容补丁已保留。
- 本地build_local.py正在适配Windows/MSYS2交叉编译；MbedTLS和libwebp已成功编译安装。Meson Android目标拒绝Windows前缀，已改prefix=/ + DESTDIR到实验prefix，并改写pkgconfig前缀，dav1d configure已成功。当前构建会话13910推进dav1d/FFmpeg/字体/libplacebo/mpv。本机源代码/日志仅在ignored本地目录，不提交凭据或原始手机日志。
- 受管构建树C:/Users/maxzr/.codex/worktrees/8e-transition-20261017/piliexo目前在实验分支e51613ef0，含未提交Dart源码；主目录也有同样源码及未跟踪新增helper/tests/native patch。勿遗漏这些文件；用户tmp/不清理。首次打包产生的本轮java_pid35700.hprof已删除，未上传。


## 2026-10-18 12:34 本地 AudioTrack 构建与安装确认

- 用户禁止GitHub Actions，继续全程本机编译mpv0.41.0 / FFmpeg9.0.1。首版虽通过导出/依赖/16KB检查，真机dlopen因字体依赖的__gxx_personality_v0未链接而失败，应用停留启动页；未产生有效倍速样本。已补libc++_static/libc++abi、启用--no-undefined并删除主机RPATH，重链接成功。以后不能只凭导出表判定兼容，仍须真机加载。
- 修正库SHA256=b2a9c6a517b2a38b3368008a08cfda7e8adf41a472d799955934b234a25a5286；修正诊断APK=e848dd024ad6b140feb555c177cf0e79a59ab6bd548d0a072fc6374e6bc5adef，原V2签名、673项非目标文件不变、zipalign -P16通过。原生库55项mpv导出均在，四LOAD段均16384，仅依赖Android标准共享库。工具/产物在C:/Users/maxzr/AppData/Local/piliexo-native-audio-20261018与piliexo-8e-transition-20261017。
- 首次修正版安装未完成时提前启动采集，随后安装返回INSTALL_FAILED_ABORTED；无有效数据，采集脚本已停止。已重新安装并完成系统继续/风险确认，当前会话91433等待系统指纹，已请求用户验证；必须等待Success并回拉核对APK哈希后才能开始采集。不要用旧备用机密码操作8e，不改安全设置。
- 七组JSON已推送：legacy、低延迟请求、仅10ms写入、低延迟20ms驱动、加10ms写入、再加48k、legacy末尾回测。两轮/组，全程pitch=yes；独立mpv log-file记录系统实际缓冲/容量/performance及最终underruns。尚未获得本轮对照结论。息屏暂600000ms，结束后恢复60000ms、删除自建JSON并装回无诊断HUD候选34b80dcb...。
- 当前手机仍是首版无法加载的实验包，修正版未完成覆盖；暂不能称可用。主分支仍a55f4708a、pull已同步，播放器/HUD/native patch/helper/tests未提交，tmp/保留，无新版本或release。


## 2026-10-18 12:50 AudioTrack 原生对照完成，用户接管复核

- 用户要求自行复核以减少token消耗，停止追加自动轮次/录屏/研究。已force-stop诊断应用、删除自建实验JSON并恢复息屏60000ms。注意当前仍装有诊断APK，重开无JSON会运行默认自动探针，不适合作固定参数手测包；下次手测前必须生成关闭探针且固定候选参数的包，不能误把自动实验结束后恢复的AAudio当作AudioTrack修复。
- 修正原生初始化stride过早读取为0的问题，改用已确定的格式字节数×声道数，增加有效性断言；修正patch在原v0.41.0源码apply --check通过。库0066b45d94a1af35de3d2788a75910d8c638df7e66d099b769b2a80673a6a371，诊断APK28124c3669121c86a4c6c3c565cd18921e2c16976d774e9f4cffc60cde6bfdc8，安装Success且设备回拉哈希相同。此前stride无效轮保留native-initial-stride-invalid.log，不用于结论。
- 七组两轮完整完成，3836样本/28边沿，均实际AudioTrack、pitch=yes，解码掉帧均0，各组退出时原生underruns=0。原始切入/退出掉帧：legacy[1,3]/[58,76]；低延迟请求[0,2]/[56,55]；仅10ms写入[1,0]/[59,62]；低延迟20ms驱动[0,0]/[6,2]；再加10ms写入[0,0]/[0,2]；再加48k[0,0]/[0,0]；legacy回测[0,1]/[64,82]。
- 44.1k原路径6615帧/150ms、performance2；请求20ms被系统抬高到2658帧/~60ms、performance0；48k+20ms+10ms写入系统实际960帧/20ms、performance1，四边沿原始丢帧0，切入播放时钟最大不推进间隔51/46ms（40ms诊断采样，非物理屏幕延迟）。只请求低延迟或只减写入量未解决。不能据两轮计数宣称真实手感/长期稳定/所有素材已修复。固定48k还需避免损害高采样率FLAC，未写正式策略。
- 原始数据native-matrix-complete.log/summary.json、native-matrix-driver-logs/，位于C:/Users/maxzr/AppData/Local/piliexo-8e-transition-20261017。Android Flutter长参数日志被1024字节截断，分析器只保留完整顶层字段并标注_truncatedTail，不猜测audio-params；所有7组AO/pitch完整可验证，采样与边沿短日志未截断。
- 没有启动下一轮录屏，没有构建固定参数无诊断AudioTrack手测包，没有新release。播放器/HUD/native patch和记录仍未提交，tmp/不动。

- 补充：为防止诊断包重开后回到内置默认七组实验，已推送variants=[]的停用配置；不再自动切换输出/倍速。高频诊断编译开关仍在该APK内，不能把它作为最终手测候选。


## 2026-10-18 13:14 Hi-Res保护与洞察异常判定调整

- 用户要求保留96/192kHz Hi-Res，并让洞察捕获影响观看的持续性能异常，起播/松手的正常丢弃不再计入。已回拉确认手机仍装28124c36...原生诊断包，其AOT来自较早probe-v4，未含新HUD规则；同时旧候选的“≤2帧排除、第三帧全计回”确会放大起播三帧，已移除该规则。
- PlaybackDropAccounting改为首帧后3秒、切速后2秒及跨边界一次既有采样排除；连续切速宽限最多6秒，不能无限续期。稳定播放孤立丢弃暂存，连续两个一秒采样有丢帧才确认并补记首次证据；单区间≥12帧严重突发立即确认。暂停/网络缓冲清除未确认候选，恢复后重新收集证据。原始计数完整保留，复用原一秒采样、不增加查询/定时器。仅根据上下文/持续性推断异常，不能从后端计数断言硬件根因。
- 快照排除字段更名excludedDroppedFrames；累计/近期界面标为异常掉帧，状态文案和警示点只看近期异常，恢复后不再因历史计数永久变橙。隐藏HUD仍接收确认后的异常并可弹出；原始诊断/功耗继续读取未过滤快照。
- 发现mpv原AudioTrack已有MPMIN(nativeRate,requestedRate)限制。新增默认关闭adaptive-rate选项：普通PCM在可用低延迟能力下匹配≤48k原生输出；>48k请求保留原采样率，禁用低延迟和小写入队列；直通/多声道绕开快速路径。候选不设置全局audio-samplerate=48000，保留音调校正，AO顺序不变；其他AO回退到AudioTrack时也开启高采样率保护。实际DAC/系统是否接受仍须设备协商，不宣称bit-perfect或物理192k输出已验证。
- 5项宿主C回归直接编译补丁的实际策略函数，通过88.2/96/176.4/192k与44.1/48/96k输出能力组合、普通PCM、直通、多声道、缺少能力和开关关闭边界。NDK本地编译成功，55项mpv导出完整，16KB段、标准依赖、无主机RPATH。HiRes候选库d822d86b8655845b275735eb9b7d804e9c8c1f9ae027520980db5c3570d41ab2，16498608字节。
- 初轮129项Flutter通过；补暂停/缓冲边界时一次函数参数编辑未匹配格式化后的签名而编译失败，已修正，最终串行全套复跑中。Analyze 0error/0warning、4项既有info；此前新增测试cascade提示已修正。
- 原手测APK构建卡在Gradle HTTPS依赖下载（线程栈+11MB partial验证），已停止本次构建及并发测试进程，改为串行测试后离线Gradle打包，避免继续等待网络。尚未产出/安装最终手测包；当前新源码已同步到C盘受管构建树。禁止Actions、不跑自动播放/录屏、不发布release；tmp/保留，主分支代码/新文件未提交。


## 2026-10-18 13:26 无诊断 Hi-Res/洞察手测包安装完成

- 最终增量回归18项（计数/音频选项）、10项HUD界面、5项原生策略全部通过；初版完整129项通过。补暂停/缓冲后的全量尝试停在HUD文件编译等待，已停止该轮，改为针对全部改动的计数/音频/HUD测试分别通过，不虚报最终全套132项。最终Analyze无error/warning、4个既有info；git diff --check通过。
- 本地Gradle离线构建BUILD SUCCESSFUL（1m32s）。此前下载阻塞为Flutter arm64 engine deb287481e3ce9468f3434937ced4240a70539ca的42MB JAR缺缓存；从Flutter镜像补齐，长度42168220、MD5=6f2cd489af8248f8d65141269cdf7163与官方GCS HEAD一致，SHA256=d940eba5aca3b58c785ef7f093cb351c871e1410c6b122c7eb1b31a9ca18225f。临时init脚本只给根android工程定向提供io.flutter:arm64_v8a_release本地Maven源，不影响included Flutter Gradle工程。使用build_manual_offline.py结构化参数，避免PowerShell将未引号-Ptarget=lib/main.dart拆成.dart任务。未改公共构建配置或Actions。
- 手测APK dist/manual/2026-10-18/PiliExo-HiRes-Insight-arm64.apk（ignored），SHA256=5e11a60fdcdb2e5800c9359a4dd0f72622bf4be9703916f5c48d702df5b4de8d，33329272字节，包名com.maxzrb.piliexo、26.10.17/code30，原V2签名、arm64唯一ABI/16KB对齐。替换配套原生库d822d86b...并移除其他ABI条目，其余673项文件不变。AOT含adaptive-rate选项，无PILI_PLAYBACK/transition_variant/transition_start标记，PILI_AUDIO_TRACK_CANDIDATE=true，诊断/高频采样/自动切速全部关闭。
- 初次ADB安装因8e锁屏被系统INSTALL_FAILED_ABORTED，用户解锁后安装Success。回拉installed-manual-hires-insight.apk与上述哈希一致；启动到首页（62个UI节点、导航可见），未发现原生加载错误/Unhandled Exception/采样标记。未自动播放、切速或录屏；实际顺滑度、长时间稳定、96/192k真实输出交给用户复核，不能宣称已全部真机验收。
- 删除实验JSON，screen_off_timeout恢复60000ms，用户AO顺序未改；选择AudioTrack为首选时启用低延迟候选，普通音频匹配原生输出，>48k/直通/多声道保留兼容路径。其他AO回退到AudioTrack也保留高采样率请求。Hi-Res实际DAC输出不等于音源信息，未验证bit-perfect。
- 未发布新release/标签，主分支仍a55f4708a；播放器/HUD/native patch/helper/tests/记录未提交，tmp/保持原状。后续先收集用户手测反馈；不要继续大规模自动采集，不开启功耗研究或图标排查，不使用Actions。


## 2026-10-18 13:31 手测包更新/签名误报定位与构建防漏

- 用户反馈当前手测包相当流畅、满意，但收到升级/更换构建密钥提示。重新apksigner验证manual-hires-insight-arm64.apk与original-arm64.apk证书SHA256均b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51；不是测试钥，不存在签名更换。此前ADB覆盖成功也与此一致。
- 根因是本轮临时离线Gradle入口只传PILI_AUDIO_TRACK_CANDIDATE，漏传pili.name/code/releaseBuild/hash/time。Android manifest为26.10.17/code30，但Dart BuildConfig回退26.8.30+2/code8；ReleaseVersion误判为2026-09-02签名迁移之前的版本，触发静态迁移提示。这是本次手测打包疏漏，未证明真实签名不兼容；用户无需卸载，当前误报可忽略。
- 修正本机build_manual_offline.py：从pubspec/version.properties读取26.10.17+1/code30，注入完整base64 Dart defines与候选开关，check-only验证通过；不再信任可能过期的pili_release.json。该入口的metadata JSON仅描述构建请求，不能当成已经安装的5e11包证据。正式lib/scripts/build.ps1原本已有完整注入，本次绕过了它。
- 永久防护：BuildConfig.hasReleaseMetadata要求pili.name/releaseBuild/code均存在；缺参时关于页显示本地构建未写版本，ReleaseVersion.current返回null，Update.checkUpdate直接停止比较，手动检查给出缺版本提示，不拿历史默认值触发签名迁移。对应release_version测试适配；16项更新/版本测试与携带正式元数据的4项测试通过，定向Analyze无问题。源码已同步C盘受管构建树。
- 本轮没有重打/安装APK，不打断用户手测；手机仍5e11a60f...，当前包误报尚在，下一份包会生效。正式发布前必须同时校验签名证书、Android版本与Dart元数据、旧包覆盖更新；保留用户流畅反馈，但96/192k实际输出/长期稳定未新增验证。未发布、未提交，禁Actions和自动大规模采集，功耗/图标仍暂停，tmp/保留。

## 2026-10-18 16:44 发布准备与 AAudio 音量对照

- 按用户要求继续本地发布，不使用Actions。准备版本18.1/code31，保留用户tmp/及远端已有旧草稿。
- AAudio与OpenSL同一音量：STREAM_MUSIC扬声器60/170，端口均约-21dB，无duck/fade/mute；AAudio走48000Hz MMAP_NOIRQ直出，OpenSL走48000Hz FastMixer。两边AudioFlinger均0效果链，尚未证明OEM HAL/DSP具体处理差异，不能宣称音量根因已确认。
- 会话候选只增加aaudio-session-id=0，不加PCM增益，保留低延迟/缓冲/原音调/Hi-Res策略。候选27de2490…原证书覆盖8e成功，用户手测待答；需确认实际回退路径及倍速响应。该候选仍17.1/code30，正式包须重新生成18.1/code31与正式源码hash。
- 旧全量测试遇Windows缓存复制冲突和hooks_runner锁，已停止对应子进程并改每文件独立缓存串行执行。未把中断计作通过；运行中的逐文件回归必须完成，再串行analyze/正式构建。

## 2026-10-18 16:47 AAudio 保留直出（用户最新约束）

- 用户明确否决 AAudio 混音路线，要求保留直出与音质优先。已撤销 session-id=0 和未落地的 adaptive-session 原生策略，删除临时补丁；AAudio原生源码与v0.41.0归档字节完全一致，应用不设置AAudio会话、不加增益/归一化/全局重采样。已将8e覆盖恢复为原直出手测包5e11a60f…（安装成功）。会话候选27de2490…用户反馈音量恢复且响应正常，但该方案被明确否决，禁止作为正式包或后续默认。正式使用撤销前已保存的原生artifact d822d86b…与d2c4b53d…，哈希复核通过；prefix下中间构建曾含临时AAudio策略，不能直接拿来打包。音量偏小尚未解决；证据只确认同增益下系统输出路径不同，不能将MMAP等同bit-perfect。继续发布倍速/洞察/版本元数据修复，AAudio直出约束优先。

## 2026-10-18 16:54 继续直出音量调查，Release 暂不公开

- 用户纠正：保留直出不等于暂缓音量检查，继续作为独立问题推进。Release先不公开，保持原签名与本地构建要求。
- 已排除显式系统档位不同、焦点duck/fade和静音；同端口约-21dB不能排除HAL或AAudio内部增益异常。正在核对AOSP MMAP音量控制及格式转换，不宣称OEM DSP根因已证实。
- 仅在C盘实验树构建媒体类型声明对照：audio-set-media-role=yes，视频应声明为MOVIE；不修改会话、增益、PCM或采样率。安装后先核对仍为MMAP，再由用户听感复核。主工作树不纳入该未验证实验。

## 2026-10-18 17:01 直出媒体类型对照已安装

- 候选b18c165655aa404808af3e6326bf536c9c429753fe97d69349f4beb1c54a7201（17.1/code30，正确Dart元数据、原证书、原生artifact d822d86b…）已覆盖安装成功。仅C盘实验树增加audio-set-media-role=yes，主树未加入。实际AAudio输出保持MMAP_NOIRQ+DIRECT、session-id=-1、48kHz/双声道/PCM8_24；HAL媒体类型3（MOVIE）、HAL volume0.090678、端口约-21dB。用户试听结果待答。
- 临时log.tag配置原值保存在本机volume-log-tags-original.json，仅用于AAudio事件日志，不采集音频。收尾必须恢复。AOSP标准实现MMAP硬件/软件音量互为回退，mStreamVolume初始1.0，float转8_24按2^23缩放；这不能证明荣耀实际HAL实现没有额外衰减。
- 回归：26文件132项Flutter测试全部通过；真实pili.name=26.10.18/releaseBuild=1/code=31的音频配置与版本10项通过；原生策略5项通过；Analyze退出成功，0error/0warning、62info（包含诊断文件异步IO/级联info）。Windows hooks锁/缓存复制失败均为工具链中断，已重试到通过；未关闭安全软件、未修改SDK。

## 2026-10-18 17:02 音量实验日志收尾

- 7项临时log.tag属性已逐项恢复原值并回读一致，不留高频日志开销。手机保留媒体类型直出对照包b18c1656…，仍MMAP；用户音量听感回复待处理。没有提交/推送新发布源码、没有建tag或公开Release。工作树保留本轮改动和用户tmp/。

## 2026-10-18 17:03 结束音量实验，恢复原路线

- 用户实测媒体类型声明对照音量无变化，明确要求“算了，恢复原路线”。停止本轮音量调查，撤销C盘实验树的audio-set-media-role设置；正式配置保留原AAudio低延迟/MMAP可用路径，不加会话、增益、归一化或全局重采样。两种实验均不发布，音量差异保持未解决记录。
- 继续此前已授权的本地Release准备；正式包恢复原路线，仍用原正式签名。132+10 Flutter和5项原生测试、无error/warning分析结果可用；实验未改变主树实现。

## 2026-10-18 17:17 v26.10.18.1 正式发布完成

- GitHub Release416345527已公开且latest，标签指向d6e3f1199；两个原签名APK和SHA256SUMS在GitHub/ModelScope完成远端校验。下载目录releases/v26.10.18.1，8e安装正式arm64并回拉hash一致。
- 双ABI正式构建全部本机完成。手测候选两项AAudio音量实验被撤销，不纳入AOT/原生库。用户要求停止音量调查，保留直出与原音调。
- 仓库Actions禁用并复核，标签后无新增任务；根AGENTS/发布流程/README固化本地构建要求。main仅README同步提交8609b01375f4455444ac5361b767cd5e66b64334，应用源码不合入main。
- 当前收尾只提交README、AGENTS、发布流程与状态记录；正式源码标签不改写，用户tmp/保留。

## 2026-10-18 17:32 老机长按后持续卡顿回归（人工验收未通过）

- 用户反馈v26.10.18.1在老机AudioTrack首选，长按期间仍卡顿，松手后持续数十秒，暂停并缓冲后才恢复；洞察摘要只有“检测到播放掉帧”缺少数量。此前8e满意不能代表旧设备，不能继续称老机倍速问题已解决。
- ADB5037由游戏模拟器C:/Program Files/YXArkNights-12.0/shell/adb.exe占用，未发现USB设备；未杀服务。另启SDK独立5038后，用户重插已连接AEFUUT1715006716/NTH-AN00/SM7325，确认31/26.10.18；活动硬解c2.qti.hevc.decoder，AudioTrack历史有欠载，尚不能断言硬件解码瓶颈。基线资料本机piliexo-old-device-20261018。
- 候选修改：协调器在旧回复未返回时也能提交最新恢复目标；同一事件循环合并请求、迟到确认/错误不覆盖最新状态；mpv speed设置不再持有seek/open操作锁等待回复。不是已证实的完整根因，仍需区分命令等待与同步/队列追赶。
- 洞察摘要改显示近期/累计帧数，恢复后仍显示累计数但不保持异常颜色；视频详情显示原始及未计入异常的计数。既有过渡过滤未改，不伪造零掉帧。
- 新回归直接验证旧命令未回复时已发送并确认1倍速；协调器12项、洞察11项共23通过，定向Analyze无error/warning、4info。仅本机构建手测候选，测试版本保持当前18.1/code31。
- 候选仅PILI_RATE_TRACE记录手势/异步回复及复用进度事件（最多每秒1次、手势后45秒），不启动实验采样timer，不做同步原生查询，不开启播放矩阵。待构建/安装后让用户复现验收；未发布新Release。

## 2026-10-18 17:36 老机手测候选已安装，等待人工结果

- 原签名候选9e019075837439e86af1bccbe497434cb84393217d29854789fbfa9bc4c8d63f已覆盖老机成功，仍26.10.18/code31，构建标记b23dc9580-manual-rate-restore，播放器原生库仍d822d86b…；没有改音调、输出首选、分辨率、过渡计数过滤或视频同步设置。
- 候选只启用被动PILI_RATE_TRACE，已核对AOT有rate_position、无decoder_ready/transition_variant，未启用通用诊断采样与自动矩阵。持久副本dist/manual/2026-10-18/PiliExo-OldDevice-RateRestore-arm64.apk。
- 已请用户同视频同画质长按5秒、松手观察，失败时先不暂停以保留现场，同时反馈画质/帧率和数字计数是否可见。尚未收到结果，不得宣称修复或发布。

## 2026-10-18 18:33 老机积压定位、直接同步与长按倍率设置

- 已读根AGENTS/STATUS（INDEX不存在），git pull --ff-only无更新；延续脏工作树，保留既有协调器/洞察数字改动和tmp/，未提交推送、发布或触发Actions。
- 旧候选恢复1倍约3ms确认，但继续每秒约54输出丢帧。新增PILI_RATE_TRACE属性观察仅复用已有每秒poll，无同步查询/新采样timer；video-pts不支持仍保留null，使用原生avsync。4K60、3840×2160、MediaCodec、实际OpenSL ES，正常12样本零丢帧；3倍时音频PTS每秒约+3秒，avsync升至3.987秒；恢复1倍后4.808/4.762/4.714秒，输出累计169/223/277、解码计数0，证明积压缓慢追赶，不能把解码计数0当流畅或将问题只归咎AudioTrack。
- 自动恢复实验：退出长按后短窗内连续严重落后和新增丢帧才seek到audio-pts，两次恢复同步。用户确认短暂缓冲后流畅，但明确拒绝该代价；已从正式源码撤销，辅助类与4项通过测试仅留本机归档，最终AOT无自动seek。
- autosync0原签名对照07e6e833…无自动seek、同原生库，用户反馈“可以，基本上立即恢复流畅了”。日志仍有累计1025输出丢帧及音频PTS不可用窗口，不能外推全程零丢帧或完全根治；最终组合包尚无新增播放人工验收。
- 原版B站实用c2.qti.hevc.decoder.low_latency，PiliExo为普通c2.qti.hevc.decoder。用户仅见“倍速中”；原版采集有decoder重建、30/s正常段和60/s加速段，倾向2倍但也有60/s正常段，尚未精确确认倍率/帧率完全相同，不作为同负载根因证明。已向用户说明Android官方低延迟可能增加功耗，不等于降画质或提升吞吐，未测功耗。低延迟探索只在C盘FFmpeg条件低延迟标志下试选QTI组件，静态编译后未链接/打包/安装，已恢复源码与备份字节一致且make/install回滚缓存；所有APK native仍d822d86b…。
- 收敛源码：Pref.autosync默认0并显式传给mpv，设置说明0为直接同步推荐，仍尊重用户手动值。长按默认3改2，保留原存储键和已有自定义值；倍速设置页长按倍率行可直接点击输入有限正数，取消不保存，动态长按模式保留。固定倍率每次手势读取Pref，已打开播放器下次长按即生效，当前手势由协调器保持稳定。
- 验证：协调器12+metrics4、C盘独立洞察11、新设置3项，合计30项相关测试通过；非全仓全量。恢复实验4项通过但已撤销。D盘组合测试编译卡住后停止，洞察C盘独立通过；新设置首版widget真实Hive写盘在fakeAsync里等待，改为真实持久化单测+UI校验/取消后3项通过。最终7文件Analyze无error/warning、4项既有info，diff --check通过。
- 最终包本机Gradle --offline成功1m20s，原V2证书、16KB对齐、唯一arm64、26.10.18/code31，Dart标记b23dc9580-manual-speed2-direct。AOT无rate_native/rate_position/rate_resync/transition_variant/decoder_ready，诊断/自动矩阵均关闭，无low_latency视频或音频会话/增益实验。
- dist/manual/2026-10-18/PiliExo-OldDevice-Speed2-Direct-arm64.apk：SHA256=8e42b029e2cc4aa280b4eaf159c4522475b7d6932b55498dfb5624f24eeff495，33329272字节，native d822d86b…；老机覆盖Success、回拉hash一致、启动PID8947。仍需用户最终组合包复核2倍/自定义3倍及声音、长期播放，不发布。
- ADB断线重连后旧机AEFUUT1715006716由默认5037接管，后续-s明确设备，未杀模拟器服务或改系统安全/音量/息屏。日志/JSON/metadata和实验撤回文件在C:/Users/maxzr/AppData/Local/piliexo-old-device-20261018。Windows Python缺tzdata，记录用显式UTC+8写入，不安装额外依赖。
- 改动包含controller、observer、experiment、Pref、两设置页、新设置测试，及延续的协调器/洞察文件。下一步收集最终包反馈，区分默认2倍负载下降和autosync0改善；手动同步值>0保留，若重现先核对设置。当前工作树不干净，待验收后建议git add+commit；正式版本/标签不变，禁Actions，功耗/图标暂停。

## 2026-10-18 19:20 4K60 长按后持续丢帧根因确认

- 复核时发现老机实际安装的是 C 盘受管树的 PILI_RATE_TRACE 诊断包，不是归档的 Speed2-Direct 8e42b029；不能把该诊断包的表现等同于正式包。测试结束已恢复安装 8e42b029，并把临时改成的 video-sync=audio 恢复为 display-resample。
- 复现素材为 3840×2160 HEVC 60fps、OpenSL ES、autosync=0。长按 2 倍时 audio-pts 每秒约 +2s，视频实际只前进约 1.05s，4～5 秒后 avsync 达 4.5s；松手后 speed 在 10ms 内回到 1.0，但 VO 每秒丢约 54 帧、avsync 只回收约 0.05s/s，因此会持续数十秒。暂停/缓冲后解码器重置才恢复。根因是 4K60 在 SM7325 上的解码吞吐不足，不是恢复命令未执行。
- 已对照并排除：autosync=0、video-sync=audio、framedrop=decoder+vo/vd-lavc-framedrop=nonref、协调器不等待旧回复。它们都不能阻止音频时钟先跑出去。
- 松手后 seek 到 audio-pts 能在一秒内把 avsync 清零：keyframes 模式会回跳约 3.5s；exact 模式约 2s 无 audio-pts/重新缓冲。两种都违反用户“不要缓冲/不要回跳”的要求，相关诊断代码已从主源码删除，不作为修复。
- 自适应降速原型可在长按期间从 2x 逐步降到 1x，但当前 0.5s/0.25 步进仍会积累约 2.5s 落后，松手后仍丢帧；若采用自适应，4K60 实际只能稳定在约 1x。1080P60 此前实测 3x 可送显约 177fps，是可用档位。下一步需在“4K/8K 禁用或限制长按加速”和“长按自动切 1080P（重载可能缓冲）”之间由用户选择，不能再用 seek 掩盖。

## 2026-10-18 19:45 4K60 瓶颈与低延迟解码器能力核对

- 在 NTH-AN00 上用 MediaCodecList 直接读取厂商声明的可达到帧率（3840×2160）：`c2.qti.hevc.decoder` 为 65～75fps，`c2.qti.hevc.decoder.low_latency` 为 30～66fps；同分辨率 AVC 仅 10～42fps。低延迟组件在 1920×1080 为 118～259fps，明显是 1080P 优化，不是 4K 提升。
- 因此 4K60 长按 2 倍要求 120 帧/秒，普通 HEVC 硬解和低延迟 HEVC 都达不到；实测视频只能前进约 1.05 倍、音频按 2 倍前进，和该能力范围一致。瓶颈是 4K HEVC 硬解吞吐，不是 Flutter UI、恢复命令或低延迟组件的选择。
- 原版 B 站此前抓到的加速段约 60 帧/秒，不能证明它在 4K60 上真的解出了 120 帧；低延迟组件不能作为 4K60 2 倍的修复依据。若要套用，只能改 FFmpeg 的 MediaCodec 组件选择，属于原生补丁，收益主要在 1080P/1440P；对本次 4K60 场景反而可能更差。

## 2026-10-18 19:50 原版 B 站同视频对照：实际是 1080P30

- 在同一台老机、同一 BV 上抓取原版 B 站（tv.danmaku.bili 9.15.0）的 CCodecConfig：解码器为 `c2.qti.hevc.decoder.low_latency`，实际流为 `raw.size.width=1920`、`raw.size.height=1080`、`frame-rate=30`，输出到 SurfaceView，`format had no operating-rate`。不是 4K60。
- PiliExo 同一视频实际为 3840×2160、60fps、`c2.qti.hevc.decoder`、mpv→Flutter 纹理。原版长按 2 倍只需约 60 帧/秒解码；PiliExo 需要 120 帧/秒，超过该机 4K HEVC 65～75fps 的能力。两者不是同一负载，不能把原版流畅直接归因于低延迟组件。
- 这也解释了“原版平滑丢帧”：原版解码器仍有余量，可以在 2 倍下稳定输出约 30/60fps；PiliExo 在 4K60 下解码器已饱和，mpv 的 VO 丢帧会掉到约 6fps 并形成数秒积压，所以不平滑。
- 若要让 PiliExo 在同视频上达到原版手感，优先让长按使用 1080P/1080P30 档，或按画质限制长按倍率；单独换 low_latency 组件不能把 4K60 2 倍变成 120fps。

## 2026-10-18 19:55 1080P60 对照通过

- 将 PiliExo 默认画质从 8K 改为 1080P 60帧后，同一视频实际为 1920×1080/60fps；长按 2 倍时 avsync 保持约 0.00001，整段仅新增 9 个输出丢帧，松手后立即恢复 0 丢帧，没有缓冲或持续追帧。该结果直接证明问题来自 4K60 负载，而不是长按恢复逻辑。
- 原版 B 站同视频实际为 1920×1080/30fps + low_latency + SurfaceView；PiliExo 原设置为 8K，实际取到 4K60。两者不是同一负载。1080P60 下普通 HEVC 解码已足够，low_latency 不是必需。
- 当前老机已恢复 8e42b029 干净包，默认画质保留为 1080P 60帧（用户可在设置改回 4K/8K）。4K60 下若坚持 2 倍，仍会因 120fps 超过该机 65～75fps 的解码能力而无法平滑；仅换 low_latency 组件不能解决。自适应降速/跳帧参数（framedrop=decoder+vo、vd-lavc-skipframe=nonref）在 4K60 下均不能阻止 avsync 增长。

## 2026-10-18 19:42 原版“4K”实际解码为 1080P60

- 用户确认 B 站界面显示 4K 清晰度并在播放时，读取当前 B 站进程的 `dumpsys media.metrics`：`android.media.mediacodec.codec=OMX.qcom.video.decoder.hevc.low_latency`，`width=1920`，`height=1080`，`lifetimeMs=50624`；同时 TraceLog 连续显示 Rendered 约 58～60/s。即实际送进解码器的是 1080P60，不是 4K。
- PiliExo 的 media.metrics 记录为 `c2.qti.hevc.decoder`、`width=3840`、`height=2160`。因此此前“同视频原版丝滑、PiliExo卡”的对照不是同一负载：原版实际 1080P60，PiliExo 是 4K60。
- 可能原因是 B 站账号无 4K 权限、清晰度菜单显示与实际回退不一致，或起播预览/网络回退。不能继续用该次原版表现证明 4K60 2 倍可平滑；需要在确认原版实际 width=3840、height=2160 后再对照。
- 已实测 PiliExo 1080P60 2 倍：avsync 约 0.00001、整段仅新增 9 帧、松手立即恢复，说明 1080P 档是当前可用的平滑方案。4K60 仍受该机 65～75fps 解码上限约束。

## 2026-10-18 20:25 长按音画差 0.3 秒保护实现

- 按用户要求实现一次性 AvSyncGuard：长按期间不读取、不重定位，保持真实倍速；松手恢复 1 倍并等待 80ms 后只检查一次 avsync。不超过 0.3 秒交给播放器追帧，超过 0.3 秒按 audio-pts 做一次 `absolute+keyframes` 重定位。不改画质、不暂停、不做 exact seek，也不在长按期间循环 seek。
- 4K60 2 倍此前周期版实测会在长按期间反复回跳、卡在同一时间段，已按用户反馈撤销；一次性版本只保留松手后的那一次重定位。keyframes 模式没有 exact seek 的约 2 秒无 audio-pts/缓冲，但单次仍可能有约 0.3～0.9 秒回跳。
- 已移除此前的降倍率、framedrop、skipframe、video-sync 诊断开关；新增 `AvSyncGuard` 纯逻辑和 3 项边界测试（0.3 内、超过 0.3、null/NaN/负值）。定向 Analyze 无 error/warning，仅 4 项既有 info。
- 干净 arm64 包已安装，默认画质仍为 8K，当前视频重载后实际 3840×2160；未开启诊断采样。长按体感（回跳频率/幅度）待用户复核，未发布。

## 2026-10-18 20:41 一次性重定位包安装

- 用户指出周期重定位会让长按卡在同一时间段、失去倍速；已删除长按期间的定时检查，改为只在松手恢复 1 倍后等待 80ms 检查一次 avsync：≤0.3 秒追帧，>0.3 秒执行一次 `absolute+keyframes` 重定位。
- 干净 arm64 包已覆盖安装：26.10.18/code31，45,894,745 字节，SHA256=62E3D11FAD3BDD496E02B11DDF84662210687FFF02901540DF3123ED31C95CB0；设备回拉 base.apk 哈希一致，PID 10409 启动正常，无致命异常。
- 3 项 AvSyncGuard 边界测试通过，定向 Analyze 无 error/warning（4 项既有 info）。未开启诊断采样；默认画质仍为 8K。长按期间不再回跳，松手后仅一次重定位，待用户手感复核。

## 2026-10-18 20:50 一次性 seek 对照与回退

- 一次性 keyframes 重定位仍会落到前一个关键帧：4K60 短按 1.2 秒、松手 avsync 0.974 秒时，播放位置会回到长按起点之前；用户明确要求不能倒流。
- 改为一次性 `absolute+exact` 后，同样短按在 0.974 秒落后时触发，`audio-pts` 连续约 3 秒为 null，之后才恢复到目标位置；这是解码器/音频输出重建的停顿，不可接受。
- 结论：mpv 在 4K60 上不存在“既不倒流、又不停顿”的 seek 方式。要不 seek，只能把落后控制在 0.3 秒内；这等价于 4K60 长按时按设备可持续倍率限速（约 1x），不改画质、不缓冲、不倒流。1080P60 仍可完整 2x/3x。
- 已回退安装 8e42b029 干净包（26.10.18/code31），当前不存在一次性 seek 的倒流/3 秒停顿；长按后的长时间追帧问题暂时回到原状，等待用户在“4K60 长按限速”与“允许向前跳一小段”之间选择。

## 2026-10-18 21:03 exact 一次性重定位与长按底部占位修复

- 用户确认接受短时本地停顿，选择 `absolute+exact` 一次性重定位，优先避免松手后长时间大幅丢帧。当前实现：长按期间不 seek；松手恢复 1 倍并等待 80ms，只检查一次；≤0.3 秒追帧，>0.3 秒按 audio-pts 执行一次 exact seek。
- 用户反馈 8e42b029 长按时视频底部出现疑似进度条的灰色占位块。定位到播放器底部进度条内的 SegmentProgressBar 灰色底（15px，`Colors.grey[600]` 45% 透明）；已在 longPressStatus 为 true 时隐藏整个底部进度条，避免灰色分段底块露出。
- 干净 arm64 包已覆盖安装：26.10.18/code31，45,894,742 字节，SHA256=4DFFE64AE43305F259FDF9B0E8C007662BA6613D2E17E4C1CFD2B7A00B83E8E4；设备回拉哈希一致，PID 15029 启动正常，无致命异常。
- 3 项 AvSyncGuard 边界测试通过，定向 Analyze 无 error/warning（4 项既有 info）。exact seek 在 0.974 秒落后场景实测约 3 秒本地解码/音频输出重建停顿，非网络加载；用户已知并接受。长按底部灰块与松手恢复待用户复核。

## 2026-10-18 22:12 长按倍速实验代码清理与最终包

- 清理本轮诊断专用代码：移除 `PILI_RATE_TRACE`、`MpvRuntimeObserver.rateDiagnostics` 及 23 项时钟属性订阅、`tracePosition`、`rate_native/rate_position/rate_config/rate_queued/rate_dispatch/rate_ack/rate_skipped`、`_rateCommandSequence` 与对应 command 计时包装；`mpv_runtime_observer.dart`、`playback_experiment.dart` 已回到不含这些实验改动的状态。
- 保留正式实现：`PlaybackRateCoordinator` 不等待旧回复、长按倍率设置/默认2倍、autosync0、洞察数字与过渡计数、`AvSyncGuard` 一次 exact 重定位、长按期间隐藏底部进度条（修复 SegmentProgressBar 灰块）。
- 验证：AvSyncGuard 3 项、协调器12项、洞察/计数/倍速提示24项、倍速设置3项，共42项相关测试通过；全量 Analyze 0 error/0 warning、62项既有info；`git diff --check` 无空白错误。合并批量测试曾在窗口/Hive相关用例长时间无输出，已停止该批，未把中断计作通过。
- 清理后干净 arm64 包已覆盖安装：26.10.18/code31，45,893,306字节，SHA256=C9D6E6B86C4F18CF5654D627CB8A13E84DB3E105456FD7B90560726F827E3767；设备回拉base.apk哈希一致，lastUpdateTime 22:12:01。


## 2026-10-18 23:17 音频/长按方案确认后的计数恢复与实验清理

- 用户确认音频和长按倍速方案，并要求恢复长按丢帧统计：起播、进入长按倍速、退出倍速各允许5帧正常切换丢弃。后续补充要求摘要显示“近1秒丢帧 xx · 总丢帧 xx”，近期恢复为0后仍显示总数与原黄色警示灯。
- PlaybackDropAccounting移除整段时间排除、跨边界整次排除和孤立/连续性证据过滤，改为每个过渡最多5帧的累计额度；第6帧起立即计入，稳定播放和长按持续期间也计数。沿用首帧后3秒/切速后2秒的短窗口，边界延迟上报仍受同一5帧额度限制，未用完额度过期作废；进入/退出不叠加旧余额。首帧前后起播共用5帧，暂停/缓冲不新增过渡额度，后端计数回退和切源按既有会话重置规则重新计数。
- 切速发送前通过现有独立mpv客户端排空已报告的计数并结算，再开启新过渡；不在迟到的确认回调中补满额度，避免把长按期间的已有丢帧算成松手正常切换。不添加高频定时器或同步丢帧属性查询。
- 洞察摘要和详情使用近1秒/总数，警示灯在累计丢帧>0时保持原黄色；近期归零不清空历史。保留智能模式既有显示窗口和控制条接管规则，未计入总数的切换丢帧不触发智能提示。保留后端原始与排除数量以便核对。
- 删除应用内playback_experiment.dart、playback_transition_probe.dart、playback_power_probe.dart及控制器/视图/视频路由的接线，移除高频采样、自动音频参数矩阵、自动切速、诊断日志、研究视频强制走Media3 SDR等入口。正常解码吞吐参数生成移至DecoderOperatingRate，不再附带实验强制覆盖；已确认AudioTrack配置直接进入正式路径，去掉PILI_AUDIO_TRACK_CANDIDATE依赖。tool/历史采集脚本保留并加停用说明，patches/mpv/README.md同步正式构建要求。暂停的UI/环境光研究未继续推进。
- 保留已确认的音频输出顺序、原音调、Hi-Res保护、AAudio原直出路线；保留最新请求不等旧回复、长按默认2倍和自定义设置、autosync=0、松手一次absolute+exact保护及长按隐藏底部进度条。未重新引入已否决的AAudio会话/媒体类型、周期seek、keyframes、限速或解码跳帧参数。
- 一次性重定位增加手势修订号、播放器/数据源身份检查及销毁守卫，旧的80ms延迟任务在再次长按、手动切速、切源或退出后失效；等待seek命令并捕获失败，避免未处理的异步异常。仍仅在音画差>0.3秒时检查一次，不新增循环重定位。
- 验证：29个Dart测试文件逐文件全部通过，共143项；包括13项计数边界、12项洞察及持续黄灯、12项倍速协调、3项AvSyncGuard和3项倍速设置。PATH补入C:/msys64/ucrt64/bin后，test/native/test_audiotrack_rate_policy.py的5项实际C策略测试通过。Dart analyze退出0、0 error/0 warning、59 info；UTF-8解码及git diff --check通过。
- Windows测试工具链：启动时仍有22:00遗留的测试进程，已核对命令行后停止；共享增量缓存再次停在编译，改用每文件PILI_TEST_CACHE定义隔离缓存。一次Flutter/Dart启动脚本同时更新engine stamp发生Move-Item冲突，该次测试未进入；后续直接调用相同SDK的dart.exe+flutter_tools.snapshot串行完成全部文件，不把中断轮次计为通过。日志与汇总在本机C:/Users/maxzr/AppData/Local/piliexo-cleanup-20261018。
- Git：启动git pull --ff-only已同步，HEAD仍b23dc9580；工作树包含前一轮已确认但未提交的方案及本轮清理，未commit/push，建议整体审阅后提交。未变更版本号、原生补丁或原生库，未构建/签名/安装/发布新APK，未调用或开启GitHub Actions；手机仍为此前22:12安装的C9D6E6B8…包。用户tmp/保留。
- 下一步：如需把本轮源码部署到手机，按本地流程构建并配套已验证原生artifact、原正式证书和完整Dart版本元数据，再覆盖安装验收；当前测试结果不代表本轮APK真机验收。


## 2026-10-18 23:26 本轮洞察恢复/清理包安装到测试机

- 用户要求“安装到我的测试机”。确认唯一USB设备为老测试机AEFUUT1715006716/NTH-AN00，支持arm64；安装前系统为26.10.18/code31、22:12:01包，回拉SHA256=c9d6e6b86c4f18cf5654d627cb8a13e84db3e105456fd7b90560726f827e3767，备份在dist/manual/2026-10-18/insight-cleanup/before-install.apk。此次5037服务已连接该机，无需使用另启的5038服务。
- 安装前原包实际libmpv.so为e03d7145209d82791048674bd07cd95ce88115dd7cb77524b63bdf0ddf44ae98（14,869,024字节）；本轮正式Dart路径已直接使用AudioTrack适配选项，必须配套支持这些选项的已验证库。由v26.10.18.1正式APK提取并核对d822d86b8655845b275735eb9b7d804e9c8c1f9ae027520980db5c3570d41ab2（16,498,608字节），未使用受污染的外部native prefix或重新编译原生实验。
- 现有C盘受管构建树保留，按主工作区同步相关tracked lib/android/assets及版本配置，清除已删除的三个探针并补AvSyncGuard；保留ignored签名和本地路径配置。运行lib/scripts/build.ps1 android，README/29插件检查通过，完整pili.name/code/releaseBuild/hash/time注入，hash标记为b23dc95808da8b6153fb934364ca8a321f471a33-manual-insight-cleanup，并记录关键源码SHA256。未变更版本号。
- 本机Gradle --offline --no-daemon app:assembleRelease成功，耗时3m26s。使用lib/scripts/package_android_native.py替换为上述已验证arm64库并移除其余ABI，再以原正式证书签名；其余673个文件与新编译base包一致。未使用或触发GitHub Actions。
- 新APK：dist/manual/2026-10-18/insight-cleanup/PiliExo-Insight-Cleanup-arm64.apk，33,329,272字节，SHA256=f230ac4e606ff04a0a3b8d4dfe07c26a38c3b00f11bc3bc522f83eafde91ad3a；26.10.18/code31，包名com.maxzrb.piliexo，唯一arm64。V2证书SHA256仍b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51，与安装前和原正式包一致。zipalign -P16以及全部8个ELF的16KB LOAD段对齐/架构检查通过。
- AOT正向检查audiotrack-adaptive-rate、absolute+exact、手测构建标记及“近1秒丢帧 / 总丢帧”通过；不存在PILI_PLAYBACK、transition_variant、rate_native、decoder_ready和被否决的AAudio会话/媒体类型参数。源码manifest与C盘构建源码逐字节相同。
- ADB install -r返回Success；安装后回拉base.apk与新包SHA256完全一致。系统lastUpdateTime=2026-10-18 23:24:49，启动MainActivity，PID22760稳定，未发现FATAL EXCEPTION/Fatal signal/dlopen failed/Unhandled Exception。唤醒屏幕后当前焦点为NotificationShade、Activity被遮挡，未绕过锁屏，未宣称可见首页或播放效果验收。
- 用户数据和设置保留，未自动播放/切速/录屏或采集性能矩阵；实际起播/长按/退出各5帧容差、计数和持续黄色警示由用户手测。本轮不重跑刚通过的29文件143项测试及5项原生测试，构建后通过签名/版本/ABI/AOT/对齐和覆盖安装门禁。
- 所有构建请求、源码指纹、构建日志、原包/新包、安装日志和verification.json在ignored dist/manual/2026-10-18/insight-cleanup。未commit/push或发布，HEAD仍b23dc9580；主工作树仍含本轮及上轮未提交方案，tmp/不动。建议手测确认后整体提交。


## 2026-10-18 23:42 用户反馈松手持续追帧，恢复22:12播放组合

- 用户明确反馈f230ac4e…清理包出现松手后画面持续卡顿/追帧，不只是新增总数和黄色警示灯持续显示。重申方案不变：长按期间不读avsync、不seek；松手恢复基础速度后80ms检查一次，avsync≤0.3秒追帧，>0.3秒按audio-pts发一次absolute+exact，保留底部灰块修复。
- 对照实际APK确认上次清理部署引入了额外变量：22:12可用包c9d6e6b8…的libmpv为e03d7145209d82791048674bd07cd95ce88115dd7cb77524b63bdf0ddf44ae98（14,869,024字节，v0.41.0-dirty），AOT不含audiotrack-adaptive-rate/low-latency/buffer-ms/chunk-ms；23:24清理包改为d822d86b…（16,498,608字节，v0.41.0）并启用上述选项。两包均含absolute+exact，均无周期诊断标记，不能说exact已被撤销，也不能仅凭字面参数存在宣称运行效果保持。
- 已向用户说明上次擅自把清理扩展为原生库与音频配置切换是疏漏；目前只确认组合不同，尚不能区分具体由哪项导致复发，不继续开展额外音频研究。
- 最小恢复：MpvAudioOptions恢复22:12包实际生效配置，AudioTrack只保留AO顺序及原音调，不开启候选驱动参数；OpenSL/AAudio已通过手测配置保持原样。当前controller.dart、view.dart、AvSyncGuard、洞察模型/计数/警示代码与上一轮清理源码不变；不再增加新的重定位条件或策略。更新音频测试断言和patches/mpv/README.md，明确不能因原生策略单测通过就在洞察清理时替换播放核心。
- 针对音频配置5项、AvSyncGuard3项、倍速协调12项、掉帧计数13项、洞察界面12项，共45项全部通过；改动文件Dart analyze No issues found。未重跑无关的全量143项，也未把历史定制库的5项C策略测试当成此次实际播放验收。
- 本机受管C盘离线Gradle构建成功2m11s，版本仍26.10.18/code31，完整Dart元数据hash标记b23dc95808da8b6153fb934364ca8a321f471a33-manual-exact-baseline-restore。原V2证书，APK路径D:\pyprogram\piliexo\dist\manual\2026-10-18\exact-baseline-restore\PiliExo-Exact-Baseline-Restore-arm64.apk，32,764,024字节，SHA256=b26ccb1be8a44bd85b4926c9579d161d6b1dadfae024b7770dff02510ec50c48。
- 门禁：原签名、版本、唯一arm64、全部8个ELF的16KB对齐通过；除libapp.so外7个原生库与22:12包逐字节一致。AOT含absolute+exact/当前标记/新洞察文本，不含四项AudioTrack候选参数或已删除的自动矩阵/高频诊断/被否决的AAudio参数。打包后673个非替换文件与此次新编译base一致。
- 用户重新连接解锁测试机后，ADB install -r成功；回拉base.apk哈希一致，系统安装时间2026-10-18 23:40:47，PID25208，未发现启动致命异常。未自动播放/切速、未改变用户设置；已通过异步问题请用户按同视频同画质手测，反馈待答。
- 当前结论仅为“恢复已通过手测的播放组合并覆盖成功”，尚不能宣称回归已解决。若仍复发，再针对松手80ms的一次检查是否被跳过/avsync取值/seek执行结果做窄范围核验，不能擅自改为周期seek或继续切换音频/原生路线。
- Git启动pull已同步，HEAD仍b23dc9580，源码和记录未提交/未推送；用户tmp/不动。未发布、未触发/启用GitHub Actions；构建、校验、安装日志和源码指纹保存在ignored dist/manual/2026-10-18/exact-baseline-restore。旧包与回归包保留以便对照。


## 2026-10-18 23:43 用户确认恢复包通过同场景手测

- 用户对已安装b26ccb1be8a44bd85b4926c9579d161d6b1dadfae024b7770dff02510ec50c48恢复包明确反馈：“短暂停顿后恢复正常，不再持续追帧”。本轮恢复在用户报告的同视频/同画质长按场景通过人工复核，不能把此前失败包f230ac4e…作为验收包。
- 固定当前已验收组合：libmpv e03d7145…以及其他6个非Dart原生库与22:12包一致；AudioTrack不额外开启候选驱动选项，OpenSL/AAudio原参数和AO顺序保持；保留当前controller的一次80ms/0.3秒/absolute+exact方案、长按底部灰块修复以及洞察三阶段各5帧容差和持续总数/黄灯。
- 证据支持恢复原播放组合后同场景症状消失；本轮未分别隔离验证新原生库与候选音频参数，不能将问题单独归因于其中一项。停止继续更换音频/核心或增加诊断、周期重定位。未来只做洞察清理时，不得顺带替换原生库或启用候选参数。
- 当前已安装版本26.10.18/code31，原签名、回拉哈希一致，45项相关测试、静态检查和打包门禁均通过。源码/状态/中文进度仍未提交，建议按这份已确认组合统一提交；未发布、未推送、无GitHub Actions。版本号不变，不更新版本迭代记录。


## 2026-10-19 00:08 v26.10.18.2 正式发布完成（按用户要求保留原编号）

- 用户要求发布新Release，原计划为2026-10-18当天第二版v26.10.18.2，Android code31→32。完成双架构构建校验后，NTH测试机已断开，ADB仅有另一台设备，未擅自对其安装。项目流程要求正式包覆盖安装并进入首页后再公开；用户对重连要求明确答复“不必了”，并在跨日后明确要求“按原编号发布”，因此不再等待设备、沿用v26.10.18.2/code32。未创建v26.10.19.1，也没有重编号或改写旧正式标签。实际北京时间2026-10-19 00:05:19公开。
- 源码提交fc3287c930462bdd5e765b48af620106cc765351，annotated tag v26.10.18.2；分支与标签使用git push --atomic一并推送。提交仅包含已通过手测的最终播放组合、洞察恢复/清理、长按设置与底部灰块修复、相关回归和版本文档；签名密钥/密码/令牌、pili_release.json、APK及用户tmp/未纳入提交。
- 发布组合固定：保留不等待旧倍速回复、默认2倍/自定义、autosync=0、松手恢复基础倍速80ms后仅检查一次avsync，>0.3秒按audio-pts做一次absolute+exact。保留底部灰块修复；起播/进入及退出倍速各最多排除5帧，洞察为近1秒/总丢帧并持续保留黄灯。无周期seek、keyframes或AudioTrack候选驱动参数、AAudio会话/媒体类型实验。
- 本机C盘受管树同步并逐字节核对D盘源码；Flutter3.47.7/README/29插件门禁通过。完整正式pili.name=26.10.18、releaseBuild=2、code=32、hash=fc3287c930462bdd5e765b48af620106cc765351与时间注入，Android local.properties/显式Gradle版本参数一致。首轮双ABI离线构建因armeabi_v7a_release Maven仓库关联缓存缺失而未完成；已找到同engine deb287481e3ce9468f3434937ced4240a70539ca的现有JAR/POM，校验SHA1与Gradle缓存目录值一致，用限定当前Android根工程及两项ABI模块的本机Maven init脚本补索引，未修改公共依赖、SDK或播放核心。重试本地离线构建成功1m44s。
- 验证：此前完整29文件143项测试记录保留，最终音频恢复后的45项相关测试通过；本轮携带正式32/2元数据的版本4项+音频5项共9项通过。全量Dart analyze退出0、0 error/0 warning、59项既有info。原签名、唯一ABI、manifest/AOT版本来源、FFmpeg/R8映射/DEX插件注册、全部原生ELF架构及APK zipalign -P16通过；ARM64全部ELF LOAD段16KB对齐，v7按32位4KB标准核对（包括其FFmpeg库），不虚报32位全部ELF16KB。
- ARM64的全部7个非Dart原生库与用户已确认b26ccb1b…手测包逐字节一致，mpv=e03d7145…。v7 mpv为同代公开包对应a310c262…，其余插件来自当前锁定源码构建；v7 Flutter 3.47.7引擎与Gradle缓存中的同engine JAR经同版NDK --strip-unneeded后逐字节一致。不能直接把历史17.1包不同Flutter/本机构建插件的整库二进制当成当前32位基线。包内AOT包含absolute+exact、新洞察文本及正式提交哈希，不含已否决候选参数或实验探针标记。
- 正式APK：arm64 32,764,024字节，SHA256=a76866a523802ded189c398cb82fed9ba9655d8a890c291c64b2350b47ce5313；v7 32,313,480字节，SHA256=24c38e891d23595f0429518754692a8d10e658c9ec17b4a540f8370289ba8dfc。两包证书仍b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51。SHA256SUMS.txt（220字节）自身SHA256=155f9dbb6077a467b2d6b6f8804bea63a3395db7dddd0935ca1f7983e0465a39。
- GitHub Release 416551720 已公开且latest：https://github.com/maxzrb/PiliExo/releases/tag/v26.10.18.2；三项远端digest和长度与本地完全一致。ModelScope AerithDream/PiliExo 的releases/v26.10.18.2三项文件上传并完整回读核对通过。首项上传后公开下载路径短暂404，API文件列表已确认上传成功，随后HEAD返回200；恢复后加入限次404重试完成完整回读，未更换应用镜像路径。历史草稿不删除，本次首次中断生成的草稿亦保留；实际公开Release以latest ID为准。
- GitHub和镜像上传使用已有凭据管理器/SDK登录，仅在内存使用凭据，无凭据写入源码或日志。发布状态脚本置于C:/Users/maxzr/.codex/release-publish-20261018-2，构建/测试/对齐/AOT/上传回读门禁在ignored dist/release/v26.10.18.2。
- 默认main仅README独立同步，最终提交22a11f575c95017e00c792ec4e4f13ae27a75143；回读与当前README相同，已说明实际19日发布但按用户要求沿用18.2编号。未合并应用源码到main。发布分支/标签/README推送前后多次回读Actions enabled=false，workflow total_count始终4，未新增构建或触发运行。
- 本次正式APK未再次安装真机（用户明确跳过），测试机仍为此前已确认的26.10.18/code31 b26ccb1b…手测包；不宣称正式code32首页或新的完整播放矩阵通过。旧机在相同播放核心/音频/控制代码组合上的用户确认仍有效，不能扩大到所有设备或32位真机。未对另一台当前在线设备进行安装。
- 收尾仅提交README实际发布日期、版本记录和本条状态/中文进度；正式标签继续固定fc3287c93，不改写。保留用户tmp/。下一步如有新反馈再处理，不继续音频/功耗/图标实验。


## 2026-10-19 00:21（+08:00）无人值守修复与发布准备

- 用户要求音画差阈值由0.3秒放宽到1秒，修复总丢帧重置及先告警后忽略，并发布新版本；全部完成后关机，不再询问真机验证。
- 保持80ms后单次检查、audio-pts absolute+exact、稳定mpv/音频组合；后端输出/解码分别累计，只有显式新播放会话可清空洞察历史。状态切换先设容差，再采样和发布快照；退出倍速与随后exact共用5帧。
- 5文件50项相关回归全部通过；完整静态分析0error/0warning、62info。准备v26.10.19.1 / 26.10.19+1 / code33，本机原证书双ABI构建。用户明确免除本次新真机安装。Actions仍enabled=false。


## 2026-10-19 00:26（+08:00）v26.10.19.1 发布完成与关机收尾

- 正式源码`002855a340b44f7f3a795d3452f9dba672c7eebf`，应用26.10.19+1 / Android code33。双ABI本机Gradle离线构建成功（2m23s），原正式证书签名；两架构全部7个非Dart原生库与上版一致。
- 50项功能回归及9项正式参数测试通过；Analyze无错误/警告、62info；签名、唯一ABI、ELF/ZIP对齐、FFmpeg/DEX、AOT正式元数据与禁用实验参数检查通过。
- GitHub Release [v26.10.19.1](https://github.com/maxzrb/PiliExo/releases/tag/v26.10.19.1) 已公开为latest，3资产digest/长度确认；ModelScope同目录3资产完整下载SHA256确认。默认main只同步README，提交`999a3a504daa4b2b87b119786bfd61c3c1da1a59`。Actions保持禁用，运行总数4未增加。
- 先开启5帧容差再采样/发布，后端独立累计并保留总数；1秒阈值、80ms单次exact，不引入周期重定位，不变更已验收音频和mpv。
- 用户明确免除本次新真机安装，并授权全部完成后无人值守关机；完成本条记录提交/推送及最终远端核对后，最后执行`shutdown.exe /s /t 60`。命令执行结果保存在本机ignored发布目录，最终消息报告接受情况。
- 应用源码/正式标签已推送；本条记录随后单独提交推送。用户tmp/保留，不提交。无待修复事项，下一轮从本发布继续。

## 2026-10-19 20:14（+08:00）官方 Android 9.15.0 画质策略调查

- 用户要求调查记住/手选4K、全屏等多因素下的实际降档。仅操作连接的NTH-AN00官方tv.danmaku.bili 9.15.0 / 9150300；本地提取APK SHA256=50912ade282e9fde3effe0601018c28cd35d3d2eb923a498b42ee11b1b323f41（220423137字节），JADX1.5.6定向分析，未修改官方包、root或注入。
- 新报告`docs/原版B站画质策略调查-2026-10-19.md`：按PID/Codec会话连续采集输出格式，不能把media.hncodec初始1920×1080/30或旧media.metrics当当前流。官方同一Codec会从1080初始化动态输出3840×2160；原先若仅据初始化/历史记录判定全屏隐降，需要撤回该确定判断。
- 固定片源BV1tmJz6GER1：明确全屏选4K后约4秒输出3840×2160，随后32秒、退出半屏27秒、回全屏27秒未见降尺寸。全屏1080P60/1080P/720P/480P/360P分别输出1920×1080（送显中位数60/s）/1920×1080（30/s）/1280×720（30/s）/852×480/640×360；自动全屏本机为1080、约30/s。
- 冷启动沿用4K时首次半屏输出1080、约30/s，首次全屏约3–4秒恢复4K；对应QualityStrategyProvider.hasFullscreen会话记忆和specialQualityHalfRangeFlow。显式固定切换调用setDashAuto(false)，初始半屏的有限范围可force auto；面积阈值及预测/会员/设备范围另有独立控制。
- 找到ff_player_ai_force_auto / ff_player_ai_repeat_force_auto + 行为模型在主进程启动时把auto_switch写true、userQn写0、记录has_reset的实验。仅代码存在证据，本机未证明命中，不能宣称所有人每次都被重置。
- 长按倍速约10秒及seek有效窗口未见4K降尺寸。初期自动连播下一条、HOME后以深链重开半屏页面的窗口均明确单列，不拿来证明原视频全屏暗降。主要窗口Thermal Status2，仅功能/格式验证，不作性能/功耗比较。
- 原生ijkplayer.abr_param全部算法及服务器实际配置未完全还原；无SIM，未覆盖移动网/受控弱网、无会员、其他SoC、2K/8K/HDR/杜比。报告区分实测、代码分支、默认回退值和未测范围，不称所有客户端完整统一规则。
- 关键证据与脚本在ignored tools/diagnostics/bili-quality-20261019；evidence-summary.json已按输出格式块复核尺寸/计数，evidence-manifest.json 65文件逐项SHA256通过，含原APK和关键反编译类。大小写混淆类已用名称哈希避免Windows覆盖；复杂协程用simple线性输出复核。
- 自动连播已由截图确认恢复开启，充电常亮恢复原值0；官方App已停止、PID空，设备Dozing。保留原4K偏好与HDR设置，无账户凭据写入研究文件。未构建、未安装、未改PiliExo源码/版本、未提交推送、未触发Actions。
- 开始git pull --ff-only成功，本分支与origin同步，用户tmp/原样保留。收尾仅调查报告、既有性能记录补充、STATUS和中文进度待提交；不提交APK/反编译全文/原始日志。下一轮如需扩大结论，应针对报告未测条件取实际配置和受控样本，不能重复使用旧Codec配置误判。

## 2026-10-19 20:54 官方长按倍速机制调查（仅研究）

- 用户明确要求先调查官方，不直接改 PiliExo。此前只读检查/同步完成，未写 lib/android/test；当前播放实现保持已确认正式基线。
- 从官方9.15.0 APK还原：实验/片源决定1.5/2/3倍请求；基础/临时速度Flow分离、异步10003设置；native GetMaxPlayRate按fps>=50、增强标志等限制最高2倍；解码过慢还有deviceMaxPlayRate 3→2分支。
- 确认初始化framedrop/early_framedrop默认开启，非直播high-fps=1；do_early_drop_packet解析非参考NAL，MediaCodec输出在ffp_queue_picture前调用is_need_drop_frame；动态operating-rate走setParameters，按fps×rate限15..240。不能当作已实现PiliExo方案。
- 补采前段Rendered30.9/Discarded31.9，但20:42:07存在约2406ms输出间隔，完整保留；MediaSession速度陈旧、新日志未覆盖format事件，明确限制实际倍率/尺寸推断。无效暂停轮排除。
- 结论与原始证据索引：docs/原版B站长按倍速逻辑调查-2026-10-19.md。仅新增/更新研究文档及ignored分析脚本；未构建/安装/发布、未commit/push，GitHub Actions未调用。手机停止官方App、充电常亮恢复0并息屏；tmp/保留。

## 2026-10-31 10:29 上游新增72项审查（未实施合并）

- 用户要求检查上次合并后的新增提交并判断直接/修改后合并价值。读取根AGENTS.md、HandShake技能、STATUS快照及10-17审查映射，确认实际处理边界88eca305d，不能采用更早bd5e04e5d或把审查边界当合并边界。
- git pull --ff-only确认发布分支bec0b851e与origin同步；git fetch upstream main及ls-remote确认cb17739448a73dc829e55a134ad6cf28400c814d，共72个新增提交、196文件净差异。新增docs/PiliPlus上游审查-2026-10-31.md，含72/72逐项结论、组合依赖、14项第一批建议和实施验证要求。
- 优先建议：Android17 DLNA权限、Akamai签名URL、设置搜索漏分类、直播返回归属、字幕边距、控制锁旋转、直播弹幕交互、搜索验证重试、收藏提示、启动透明状态栏、图文图片/引用块、电竞布局和稍后再看来源。
- 不能覆盖本地现有画质顺序/AudioTrackSelector/@纯函数识别器：上游新画质算法仍按数值比较ID并假定列表首项为上限。缓存音质仅适配功能，评论拆键需迁移旧值；备份需完整预检/回滚及等待Hive落盘。37a92d1fb不整搬，006c0fdd1仅修其新增buvid字段；vivo音量会话取最终受限版本，不能作为AAudio音量差修复。
- GitHub插件读取PR3365、issues3315/3323/3385；media-kit依赖compare确认6a5171f98对应源码只改Linux texture_gl.cc，Android排除。2c246b81d和ce8064747含共享Android行为，不能仅按标题排除，报告分别记录可移植编码更新片段及文本缩放风险。
- 26项git apply --check只读预检：17通过，9因本地定制/缺前置未通过；无文件/index写入。报告自动核对72项数量/顺序/无重复与Git一致，第一批14项表格一致，UTF-8读取及git diff --check通过。未运行Flutter测试、Analyze、构建或真机验证；没有本轮源码修改，不宣称任何运行验收通过。
- 原有未提交研究文档/STATUS/中文进度保留；本轮仅新增审查报告、更新STATUS快照并追加本条和中文进度。lib/android/test/assets/pubspec/.fvmrc无工作区差异，应用版本、正式标签和原生库均未改动。未commit/push/发布，未触发或启用GitHub Actions；用户tmp/不动。
- 下一步如用户要求实施，从报告第一批14项开始，在独立批次保留双后端/HDR/FLAC/8K与已验收倍速组合。建议实施或换设备前先保存现有研究与本次审查记录；未授权自动提交。

## 2026-10-31 10:32 用户明确整体适配偏好

- 用户明确表示“不喜欢分批次适配”。撤回上轮分批实施建议；后续选定Android适用改动一次性整体适配、统一回归和交付，依赖/冲突内部处理，不按功能组分轮让用户确认，不只完成14项修复便停止。
- 已修改本轮审查报告的实施方式及候选表述；技术依赖、适配风险和排除理由保留。此前日志记录原建议，历史不改写，以本条和顶部快照为准。
- 此消息属于执行方式偏好修正，尚未要求开始源码合并；本轮仍只改报告和记录，合并边界88eca305d不变。未构建/提交/推送/发布，未触发GitHub Actions。

## 2026-10-31 10:36 确定一次性整体适配的提交范围

- 用户要求基于一次性整体适配、统一验证、完整交付重新确定合并范围。本轮只做范围决策和文档修订，未授权/开始源码合并。再次ls-remote确认上游仍cb17739448a73dc829e55a134ad6cf28400c814d；本地HEAD仍bec0b851e。
- 最终建议：67项作为适配来源，含62项功能/修复与5项工具链/依赖；不是67次原样cherry-pick。覆盖此前可选Android功能，不再只做14小修后停止，也不逐批确认交付。完整来源分组和72项最终决定已写入原审查报告顶部。
- 纳入评论拆键迁移/简介过滤/来源定位/折叠分页，ZIP备份及一致性修正，缓存音质，PGC分区和选集最终修复，图文合集/卡片/主页，直播缓冲/SC/固定入口，缓存入口/惊吓片段，滚轮/侧栏/键盘/字号，账号buvid与Hive最终修复，发布输入面板，以及本机脚本和网络编码更新适用部分。
- 工具链目标Flutter3.47.9、Material1.9.0并适配本地SDK/Material补丁和必要Android/共享依赖；3.47.8仅作来源映射、不验收中间状态。锁文件按本地约束解析，不复制上游整文件或更换稳定media_kit/native媒体库。
- 37a92d1fb只取账号/模型必要接口和点赞防重入等适用逻辑，保留混合推荐/画质/音轨保障。vivo会话0e2061470+bf83cefda只采用最终厂商受限逻辑及必要JNI，不改AO/AAudio；d680e3f95修正为当前进度初始化、独立Timer和失焦/切页清理，不干扰触摸倍速；ce8064747只取共享文本缩放并补动态更新。
- 排除6a5171f98、1edcc4677、ae083b478、9378093b0四项纯平台来源；6c1b4b063由本地isMentionOnlyReply覆盖。部分提交排除无关gzip/brotli、Linux nm/DBus/MPRIS、全Android remote/fixed策略、上游数值画质算法、无关格式和非Android依赖。
- 统一验收范围已明确：数据迁移/备份持久化，既有及新增必要测试/全量Analyze/补丁与插件门禁，本机双ABI原证书打包和适用对齐，播放/字幕/PiP/通知/投屏/评论/PGC/外设/发布交互。设备或账户未覆盖项如vivo专属行为须如实记录，不能以其他设备替代验收。范围决定不等于已运行或通过这些检查。
- 自动核对：67项来源表无重复且与72项最终决定一致，62+5+4+1=72；UTF-8读取和git diff --check通过。仅更新审查报告、STATUS快照与本条、中文进度；保留原研究文档及tmp/，源码/版本/标签不变。未构建、提交、推送或发布，未触发GitHub Actions。

## 2026-10-31 11:00 用户授权整体适配，源码与统一验证进行中

- 用户明确“开始安全适配并合并”，不再等待计划确认或分批审批。pull同步；回退分支codex/backup-before-upstream-20261031=bec0b851e，原研究及审查六份文档先保存为601f09cf3，tmp/未动。
- 按88eca305d..cb1773944最终差异三方应用Android适用路径，22个冲突文件全部定向解析。排除纯平台和解码器改造，保留本地双后端/HDR/FLAC/混合推荐/文章分享及画质音轨保障；全部media_kit依赖hash/版本与既有基线一致，MpvAudioOptions/PlaybackRateCoordinator/AvSyncGuard源码未变。
- 已完成主要适配：BaseQuality调用迁移、实际轨道画质与AudioTrackSelector、匿名/登录账号buvid和Hive最终字段、旧@配置迁移、评论首屏及折叠简介过滤、备份全包预检/持久化等待/本机恢复副本和异常回滚、键盘后退Timer隔离/失焦清理/当前进度初始化、动态字体与脚本身份恢复等。
- Flutter3.47.9独立SDK位于C:/Users/maxzr/.codex/vendor_imports/flutter-3.47.9，官方tag c197ca5199e9ee5661e865596c9c07294dfab51c，engine89c39edfdfae2949f6806e4a315c0c08522238b7，Dart3.13.7；25个framework补丁全部应用。Material1.9.0与9个Android补丁通过。原SDK及旧构建树保留。
- D盘测试首轮运行停滞于洞察测试加载，终止本任务对应进程并转移独立C盘树C:/Users/maxzr/.codex/worktrees/upstream-integration-20261031/piliexo；该树源码由当前工作区逐文件同步。C盘全量测试最新175/175通过，含8项整体适配和2项Hive兼容新增回归；全量Analyze退出0，无error/warning。键盘HDR判定末次小修需随最终同步验证，不能把此前通过扩大到之后所有改动。
- Android双ABI本机构建首轮在媒体JAR下载遭遇Java PKIX证书链失败，未关闭证书校验；从旧本机构建缓存复用3份JAR，逐项SHA256与插件声明一致。重试已进入Gradle/AOT构建，结果待确认。29插件注册与README门禁通过；后续仍需正式元数据、mpv替换/签名/对齐和产物校验。
- 当前源码/锁文件已修改并部分暂存，尚未提交整合源码、推送或发布；未改版本/正式标签，未使用GitHub Actions。日志在C:/Users/maxzr/.codex/vendor_imports/piliexo-upstream-20261031-*.log。设备MEP-AN00在线，尚未对其安装或验收本轮候选。

## 2026-10-31 11:34 整体适配、本机验证与原包桌面图标调查收尾

- 67项来源一次性完成，cff93f2d7主体+d75b16c13备份导入补正；回退bec0b851e保留。d75补齐关闭评论记录时reply.json导入并在关闭重开Hive后验证，新增完整导入落盘回归。上游已处理边界cb1773944，4排除/1等价覆盖，完整72项映射在本轮报告。
- 最终177 Flutter、17 Android JVM、5 C策略测试通过，Analyze无error/warning（75info）；双ABI本机离线构建与原证书/源码/AOT/ABI/JNI/R8/ELF/zipalign验证通过。SDK3.47.9和Material1.9.0共34补丁应用。两个生产候选hash/大小、完整日志和verification.json记录在顶部与报告，不使用dev构建覆盖后的C盘输出交付。
- 独立dev包与正式候选Dart AOT一致。前两次手机拒绝安装；用户明确解锁允许后重试成功，冷启动Status ok/563ms、51应用节点、无致命异常且进程存活。测试后dev已卸载，原正式版版本/安装时间不变。脚本移除了失败后强制息屏行为，避免重新锁屏打断许可；没有绕过用户安装权限。
- 用户重新要求检查原包桌面图标。对比原包/候选编译资源一致；深浅颜色解析正确；用户停在桌面后手动深浅及白天返回auto截图均正常。本轮未复现，不能断定厂商bug或声称修复；真实定时/息屏切换仍未覆盖。恢复auto，不换主题、不清桌面数据、不改图标代码，截图留本地ignored证据目录。
- 未完成全场景人工矩阵：vivo专属/32位设备/会员和片源/双后端播放/直播PGC课程离线/PiP通知DLNA输入交互均不能由自动化或启动结果替代。整体源码交付与这些验证边界一起报告，不拆为多轮适配。
- 收尾更新报告、STATUS快照并追加本条和中文进度；不更改版本迭代记录（版本未变）。最终仅提交三份记录文件，本轮共4个本地提交领先origin；tmp/保留未跟踪，其他跟踪文件应无差异。未push、改正式标签或公开Release，未运行/启用GitHub Actions。

## 2026-10-31 11:40 用户授权发布 v26.10.31.1

- 已答复正式密钥在android/piliexo-release.jks、密码配置在android/key.properties，隔离构建树有本机副本；仅核对路径、存在与Git忽略状态，没有展示凭据内容。
- pull --ff-only已同步；远端今日无Release/tag，当前正式v26.10.19.1/code33。新版本固定v26.10.31.1、pubspec26.10.31+1、Android code34；准备更新README、版本迭代及用户可感知Release Note。
- Actions仍关闭，历史4次运行；GitHub连接器缺少Release/资产工具，按本机CLI/API发布并同步ModelScope，完成前必须校验最终包与源码/版本/原签名/原生基线及远端文件。未授权关机，不继承上次发布关机安排。

## 2026-10-31 11:49 v26.10.31.1 发布与镜像收尾

- 用户明确授权“发布新release”，并在正式包USB安装拒绝后明确“免除本次正式包覆盖检查，沿用刚通过的独立包启动结果并发布”。正式包未安装成功，原包code33/安装时间不变，未清数据或卸载。豁免和此前独立启动证据在本机产物目录，不将该项写为新正式包覆盖通过。
- 正式源码19f0fe0a8f6f1dfb98931b40e646c5f47409d5bc，tag v26.10.31.1为annotated tag并固定指向该提交；应用26.10.31+1、全局code34。67项适配代码未再改动，只有发布版本及文档更新；README、迭代记录、Release Note与工具链说明同步。元数据版本/音频9项通过，本机双ABI构建3m22s，源码1561份逐文件核对；签名、AOT元数据、JNI/R8/FFmpeg、ABI/ELF/ZIP对齐通过。
- PiliExo_android_v26.10.31.1_arm64-v8a.apk：33051087字节，SHA256 `de1add2324c0e30a9db780267d6631527d7ad851a0a626e10d600d9e58699619`。
- PiliExo_android_v26.10.31.1_armeabi-v7a.apk：32670175字节，SHA256 `0dc679f6e5bb7b7a75d1e54f8a08a5d5d04f60e4ca85905c0af622e0a9ac5077`。
- GitHub Release https://github.com/maxzrb/PiliExo/releases/tag/v26.10.31.1 已公开、非prerelease且为latest；两个APK与SHA256SUMS三资产digest/长度一致。ModelScope AerithDream/PiliExo releases/v26.10.31.1/三个文件均完整下载回读，SHA256和长度与本机一致。
- 默认main首页README独立提交ed44da301，内容与发布源码README相同，未将应用代码合入main。源码分支及tag已推送，收尾日志提交后继续推送并最终回读。Actions始终enabled=false、历史运行数4，无新构建运行，所有打包和签名均本机完成。
- 未覆盖vivo专属、32位设备、完整播放/账号权限/交互矩阵及图标实际定时切换，保持此前边界。图标原包手动深浅及白天auto正常，未声称修复。原密钥与密码只在本机ignored android文件及构建树副本，未入Git/Release；本轮没有关机请求，不执行历史关机安排。tmp/和旧发布/草稿保留，无本轮P盘映射。

## 2026-10-31 20:06 动态页UP栏显示与底部空缺调查

- 用户询问左侧竖向UP栏的人选逻辑及滑到底仍有空缺。读取AGENTS.md、STATUS及动态页控制器/视图/UP模型/HTTP/设置/通用分页控制器；INDEX.md不存在。git pull --ff-only确认与origin同步，HEAD为5ad6c9cd5，原有未跟踪tmp/保留。
- 显示顺序：Live入口、可展开直播UP、全部动态、我、服务端UP列表。客户端未对动态UP列表另做排序或按has_update筛人；has_update只控制小圆点，点击清除本地标记。
- dynamicsShowAllFollowedUp默认false：首屏portal(up_list_more=1)，后续uplist按offset分页，has_more不为true或offset空即终止。开启后首屏仍portal，再以attention/desc每页50人补关注列表，按mid去除首屏重复项，空原始页终止。开关需重启。
- 竖向UP面板末尾明确追加SizedBox(height: 200)，因此最后头像后仍有固定200逻辑像素空白；顶部横栏无此项。分页仅在ScrollEndNotification距末端300内触发；没有页尾加载/失败/结束提示，续页Error不会更新现有成功态，故缺少UP也可能与设置/接口结束/续页失败有关。未采集用户设置和实时接口，不认定具体账号缺人的原因。
- 仅更新本状态与中文工作进度，未修改应用源码、版本、构建、安装、发布、提交或推送，未调用GitHub Actions。验证限源码静态检查及git diff --check；没有宣称真机复现或修复。

## 2026-11-01 19:57 PiliPlus 2.2.0 差量审查（仅审查）

- 读取AGENTS.md、STATUS和10-31来源映射；INDEX.md不存在。pull --ff-only同步，fetch/ls-remote确认2.2.0/main均265f879fa，较实际边界cb1773944新增11提交/40文件。Release API确认北京时间11-01 15:33:43发布。
- 建议5项：fbb6ba013文集收起、9f8f49a87搜索UA（保留验证码）、29dae90ca番剧分区大选集、875afd08e滚动定位、c74127908订阅倒序/切换。当前仅审查，后续选定范围一次适配并统一验证，不重复昨日已覆盖内容。
- 36d3cb2e7仅选择性适配archive4.6.0；官方包SHA256核对后读CHANGELOG，损坏数据默认错误契约改变。本地decodeBytes无显式verify/throwOnError，升级须校验及损坏ZIP回归，未认定现版数据丢失。桌面依赖不追随。
- 悬停bdf2859b3/ac08e8ac3/51d2d5f56入口isDesktop，Android不纳入；0fa4323cb检查共享文件后确认为Linux逻辑，排除不重复试合；265f879fa仅版本号排除。Flutter3.47.9与本地原生播放库无需因本差量升级。
- 补丁check独立4项通过（fbb/9f/875/c741）；29及29^..875组合在episode_panel/video本地上下文失败，需人工适配。仅静态预检，无产品/index写入，无测试构建/设备验收/Actions调用。
- 新增11-01报告，更新本快照并追加本条及中文进度，保留此前未提交10-31动态调查。仅三份记录变动与原tmp/，未提交推送/改版本。实际已处理边界仍cb1773944，审查边界265f879fa不能当合并完成；未见必须紧急重发证据。
- 记录脚本首次因本机Python缺tzdata在任何写入前退出，随后用显式UTC+08:00生成时间完成，不安装依赖或改环境。

## 2026-11-01 20:09 用户授权安全合并并发布，源码适配完成

- 产品提交b3393285676ba86bc0155e357fd844988c578f0c，回退codex/backup-before-upstream-20261101保留5ad6c9cd5，审查记录独立8cbb12609。5项功能与archive严格校验已完成，5项排除；来源映射见11-01报告。184测试通过，Analyze0error/0warning、77info。
- 手机MEP-AN00已连接，用户明确选本次覆盖安装，不沿用上轮豁免。准备v26.11.1.1/code35及本机双ABI，原密钥仅核对存在/一致、无输出凭据。Actions仍关闭，未构建CI。发布/真机/镜像校验尚待完成。

## 2026-11-01 20:14 固定样例/参考输出回归与正式构建

- 用户更新AGENTS要求标准FATE样式的sample input/reference output，不制作测试App。新增test/fixtures/upstream_220/input.json/reference.json及说明，订阅使用固定接口响应，滚动对照固定参数，ZIP使用固定时间的标准旧格式样例及CRC/截断变体；参考输出由预期行为确定，不由实际运行自动更新。由现有Flutter测试运行器执行，不冒称FFmpeg原生FATE框架。
- 整理后185/185测试通过，新增正常标准ZIP兼容样例。首次双ABI本机构建成功4m16s，原始产物与日志保存在dist/release/v26.11.1.1/initial-build-before-fixed-fixtures/；首次元数据对应bddf36888。
- 为将新增样例/测试一并纳入正式标签，将重新生成最终提交哈希元数据和构建正式包。产品实现仍b33932856，未引入测试App，手机MEP-AN00在线；尚未安装或公开发布。

## 2026-11-01 20:24 v26.11.1.1 正式覆盖验收、发布与镜像收尾

- 正式源码a3ae6892c554ddcfcd1eb8b87f34c46423d9b5e8，产品b33932856；annotated tag固定。5项功能与archive严格校验已适配，5项范围外来源排除，实际上游边界265f879fa。
- 按新增测试要求提供固定input.json/reference.json与标准ZIP样例，185项通过；Analyze0error/0warning、77info，正式元数据9项通过，工具链/README/29插件门禁通过。未生成测试App。
- 本机双ABI最终构建完成，1563源码文件同步，原证书V2/manifest/AOT/JNI/R8/FFmpeg/ABI/适用ELF和ZIP16KB检查通过。全部7个非Dart库与v26.10.31.1逐字节一致，保留已验收播放参数。
- PiliExo_android_v26.11.1.1_arm64-v8a.apk：33325519字节，SHA256 `7d153ff1f253affb7944f22d64fdb9310ecc2ae737950fea5c20893538361569`。
- PiliExo_android_v26.11.1.1_armeabi-v7a.apk：33055199字节，SHA256 `e28bd09f80348ec3be20d10bf3d473fcfe7e30fec8af5fbc30ad08b2159f5139`。
- 手机MEP-AN00从code34覆盖至code35并进入首页通过，包名/首次安装时间保留（覆盖前UID未采集）；无检查范围内启动致命异常且进程存活。首次安装被手机拒绝，用户解锁允许后重试成功；旧脚本因Android17使用appId而未采集覆盖前UID，已保留原安装结果并续做首页检查，不重复安装、不宣称UID实测一致。仅覆盖安装/首页启动，未扩大为真实账号搜索风控、全部PV/订阅/播放交互或32位实体设备完整验收。
- GitHub https://github.com/maxzrb/PiliExo/releases/tag/v26.11.1.1 已公开、非预发布且为latest；双APK与SHA256SUMS三资产digest/长度一致。ModelScope三个文件完整下载回读SHA256/长度一致。正式源码分支/tag已推送；默认main仅README独立提交5cf15f8b00ab39f80e05f8df2b4430d8c7d99190已推送。
- Actions保持enabled=false、历史运行数4，全程本机构建/签名；密钥/密码/令牌未提交或上传。原tmp/及历史版本保留，无本次关机安排。收尾三份记录随后提交并推送核对。

## 2026-11-01 20:25 远端发布最终复核

- GitHub latest/title/tag均v26.11.1.1，非草稿/非预发布，三资产digest与长度再次匹配本机；annotated tag peeled固定a3ae6892c，源码分支及main独立README与远端一致。Actions仍关闭，运行数4。
- 85a2e2fab收尾三份记录已推送；本条补记与工作分支快照随后提交推送。产品源码和正式tag不变，工作区仅原tmp/未跟踪。

## 2026-11-04 20:44 HDR热切换与近期上游源码适配完成，构建验证中

- 新会话读取AGENTS.md、STATUS和11-01上游映射；INDEX不存在。pull --ff-only同步，fetch上游从265f879fa更新至c7ff9683c，共19项。原HEAD db143d184创建回退分支，未跟踪tmp/不动。用户明确禁止未经指定使用computer use，本轮完全未使用。
- 第1步热切换已单独提交23bdb80；第2步上游适配83f3d246f，来源16功能/修复+1依赖选择性适配/2排除，完整映射在11-04报告。两个本地提交暂未push，应用仍26.11.1+1/code35，不改tag/Release。
- 当前页HDR更多菜单按实际后端双向切换；保存毫秒进度与播放意图，零进度不应用片头跳过/路由起点；不改全局默认，沿用既有基础倍速。重复点击/加载中保护、失败回退与锁清理已用固定样例验证；不宣称无缝切换或真实设备解码已验收。
- 209/209 Flutter通过（较185基线新增24），Analyze0error/0warning、77info，工具链/README/29插件门禁通过。首次全量208过/1失败为测试首帧调度采样，补充稳定帧后同一参考值通过。主D盘旧依赖导致archive编译失败后转既有C盘测试；未修改归档实现来迁就旧依赖。
- 依赖仅升级固定DLNA fe347512、文件选择器13.3.2及必要插件族（Android2.1.3、darwin2.4.2、linux2.0.3、web4.2.0）和vector_graphics1.2.6。保留media_kit全部hash/版本、Flutter3.47.9/Material1.9.0。C盘Windows插件symlink失败通过ignored生成目录junction解决，不改变系统权限。
- 本地双ABI Release及Android JVM验证进行中，1564产品输入已与83f3d246f逐字节核对，元数据显式记录canonical提交；证据dist/integration/hdr-switch-upstream-20261104/。未安装手机、推送或发布，未调用Actions/Computer Use。

## 2026-11-04 20:58 HDR热切换与上游安全适配最终收尾

- 最终源码9d751a4754c365bfbf96cfb1586da87e117a25bd；末次将4处上游注释中文化后固定该提交，功能与209项通过时一致。23bdb80为热切换，9d751a475为上游适配；上游实际处理边界c7ff9683c，完整19项映射无重复，2项纯平台永久排除已登记。
- 209 Flutter通过，Analyze0error/0warning（77info），工具链/README/29插件门禁与UTF-8/diff检查通过。Android JVM17/17，0失败/错误/跳过。本机离线assembleRelease1m59s、JVM任务1m38s通过，未构建独立测试App。
- 初次在线构建停在Gradle引擎JAR下载，终止本任务进程后改离线；首轮离线未命中io.flutter仓库来源缓存。核对JAR实际存在，恢复此前构建进程FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn后离线成功，没有关闭TLS或改仓库产品配置。初次83f3d246f元数据和未完成构建仅作历史诊断，不作为最终交付。
- 最终1564产品输入逐字节与canonical匹配；原正式证书V2、包名/26.11.1/code35、双ABI/AOT嵌入提交/ChromeOS JNI/R8 FFmpeg/适用ELF和ZIP16KB验证通过；每ABI7个非Dart库与上次正式发布相同。倍速/音画同步/音频参数核心文件与会话前一致，GitHub workflows与版本code未改。
- PiliExo_hdr-switch-upstream-20261104_arm64-v8a.apk：33317327字节，SHA256 06605f9a2cb5cfe0e42b4a6f998ae491813c17b169801093765dffe2f0c2c5b4。
- PiliExo_hdr-switch-upstream-20261104_armeabi-v7a.apk：33051103字节，SHA256 71bab14558ff9c3924c4d30b95394481a1fd3aae527ffa2e964514a9f1d3e7ee。
- 证据dist/integration/hdr-switch-upstream-20261104/verification.json与build-request.json及完整日志；APK为本地验证候选，尚未在手机安装或实播。当前正式v26.11.1.1和tag保持不变，不沿用旧发布设备豁免或首页启动结果充当本次热切换验收。
- 收尾更新审查报告、STATUS及中文进度，未改版本迭代记录；三个本地提交不push，原tmp/不动，跟踪文件收尾后干净。未触发Actions、未使用computer use，密钥/密码/令牌未入Git。

## 2026-11-04 22:44 用户追加ADB实播，发现并修复两个交接边界（验证中）

- 用户明确“adb测试一下/继续”；不使用computer use，仅ADB shell/UI XML/截图/媒体会话。MEP-AN00（序列MEP-AN00）arm64/API37在线。覆盖前原正式APK完整拉取，SHA256与v26.11.1.1的7d153ff1...一致；appId10406、firstInstallTime2026-09-02 15:19:05已采集。
- 手机多次拒绝streamed install（INSTALL_FAILED_ABORTED/User rejected permissions）；用户明确允许后原候选9d成功覆盖。修复256包流式仍被直接拒绝，改ADB原生--no-streaming -r成功，不绕过权限、不清数据/卸载。设备当前安装25658abea包，SHA2567f77fbc6ac98286feb24f6bb0f74a3f9ec066f40006e3a122868d85249831def完整回读匹配；新3afd尚在构建。
- 固定片源BV1tfei6MEMn，真实126/DolbyVision/3840×2160/23.976fps，已观察c2.qti.hevc.decoder硬解。原候选正常播放E→mpv实测107033→108099ms、1.5x继续；暂停mpv→E实测54928→54929ms、1.5x保持并有画面。首次片尾拖回实际续播但旧playWhenReady仍false，切换误暂停；256在入口合并实际isPlaying与意图，并新增固定参考样例，210/210通过。
- 暂停E→mpv则进度228003ms/1.5x保持，但视频区域全黑；提前挂载纹理仍未通过真实首帧检查。确认暂停下滑动进度能重绘且不播放。3afd补等待VideoController.rect有效后精确seek同一位置一次，检查播放器、来源及暂停意图有效；不是周期seek、不改倍速/AV同步策略。5秒无尺寸超时保留加载，不当作解码失败。
- 固定ADB输入/参考值/实际输出、菜单/洞察/截图/媒体会话证据在dist/integration/hdr-switch-upstream-20261104/device-adb/；fixed-output.json当前含失败样例，不能当全部通过。最终3afd候选目录adb-final/，中间256目录adb-fix/、原9d根目录均保留作诊断。
- 设备在暂停检查中曾息屏导致全黑截图；已区分全屏息屏与产品视频区域黑屏。临时svc power stayon usb，原stay_on_while_plugged_in=0保存在device-adb/power-setting-before.json，收尾必须恢复0，不强制息屏。原生代码/依赖与同日17 JVM基线一致；当前最终构建与实播进行中，不推送、发布或改版本。


## 2026-11-04 23:12 ADB最终修复包覆盖与7项实播收尾

- 最终源码3afd7fa1cc76b5d2c3d99317f411467216590dcf；25658abea修正片尾拖回实际续播而旧意图false时误暂停，3afd修正暂停Media3→mpv首帧黑屏（等待有效输出尺寸后向原位置精确seek一次，仅限同播放器/同来源且仍暂停）。原倍速/音画同步/音频参数核心策略不变。
- 最新210/210 Flutter通过、Analyze0error/0warning、77info；本机离线双ABIRelease3m10s通过。1564输入、AOT提交/manifest/原证书V2/JNI/R8/FFmpeg/目标ABI/适用ELF与ZIP16KB再次核对；每ABI7个非Dart原生库与正式v26.11.1.1相同。Android17项JVM复用同日原生未变基线，未将其宣称为最后Dart修改后重跑。
- 最终arm64 APK SHA256 4bf3543f8f7811e2b6cdeda12eaaa38b8e6b1f1bac50e98515aa73577761ce78，33317327字节；v7 e5b65f34a540b28a1d656eb96693cb27cd1edef0c4014b94dbdd51c5d4a80295，33051103字节。最终产物仅使用adb-final/目录，旧候选保留但已被替代。
- 用户允许重试后，--no-streaming -r进入手机原生继续/继续安装及指纹验证；普通确认经ADB执行，指纹由用户本人完成，未改变系统安全开关。安装Success，完整拉回installed-final.apk与4bf...匹配；覆盖前后appId10406、firstInstallTime2026-09-02 15:19:05相同，未卸载或清数据，版本仍26.11.1/code35。
- 固定片源BV1tfei6MEMn/画质126：竖屏暂停E→mpv 120798→120798ms、mpv→E 120798→120829ms；播放E→mpv 132094→134008ms、mpv→E 168001→170040ms，均保持原状态及1.5x，实际后端正确、画面正常。片尾279571ms暂停后拖回到55089ms实际自动续播，再E→mpv 111001→113029ms保持PLAYING/1.5x。全屏暂停mpv→E及E→mpv都152861→152861ms、1.5x且正常画面。合计7项通过。
- 脚本输入前置与判读问题均保留证据：媒体遥控暂停未建立输入，改产品按钮+会话核对；一次uiautomator返回旧树导致洞察假阴性，原final-output-first-attempt.json保留，新鲜XML/实际截图确认Media3后补记，不将旧树当产品失败；全屏菜单滚动后找到切换入口。无独立测试App、不从实际结果生成参考答案。
- 最终证据device-adb/device-verification.json、final/fullscreen/ended-switch-input/reference/output及截图/XML；adb-final/verification.json已标记设备范围仅arm64。全部应用PID日志19416行未命中FATAL EXCEPTION/Fatal signal/Unhandled Exception/MissingPluginException/dlopen failed；不扩大为全系统无错误、音质或色彩测量通过。
- 测试后am force-stop结束测试播放；临时stay_on_while_plugged_in从USB常亮恢复原0并回读确认，不强制息屏。没有继续操作账号/点赞/关注等交互。测试结束的额外导航不计入固定7项验收，不宣称逐页持久化、全部横竖屏或后台矩阵完成。
- 更新STATUS、11-04审查报告、中文工作进度；不改版本迭代记录。原公开版本/tag、GitHub Actions保持不动；不push/发布、不使用computer use，原tmp/保留。收尾记录随后本地提交，目标跟踪文件干净。


## 2026-11-04 23:24 长按松手后半秒恢复丢帧排除

- 用户明确要求松开手指退出长按快进时的零点几秒丢帧不再记录。本轮仅修改洞察统计口径：setLongPressStatus(false)在恢复基础速度前开启500ms排除窗口，先结清之前真实丢帧，窗口结束时主动poll一次mpv并发布过滤快照，再关闭排除，防止每秒采样延迟补算。
- PlaybackDropAccounting新增恢复期状态，窗口内全部增量只进入原始/排除诊断数，不进入总丢帧、近期丢帧或新增告警；之前真实累计不清除，窗口结束后第一帧即正常计入，不再沿用退出切速的剩余五帧额度。普通切速/进入快进仍保留原五帧规则。
- 再次长按和手动选择倍速提前结清旧窗口；切源和最终销毁取消一次性计时器。只新增松手时的一次500ms边界采样，不增加周期采样或seek，不修改PlaybackRateCoordinator/MpvAudioOptions/AvSyncGuard及80ms一次同步恢复策略。
- 新增test/fixtures/long_press_drop_recovery固定input.json/reference.json/README与现有Flutter运行器测试，共9组：恢复期80帧全排除、历史保留、exact/后端清零、剩余额度关闭、恢复后立即计数、再次长按、切源、跨秒和普通切速不变。参考值手工确定，不由实际结果生成，无测试App。
- 既有C盘树同步本轮文件后flutter test --no-pub全量219/219通过。flutter analyze --no-pub --no-fatal-infos退出0、0error/0warning、77info；最初不带no-fatal-infos退出1仅因已有info，保留初次日志，未改产品代码压制分析。日志在C:/Users/maxzr/.codex/vendor_imports/piliexo-long-press-drop-{test,analyze,analyze-infos}-20261104.log。最后只澄清注释/旧普通切速样例名称，不改已测行为。
- 本次未重新构建APK或进行新的设备长按实测。手机仍为上轮3afd的已验收HDR切换候选，不能说手机已应用本次500ms统计调整；原双ABI构建/7项实播记录仍只对应3afd。无版本更改、Actions、computer use、推送或发布。
- 更新STATUS及中文工作进度，本轮代码/固定样例/记录随后本地独立提交，预计领先origin7提交，跟踪文件收尾后干净，仅原tmp/未跟踪。


## 2026-11-04 23:30 用户授权正式发布v26.11.4.1，准备源码与本机构建

- gh读取远端Release确认当天尚无v26.11.4.N，上一正式v26.11.1.1/code35；pull --ff-only显示已同步。Actions enabled=false/历史运行4，保留已有草稿与历史标签，不触发Actions。GitHub连接器无Release资产上传接口，使用已有本机gh及既有发布助手。
- 正式版本更新为26.11.4+1/code36，README/版本迭代/七条用户可感知发布说明同步。上一219项回归和77info基线有效，将在正式元数据下验证并本机离线双ABI构建/原证书签名。正式包覆盖首页成功后才公开发布；不把旧3afd实播当最终code36已安装。
- 当前7项本地改动提交及版本准备提交均待本轮发布时推送；原tmp/保留。凭据仅从本机ignored签名配置和已有发布凭据管理器读取，不进入Git/输出/Release。


## 2026-11-04 23:40 v26.11.4.1 正式发布与镜像校验完成

- 用户明确“发布release”，远端当天无已有正式编号，故采用v26.11.4.1/26.11.4+1/code36。正式源码cf153d117bb9565d710f67891ba6ecbcc2628022，annotated tag固定，包含此前HDR热切换/上游适配/两处真机边界修复及aec04db40的松手后500ms统计排除。
- 原荣耀设备离线，ADB仅见127.0.0.1:16384/API32/型号23116PN5BC。用户明确回复“本次跳过安装验收，直接发布”，本次发布允许按该覆盖指令跳过仓库安装门禁；device-release-check.json/gate.json/verification.json均记录豁免且不标记安装成功。未操作另一台设备，未沿用旧3afd实播当code36设备验收，也未再次索要许可。
- README/版本迭代记录/七条Release Note/发布流程当前测试版本同步更新。219项Flutter在最终发布元数据下通过，Analyze0error/0warning、77info，Flutter3.47.9/README/29插件注册校验通过；pub get --offline成功，无测试App。
- 本机双ABI Release离线构建2m51s，1564产品输入与canonical逐字节匹配；manifest包名/26.11.4/code36、AOT正式提交、原正式证书V2、DEX注册/ChromeOS JNI、R8 FFmpeg、ABI/适用ELF与ZIP16KB校验通过。每ABI7个非Dart原生库与v26.11.1.1一致。原生17项JVM使用同日通过基线，非本次重跑。
- PiliExo_android_v26.11.4.1_arm64-v8a.apk：33321423字节，SHA256 `440c103e9d843dc8dc02487ce4e452bc16df5497a71adc08f43105152ebd7b5d`。
- PiliExo_android_v26.11.4.1_armeabi-v7a.apk：33059295字节，SHA256 `f892000c2832d3061b49f2c0c2e36932ec17759827aa2eeb477cd671328261af`。SHA256SUMS.txt 218字节，SHA256 cb152c170234680c088b9e93ba31b0e1a108ec927a8cf8df505af31f602b80ed。
- GitHub https://github.com/maxzrb/PiliExo/releases/tag/v26.11.4.1 已公开、非预发布且为latest，tag/title完全一致，三资产digest/长度与本机一致。ModelScope releases/v26.11.4.1/同名三个文件逐个完整下载回读，SHA256/长度全部相同，准备完成后才公开Release。
- 源码分支与tag已原子推送，默认main仅README独立提交dd518a1a324ab81750ed741cfee306b5893d7aa3已推送并与远端一致。GitHub Actions前后enabled=false、历史运行4，全程本机，不使用computer use；旧草稿/Release/tag均保留，无密钥/密码/令牌入Git或上传。
- dist/release/v26.11.4.1/保留build-request/verification/gate/published/device-waiver、双APK/校验和、签名/manifest/mapping与完整日志。500ms恢复期及新正式包未实机追加验收；上一轮Honor/DolbyVision7项实播证据保留为3afd范围。原tmp/及历史产物不动，无本次关机请求。
- 本收尾记录随后单独提交并推送，正式tag仍固定cf153d117，不重打已公开资产；最终复核源码分支/main/tag/Release/latest与Actions状态。

## 2026-11-09 16:18 v26.11.9.1 正式发布、双端镜像与真机验收完成

- 用户明确“发布release”并要求ADB核验；正式版本最终为v26.11.9.1（26.11.9+1/code37），源码959c3b825b67cc22ae8c8a9a7da2c0cc6fb3de2e，annotated tag固定。上游c7ff9683c..86f4759d4共34项中纳入25项、排除9项，另完成图片瞬时失败重试；保留本地HDR双后端、FLAC、混合推荐和长按倍速策略。
- 本机双ABI Release构建128.6s成功，原正式证书V2签名；arm64包32222969字节/SHA256 97ec2e191420e5c0586a0976fd041bae732e1e67c9c36518599dd923e9ba8d17，v7包32340398字节/SHA256 5e5505519ee6411a2379ecaeb044135baa56ea27820f9c833706d0e8c99acffd，SHA256SUMS.txt 218字节/SHA256 edcee3b232a19ceeafd7336b0cf6376ba13f4e3691e583aad871d480f5fa8a42。产物保存在dist/release/v26.11.9.1/。
- GitHub Release已公开、非draft、非prerelease且为latest：https://github.com/maxzrb/PiliExo/releases/tag/v26.11.9.1；发布时间2026-11-09T07:46:17Z。三资产state均为uploaded，size/digest与本机一致。annotated tag对象fa6b050d2925583e97f8995ba7df3f53ba5a2820，peeled提交959c3b825；发布分支已推送。
- ModelScope releases/v26.11.9.1/三文件上传成功；逐个请求返回HTTP 200，长度分别为32222969、32340398、218，完整下载回读SHA256与本地完全一致。上传报告为3个文件已提交、0失败。
- 正式arm64包已覆盖安装到MEP-AN00（Android17/API37），versionCode37/versionName26.11.9；firstInstallTime保持2026-09-02 15:19:05，安装包完整回读SHA256与GitHub/ModelScope arm64资产一致。强制冷启动Status ok、COLD、264ms、pid18071，首页97个语义节点；检查范围无FATAL/Unhandled/MissingPlugin/dlopen。
- 默认main的README独立提交dd3485a52已推送；Actions保持enabled=false，本轮无GitHub Actions构建。签名密钥、密码和访问令牌未提交或上传；原tmp/保留，误生成的仓库根目录空文件$null与$png已清理。
- 测试边界：此前完整Flutter套件228/228通过；加入图片重试后新增固定样例1项及HDR/音频焦点/播放状态12项通过，Analyze 0error/0warning（74info）。最后一次全量单进程复跑在测试文件加载阶段停滞，单独运行该文件通过，因此不宣称最终全量为229/229。未完成真实音频焦点抢占、线程式评论完整交互、离线播放或DLNA/HDR完整实播矩阵。
- 本轮发布记录随后以独立docs提交推送，正式tag和已公开资产不重打；发布源码与tag固定959c3b825。

## 2026-11-10 10:41 ADB 视频下采样核验

- 已通过 ADB 核验 MEP-AN00 / Android17 上 v26.11.9.1 正式包的视频缩小链路。固定片源 BV1Z6W46AELH / 3840×2160 HEVC60 HDR：Media3 独立视频层 sourceCrop=3840×2160，竖屏 displayFrame=1263×710、composition=DEVICE；高通 Composer 视频管线为 SDE/DPU。mpv 在竖屏和横屏均保留3840×2160 SurfaceTexture，最终在 Flutter 图层内缩小。
- 系统 dump 未暴露滤波核，正式包 run-as 报 package not debuggable；没有直接读取 mpv 运行时 dscale 或 GPU sampler。双线性仍根据对应源码 FilterQuality.low / dscale=bilinear 判断，不表述成 ADB 独立测量。安装包完整回读 SHA256 与正式 arm64 包97ec2e19…a8d17一致。测试播放已停止并返回桌面，未修改系统设置、应用源码或安装包；未构建、未触发Actions。
- 报告：docs/视频下采样ADB核验-2026-11-10.md；原始dump/截图/XML/安装包在tmp/downscale-20261110/。只运行真实正式应用与固定片源，未新建测试应用。
- git pull --ff-only显示Already up to date；会前仅tmp/未跟踪。新增核验报告并更新STATUS/中文进度，未提交、未推送、未改版本或正式标签。

## 2026-11-10 10:54 Hills mpv HDR原理与迁移评估

- ADB回读本机Hills com.mountains.hills 1.11.0/code4139并静态核查：MPVView为原生SurfaceView；HDR有效时设置gpu-next、target-colorspace-hint=yes和定制android-hdr-probe=yes。原生库包含NativeWindow dataspace设置/读回、BT.2020/PQ目标、失败回退与原dataspace恢复；代码及日志表明使用同一EGLSurface，未发送HDR元数据。
- 可在PiliExo独立实现该路线，但必须同时修改原生mpv与SurfaceView输出，绕开普通Flutter Texture；不能只复制配置或直接替换含宿主授权检查的Hills库。未启动Hills实播、未改变其设置、未绕过授权，未证明其实际输出位深/色准/DV或HDR10+完整直通。未改应用代码、未构建安装、未触发Actions。
- 报告：docs/Hills-mpv-HDR原理与迁移评估-2026-11-10.md；样本与反编译证据在tmp/hills-hdr-20261110/，不加入应用源码或发布包。
- 保留前一轮下采样诊断文档改动，本轮追加报告/状态/中文进度；未提交、未推送、版本保持v26.11.9.1。

## 2026-11-10 13:13 mpv原生HDR与Dolby Vision Profile 5迁移验收

- 当前分支`codex/mpv-native-hdr`，基于`77e7e0ffb`；正式mpv核心和音频策略不替换。新增默认关闭的实验设置、独立SurfaceView、dyn-load libmpv client、NativeWindow dataspace配对、gpu-next/RGB10_A2/BT2020_PQ输出、P5软件解码策略和Media3自动回退。正式v26.11.9.1版本/tag未变，改动未提交或推送。
- 本轮先修复两处真机阻断：`target-peak=460.0`改为整数；mpv HDR初始失败回退到Media3时补传页面onInit，避免实际已播放但控制层不挂载。后续验证所有路径均使用正式应用入口和固定片源，没有独立测试App。
- MEP-AN00/Android17/API37 arm64确认：在线BV1tfei6MEMn为DV Profile8/HLG输入转PQ，BV1Z6W46AELH为HDR10/PQ 4K60；SurfaceFlinger均为RGBA_1010102_UBWC、dataspace `0x09c60000`，洞察显示“mpv 原生 HDR / PQ / 10-bit”。BV1rp4y1e745 4K120有明显丢帧，未通过流畅性要求。
- 固定`dv-p5-five-frames.mp4`（5帧/约0.083秒）真机输出`profile=5`、`hwdec=no`、`colormatrix=dolbyvision`、`gpu-next`、参数43和BT2020/PQ；紫蓝色画面与桌面libplacebo参考一致。为避免短样本频繁起止导致加载遮罩，另以600次无损流循环生成10.033秒/602帧诊断输入，dvcC与每帧RPU保留、软件解码无错误，设备连续播放未再出现加载遮罩。
- 全屏和竖屏返回后，双行字幕、滚动弹幕、进度条、暂停按钮同时显示；按钮实际把系统媒体会话切到PAUSED。退出播放页后活动SurfaceView消失。测试后实验开关恢复关闭，ADB reverse和本地HTTP服务器已清理。
- 本地FATE/组件/回归：P5 metadata、软件解码帧校验和、libplacebo RGB参考通过；policy2、HDR routing5、subtitle2、playback state1、audio options5、rate12、avsync3、drop17通过。`lib test tool` Analyze为0 error/0 warning/74 info。测试缓存曾出现Flutter PathExists竞态，移走生成缓存后重跑通过，不是产品失败。
- 双ABI本机Release构建成功，普通arm64候选32480971字节/SHA256 `04ffad8bc873137cefc03694af5fdf2dd9b24d7550781e74cf76c13eb64ed83f`；v7候选32555244字节/SHA256 `43d45e7cb2af9f0a58be92f25ac11b9617fcfd63d7226b10d1f7898fb2eb2d87`。两包原正式证书V2签名、16KB对齐通过。正式核心`libmpv.so`、FFmpeg JNI、Flutter、media-kit helper/event loop及datastore库逐字节未变；新增`libpiliexo_mpv_surface.so`，Dart AOT与重建的`libdartjni.so`变化。
- 普通arm64候选最终覆盖安装成功，`pm path`完整回读SHA256与候选一致，firstInstallTime仍为2026-09-02 15:19:05，冷启动288ms；随后在线HDR再次确认mpv原生PQ输出。已force-stop测试播放并回桌面，未改系统常亮设置。
- 产物与证据：`dist/integration/mpv-hdr-20261110/`含双ABI候选、SHA256SUMS、native-comparison、verification、README及diagnostics固定P5包；原始截图/日志/XML在`tmp/mpv-hdr-native-20261110/`。报告：`docs/mpv原生HDR迁移与P5验证-2026-11-10.md`。
- 边界：在线DV样本是Profile8，不能记为P5；普通MediaCodec P5硬件RPU修正未实现，P5走软件解码。4K P5长片性能、4K120流畅性、API28-36、PiP/后台、仪器色准、DV/HDR10+/HDR Vivid动态元数据完整直通未通过或未覆盖。

## 2026-11-10 15:55 mpv HDR 偏灰定位与 EGL PQ 候选

- 用户反馈同一 HDR 画面下 mpv 原生输出比 Media3 偏灰。复核 Hills 调查：Hills 也只设置 BT2020/PQ dataspace，日志明确 `no HDR metadata`；Android NDK 对 GPU 渲染层没有公开的 mastering/MaxCLL 提交接口，Media3 的静态元数据来自 MediaCodec 输出格式而非应用层。不能把“未提交元数据”单独当作迁移遗漏。
- 当前候选有两个偏差：`MpvHdrPolicy` 固定 `target-peak=1000`，而设备 `desiredMaxLuminance=460`；最终普通候选又使用未打 `android-egl-bt2020-pq.patch` 的正式 libmpv，只做了 NativeWindow dataspace 标记，EGLSurface 仍是默认色彩空间。
- 已修改：默认不写死 target-peak，由原生读取显示器 HDR 峰值（本机 460）；正式核心不支持 `android-hdr-probe` 时降级为 dataspace-only 而不让整条原生输出回退；峰值无效时回退 1000。`MpvHdrPolicy` 单测 2/2 通过，改动文件 Analyze 无问题。
- 已用带 EGL PQ 补丁的 arm64 libmpv（SHA256 `b895a6c5a26b5e170a7e61787495ee53cb4a5aba6fbb88a5c3a192f93f9c8daa`）打包候选 `tmp/mpv-hdr-native-20261110/PiliExo-egl-hdr-arm64-peakfix.apk`，SHA256 `3da9316947275bd66ba00b712d9868724373e18e2b1b9d993889a8f4c0016b79`；该包已覆盖安装成功且 `pm path` 回读一致。补上可选选项/峰值回退后另构建源码完整候选 SHA256 `ee4d84d3b215cce344f2b0f7b9291ff12876cf9ed7485e5506dd5757767fc414`（未安装）。
- 设备日志确认原生会话 `target-peak=460`、`format=43`、`dataspace=0x09c60000`、`android-hdr-probe=yes`、`gpu-next`；但同帧 Media3/mpv A/B 截图被微信通知打断，未取得干净对照，不能宣称偏灰已修复。待用户不占用手机时补做暂停同帧截图与像素统计。
- 本轮未重新跑全量测试，未提交/推送/发布；正式版本仍 v26.11.9.1。

## 2026-11-10 16:52 mpv HDR 偏灰接手修正与 FATE 数值回归

- 读取 AGENTS.md、STATUS.md 和现有两份 HDR 报告，INDEX.md 不存在。分支 codex/mpv-native-hdr 原有大量未提交改动全部保留；git pull --ff-only 因没有 tracking branch 未合并，未自行改变分支或远端。
- 纠正15:55结论：target-peak=460 会在 mpv 内部映射，不是只告知面板亮度；“GPU 无元数据接口”过宽，设备提供 EGL SMPTE2086/CTA861.3 扩展。此前同帧验证未完成，不能当作已修复。
- 本轮实现：PQ完整范围10000、tone/gamut clip、禁动态峰值/逆映射/对比度恢复；Kotlin删除面板峰值覆盖。配套核心新增 android-hdr-signal-passthrough（默认关闭），HLG保留编码及1000参考条件并切换HLG EGLSurface；PQ可用静态元数据按EGL单位提交/查询，未知字段不伪造，源切换清理旧值。JNI按video-target-params核对PQ/HLG及dataspace，旧核心拒绝新选项时回退Media3。
- FATE：同一份libplacebo静态库、MEP-AN00/API37离屏EGL；PQ20点误差≤0.000606147、HLG7点≤0.000024，元数据5行整数完全匹配独立参考。旧460自动策略100/203/460/1000nit灰阶分别约71.713/128.186/248.799/457.417nit。输入/ref、C命令行运行器及Python构建运行命令均入仓，不创建测试App。
- 验证：policy2、routing5、player_switch10、audio_options5共22项通过；测试缓存先出现加载停滞/PathExistsException，隔离生成缓存并逐文件重跑通过。改动Dart分析0error/0warning/4既有info；双ABI mpv编译成功、55个导出含JavaVM、无RPATH、ELF 16KB对齐；最终Flutter Release双ABI本机构建成功。原证书打包/对齐和最终哈希见dist/integration/mpv-hdr-gray-20261110/verification.json。
- 原生源码仅应用JavaVM兼容及本轮HDR补丁，未应用AudioTrack实验补丁；静态依赖复用C:/Users/maxzr/AppData/Local/piliexo-native-audio-20261018/prefix。隔离mpv源码/构建在tmp/mpv-hdr-gray-source与tmp/mpv-hdr-gray-build。arm64构建安装步骤更新了该本地prefix中的libmpv，不影响历史APK；候选实际用隔离构建产物，源码/补丁哈希记录随候选保存。
- 边界：手机在首次FATE通过后断开ADB；第二次重复调用设备不存在，未计为通过。运行器首次通过后已删除设备二进制；早期手动输入文件/data/local/tmp/piliexo-hdr-color-input的清理因设备断开未执行，下次连接可删除。未操作手机界面、未用computer use；新候选未覆盖安装、未同帧Media3 A/B、未核验App实际EGL元数据接收或仪器色准。P5/动态元数据/倍速听感及新核心长期稳定性没有新增真机结论。
- 记录：新增 docs/mpv-HDR偏灰修正与数值回归-2026-11-10.md，更新patch README/sources、样例README、STATUS及中文进度。正式版本不变，未提交/推送/发布；工作树仍不干净，确认屏幕效果后再考虑独立提交，暂不把候选当正式发布。

## 2026-11-10 17:45 真机元数据分流、软解误报与评论区回顶修正

- 用户恢复ADB后，signal候选覆盖成功且完整回读SHA ca125645…，firstInstallTime保持。自动审批拦截包含APK回读/启动视频/临时清理的组合命令，仅返回blocked by policy；改为独立只读回读成功，后续视频操作由用户手动完成，未重试自动启动或用computer use。
- 同源52.824秒暂停对照存在解码帧差，不能直接做屏幕像素色准结论。SurfaceFlinger：Media3 BT2020_ITU_PQ/types1，mpv GPU硬解BT2020_PQ/types0；用户临时关闭硬解后mpv/types1。证实静态元数据在硬解链路上缺失，不能把此前峰值改动视作完全修复。
- 新增FFmpeg补丁ffmpeg-mediacodec-hdr-static-info.patch（原基线与归档字节一致，patch check通过）：25字节CTA Type1输出格式转AVFrame；7组独立输入/参考在设备CLI通过。双ABI重链本机原证书static候选安装成功，但硬解metadata仍0，因此继续补硬件帧ff_decode_frame_props以保留容器coded/decoded side data。未改音频/倍速策略。此最终补偿尚未取得新会话验收。
- 本地构建修复：复制libavcodec.pc后曾被Meson缓存选回旧库；显式pkg_config_path与clearcache后已核对build.ninja绝对引用隔离libavcodec.a。CONFIGURATION的旧反斜杠替换破坏数组引号，改用json.dumps生成合法C字符串；另保留原Libs依赖，解决webp/dav1d静态重链。一次失败后打包误读旧库被哈希检查识别，未安装该旧库包。最终库arm64 f8f4f121…，v7 f5b563a3…，55导出/JavaVM、无RPATH与16KB ELF对齐通过。
- 用户“还是软解”对应洞察误报：PID5818系统组件c2.qti.hevc.decoder及hw-video-codec已确认，原生日志hwdec-current=mediacodec；旧UI只看hwPixelformat为空便标软解。已改用实际hwdec-current，空值保持未知，固定输入/ref新增回归。
- 用户追加评论区快速回顶抽动/变糊：VideoHeader折叠约束会缩小原生播放窗口，返回时反复放大。新增FixedVideoViewport，在Media3/mpv原生路径只裁剪可视区域，保持完整视频布局；真实VideoHeader的6阶段固定滚动输入/ref通过，视频400x225和元素身份稳定。新增fixed_video_viewport.dart、对应测试/fixture/ref，修改pages/video/view.dart。
- 本地验证：policy3、routing5、player_switch10、audio_options5、viewport1，累计24项定向通过；7文件Analyze 0error/0warning/4既有info。最新Flutter双ABI Release构建105.8s通过，最终原证书候选PiliExo-hdr-scroll-arm64-v8a.apk SHA8339bc6cbd3ff0ed659c3dd8de5a055545982d325f371d9159638dae7f963b32、v7 SHA4dd0b5a2cb74f05245567306365d226c9208076a04797842304258fa97979e8c。dist/integration/mpv-hdr-gray-20261110/含SHA256SUMS/verification/README，历史阶段包保留。
- 当前设备边界：context阶段安装命令Success，但未获取新会话/完整APK回读；手机随后断开ADB。最新scroll合并候选未安装，已异步请用户恢复连接；另一问“回顶发生在哪个后端”未答，按当前原生路径复现线索同时覆盖Media3/mpv。硬解已由用户重新开启，实验HDR由用户开启，未擅自重置。
- 下一步：连接后安装scroll候选并回读hash，核对实际hwdec、源max/min-luma/primaries与SurfaceFlinger metadata types；确认洞察不误报及手动快速回顶。若元数据仍缺失，继续查输入容器/码流SEI到MediaCodec的缺口，不把样例通过冒充实播修复。若元数据齐全仍有观感差异，再查RGB GPU与厂商YUV视频处理路径。
- 未提交/推送/发布或改版本。工作树原有改动保留、仍不干净；正式版v26.11.9.1不变。详细新报告已修正15:55旧假设并记录各阶段失败边界，version/工作进度追加本条用户摘要。

## 2026-11-10 18:30 直出误判修正与安装验收

- 继续用户“mpv直出不可用”，沿用AGENTS/STATUS与HandShake；INDEX不存在，分支/原有工作树保留。此前无tracking pull失败边界不变，没有合并或重置。
- context阶段完整回读后仍GPU硬解types0；首版direct已用MediaCodec但本地NativeWindow dataspace0被错误门槛拒绝并回退Media3。修正版检查VO/硬解/源传递函数并标decoder-managed，不用GPU本地查询误判解码器提交缓冲；GPU严格检查保留。
- direct-fixed双ABI本机构建115.7s成功；包内JNI decoder-managed标记确认，分析0error/0warning/4既有info。policy4+routing5+switch10+audio5+viewport1累计25项定向通过；不重复跑已通过且未变化的GPU FATE。
- 普通HDR硬解直出，P5/关闭硬解保留GPU；直出隐藏shader超分控制，保存偏好不变。选定mpv核心arm64=4229c1d2…、v7=dfe5dedb…，只含JavaVM/EGL补丁，FFmpeg研究补偿未纳入。sources.json改为researchPatches以匹配实际核心。
- 首次ADB安装返回INSTALL_FAILED_ABORTED/User rejected permissions，用户回复“可以安装”后成功；18:26:45安装direct-fixed，完整回读APK SHA8f80b2f3810366b7ad80710de1c0cecad02c19255254988844304d2f38855e31，首次安装时间保留。v7 SHAe40998e36f498042b50cca6e8b9e9f0f56c0828ff1f8ee2b0aeb6dbb04a87fd3。
- 用户已暂停并明确确认mpv原生HDR；SurfaceFlinger当前层BT2020_ITU_PQ/types1、4K源裁剪、高通硬解，暂停63.716s。专用logcat当前无VO诊断，洞察截图也未显示，详细current-vo仍待确认；不能冒充已读取。已询问输出行/偏灰观感及快速回顶两项反馈。
- 证据tmp/mpv-hdr-gray-device/direct-fixed-*；更新报告、patch清单、候选README/SHA256SUMS/verification，旧scroll清单存为历史。仍未提交/推送/发布/改版，工作树不干净，待验收后考虑独立提交。

## 2026-11-10 20:02 mpv 兼容折叠动画与路线文案精简

- 用户确认刚做的 HDR 效果不错，要求 mpv 兼容路线保留下拉评论区时的视频缩小动画，并把三条路线设置说明压缩为 1-2 句短句。
- 新增 CollapsingVideoViewport：Media3/mpv 原生 HDR 继续用 FixedVideoViewport 固定视频层裁剪；mpv 兼容路线直接随 VideoHeader 缩小。调用处用 Obx 跟随实际 HDR 后端。
- 路线 summary/details 与设置副标题已精简，删除防御性长说明。
- 新增 FATE 固定输入 test/fixtures/mpv_hdr/viewport-routes.json、参考输出 test/ref/fate/mpv-hdr-viewport-routes；fixed_video_viewport_test 2 项、hdr_playback_route_test 1 项通过，5 个 Dart 文件 Analyze 无问题。
- 尝试运行 test/plugin/pl_player 全目录时再次在测试文件加载阶段停滞，已中断，未计为失败或通过；定向测试通过。未提交、未推送、未发布、未构建。

## 2026-11-10 20:30 动态 HDR 路线动画候选包

- 用户要求不改缓存编码并生成测试候选包。缓存下载代码未改。
- Gradle在线构建在 Flutter AOT 完成后长时间停在依赖下载；线程栈确认在 HTTPS 资源读取。停止 daemon 后重试仍在同一阶段。离线 Gradle 构建失败，误报 `io.flutter:armeabi_v7a_release:1.0.0-89c39ed...` 无缓存，尽管对应 JAR 已存在于 `~/.gradle/caches`。
- 由于本轮只有 Dart 代码和文案变化，Android/Kotlin/native 层未变，采用 19:37 `PiliExo-dynamic-hdr-routes` 候选为底包；用 NDK `llvm-strip --strip-unneeded` 处理新 AOT，分别替换 `lib/arm64-v8a/libapp.so`、`lib/armeabi-v7a/libapp.so`，清理旧签名后 zipalign 16KB 并用原正式证书 V2 重签。
- 新候选：arm64 `PiliExo-dynamic-hdr-routes-anim-arm64-v8a.apk`，45396791字节，SHA256 `d4978970cabb44a06ca931813637df1f091daae5ae6de33c22bbf3de49653ead`；v7 `PiliExo-dynamic-hdr-routes-anim-armeabi-v7a.apk`，45011789字节，SHA256 `c71dbba9d543ca83aec10d6de4fdc5946dce286d3baebff67cd149128d81ffcd`。两者签名证书SHA256均为 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`，`zipalign -c -P 16 4` 通过。
- 逐项回读确认：arm64 `libapp.so` SHA `8a0ca23e...`、`libmpv.so` `87dc8954...`、`libpiliexo_mpv_surface.so` `5d5d30ee...`；v7 `libapp.so` `1946aa3f...`、`libmpv.so` `454c4fcc...`、surface `ca6e06fb...`。新旧候选的 `libmpv.so` 与 surface 库逐字节一致，仅 app.so 变化。
- arm64候选已通过ADB覆盖安装，安装包完整回读SHA256与本地一致，versionCode37/versionName26.11.9，firstInstallTime保持2026-09-02 15:19:05；冷启动进程存活，检查范围无FATAL/AndroidRuntime/UnsatisfiedLinkError/MissingPlugin/dlopen异常。用户实际动画与文案观感尚未验收。
- 产物与校验：dist/integration/mpv-hdr-gray-20261110/；README、SHA256SUMS.txt、verification-routes-anim.json已更新。未提交、未推送、未发布、未改版本。

## 2026-11-10 20:36 路线文案精简与候选 v2

- 用户确认：关闭硬解后的 10 位 GPU 渲染不影响观看，不必写入设置说明；直出模式不支持 mpv 视频着色器可保留。`mpvNative.details` 改为“HDR 由原生 Surface 输出，系统负责亮度适配。直出模式不支持 mpv 视频着色器。”
- 重新运行 `flutter assemble` 生成两 ABI AOT，`llvm-strip --strip-unneeded` 后替换底包 `libapp.so`，原证书重签。arm64 `PiliExo-dynamic-hdr-routes-anim-v2-arm64-v8a.apk`，45396791字节，SHA256 `b86bd9e4224f17eebcfe86189e419537737daae336408bb3f2e2d9e067227ebb`；v7 `...anim-v2-armeabi-v7a.apk`，45011789字节，SHA256 `9fdead9f13bf8f7e3f29c8103801824578c8c6bab654c25be8ab48258e019952`。
- 两包 V2 原证书验证和 `zipalign -c -P 16 4` 均通过；arm64 已覆盖安装，完整回读 SHA256 一致，versionCode37/versionName26.11.9，firstInstallTime 保持。native mpv/surface 与底包逐字节一致，仅 libapp.so 变化。
- v1 候选和 verification-routes-anim.json 保留；最新校验为 SHA256SUMS.txt 和 verification-routes-anim-v2.json。未提交、未推送、未发布、未改版本。

## 2026-11-10 21:23 mpv 原生 HDR 状态栏虚化

- 用户要求给 mpv 原生 HDR 补状态栏虚化。实现：`MpvHdrPlugin.OutputView` 新增 `captureAmbientFrame`，用 `PixelCopy.request` 从原生 `SurfaceView` 复制 96×54 当前帧；Dart `MpvHdrController` 增加 `captureAmbientFrame`/`captureAmbientPixels`；`view.dart` 增加 `mpvHdrActive` 分支，和 Media3 HDR 共用 `_captureNativeAmbientFrame`。
- 用户要求复用已有 Kotlin 代码，不新增生产类：删除 `AmbientFrameEncoding.kt`，把 `ambientArgbToRgba` 顶层函数放到现有 `HdrMedia3Plugin.kt`，Media3 与 mpv 共用。新增 FATE 固定输入/参考输出 `test/fixtures/ambient_frame/argb-colors.json`、`test/ref/fate/ambient-frame-rgba` 和 `AmbientFrameEncodingTest.kt`，覆盖 ARGB→RGBA 编码。
- 构建环境：D盘 Gradle 多次被同步锁和 Flutter 引擎 JAR 下载阻塞。改用 `C:/Users/maxzr/AppData/Local/piliexo-ambient-20261110` 隔离树；在 `~/.gradle/init.d` 添加本地 Maven 引擎源，复用已验证引擎JAR；media-kit 三个 JAR 复用 D 盘缓存。Flutter Release split-per-abi 构建成功。
- 双ABI原证书签名候选：arm64 `PiliExo-ambient-hdr-arm64-v8a.apk`，45413175字节，SHA256 `6c7512dddc47666dbf60d476c04a2e7d11c4785dd2595c26a31c0e5dbd4c0af3`；v7 `PiliExo-ambient-hdr-armeabi-v7a.apk`，45024077字节，SHA256 `a39d94d1a0f907529fe9f4491249c678398672afd701ade34422515cf7c65425`。`libmpv.so`仍为已验证的87dc8954…/454c4fcc…，zipalign 16KB与V2原证书验证通过。
- arm64已覆盖安装，完整回读SHA256一致，versionCode37/versionName26.11.9，firstInstallTime保持；classes.dex确认包含`captureAmbientFrame`；冷启动进程存活，检查范围无FATAL/Unlink/MissingPlugin/dlopen/NoSuchMethod异常。状态栏实际虚化效果尚待用户播放HDR视频确认。
- 产物：dist/integration/mpv-hdr-gray-20261110/；verification-ambient-hdr.json、README、SHA256SUMS已更新。未提交、未推送、未发布、未改版本。

## 2026-11-10 21:35 正式发布 v26.11.10.1

- 按远端最新 `v26.11.9.1` 计算新标签 `v26.11.10.1`，应用 `26.11.10+1`，Android `versionCode=38`；README、版本迭代记录和 release-notes 已更新并通过发布信息校验。
- 发布源码提交 `e7b55d26d6feaa35c58cd831163b7d53e0bd86c6`，分支 `codex/mpv-native-hdr` 与 annotated tag 已推送。完整 Flutter 测试 238/238 通过；Analyze 0 error/0 warning/75 info；29个Android插件注册校验通过。
- C盘隔离树使用本地 Maven 引擎源和已验证 media-kit 缓存完成双ABI Release 构建；随后按原流程替换定制 libmpv、16KB对齐并用原证书V2签名。aapt2确认包名/版本/ABI，libffmpegJNI、GeneratedPluginRegistrant、captureAmbientFrame均在包内。
- 正式产物：arm64 `PiliExo_android_v26.11.10.1_arm64-v8a.apk` 45413175字节 SHA256 `83a6e3feb1166d9b2225b89897224a97ba563664c79985a5288cab6515496676`；v7 `..._armeabi-v7a.apk` 45024077字节 SHA256 `7db2066faa1cb12c19961b473e42f5ea52749fdc7395064e2989b584f22150b7`；校验清单220字节 SHA256 `336e5d59956855a37665ca236e71ccbf713f371a6c7379ee853065346caabc0c`。
- GitHub Release <https://github.com/maxzrb/PiliExo/releases/tag/v26.11.10.1> 已公开、非草稿/非预发布且为latest，两个APK资产digest和长度与本地一致。ModelScope `AerithDream/PiliExo` 的 `releases/v26.11.10.1/` 三文件上传成功，最终远端扫描3个文件、0孤儿；三个固定URL完整下载回读SHA256和长度一致。
- 正式arm64包覆盖安装首次因设备锁屏返回 `INSTALL_FAILED_ABORTED: User rejected permissions`；当前设备仍 `mDreamingLockscreen=true`、`mScreenOn=false`，未继续自动操作。最终安装、正式包冷启动和HDR实播验收待用户解锁后完成。
- 产物与验证记录：dist/release/v26.11.10.1/；未使用GitHub Actions/computer use。发布后工作树仅保留未跟踪 tmp/，需要在安装验收后补最终状态。

## 2026-11-10 21:48 v26.11.10.1 包体 strip 修正

- 用户反馈包体变大，怀疑打包测试集。对比新旧APK条目：两边均无 `test/`、`fixtures` 或 `dv-p5` 文件，条目总数同为756。增量来自定制 `libmpv.so` 未 strip：压缩后6.33→17.66 MiB；其余为libapp/classes/资源正常增长。
- `llvm-strip --strip-unneeded` 后arm64 libmpv 50,762,656→14,362,624字节，v7 42,580,184→12,768,580字节；`llvm-readelf --dyn-syms` 仍保留55个 `mpv_*` 导出。strip版APK：arm64 33,882,935字节 SHA `d6344c685cc7276dbd29533b3fd1b7b382dd686bb529651a0d0ae922997f5b42`；v7 33,493,837字节 SHA `b0e6640a54ecf6ae583d900791e10ef3f2422ed0d9f138f1c29babe7ed62c934`；SHA256SUMS 220字节 SHA `3af3f80bb0618cfb75ab9a8592bf882f00a55b3b35209786676e46c5b7be9a97`。
- 同一tag `v26.11.10.1` 的GitHub资产已用`gh release upload --clobber`覆盖，digest/长度更新为新值；ModelScope `releases/v26.11.10.1/` 用只含3个最终文件的staging目录`--sync`覆盖，远端扫描3文件、0孤儿，两个APK与校验清单完整下载回读SHA256一致。源码提交、tag、版本号和versionCode不变。
- 设备已从ADB断开（`no devices/emulators found`），此前锁屏安装被拒；最终正式包覆盖安装、冷启动和HDR状态栏虚化实播验收仍未完成。dist/release/v26.11.10.1/verification.json已更新strip说明和新哈希。

## 2026-11-10 22:23 mpv 原生 HDR 返回首页延迟修正候选

- 用户反馈 mpv 原生 HDR 从视频页返回首页迟钝。链路中 `_hideVideoOutput` 原先 `await Future.wait([hideSurface])`，而 Kotlin `hide` 要等 worker 线程 `detach` 后才返回；worker 同时承担 500ms 轮询，可能导致返回动画等待。
- 改为 `videoOutputHidden=true` 后同步发起 `hideSurface`，Dart 不再等待原生 detach 结果；只 `await WidgetsBinding.instance.endOfFrame` 让视图隐藏提交，detach/release 在后台继续。Media3 HDR 同样受益；回退/释放路径仍保留原有 await 语义。
- 只改 Dart，因此用 `flutter assemble` 重编两 ABI AOT，strip 后替换进当前已签名 stripped 包。候选：arm64 `PiliExo-back-lag-arm64-v8a.apk`，33878839字节，SHA `4c024e2afe67a8bfe7e22a5ca35566d0bd7a8fb290d54b5fb45a87b4adb6f4c6`；v7 `PiliExo-back-lag-armeabi-v7a.apk`，33493837字节，SHA `135d1d738afd2e399c7e7eb3a064e3d2a95175d126243e74063b304647c18a48`。V2原证书和16KB对齐通过。
- 设备重新连接后 arm64 候选覆盖安装成功，完整回读 SHA256 与候选一致，versionCode38/versionName26.11.10，firstInstallTime 保持 2026-09-02 15:19:05；冷启动进程存活，检查范围无 FATAL/Unlink/MissingPlugin/dlopen/NoSuchMethod。返回动画实际手感待用户测试；源码改动未提交、未发布。若候选通过，再决定是否发布 v26.11.10.2（versionCode 39）。

## 2026-11-10 22:41 正式发布 v26.11.10.2

- 用户确认返回延迟候选后要求发布修复。新标签 `v26.11.10.2`，应用 `26.11.10+2`，Android `versionCode=39`；源码提交 `57987ca6473e771fd889e51e41edb47ace9aa494`，annotated tag已推送。
- 修复：`_hideVideoOutput` 设置 `videoOutputHidden` 后立即发起 `hideSurface`，不再等待mpv worker完成detach；只等待一帧提交隐藏，detach/release后台继续。Media3 HDR共用该返回路径，回退/释放仍保留原await语义。
- 验证：修复后13项播放器定向测试通过；改动文件Analyze无问题。正式包为本机完整Release构建，`versionCode=39`，双ABI原证书V2、16KB对齐；包内确认libffmpegJNI、GeneratedPluginRegistrant和captureAmbientFrame。libmpv使用strip版，55个导出保留。
- 产物：arm64 `PiliExo_android_v26.11.10.2_arm64-v8a.apk` 33882935字节 SHA `b05d4bc0ea99324d88f1d1b7eec83ebca1e2b69948975c66eaceaa6f2cc2b2b2`；v7 `..._armeabi-v7a.apk` 33493837字节 SHA `bec1161f0510bb73a0f17b95fbfac51c1032fee2147d9d97ef577cd024a0b7ac`；SHA256SUMS 220字节 SHA `bcc1417469b6e495838fda60a24c06650b41d173ec57c0be84c9b45b51152ffb`。
- GitHub <https://github.com/maxzrb/PiliExo/releases/tag/v26.11.10.2> 已公开、非草稿/非预发布且latest，两APK digest/长度一致；ModelScope `releases/v26.11.10.2/` 三文件上传后完整下载回读SHA256一致，远端扫描3文件0孤儿。验证记录在dist/release/v26.11.10.2/verification.json。
- 设备在发布收尾前再次断开ADB（`adb devices`为空），最终正式包覆盖安装、冷启动和返回动画实播验收仍未完成。未使用GitHub Actions/computer use；工作树仅保留未跟踪tmp/。

## 2026-11-11 10:27 近期构建审查并按用户要求修复

- 审查 v26.11.10.1～.3；确认 FFmpeg 参数误传 mpv 顶层、seek 空载荷冲突、切源复用不完整、长度前缀误判和动态补丁清单缺失。用户随后明确要求直接修复，现已完成源码及固定参考回归；同时保护释放后的迟到 JNI 回调。
- 18/18 Flutter 定向测试、1/1 Kotlin flush 测试、12 组 C FATE 输入/9 行参考、双 ABI JNI 严格编译链接、FFmpeg 补丁应用/清单检查通过。Analyze 0 error/0 warning、4 条既有 info。完整说明见 docs/近期构建审查与修复-2026-11-11.md。
- Android 测试受本机 Debug 资源文件锁影响，仅跳过 Flutter 资源编译/复制/合并，Kotlin 编译和 JUnit 正常执行；使用独立 Gradle 项目缓存及 Flutter 镜像。不能据此声称已完成 APK 构建。
- 未重编正式 libmpv、未重建正式 APK、未做设备安装或实播、未改版本/标签、未提交/推送/发布。后续必须先按更新清单构建匹配的双 ABI FFmpeg/mpv，再与当前 Dart/Kotlin/JNI 同步打包验收。工作树保留本轮源码/测试/文档改动和原有未跟踪 tmp/。

## 2026-11-11 10:46 正式发布 v26.11.11.1

- 用户要求发布今天的 release。新标签 v26.11.11.1，应用26.11.11+1，Android versionCode=41；源码提交/annotated tag固定 `dc38097120dabea3146e3c3fda9ad89011e451a9`，分支 codex/mpv-native-hdr 已推送。
- 纳入前轮审查的修复：FFmpeg 动态 HDR 私有参数合入 vd-lavc-o 并保留 operating_rate；seek 空载荷清理；画质/尺寸/硬解变化重建会话；明确 NAL 包格式；补齐正式补丁清单；迟到 JNI 回调用会话令牌保护。
- 双 ABI FFmpeg libavcodec 从更新后的真实源码增量编译，重链接 mpv 并 strip，保留55导出及16KB ELF对齐。arm64核心SHA256 `1c242b95d80d34a11cf7a4664c3dc374c8934cc631925b586b5d199d7a0eb3c6`，v7 `331aafaa5bd8332558c447eda550873acb1276aba202a0623040ad928612d04c`。重编前构建树的strip库与上一正式包逐字节匹配，确认沿用正确基线。
- 原D盘 Gradle缓存锁及测试加载停滞；改用C:/Users/maxzr/AppData/Local/piliexo-release-20261111的提交归档构建。复用已校验media-kit JAR，Flutter3.47.9完整双ABI Release构建200.4秒成功。Windows pub get在依赖解析完成后仍提示桌面symlink限制，Android --no-pub构建正常。
- 新归档中参考输出曾被autocrlf转换，添加test/ref/fate/**的LF约束后复跑241/241通过；Kotlin flush1/1、C FATE12输入9行、P5元数据及framemd5通过。正式源码lib/test Analyze 0error/0warning/74info；最初根目录分析误扫dist中的历史源码备份，两条错误不属于当前编译源码。README/29插件注册/版本/AOT提交/FFmpegJNI/原生HDR桥/无测试媒体检查通过。
- 双APK原证书V2和16KB zipalign通过。arm64 33,702,711字节 SHA256 `3b17340c90d2555a68e4ebca4caf92217398e620b044602fee993823969247aa`；v7 33,313,613字节 SHA256 `0d12a4dfce970b3cf7c1d49492936402083890545d20f367a76e5920df1e3b6a`；SHA256SUMS220字节 SHA256 `8ba65346bf215f3a6c1c114421bc3dd128841d1eec0345132e699e6d42bd6660`。
- GitHub Release已公开、非草稿/非预发布、latest；三个资产服务器digest及完整下载回读匹配。ModelScope releases/v26.11.11.1上传三文件、远端扫描三文件，全部完整下载回读SHA256/长度一致。默认main README更新26edd8450已推送。
- 未做本次新包设备覆盖安装或HDR实播，不将构建/单测替代设备色彩与动态HDR验收。未使用Actions/computer use；版本标签不得移动。产物及verification.json在dist/release/v26.11.11.1/；日志、原生清单和双端回读在tmp/release-20261111/。发布收尾记录随本次提交推送，工作树只保留原有未跟踪tmp/。

## 2026-11-11 10:58 修正更新检查错误提示

- 用户反馈 26.11.10+3 手动检查更新显示“Release 标签格式不受支持”。核对当前 GitHub latest、历史 v26.11.10.3，以及 BuildConfig→ReleaseVersion 映射均合法，确认旧代码把 HTTP/网络失败返回的 message Map 与非法 tag 分支合并，导致误导性提示。
- lib/utils/update.dart 新增更新响应分类：403/429 提示 GitHub 限流，HTTP 非 2xx 显示对应状态，网络失败、缺字段、非法标签分别提示。非法标签提示保留实际 tag，便于排查。
- test/utils/update_asset_test.dart 新增固定回归：261110+3 合法标签、403/429 限流、网络异常、数据缺失及真实非法标签。定向更新与版本测试 20/20 通过，改动文件 Analyze 无问题，git diff --check 通过。
- 本轮是未发布的源码修复，未提交、未重建或重发 v26.11.11.1。现有 261110+3 的提示属于旧版错误归类；无法从用户设备导出日志确认当时具体是限流还是代理/TLS/网络失败，但当前 GitHub latest 与历史标签均正常。

## 2026-11-11 11:03 覆盖 v26.11.11.1 修订包

- 按用户要求保留应用26.11.11+1/code41，重建并覆盖 v26.11.11.1 双ABI包。源码修订提交 `030fcd7224d810dc12acda42b829745ec794031d`，应用标签 `v26.11.11.1` 仍固定 `dc3809712`，未移动。
- 修订内容包括更新检查错误分类：GitHub 403/429限流、网络失败、HTTP状态、响应缺字段与真实非法标签分别提示；版本和标签解析回归20/20通过。
- arm64 33,698,615字节 SHA256 `a0db33838204ab4b6ff81c5fbec356544f3468aaf17c1f709e6010997d7bd5f9`；v7 33,313,613字节 SHA256 `3739a23bc41cc04ef0a53b8add2f249e687fa8dc729fa4fd2c1f020da94ebe5e`；SHA256SUMS220字节 SHA256 `9bfa310037aa05258a7e504e1f0843e3a4bc27f60cb1abb50fbf202701894b23`。
- 双包版本、code41、AOT提交030fcd722、原证书V2、16KB对齐、55个mpv导出、FFmpeg JNI及无测试媒体检查通过。GitHub三个资产服务器digest和完整下载回读一致；ModelScope三文件完整下载回读一致。
- GitHub Release仍公开、非草稿/非预发布，发布说明已加入本次修订；ModelScope同路径覆盖完成。未做新包真机安装/HDR实播，Actions保持禁用。修复提交和收尾记录随后推送。

## 2026-11-11 11:54 修复 v26.11.11.1 启动页并更新默认设置

- 用户反馈 26.11.11+1 卡启动页。设备上进程存活、无崩溃或 ANR，Splash未移除；对照验证显示 261110+3完整内容仅改code41可正常启动，当前DEX单独替换即可复现失败。
- 根因：隔离构建使用git archive，遗漏被gitignore但必需的android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java，导致classes.dex缺少插件注册类。MediaKitAndroidHelper未注册JavaVM，MediaKit.ensureInitialized在等待循环中卡死。
- 修复：强制跟踪并纳入GeneratedPluginRegistrant.java；双ABI包校验classes.dex包含io.flutter.plugins.GeneratedPluginRegistrant。修复包arm64真机冷启动233ms成功，Flutter首页和media_kit插件注册正常。
- 按用户导出的当前设置更新新安装默认值，仅写缺失键、不覆盖已有设置。新增项会写回setting/video Box，文件导出与WebDAV快照统一经GStorage.exportAllSettings，因此自动包含。HDR显式默认hdrPlaybackRoute=mpv-native，legacy为mpv true/media3 false。
- 私密排除：buvid及webdavUri/Username/Password/Directory不进入默认表。设备派生displayMode、fullScreenSCWidth也不固定。用户导出的本地临时私人副本已清理。
- 回归：默认设置5项、更新/版本24项合计25项通过；源码Analyze无问题；29插件注册校验通过。双ABI版本26.11.11/code41、原证书V2、16KB对齐、AOT提交`ead9c3ec71ecce94304cc91f75a09eb5b35e042b`、插件注册类、FFmpeg JNI与无测试媒体检查通过。
- arm64 33,895,223字节 SHA256 `46b815886ad1a4bd30b6bb460b61050189e69efad0539d7f8d79d7515659af0b`；v7 33,510,221字节 SHA256 `cffea146c1df54713b42ded0ad010bf1daf8f6136cda2b0fe71af5ce4a848308`；校验清单SHA256 `d6d91b1c74cb0e8db86314dbc0b6c0fecc81a52625845259aad7d82aa197cce5`。
- 已覆盖GitHub与ModelScope同版本三文件并完整回读一致。标签v26.11.11.1仍固定dc3809712，未移动；修复源码提交`ead9c3ec71ecce94304cc91f75a09eb5b35e042b`推送分支。未使用Actions。

## 2026-11-11 11:57 启动事故防回归记录与 APK 门禁

- 新增 docs/发布事故与防回归清单-2026-11-11.md，记录 v26.11.11.1 启动页卡死、更新误报、同版本覆盖提交追溯、用户设置默认值与动态 HDR 回归边界。根因是隔离构建遗漏 GeneratedPluginRegistrant，导致插件未注册、MediaKit等待JavaVM死循环。
- 新增 tool/verify_release_apk.py，静态检查classes.dex插件注册类、AOT源码提交与版本、单ABI必要libapp/libmpv/libffmpegJNI，以及禁止测试媒体。该工具已对当前双ABI正式APK复跑通过。
- AGENTS.md新增发布防回归约束：发布前源码插件校验、APK静态门禁、AOT提交一致、真机冷启动、同版本覆盖记录，以及禁止把Buvid/WebDAV/设备标识/显示模式等私人或设备派生值写入默认设置。
- 当前发布APK：arm64 `46b81588…`，v7 `cffea146…`，AOT提交ead9c3ec7；cold start 233ms。GitHub/ModelScope最终回读一致。未使用Actions。

## 2026-11-11 17:29 充电专属视频限制初步核查

- 用户要求还原未知修改版并最终明确要APK，已确认没有对方安装包、源码或网络记录。无法据此归因具体手法，未生成解锁或破解APK。
- 已读取AGENTS.md、HandShake技能、STATUS当前快照及日志和工作进度；INDEX.md不存在。git pull --ff-only返回Already up to date，当前基线cf2f73693/codex/mpv-native-hdr，进入时仅tmp/未跟踪。
- 源码证据：isUpowerExclusive在详情模型解析，在UGC简介中用于标签展示；VideoHttp.videoUrl按远端code/业务响应解析PlayUrlModel，87008转错误；播放页另有“仅提供试看”提示。不能将标签消失或试看等同于完整访问权限被绕过。
- 增加test/fixtures/playback_access_boundary/input.json、reference.json、README.md，并复用test/http/video_url_test.dart内存适配器调用生产播放函数。四个固定输入：UGC拒绝、tryLook下拒绝、拒绝响应附带媒体字段、PGC业务拒绝。均核对请求次数、错误、无播放模型及无媒体条目；UGC样例不带epid，不外推其他回退分支。
- 验证：Flutter3.47.9执行flutter test --no-pub --reporter expanded test/http/video_url_test.dart，14/14通过（其中新增4项）；dart analyze test/http/video_url_test.dart为No issues found，git diff --check通过；所有响应为人工固定数据，无平台实测、真实凭据或媒体请求。该结果不能证明服务端鉴权正确、对方破解成立或不存在其他路径。
- 未改生产源码/版本/签名/标签，未构建/安装/发布、未使用Actions或computer use、未提交/推送。后续需实际可疑样本或脱敏证据才能比较并定位修复；不据猜测改鉴权。测试和文档为本轮改动，原有tmp/保留。

## 2026-11-12 上游审查与楼中楼加载进度修复

- 上游边界从 `86f4759d4` 推进到 `915276c87`，新增 16 笔；除纯 Linux MPRIS 和 Linux CI 2 笔外全部纳入，包括直播 trace、粉丝牌管理/直播控制器拆分、依赖升级和 Material 补丁更新。
- 直播控制器拆分保留本地 `SuperChatItem.fromJson` 单参数调用；`material_ui` 升至 `1.11.0`，Material 补丁已重新应用到该版本。
- 楼中楼进度改为总数只增不减、按回复 id 去重、0..1 clamp、刷新归零，并在折叠加载/发表回复后重算；`checkIsEnd` 仅在 `count > 0` 时用计数兜底。完整说明见 `docs/PiliPlus上游审查-2026-11-12.md`。
- 验证：`flutter test --no-pub` 257/257 通过；`dart analyze lib test` 0 error（74 条既有 info）；`git diff --check` 通过。未构建 APK、未真机安装、未改版本/标签/签名、未使用 GitHub Actions。

## 2026-11-12 21:35 正式发布 v26.11.12.1

- 版本 `26.11.12+1`，Android `versionCode=42`，标签 `v26.11.12.1`；发布提交 `0de358dddb67ec1102877c6aa7ec656b8e07a022`，AOT 内嵌提交一致，标签未移动。
- 上游 `86f4759d4..915276c87` 16 项中除纯 Linux MPRIS 与 Linux CI 外全部纳入；楼中楼进度改为固定总高度估算，加载下一页不闪退，结束并滑到底后 220ms 平滑拉满。
- 按用户要求未重复执行全量 258 项测试；发布版源码与已通过 258/258 的候选提交一致，仅增加版本、README、Release Note 和版本记录变更。定向楼中楼进度 5/5、`dart analyze` 相关文件无问题。
- `tool/verify_release_apk.py`、原证书 V2/V3、16KB 对齐、29 插件注册、AOT 提交、`libmpv`/`libffmpegJNI` 均通过。arm64 34,006,012 字节 SHA256 `a93dcdaca3cf3c142de881d9695f6453c8dfdc133edd4934cd8dfa31d27c8bb1`；v7a 33,629,202 字节 SHA256 `c5d07167a3794a661159ae60668520df6b517aa5cc4e73f9cd9d44b2f286cee9`；SHA256SUMS 240 字节 SHA256 `7b10c63e5c584451f94ee15d2e7cf1ee1e930dfa8b76ed81f80ad7e22fb8a0c1`。
- GitHub Release <https://github.com/maxzrb/PiliExo/releases/tag/v26.11.12.1> 已公开、非草稿/非预发布、latest，三资产服务器 digest/长度与本地一致。ModelScope `releases/v26.11.12.1/` 三文件上传 3/3、0 failed，完整下载回读 SHA256/长度一致。
- MEP-AN00 覆盖安装 `26.11.12`/code42，firstInstallTime 保持 2026-09-02 15:19:05；冷启动 330ms 进入首页，无 FATAL/AndroidRuntime/Unhandled Exception/MissingPlugin。默认 main README 已更新并推送 `2ce4314c9ce9359a7e5ae955ea30955ee27da90d`。
- 未使用 GitHub Actions；作者签名密钥、密码和令牌未写入仓库/发布资产。

## 2026-11-24 09:32 竖屏全屏下方白带修复

- 仓库为完整非浅克隆。`git fetch --all --prune --tags` 拉取全部远端引用后，本地 `main` 从 `a5a6154bc` 快进 260 个提交到 `507b53caa`（`origin/main`，v26.11.22.1）；上游同步到 `217fb54f5`（2.2.1）。已从最新 `main` 新建 `codex/fix-vertical-fullscreen-white-edge`。
- 两张反馈图均按像素检查：图一为 1272×2800，底部有 354px 连续近白区域；图二为 1264×2736，视频内容 1264×2248，正好为 9:16，顶部 0..312 黑区中包含系统安全区，扣除后上黑边约 153px、下黑区约 134px，另有底部控制条。
- 白带机制：`VideoHeader` 的 `SliverPinnedDynamicHeader` 会用页面残留滚动偏移缩短可见高度；全屏分支的详情区已 `Offstage`，缩短后底部直接露出 `SimpleScaffold` 默认浅色 Material。该路径可导致“偶尔”复现，是否出现取决于进入全屏时的滚动位置，因而不要求每台设备/每次操作都出现。
- 修复：`lib/pages/video/view.dart` 在全屏时把视频头 `minExtent` 固定为完整视口高度，阻止残留滚动偏移继续折叠；竖屏、横屏及近似方形三种全屏 Scaffold 均显式使用黑色底层，作为过渡帧和布局空白的兜底。非全屏布局及视频 `BoxFit.contain` 比例未改变。
- 验证：`test/plugin/pl_player/fixed_video_viewport_test.dart` 新增全屏固定视频头回归，覆盖 0/1/100/600 滚动偏移下尺寸 400×800 且位置始终在顶部；与 `fullscreen_viewport_test.dart` 合并 4/4 通过。修改文件 `flutter analyze --no-pub` 为 No issues found，`git diff --check` 通过。
- 环境边界：仓库 `.fvmrc`/`pubspec.yaml` 要求 Flutter 3.47.9，本机可用的是项目内 3.47.7；定向测试通过，但 `test/plugin/pl_player` 全目录为 109 项通过、3 个既有文件因缺少 3.47.9 的 `MediaQuery.shortestSideOf` 等 API 未加载，不能记为全量通过。未构建 APK，未连接真机复现或验收，未发布，未提交推送。
- 图二判断：非 HDR 的竖屏视频在竖屏全屏中保持 9:16、按 `contain` 居中显示。顶部系统安全区与黑色画面连成一片，会放大“上黑边更大”的主观感受；扣除安全区后上下留白基本对称，因此属于当前 PiliPlus/PiliExo 全屏策略的预期行为，不是播放器居中或 HDR 解码错误。若要完全视觉对称，需要另行选择忽略安全区或裁切显示，未纳入本次修复。

## 2026-11-24 11:34 蓝牙延迟补偿与现场校准

- 参考资料：FFF Player `f09aa37574567178f11216e5d9e8d180bbb39e05`（2026-11-23）。采用其 `FFF.Player/Core/蓝牙音频延迟.vb` 的协议区间、编码覆盖、显示延迟和额外提前量模型，以及 `FFF3FP_SetAudioDelay` 正值让声音更晚的语义。
- 策略：`lib/plugin/pl_player/models/bluetooth_latency.dart` 实现纯算术层。A2DP 150–300 ms、HFP 100–250 ms、LE Audio 30–100 ms、未知 150–300 ms；SBC/AAC/aptX/aptX HD/aptX LL/LDAC/LHDC/L2HC/LC3 可手动覆盖；显示延迟取两个刷新周期加 5 ms，主机输出缓冲按采样率/每缓冲帧数计入；最终偏移限制在 -600..+200 ms，额外提前量限制 ±100 ms。
- Android 检测：新增 `BluetoothLatencyPlugin.kt`，通过 `AudioManager.getDevices` 识别 A2DP/SCO/BLE/助听器输出，返回设备名、协议、刷新率和输出缓冲；设置开启时每 2 秒刷新，应用暂停时停止。Android 用户态不读活动 codec，因此自动模式按协议估算，编码由用户按耳机实际设置手动覆盖。
- 播放：mpv 初始化与运行时写入 `audio-delay`；Media3 HDR 通过 `BluetoothLatencyRenderersFactory` 的 `MediaCodecVideoRenderer` 子类推迟帧呈现时间，等价于让画面等待蓝牙声音。设置关闭、非蓝牙或未连接时均下发 0。
- 设置与现场校准：视频设置新增“蓝牙延迟补偿”（默认关闭）、“蓝牙输出状态”、“蓝牙音频编码”、“额外补偿”和“现场校准”。校准对话框每 1.2 秒播放提示音并延迟闪屏，声音仍晚时向右增加，声音较早时向左减少，保存后立即刷新播放器补偿。校准提示音由原生 `ToneGenerator` 输出到当前媒体路由。
- 验证：`test/plugin/pl_player/bluetooth_latency_test.dart` 新增 10 项策略/解析回归；`test/utils/default_settings_test.dart` 增加默认关闭、自动编码和 0 微调断言。Flutter 3.47.9 `flutter test --no-pub` 全量 297/297 通过；相关文件 `flutter analyze --no-pub` 为 No issues found。全目录 Analyze 在 6.9 GB 分析进程中长时间满载，未等待完成，不能记为全目录 Analyze 通过。
- 候选：arm64 Release 构建成功，包名 `com.maxzrb.piliexo`、versionName `26.11.22`、versionCode 45、原 V2 证书，32,806,708 字节，SHA256 `1e881e2a7ae152169e15c95f214263629856a5139e44d52714c6b8dfff2f989b`。`verify_release_apk.py` 的插件注册/AOT 提交/ABI 检查通过。文件位于 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency_arm64-v8a.apk`。
- 边界：新候选尚未覆盖安装，未做真实蓝牙耳机、A2DP/HFP/LE Audio 切换、mpv/Media3 双路线及校准听感验收；版本号未递增、未提交、未推送、未发布。用户将继续自行真机测试。

## 2026-11-24 11:57 蓝牙补偿二级菜单与提示音修订

- 一级菜单收敛：`video_settings.dart` 删除平铺的 5 项，只保留“蓝牙延迟补偿”入口，显示关闭状态或当前估算结果，点击进入新二级页 `lib/pages/setting/pages/bluetooth_latency_set.dart`（路由 `/bluetoothLatencySetting`）。
- 二级页包含启用开关、蓝牙输出状态、音频编码和“额外补偿”。关闭时只显示开关；开启后状态每 2 秒有机会刷新，状态行也可点击刷新。
- 功能合并：删除独立的微调滑杆入口和“现场校准”条目；唯一“额外补偿”条目打开原校准弹窗，弹窗内同时提供 ±100 ms 滑杆、提示音和闪屏，标题改为“蓝牙额外补偿”。
- 无声修复：Android 不再使用 `ToneGenerator`，改为独立媒体 `AudioTrack`（PCM 16-bit、优先 48 kHz、流模式）；打开弹窗时预热并发送短暂静音，关闭弹窗/插件释放 AudioTrack。提示音为 660 Hz 柔和正弦脉冲，10 ms 淡入、指数衰减、25 ms 淡出，振幅 0.18，避免系统蜂鸣的刺耳感。
- 验证：相关 Dart 文件定向 Analyze 无问题，Flutter 3.47.9 全量测试 297/297 通过；arm64 Release 本机构建成功，包名/versionName/versionCode、原 V2 证书、AOT 和插件注册校验通过。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v2_arm64-v8a.apk`，32,804,868 字节，SHA256 `3805db9e9333c7d368d0d81ce97f30ddf334ac2f3f9d9f509d2a78250cea8fdf`。
- 已用 ADB 覆盖安装到 `MEP-AN00`：versionCode 45、versionName 26.11.22，`firstInstallTime` 保持 2026-09-02 15:19:05，`lastUpdateTime` 为 2026-11-24 11:57:11。未由代理启动应用，未验证实际耳机提示音音色/可闻度或播放补偿听感；用户将自行验收。版本、标签、提交和发布状态均未改变。

## 2026-11-24 12:43 蓝牙额外补偿文案、3 秒节拍与提示音增强

- 一级视频设置在未开启时只显示“点击配置蓝牙耳机音画同步”，不再显示“当前关闭”；二级页说明改为“连接蓝牙耳机后，可按协议估算延迟，并用额外补偿按实际听感校准”；开关说明改为“让画面与蓝牙耳机返回的声音保持对齐”，移除“默认关闭/关闭后归零”等说明。
- 合并后的“额外补偿”弹窗保留滑杆、提示音和闪屏；校准节拍由 1.2 秒改为 3 秒，避免蓝牙输出延迟和短间隔互相掩盖。
- 无提示音调查：设备端 12:01 日志中，上一版音轨 `piid:11079`、uid 10406 已经创建并每 1.2 秒 started/stopped，路由到设备 `[28]`（A2DP，OPPO Enco Free4 / LHDC），所以不是方法未执行。该版是 48000 Hz 单声道、峰值 0.18、短 90 ms，且当前媒体音量仅 4/17；本轮针对这三项调整。
- 提示音实现：AudioTrack 使用 48000 Hz 16-bit 立体声（失败回退 44100），优先路由到当前检测到的蓝牙输出；显式设置音量 1.0；音色为 660 Hz、160 ms、峰值 0.42、12 ms 淡入/40 ms 淡出，保留柔和听感。额外增加 `BluetoothLatency` 日志用于后续定位。
- 三条链路覆盖：mpv 的 `ao=audiotrack,opensles,aaudio` 三个输出后端共用同一 `audio-delay` 时间线偏移；原生 mpv HDR 也走同一 Player；Media3 HDR 通过自定义 `MediaCodecVideoRenderer` 推迟视频帧。校准提示音使用独立 AudioTrack，不依赖 mpv 的 AO 选择。
- 验证：相关 Dart 文件 Analyze 无问题，Flutter 3.47.9 全量 297/297 通过；arm64 Release v3 构建成功，包名/版本/原 V2 证书/插件注册/AOT 校验通过。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v3_arm64-v8a.apk`，32,805,080 字节，SHA256 `b687e8485a20e1b52eda68434fb3cb47466300a220595bbf0ee4640d36b67228`。
- 已覆盖安装 MEP-AN00，versionCode 45、versionName 26.11.22，firstInstallTime 保持 2026-09-02 15:19:05，lastUpdateTime 2026-11-24 12:43:10。未启动应用、未做实际听感验收；用户自行检查提示音音色和双路线同步效果。版本、标签、提交和发布状态未改变。

## 2026-11-24 12:51 蓝牙校准持续音频流修复

- 用户反馈 v3 大约每 10 秒才听到一组“嘟嘟嘟嘟”。设备 `dumpsys audio` 日志显示 v3 的 AudioTrack `piid:11167` 在 12:46:54 至 12:47:20 期间每约 3 秒出现一次 `started/stopped`，即每次提示音后才短暂出声，间隔期内 A2DP 输出进入空闲。
- 根因判断：频繁启动短音频流会被蓝牙音频/耳机侧缓冲或合并，用户感知为隔约 10 秒才集中听到几次提示音。提示音实际已经创建并路由到 A2DP（设备 `[29]`、48 kHz stereo），不是 Flutter 定时器未触发。
- 修复：`BluetoothLatencyPlugin.kt` 在 AudioTrack 就绪后启动持续音频供给线程，每 20 ms 写入立体声零电平静音，维持 A2DP 流活跃；3 秒提示音通过 `pendingClick` 插入同一条流，不再每次重启 AudioTrack。关闭弹窗时停止供给、暂停/刷新/释放 AudioTrack。缓冲区由约 120 ms 降到约 60 ms。
- 提示音参数保持稳定可闻但柔和：660 Hz、160 ms、立体声 48 kHz、峰值 0.42、12 ms 淡入、40 ms 淡出；仍每 3 秒一次。
- 验证：Flutter 3.47.9 全量测试 297/297 通过；原生 Kotlin 编译成功；arm64 v4 Release 为 32,805,245 字节，包名/版本/原 V2 证书/AOT/插件注册检查通过，SHA256 `75c4ba207519e4f62429fee2f5634c7570ba43ec55b35c3624ec34ca8bca58b8`。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v4_arm64-v8a.apk`。已覆盖安装 MEP-AN00，versionCode 45、versionName 26.11.22、firstInstallTime 保持 2026-09-02 15:19:05，lastUpdateTime 2026-11-24 12:51:31。未由代理启动或实听，用户将确认是否仍存在提示音合并/延迟。

## 2026-11-24 13:05 蓝牙校准改为全屏闪动

- 用户实测 v4 的提示音已恢复，但没有观察到闪屏。原实现只在弹窗内 126 高的图标区域切换 120 ms 背景色，面积和持续时间都不足以作为音画对齐参照。
- `bluetooth_latency_test_dialog.dart` 改为在根 Overlay 插入 `IgnorePointer` 全屏色层，每 3 秒提示音对应的延迟点用主题主色闪动 200 ms；覆盖范围是整个应用窗口，弹窗局部图标仍同步高亮。停止校准或关闭弹窗会移除覆盖层，不会拦截触摸。
- 验证：改动文件静态分析无问题；Flutter 3.47.9 全量测试 297/297 通过；arm64 v5 Release 通过包名、versionCode 45、versionName 26.11.22、原 V2 证书、AOT 提交、插件注册和必要原生库检查，大小 32,806,284 字节，SHA256 `1e76eff5a39da8f2627da3ba5eb2a47d2dd6a1676bc32c0c850109fa2f3e5d47`。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v5_arm64-v8a.apk`。已覆盖安装 MEP-AN00，firstInstallTime 保持 2026-09-02 15:19:05，lastUpdateTime 2026-11-24 13:05:19。未由代理目视闪屏或实听，等待用户确认。

## 2026-11-24 13:18 蓝牙校准闪动收回弹窗并改为硬切换

- 用户明确否定了 v5 全窗口主题色覆盖，只接受保留在弹窗内约 126 高的提示区；该方案已撤回。
- v5 全屏覆盖未及时获得用户目视验收，不能据此判断原局部闪动失效。v6 将提示区从 `AnimatedContainer` 改为普通 `Container`，消除隐式动画 ticker、过渡耗时或主题动画造成的不可见风险；提示时直接硬切换为主题主色、反色图标和高对比边框，持续 260 ms，区域仍为 126 高。
- 增加 `BluetoothLatencyFlash: on/off` 日志，用于确认延迟回调及状态切换是否实际执行；不依赖截屏判断。
- 验证：改动文件静态分析无问题；Flutter 3.47.9 全量测试 297/297 通过；arm64 v6 Release 通过包名、versionCode 45、versionName 26.11.22、原 V2 证书、AOT 提交、插件注册和必要原生库检查，大小 32,817,420 字节，SHA256 `de881c548e1b32eb3f1d6126025e9f97bb7c1bc338871daad844a1c522c7a99f`。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v6_arm64-v8a.apk`。已覆盖安装 MEP-AN00，firstInstallTime 保持 2026-09-02 15:19:05，lastUpdateTime 2026-11-24 13:18:55；冷启动已通过，日志已清空。未由代理目视闪动或实听，等待用户确认。

## 2026-11-24 14:21 蓝牙校准闪动时长改为串行计时

- 用户实测 v6 能看到闪动，但偶尔一闪而过、亮灭不均匀。日志确认闪动回调执行；问题在 `_flashOn` 与 `_flashOff` 使用两个从同一基准时刻独立计算的定时器。主线程或系统定时器发生延迟时，两个回调可能在同一轮事件循环中连续执行，导致本次闪动仅剩 0–1 ms 或时长明显漂移。
- v7 改为串行控制：延迟定时器触发亮起并立即调度“从实际亮起时刻起 260 ms 熄灭”的第二个定时器。即使亮起回调被系统延迟，也不会再压缩实际可见时长。
- 闪动仍只发生在弹窗内 126 高提示区，回退 v7 临时试验的固定黄色和闪电图标，保持主题主色、反色图标与边框，不再影响整个应用窗口。
- 同步语义：应用无法强制屏幕像素与 A2DP 耳机实际出声同时发生。校准闪动按协议估算延迟到预计出声时刻，剩余误差由“额外补偿”微调；v6 日志中 A2DP 本机链路报告 270 ms，界面估值为 202–207 ms，约 63–68 ms 属于需要现场补偿的偏差。
- 日志增加毫秒时间戳，便于后续核对真实亮灭间隔。验证：改动文件静态分析无问题；Flutter 3.47.9 全量测试 297/297 通过；arm64 v7 Release 通过包名、versionCode 45、versionName 26.11.22、原 V2 证书、AOT 提交、插件注册和必要原生库检查，大小 32,817,825 字节，SHA256 `790cbfe532a2a0cda20c60bf49f1f2cf2f78c104698be1dbbdaa147efa219b1d`。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v7_arm64-v8a.apk`。已覆盖安装 MEP-AN00，firstInstallTime 保持 2026-09-02 15:19:05，lastUpdateTime 2026-11-24 14:20:59；日志已清空并冷启动，等待用户确认闪动时长。未发布。

## 2026-11-24 14:35 蓝牙校准改为同源触发与 vsync 节拍

- 用户指出闪动与提示音频率仍不均匀，并明确否定了“画面更早/画面更晚”的校准模型。正确模型是闪动和提示音在应用端同时发出，用户听到声音滞后后再调整额外补偿，让实际播放画面等待耳机声音。
- 删除 `_displayDelayMs` 对校准闪动时间的参与：每个 cue 在同一个事件回调里立即置亮提示区并调用原生 `playClick`，不再先用蓝牙估值推迟闪动。slider 只改变实际播放的额外补偿，不移动校准参考闪动。
- 删除 Dart 周期 Timer 与独立亮灭 Timer。改用 `SingleTickerProviderStateMixin` 的 vsync Ticker 维护 3 秒绝对节拍；每个 cue 从实际触发时刻重新计时下一个 3 秒。闪动从实际亮起点保持 260 ms，由同一 Ticker 在下一帧关闭。
- 弹窗文案改为“每 3 秒同时闪动并播放一次柔和提示音”“声音晚于闪动时增加额外补偿”，删除“画面更早/画面更晚”行；二级菜单入口同步改称“提示音与闪动校准”。
- 验证：改动文件静态分析无问题；Flutter 3.47.9 全量测试 297/297 通过；arm64 v8 Release 通过包名、versionCode 45、versionName 26.11.22、原 V2 证书、AOT 提交、插件注册和必要原生库检查，大小 32,814,495 字节，SHA256 `7586358d7fab209ca15c83a911766cab7053be1c6e975cf05942909af9a31609`。
- 最终候选：`dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v8_arm64-v8a.apk`。已覆盖安装 MEP-AN00，firstInstallTime 保持 2026-09-02 15:19:05，lastUpdateTime 2026-11-24 14:34:55；日志已清空并冷启动，等待用户确认同源触发和节拍均匀度。未发布。

## 2026-11-24 15:04 蓝牙额外补偿实时预览与固定采样节拍

- 用户明确要求在弹窗内听看应用自动估值后的结果，再微调到对齐。滑杆与“声音先到／声音后到”更新预览，按钮分别减／加 5 ms，保存后沿用既有播放器应用路径。补偿改变弹窗内 126 高图标区的相对闪动时间，亮起约 260 ms。
- Android 使用独立线程持续写入音频，预热后按固定采样帧排列提示音与静音。每拍提前 700 ms 向 Flutter 发送以单调时钟表示的预计入队时间。原生记录预告和入队时间，Flutter 记录目标与帧时刻。去掉旧版主线程与音频写入共用的锁。取消、保存或切到后台时结束校准。
- v8 的 Flutter 帧周期会随实际回调推后，原生共享锁内又有阻塞写入。这两处能造成延迟和抖动，本轮未在设备日志中重现 v8 的阻塞。
- Flutter 3.47.9 定向分析通过，最终定向测试 17/17，覆盖两拍预览、两种调整方向、运行中拖动及保存时结束。插件注册 29/29、AOT 基线、必要原生库、同 v8 的原 V2 证书及 16 KB ZIP 对齐均通过。
- v9 候选 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v9_arm64-v8a.apk`，32,803,326 字节，SHA256 `9da4fc309344ae3a5863290dbd7fc41f83d62fd576a4df9e740fc2bb35367029`。基于 `507b53caa` 及本地未提交改动构建。已覆盖安装 MEP-AN00，versionName 26.11.22、versionCode 45，lastUpdateTime 15:04:32，firstInstallTime 保持 2026-09-02 15:19:05。ADB 冷启动 531 ms，MainActivity 已恢复到前台。未操作校准弹窗，耳机出声、实际闪动及拖动流畅度留给用户验收。无截屏、未发布。

## 2026-11-24 15:27 蓝牙补偿滑杆宽度和自动补偿核对

- “额外补偿”滑杆独占弹窗内容区，两端改为普通小字，当前微调值居中。范围从 −100～+100 ms 扩为 −100～+250 ms，保留 5 ms 步进和已有保存值。现有协议与编码区间下，总画面延迟上界为 485 ms，在 Media3 的 500 ms 接收范围内。
- 用户报告归零时总补偿 191 ms。同一部手机 v9 日志中，五次 Flutter 闪动的目标时间均比原生节拍晚 191 ms，确认自动估值已应用到预览。Android 音频输出为 A2DP。额外 +100 ms 对应总计 +291 ms，耳机真实出声和视频播放时的实际偏移本轮未测。
- Flutter 3.47.9 定向分析无问题，定向测试 17/17，覆盖 360 逻辑像素宽窗口内的滑杆、无按钮端注释、在校准中拖动、+250 ms 预览与保存。插件注册 29/29、必要原生库、AOT 基线、原 V2 签名和 16 KB ZIP 对齐通过。
- v10 候选 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v10_arm64-v8a.apk`，32,802,183 字节，SHA256 `f7ac8451d8b363da0742877cd967134b0db60bc13522e44851030f68d3d8c1e6`。从 `507b53caa` 与未提交工作区构建。MEP-AN00 上覆盖安装成功，versionName 26.11.22、versionCode 45、lastUpdateTime 15:26:18。启动命令返回成功，进程和 MainActivity 存在。设备处于 Dozing，窗口不可见且未绘制，页面级冷启动待亮屏确认。未发布。

## 2026-11-24 15:39 蓝牙额外补偿滑杆对称范围

- 将额外补偿下限从 −100 ms 改为 −250 ms，得到 −250～+250 ms、5 ms 步进，0 ms 对齐滑杆中心。音频推迟限幅从 200 ms 增至 300 ms，覆盖低延迟编码在滑杆最左端的计算结果。Media3 视频延迟按非负值下发。
- 定向测试 17/17，覆盖真实点击两端和中点、保存 −250 ms、以及 aptX LL 左端对总偏移的影响。定向分析、29 个 Android 插件注册、APK 必要原生库、AOT 基线、原 V2 签名和 16 KB 对齐均通过。
- v11 候选 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v11_arm64-v8a.apk`，32,802,178 字节，SHA256 `7034a92b1b0ecc9841156c405726cbb5cfa39ab8ef02634499cc7fa17388233e`。基于 `507b53caa` 与未提交工作区。已覆盖安装至 MEP-AN00，versionName 26.11.22、versionCode 45，lastUpdateTime 15:39:04。设备处于息屏状态，未做页面级冷启动。未提交或发布。

## 2026-11-24 16:19 蓝牙断开暂停、洞察透明度、起播底色及默认字体

- 蓝牙延迟补偿区分已保存的开关与当前生效状态。已启用时断开蓝牙音频，开关保留在开启位置并置灰，播放器补偿归零，正在进行的校准停止；重连恢复用户的补偿量。Android 音频设备连接与断开事件触发刷新，已启用时保留原定期刷新。
- “播放设置”新增“播放器洞察透明度”，按 0%～100% 调节摘要、展开详情及手动详情的背景，文字保持原不透明度。未设置时使用各面板原有背景。
- Android mpv 兼容纹理在收到 media-kit 首帧通知前覆盖播放器底色。覆盖层只影响绘制，保留已挂载的纹理，收到通知即移除。此次验证覆盖组件状态切换，用户报告的偶发闪灰未在真机复测。
- 默认界面字体使用华为 HarmonyOS Sans SC，保留用户显式选择的字体并提供“跟随系统”。从华为官方资源包提取未经修改的 Regular、Medium、Bold 和许可，原包 SHA256 `fb02c86e358cd9aad8d4dfa957ee502381e7ee2e94499a9133add4324b6ce69a`。APK 回读核对三个字体权重、字体字节与许可。
- Flutter 3.47.9 定向测试 39/39，17 个 Dart 文件定向分析无问题。插件注册 29/29、必要原生库、AOT 基线、原 V2 签名和 16 KB ZIP 对齐通过。候选 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v12_arm64-v8a.apk`，49,576,523 字节，SHA256 `4b9a1692375651576b83bc40597175246e71d7b8591b836b604cbea1e2d6e497`，基于 `507b53caa` 及未提交工作区。MEP-AN00 覆盖安装成功，lastUpdateTime 16:19:51、versionName 26.11.22、versionCode 45；设备息屏，未做页面级冷启动。未提交或发布。

## 2026-11-24 16:45 华为 NEXT 字体更新与蓝牙设置主题布局

- 将内置 HarmonyOS Sans SC 替换为 [华为官方 NEXT 字体包](https://developer.huawei.com/images/download/next/HarmonyOS-Sans.zip) 中未经修改的 Regular、Medium、Bold。同一包的三款字重经字体 name 表核验均为 2.400，原包 SHA256 `ba7ddf71fc4dee33a7170869564ad76d421a2ed5c58e5aac9a573c39945ef654`。华为中文资源页和设计指南指向的另一个 CDN ZIP 返回零字节，本轮无法比对该包版本。APK 内的三个 TTF 与可核验的官方 NEXT 包逐字节一致，字体许可随 APK。
- 用户最后指定蓝牙补偿开关跟随全局主题。页面不设局部方向，项目全局列表主题为左侧。回归测试分别设置全局左置和右置，核对实际几何位置与蓝牙断开时的灰色状态。
- Flutter 3.47.9 定向测试 22/22，定向分析无问题。插件注册 29/29、APK 结构、AOT 基线、原 V2 签名、16 KB ZIP 对齐通过。
- v13 候选 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v13_arm64-v8a.apk`，49,893,655 字节，SHA256 `eb8a2cb7c0e10cf106b628e18485d1ada09a7616752ee62633c151a73e2427c1`。基于 `507b53caa` 与未提交工作区。MEP-AN00 覆盖安装成功，lastUpdateTime 16:45:09、versionName 26.11.22、versionCode 45。冷启动 474 ms，主 Activity 窗口可见。未提交或发布。

## 2026-11-24 16:52 蓝牙开关统一为普通设置布局

- 用户指出大部分普通设置开关位于右侧。普通设置由 `SwitchModel` 构建 `SetSwitchItem`，将开关放在列表项尾部。v13 的蓝牙补偿使用 `SwitchListTile`，因全局列表主题的控件方向而显示在左侧。
- 蓝牙补偿改用 `SetSwitchItem`。通用控件增加可选的禁用状态，蓝牙断开时保留保存值并将开关置灰。测试在全局控件左置主题下核对右侧布局、断开禁用及重连恢复。
- Flutter 3.47.9 定向测试 18/18，定向分析无问题。插件注册 29/29、APK 结构、AOT 基线、原 V2 签名和 16 KB ZIP 对齐通过。
- v14 候选 `dist/integration/bluetooth-latency-20261124/PiliExo_android_v26.11.22_bluetooth-latency-v14_arm64-v8a.apk`，49,901,731 字节，SHA256 `bc2ff4332d8d7340a4f96c8937419eab97b21065f78dda3e44db06fc4d64b609`。基于 `507b53caa` 与未提交工作区。MEP-AN00 覆盖安装成功，lastUpdateTime 16:52:57、versionName 26.11.22、versionCode 45。手机息屏，页面冷启动待确认。未提交或发布。

## 2026-11-24 17:38 提交播放与设置基线，接入 Android 预测性返回

- 按用户要求先提交已有候选改动。当前分支 `codex/fix-vertical-fullscreen-white-edge` 的提交 `d9b00df0b` 包含竖屏全屏白带、蓝牙延迟补偿、播放器洞察透明度、mpv 首帧黑底和 HarmonyOS Sans SC 2.400，保留未跟踪的 `$null` 文件。提交仅在本地，未推送。
- 「外观设置 → 页面过渡动画」新增「预测性返回」。既有过渡值存储序号沿用，预测性返回使用 17。Android Manifest 开启系统回调，`lib/router/app_page_route.dart` 统一生成 GetX 命名路由和直接打开的页面。全屏图片使用同一过渡，普通浮层依原有返回顺序处理。
- 返回拦截关联组件实际所在的路由。视频详情在退出全屏或解锁后支持手势预览，独立 HDR Surface 在预览开始时隐藏、取消并完成隐藏提交后恢复。兼容纹理随页面动画绘制。
- Flutter 3.47.9 全量测试 304/304，包含 3 项通过 `flutter/backgesture` 通道覆盖预览、取消、提交、局部返回、浮层和全屏图片的测试。47 个本轮 Dart 文件定向分析及格式检查通过，`git diff --check` 通过。预测性返回改动留在工作区，未构建 APK、安装或发布。系统侧滑和 HDR Surface 取消恢复的实际观感待 Android 真机验证。

## 2026-11-24 18:42 预测性返回位移与效果选项修订（v3 已安装）

- 用户真机测试指出 v2 的整屏位移过大，松手后还会重置并重播返回动画。现已把滑动样式改为最多半屏并叠加渐隐；新增“缩小渐隐”，目前共五种：“跟手方向”“向右返回”“向左返回”“页面渐隐”“缩小渐隐”。
- 提交阶段不再使用会被系统重置到 1.0 的路由动画，而是在松手瞬间记录当前预览进度，用独立 180 ms 控制器从该进度继续到完成，避免画面先跳回去再播一遍。
- 定向测试新增半屏上限、叠加渐隐、缩小渐隐和松手接续断言。Flutter 3.47.9 全量测试 307/307 通过，定向分析无问题，格式及 `git diff --check` 通过。
- v3 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v3.apk`，49,907,663 字节，SHA256 `e9a1e057251ffb620baed6e59318773de1b87ee466c1299ab0cd2dbd7ab5db26`。插件注册、定制 HDR 核心、AOT `d9b00df0b`、原 V2 证书和 16 KB 对齐通过。MEP-AN00 覆盖安装成功，lastUpdateTime 18:40:47，冷启动 `COLD` 425 ms，主 Activity 可见，检查范围内无致命日志。工作区未提交；五种效果的实际观感和 HDR 取消手势恢复待用户验收。

## 2026-11-24 19:53 预测性返回独立开关、层次与 HDR 双窗口修订（v5 已安装）

- 预测性返回从“页面过渡动画”列表中拆出，改为 Android 独立开关。开启时覆盖页面过渡动画；旧值 17 在启动时迁移为开关开启并将过渡恢复为 `Transition.native`。`预测性返回设置` 二级页提供五种效果、20%～70% 滑动位移上限和 0%～100% 渐隐幅度，默认 50%/40%。
- 按 BiliPai 的做法重做层次：被覆盖页随返回进度最多缩小 6.5%、反向位移 8% 并压暗 20%；退出页只做位移、渐隐和前缘窄渐变。移除整页动态圆角裁剪和整屏模糊阴影，位移按物理像素吸附。Flutter 的 `secondaryAnimation` 不会随手势直接改写动画值持续驱动被覆盖页，新增独立进度驱动，并避开 build 阶段通知。
- 进入/退出统一使用自管的缩放渐显过渡，避免 Material Zoom 在手势早期把被覆盖页淡出。松手提交改为 220 ms `easeOutCubic` 接续；取消时保留预测性过渡直到路由动画回到原位，消除切回普通过渡造成的跳变。
- HDR 预测性返回先显示封面再隐藏原生 Surface，取消恢复后延迟撤下封面；视频区域底部始终保留黑色底板，避免白带。Media3 与 mpv 原生视图替换时先隐藏旧视图，`initPlayerIfNeeded` 复用进行中的初始化任务，规避起播阶段双播放窗口。
- Flutter 3.47.9 全量测试 308/308 通过，定向分析无问题。插件注册 29/29、定制 HDR 核心、AOT `d9b00df0b`、原 V2 证书和 16 KB 对齐通过。
- v5 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v5.apk`，49,923,640 字节，SHA256 `00fc032481b1c9bc987c79edf836feba737878d12b4b98fdad2cf2ee8c591ad2`。MEP-AN00 覆盖安装成功，lastUpdateTime 19:53:15，冷启动 `COLD` 429 ms，主 Activity 可见，检查范围内无致命日志。工作区未提交；层次观感、返回流畅度和 HDR 封面遮挡待用户真机验收。

## 2026-11-24 20:03 修复预测性返回只跟随首帧

- 用户反馈 v5 手势时页面只移动几 px。根因是 update 阶段仍用 `route.popGestureEnabled` 判断手势是否有效；首帧后路由动画进入 forward，`popGestureEnabled` 变为 false，后续 update 被全部丢弃。
- 改为在手势开始且本路由接管后记录 `_gestureStarted`，后续 update/cancel/commit 只依赖该状态，不再读取会随动画状态变化的手势使能。预测性过渡继续由本路由持有到取消回位或页面退出完成。
- 仅运行 `test/router/predictive_back_test.dart` 6/6，未再执行全量测试。静态分析无问题。v6 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v6.apk`，49,923,382 字节，SHA256 `d26f66a696152dbe0273efacd6ecf3ea06d3b85e70876159d91e0c973f4cf32e`。AOT `d9b00df0b`、原 V2 证书与 16 KB 对齐通过；MEP-AN00 覆盖安装成功，lastUpdateTime 20:03:38。安装后设备处于息屏/通知栏展开状态，未取得页面级冷启动数据。

## 2026-11-24 20:40 预测性返回层次与松手收尾修正

- 设备日志确认系统手势进度连续（每帧约 +0.005～0.015），路由动画同步跟随，v6 之后 update 不再丢失。剩余问题有两处：`popGestureInProgress` 是整条 Navigator 的全局状态，被覆盖页也被切到预测过渡分支，缩放、反向位移和压暗层次全部失效；松手后退出页只走到设定比例（实测 60%），路由 300 ms 反向结束时页面仍露出约 40% 才被销毁，背景层同时瞬间归位，形成“动画被截断、界面直接加载完成”的突变。
- 手势分支改为只由本路由实际接手的阶段决定，被覆盖页继续走独立进度驱动；提交阶段从松手位置补完到整屏滑出，渐隐样式同步收到 0，背景层次与提交进度同源收起。
- 移除退出页前缘 24 px 阴影渐变。滑动位移上限从 20%～70% 改为 20%～100%，滑杆保持 5% 步进。
- 定向测试 6/6，`lib/router`、预测性返回设置页和存储读取静态分析无问题。构建元数据 `d9b00df0b` / 26.11.22 / code 45；AOT、原 V2 证书 `b96dcddf…`、16 KB 对齐和 29 个插件注册通过。
- v7 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v7.apk`，49,922,825 字节，SHA256 `bbe339b5426d89ac082a9e2b243908f453bbbc0c21f2c862d6179583670d53aa`。MEP-AN00 覆盖安装成功，lastUpdateTime 20:40:18；安装后设备息屏，未取得页面级冷启动数据，进程存活且检查范围内无致命日志。未提交或发布。

## 2026-11-24 20:57 预测性返回位移范围、背景收回曲线与缩小幅度

- 滑动位移上限改为 20%～100%（5% 步进）。滑动样式未单独调整渐隐时默认 0；页面渐隐、缩小渐隐在未调整或为 0 时回落到完全淡出，修复“页面渐隐看起来没效果”。切换滑动/渐隐分组时按新样式重置渐隐值并持久化。
- 松手后的提交动画改为线性推进：退出页使用缓出曲线补完到整屏，背景层用缓入缓出从静止收回，避免松手瞬间背景层突然加速的突变感。
- 「缩小渐隐」新增“缩小幅度”选项（0%～40%，默认 20%），替换原先固定的 18%。设置页仅在缩小渐隐下显示该项。
- 定向测试 6/6，相关文件静态分析无问题。v8 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v8.apk`，49,915,933 字节，SHA256 `c95bb666f1b45da773bd4356a94e821f0b6a1aa9fe3826378924f53375a2cfce`，AOT `d9b00df0b`、原 V2 证书和 16 KB 对齐通过；MEP-AN00 覆盖安装成功，lastUpdateTime 20:57:56。未提交或发布。

## 2026-11-24 21:19 HDR 起播遮挡、首页切页和渐隐零值

- 详情加载时显示封面。两条原生 HDR 路线共用 `HdrStartupCover`，入场路由动画完成后在封面下挂载 SurfaceView，Media3 收到首帧后撤封面，mpv 输出配置完成后用已有 PixelCopy 接口探测首帧。mpv 在八次取帧未成功后撤封面，防止显示设备不支持取样时封面一直遮住播放。沿用两条路线的原生输出。
- 首页、动态、我的走同一个导航视图。现有 TabController 切页动画期间暂停底栏实时模糊，结束后恢复，保持切页动画和底栏布局。实际帧耗时尚未测量。
- 已保存的渐隐 0% 保留。渐隐设置说明限于拖动阶段，松手后的收尾过渡仍正常结束。取消默认配置中写入的固定 40%，未配置时按样式取默认值。
- 定向静态分析通过，`hdr_startup_cover_test.dart`、`predictive_back_test.dart` 和 `default_settings_test.dart` 共 14 项通过。插件注册 29/29、APK 原生库、AOT 基线 `d9b00df0b`、原 V2 签名和 16 KB 对齐通过。
- v9 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v9.apk`，49,921,611 字节，SHA256 `b58d97df506eebe846e28aac08b0e2338b4ac80f012b2d72fe1ef5b875717724`，MEP-AN00 覆盖安装成功，lastUpdateTime 21:19:08。页面级冷启动、两条 HDR 路线的实际播放和首页切换观感未验收。工作分支无跟踪上游，`git pull --ff-only` 未改变现有工作区。未提交或发布。

## 2026-11-24 21:36 首页切换、视频入场和预测返回收尾

- 底栏恢复实时模糊。主标签的动画改为直接平移已布局的页面，未访问页按需挂载，访问过的页保留状态，避免 Flutter TabBarView 非相邻切换时交换页面和跳转中间位置。隐藏页退出 Hero 搜索，减少打开视频时遍历的范围。
- 预测性返回开启时，普通进页保持上一页尺寸和位置稳定，整页缩放与压暗用于预测返回预览。mpv 兼容播放器直接使用原有纹理首帧底色，原生 HDR 挂载仍沿用启动封面。
- 滑动预测返回提交后，即使上一页已成为当前路由，背景仍从释放位置归位。前景收尾 220 ms，背景归位约 280 ms，末段有轻微过冲。组件回归覆盖快速反向切页、隐藏页 Hero、普通进页背景稳定和半程松手回弹。
- 定向静态分析和 10 项组件测试通过。29 个插件注册、APK 原生库、AOT 基线 `d9b00df0b`、原 V2 证书与 16 KB 对齐通过。v10 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v10.apk`，49,921,815 字节，SHA256 `f6667f6f396b20c96aa6e9323ac8404bc0601c8067fa7c2fecc733406cf6da00`。MEP-AN00 覆盖安装成功，lastUpdateTime 21:36:36。真机操作与帧耗时待确认，源码留在工作区。

## 2026-11-24 22:22 mpv 起播色块、主标签切换和 HDR 返回快照

- media-kit Android 兼容路线原先允许在 1×1 Surface 上开始绘制，依赖源码说明这个顺序可产生纯色首帧。现先确定视频尺寸并设定缓冲大小再接入 Surface。继续使用原首帧黑底，实际色块未在真机复现。
- 主标签切换复用底栏导航项，滑出页停止组件 ticker，外层滑动和实时模糊继续运行。尚未采集真机帧耗时。
- Media3 和 mpv 原生 HDR 在预测返回开始时使用 PixelCopy 取一帧，按 Surface 比例和最长边 512 像素生成 UI 快照。平台取帧等待窗口 60 ms，失败时使用封面。取消手势后恢复原生输出并释放临时图像。实际 HDR 快照亮度、适配和衔接待真机确认。
- 定向分析无错误和警告，8 项既有 info。主标签、播放器切换、路由和 HDR 覆盖共 30 项定向测试通过。插件注册 29/29、APK 原生库、AOT 基线 `d9b00df0b`、原 V2 签名和 16 KB 对齐通过。
- v11 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v11.apk`，49,923,708 字节，SHA256 `7a651198e04b42d2805c0c5737997b438b8e596b4d8ec788ba812e01f967e425`。MEP-AN00 覆盖安装成功，lastUpdateTime 22:22:10。启动命令返回成功，设备息屏锁定，未取得页面级冷启动结果。源码留在工作区。

## 2026-11-24 22:42 首页刷新时序与 HDR 取消返回

- 用户指的是今天以前的首次切换优化。历史上可核对的 `507b53caa` 将三大页首次请求移出初始化并分帧触发，相关控制器与测试仍在。再次切回首页经过 `MainController.setIndex`，本轮把其中的搜索词和未读刷新移到切页结束后的首帧之后，快速改选取消旧目标的结算。切页中两页保持各自的组件动画，实时模糊照常绘制。偶发卡顿尚未用真机帧耗时归因。
- 返回预览仍优先冻结一帧。Android 14 及以上将 Media3、mpv 的原生 Surface 生命周期绑定到视图挂载，预览期间只隐藏原生视图并保留输出。取消后在路由恢复时直接显示原视图，去掉旧版重挂载和 220/100 ms 固定等待。确认返回仍走原生输出释放流程。
- v12 中间候选于 22:30:26 安装，SHA256 `7856955283fc05ac71c62d16286804ae64a0d1b7500509a5b42b66d230ec4b2c`，随后由 v13 覆盖。最终定向测试 15/15，定向分析 0 错误、0 警告、4 项既有 info。29 个插件、AOT 基线 `d9b00df0b`、原签名与 16 KB 对齐通过。
- v13 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v13.apk`，49,923,731 字节，SHA256 `b49b4f17ba63381f527bf1d5e744f925c1fc90f2fdbdac40ba523eb1d4396d38`，MEP-AN00 覆盖安装成功，lastUpdateTime 22:42:00。设备息屏锁定，页面级冷启动和实播待验。工作区未提交。

## 2026-11-24 23:22 新设置默认值与预测返回 Android 版本保护

- Android 14（API 34）起显示预测返回设置并应用效果。API 33 及以下沿用原页面过渡。从上一正式版升级且缺少该设置时默认开启，已保存值优先。默认缩小渐隐为缩小 20%、渐隐 100%，三种滑动样式默认位移上限 70%、渐隐 0%。
- 播放器洞察透明度首次从 33% 起调。切回首页时恢复即时未读数检查，保留原检查间隔。搜索词仍在切页完成后刷新。
- 定向分析无问题，默认设置、返回路由和主标签测试 17/17。29 个插件、APK 原生库、AOT 基线 `d9b00df0b`、原 V2 签名和 16 KB 对齐通过。
- v14 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v14.apk`，49,924,011 字节，SHA256 `c7ef8968c06a5acbb08c3ea7192c4edf82e31ad7accf9b8e1b4f93fff41ba580`。MEP-AN00 覆盖安装成功，lastUpdateTime 23:22:49。设备息屏锁定，页面级冷启动待验。工作区未提交。

## 2026-11-24 23:30 主标签停靠收尾

- 用户观察到切回首页时偶发停一下后再平移几像素。旧 300 ms 曲线的尾部仍有少量位移，结束帧还要取消离场页绘制。这两处可解释漏帧时的观感，尚无对应真机帧序列归因。
- 主标签使用较早减小残余位移的缓出曲线，先绘制目标页的零位，再在下一帧隐藏离场页。保留底栏实时模糊和未读检查时序。定向静态分析和切页测试 1/1 通过，测试覆盖中途反向切页、最后一帧零位与下一帧收起。
- v15 候选 `dist/integration/predictive-back-20261124/PiliExo_android_v26.11.22_predictive-back-v15.apk`，49,923,875 字节，SHA256 `8d2ff276a33afd179f831d1dfeb1a61fd8a8d8a926e6b4f0f4b6b75ed7cd8c80`。插件、原生库、AOT 基线 `d9b00df0b`、原 V2 签名和 16 KB 对齐通过。MEP-AN00 覆盖安装成功，lastUpdateTime 23:30:04。手机息屏锁定，页面级冷启动与实际切页观感待验，工作区未提交。

## 2026-11-24 23:56 v26.11.24.1 正式发布

- 用户通过 v15 候选验收后发布。源提交 `abdc2e076b8cd3d53a62ab6dc1b9d72653ee6a4a`，正式标签 `v26.11.24.1`，Android `26.11.24`、versionCode 46。发布源码快进至 `origin/main`，GitHub Actions 保持关闭。
- Flutter 3.47.9 本机构建。离线 Gradle 使用经官方对象校验的 32 位引擎依赖。双 ABI 通过插件注册 29/29、DEX、AOT 源提交、包名/版本/ABI、定制 mpv、FFmpeg renderer、16 KB 对齐及原 V2 证书检查。两包的 mpv 库 SHA-256 与上一正式版对应 ABI 相同。
- 71 项定向测试通过。66 个相关 Dart 文件静态分析为 0 错误、0 警告、8 项既有提示。MEP-AN00 上用正式 arm64 包覆盖安装成功，ADB 报告冷启动 463 ms，首页视图层级包含首页、动态、我的。32 位包的验收限于产物检查，正式包的真机检查覆盖从 v15 候选覆盖安装与冷启动，更新验证覆盖公开端点与下载资产。
- 本机产物位于 `dist/release/v26.11.24.1/`。arm64 APK 为 49,924,264 字节，SHA-256 `7dd178796829f8b6b6c9f2b775ef4060d96ced7b5cf0068859f09fd1460af772`。v7a APK 为 49,926,042 字节，SHA-256 `e12de1262c05b59b7c2f0bea78801b17dd456d6770e89de1e24cd882dcfae363`。校验清单 SHA-256 `ba34703bbd484c780e690aa08830bc8fab3f3d79499f5bad3e6bad71ea53242b`。
- GitHub Release 已设为 Latest，ModelScope 同版本目录下三份文件的长度及 SHA-256 与本机构建产物完全一致。默认分支 README 的下载入口与版本标签已核对。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.24.1) · [ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)
- 本机已恢复 SDK、工程 Pub 依赖及 Android 生成配置的真实路径，重新通过插件注册检查，已移除本次 P 盘映射。

## 2026-11-25 00:15 三大页切换滑动优化与关于页 Release Notes

- 静态分析切三大页滑动中（尤其切往动态页）的偶发卡顿原因：
  1. `lib/pages/dynamics/view.dart` 顶栏 `FrostedPreferredSize` 未传 `backgroundIsUniform: true`，而 `Scaffold` 未开启 `extendBodyBehindAppBar`，导致动态页顶部 50px 栏位在横向滑入期间每帧执行真实 `BackdropFilter` 高斯模糊与离屏读回，并叠在悬浮底栏实时模糊之上（首页顶栏已启用纯色优化，故仅动态页独有）。
  2. `lib/pages/main/widgets/main_tab_view.dart` 滑动期间对进场页与离场页均保持 `TickerMode(enabled: true)`，首次切入或处于加载态时，动态页 10 个 `DynamicCardSkeleton` 的 `Skeleton`（每帧 `setState` + `ShaderMask`）及列表内部动画会与外层 300 ms 切页动画争抢帧预算。
  3. `lib/pages/dynamics/widgets/up_panel.dart` 每个 UP 项都包裹了 `Opacity`（包括 `isCurrent == true` 的全部默认项），且首次切入动态页时 `DynamicsController` 与 `DynamicsTabController` 在 `onReady` 发起两次请求，回包和首次列表解码若恰落在 300 ms 滑动中段也会形成单帧抖动。
- 实现改动：
  - `lib/common/widgets/frosted_surface.dart`：`FrostedPreferredSize` 支持透传 `backgroundIsUniform`。
  - `lib/pages/dynamics/view.dart`：动态页顶栏启用 `backgroundIsUniform: true`，复用纯色磨砂优化与 `RepaintBoundary` 隔离，外观保持一致。
  - `lib/pages/main/widgets/main_tab_view.dart`：滑动期间关闭进出页内部 `TickerMode`（静止且选中时立即恢复），不暂停底栏实时模糊。
  - `lib/pages/dynamics/widgets/up_panel.dart`：仅对非当前项应用 `Opacity(0.6)`，默认全选态移除多余的 `Opacity` 包装。
  - `lib/http/api.dart`、`lib/utils/update.dart`、`lib/pages/about/view.dart`：将关于页 `Build Time / Commit Hash` 条目的点击改为调用 `Update.showReleaseNotes()`，优先拉取当前版本标签对应的 GitHub Release Notes（404 或无版本元数据时回退最新正式版）并在弹窗中展示，同时保留跳转 GitHub Release 与长按复制 Commit Hash。
- 验证：9 个改动文件 `flutter analyze --no-pub` 0 错误/0 警告；`main_tab_view_test.dart`、`frosted_surface_test.dart`、`update_asset_test.dart`、`main_tab_initial_load_test.dart` 共 27 项定向测试通过（测试期间临时建立并已移除 `subst P:`）。未打包、未真机验收、工作区未提交。

## 2026-11-25 07:58 恢复三大页正式版切换逻辑，排查冷启动首切

- 用户反馈发布后的切页修复包未改善冷启动后三大页滑动中的短暂停顿。已把动态顶栏磨砂、可见页面 TickerMode、UP 列表透明度及对应切页测试恢复为 `v26.11.24.1`（`abdc2e076`），五个文件与标签逐一核对无差异。保留同批关于页 Release Notes。当前分支 `codex/fix-vertical-fullscreen-white-edge` 在 `bb93f1468`，`git pull --ff-only origin main` 已同步，仍有关于页和记录改动及原有未跟踪文件，未提交、打包或发布。
- Flutter 3.47.9 下四份定向测试共 27 项通过，九个相关 Dart 文件静态分析无问题。一次性组件测试确认，未访问页在选中帧首次构建、布局并运行首个帧后回调，已访问页再次切入时复用子树。模拟把选中帧到下一帧的间隔从 16 ms 拉到 64 ms，目标页移动距离从 23.5% 增至 64.1% 屏宽。这里只验证动画对帧间隔的反应。
- 静态候选依次核对选中帧的子树挂载及布局，随后是动态页两个控制器的 `onReady` 和回包模型转换、我的页首次资料及分帧列表加载，以及首批栅格化和系统合成耗时。用真机对比同一目标的冷启动首切、已访问后重切，再根据长帧所在的 UI、Raster 或 Android 合成时间段缩小范围。
- MEP-AN00 安装包 SHA-256 `b0b253eaf7a7deadafd4f9ead4c0ea3dba5804d05c7560d59169c12c94c72693` 与本地 `dist/integration/main-tab-swipe-20261125/PiliExo_android_v26.11.24_main-tab-swipe.apk` 一致。按 ZIP 条目大小和 CRC 对照，候选与正式 arm64 包仅 Flutter AOT 和签名条目有差异。用户手动操作时主观反馈本轮卡顿不明显。手机侧 Perfetto 写出 128,780,595 字节，拉取时 MEP-AN00 从 ADB 断开。可在同一设备重新连上后拉取 `/data/misc/perfetto-traces/piliexo-main-tab-20261125.pftrace` 到 `dist/integration/main-tab-swipe-20261125/manual-frame-trace/`，核对实际录到的启动和切换时间窗。当前尚无可分析的真机帧数据。

## 2026-11-25 08:10 取回三大页切换追踪并定位栅格线程等待

- USB ADB 多次 `read failed`。通过 ADB 已公布的无线端点连回同一台 MEP-AN00，核对设备序列号后取回原追踪。手机和本机 SHA-256 一致（`e0c4da9d490d581eb2f81aaab4b8a32e3f2c0bb87020b3e254d388f24d663e04`），128,780,595 字节，位于 `dist/integration/main-tab-swipe-20261125/manual-frame-trace/trace.pftrace`。沿用上一轮用户手动试切，应用为发布后修复候选，未重新操作、安装或构建。
- 用 Perfetto 59.1 的 `slice`、`thread_state` 和 `waker_utid` 对齐 51.991 秒追踪，包含两次冷启动。Android FrameTimeline 主要记录窗口交易和 Splash，切页本身使用 Flutter 引擎 `GPURasterizer::Draw`、`Animator::BeginFrame` 及应用输入区间核对。
- 追踪相对 29.0492 s、33.2824 s、50.0198 s 出现 55.16、43.32、169.68 ms 栅格帧，距离相应触摸簇结束约 177、157、227 ms。同一段触摸到结束后 350 ms 的 UI 帧最高为 1.11、2.26、1.79 ms。55.16 ms 帧主要耗在 `LayerTree::Paint`，43.32 ms 帧主要耗在 `eglSwapBuffers`，两者均出现被 `1.io` 唤醒的阻塞。169.68 ms 帧的 `LayerTree::Paint` 占 168.46 ms，栅格线程合计等待 165.05 ms，其中两段 79.09 和 85.96 ms 都由当时执行 `UploadRasterImage / MakeCrossContextImageFromPixmap` 的 `1.io`（TID 467）唤醒。另在 41.6702 s 的 159.73 ms 栅格帧中，绘制线程在 `GrDirectContext::flushAndSubmit` 的两段主要等待也由该上传线程唤醒，该帧距对应触摸结束约 352 ms。
- 现有证据支持优先检查图片纹理上传与栅格绘制的并发等待。这些切页时段的主要长帧集中在栅格线程，之前的首建推测无法解释这些长帧。追踪缺少具体页面与图片标记，尚不清楚是哪张图、哪个列表或驱动内哪个同步点。后续用相同账号、设备和切页序列对照首批图片正常上传及避开滑动窗口的行为，并对比冷切与热切；先核对副作用和重复跑出的长帧。
- 本轮只补充追踪分析和记录，应用源码沿用上一轮回退结果。查询脚本保存在同一忽略产物目录，工作区仍未提交。

## 2026-11-25 08:18 修复共用缩略图重复解码

- 根据 MEP-AN00 已取得的帧追踪，静态检查首页推荐卡片、动态封面和头像、我的列表共用的 `NetworkImgLayer`。当前锁定依赖中，`CachedNetworkImage` 先经 `OctoImage` 用 `memCacheWidth / memCacheHeight` 得到 `ResizeImageKey`。成功回调的 `_octoImageBuilder` 传回未包装的 `CachedNetworkImageProvider`，原组件用它构建另一个 `Image`，另走原尺寸缓存键。冷缓存时同一图可分别按缩略图尺寸与原尺寸解码和上传，符合先前抓到的栅格线程等待图像上传的现象。该样本仍无法归因到具体图片或排除其他长帧来源。
- `lib/common/widgets/image/network_img_layer.dart` 的成功回调现在使用 `ResizeImage.resizeIfNeeded` 按原本的缓存宽高构造显示 provider，使渲染复用已解码的缩略图。仅处理已有公开尺寸参数，保留重试、占位、淡入和减光行为。未引入按切页冻结图片的时序控制。
- 新增 `test/common/widgets/network_img_layer_test.dart`，在同一 URL 同时预置 512×512 原尺寸与 80×80 缩略图缓存。修复前实际显示 512×512，修复后实际显示 80×80，覆盖按宽和按高两种路径。Flutter 3.47.9 的缩略图、图片重试、主标签动画、首次请求和磨砂定向测试共 11 项通过。改动文件分析、格式与 `git diff --check` 通过。
- `git pull --ff-only origin main` 已同步，基线 `bb93f1468`。本轮源码及测试未提交、打包或真机复测。后续用同设备进行多次冷切及热切，比较切页窗口的上传峰值和栅格长帧。

## 2026-11-25 09:18 按卡片裁切尺寸解码并安装真机候选

- 上一轮复用缩略图时只按一条预设边解码，宽高比与容器不相符的图在 `BoxFit.cover` 裁切前可能被再次放大。现在在解码回调中结合源图尺寸和显示物理像素选择满足铺满的边，保持源比例，输出不超过源图；不同显示尺寸使用各自的缓存键。按现有 `CachedNetworkImageProvider` 获取磁盘或网络数据，使用已锁定的 `OctoImage` 直接绘制同一个 stream。原有非 cover 或约束不完整时沿用单边尺寸，继续使用原重试、占位、淡入和减光配置。仅将 `octo_image` 从传递提升为直接依赖，锁定提交 `78472680933ac632e2f1ee1eb5994ca2951d562c`。
- 实际 PNG 解码的 3 种测试输入为 240×120、120×240、40×20。在 50×50 逻辑像素、DPR=2 的方形组件上，输出分别为 200×100、100×200、40×20，重新挂载命中内存缓存，每个尺寸只读缓存文件一次。Flutter 3.47.9 的 11 项定向测试通过。相关文件 Analyze 无 error/warning，有一条 cascade_invocations 风格提示。
- 本机生成 arm64 Release 候选 `dist/integration/main-tab-swipe-20261125/PiliExo_android_v26.11.24_cover-decode_arm64-v8a.apk`。包名 `com.maxzrb.piliexo`，版本 26.11.24/code 46，49,932,123 字节，SHA-256 `49908166e5a27ae3c04ecb0f6bbc9ca40e56f820d9ba5533ae707f9343c4f462`。29 个 Android 插件注册、DEX、AOT 基线 `bb93f1468` 加工作区改动、必要原生库、16 KB 对齐和原正式 V2 证书校验通过。
- MEP-AN00 于 09:16:52 覆盖安装成功，设备 APK 回读 SHA-256 一致。息屏待机时 `am start -S -W` 返回 `Status: ok`、`LaunchState: UNKNOWN`，尚未确认首页进入可操作状态。设备亮屏后补测冷启动和三页切换，记录清晰度与帧耗时。工作区未提交，候选未发布。

## 2026-11-25 09:42 预测性返回复用过渡组件

- 用户确认 MEP-AN00 的系统自动档交互能升至 90 Hz，但预测性返回仍有顿挫。ADB 在应用前台采样期间分别读取到 60 和 90 Hz，未同步记录具体返回手势。此轮未改帧率策略或手机设置。
- 静态检查发现路由在静止和预测手势间替换两种过渡子树。Flutter ModalScope 用 GlobalKey 保持真实页面状态，换父时仍会对页面子树执行 deactivate 和重新挂接。新增用例在原实现中观察到手势第一帧发生一次 deactivate。
- `lib/router/predictive_back_transition.dart` 改为同一个过渡组件承接平时显示、预览、取消和松手，避免切换阶段时换父。手势进度由路由动画驱动，手势回调不再逐事件额外 setState。被覆盖页的深度值在取消回到静止或路由释放时清理，继续沿用原有缩放、位移和收尾参数。
- Flutter 3.47.9 预测性返回和主标签测试共 11 项通过，新增用例在手势开始和取消后均未观察到 deactivate。改动文件分析、格式及 `git diff --check` 通过。源码未提交、未构建新包或真机复测，设备仍是前一轮已安装的缩略图候选，实际手势流畅度待对照。

## 2026-11-25 09:58 真机抓到预测性返回隔帧调度

- 本机 arm64 候选 `dist/integration/predictive-back-20261125/PiliExo_android_v26.11.24_predictive-back-stable_arm64-v8a.apk` 已在 09:47:47 覆盖安装到 MEP-AN00，APK 49,933,742 字节，SHA-256 `6531a5bbf84477f2595eee6e588890a727b9f550e646e94837027acd70a92f24`，设备回读一致。Android 29 插件注册、AOT `bb93f1468` 加工作区补丁、必要原生库、16 KB 对齐和原 V2 签名通过。用户手动操作，Perfetto 记录冷启动 382.82 ms，用户反馈预测性返回略有顿挫。
- 追踪 `dist/integration/predictive-back-20261125/predictive-back.pftrace` 长 52.0293 s，55,540,630 字节，解析未报告 data loss/error。只有一段 `flutter/backgesture` 被完整捕获。50.5242～51.7057 s 共 103 次消息，间隔中位数 10.94 ms，系统 VSYNC-app/VSYNC-sf 主要在 10.9～11.0 ms。同期 Flutter 仅有 52 次 AsyncWaitForVsync、51 次 BeginFrame 和 51 次栅格化，完成间隔中位数 21.89 ms（UI）和 21.70 ms（Raster）。UI 最大 0.81 ms，GPU Raster 最大 15.45 ms、51 帧中 5 帧超过 11.11 ms。连续缺少 Flutter 帧请求的周期支持调度隔帧的判断。当前不能区分这段手势的正式提交与取消。
- 已加拖动期间逐帧请求的 Ticker，提交、取消和销毁时结束。新测试在改前观察到拖动期间未保持帧请求，改后通过，提交和取消后均可停靠。Flutter 3.47.9 针对路由、主标签、HDR 路由、图片共 14 项通过，相关代码分析无问题。逐帧调度的新候选本机构建中，需安装并按相同设置页、同一自动刷新率用短手势对照。

## 2026-11-25 10:07 真机确认拖动期间出帧跟随系统同步

- 逐帧调度 arm64 候选 `dist/integration/predictive-back-20261125/PiliExo_android_v26.11.24_predictive-back-vsync_arm64-v8a.apk` 于 10:00:47 覆盖安装至 MEP-AN00。49,930,331 字节，SHA-256 `24f06d499b3b23463345c429554683b9c346b42b921b81a13e95f9e19e8b50ef` 与设备安装包一致。原正式 V2 签名、16 KB 对齐、AOT 基线和插件注册核验通过。
- 对照原始记录 `predictive-back.pftrace` 与新记录 `predictive-back-vsync.pftrace`（均在 `dist/integration/predictive-back-20261125/`），前者捕获 1 段具有应用出帧的手势，后者捕获 4 段具有应用出帧的手势。后者启动在追踪之前，由系统 `AChoreographer_frameCallback64` 和应用 Raster 线程 `eglSwapBuffers` 作为两份 trace 共同口径。较长的对照段 30.253～32.198 s，系统周期中位 10.94 ms，Flutter 同步回调及 EGL 提交间隔中位 10.93 和 10.85 ms。原段相应中位数为 21.87 和 21.92 ms。新段 177 次 EGL 提交、3 个间隔超过 20 ms，未见原先持续隔帧的节奏。其他三段 EGL 间隔中位 10.22～11.27 ms。用户反馈效果不错。第二轮已实际操作到应用内页面，启动发生在追踪开启前，未取得这包的独立冷启动耗时。
- 用户随后请求给预测性返回页面边缘加 R 角。已在统一过渡层内按手势进度计算圆角（最大 32 dp），背景收缩按深度同步，全屏半径归零并关闭裁切。保留统一组件树，使用 `Clip.antiAlias`，正在验证圆角候选。

## 2026-11-25 10:11 预测性返回圆角候选已安装

- 返回预览和松手动画的页面圆角跟随原过渡进度，最大 32 dp。滑动样式下露出的背景页圆角跟随背景深度。取消恢复全屏时圆角归零并关闭裁切。圆角组件在静止和手势期间保留同一层级，采用 `Clip.antiAlias`。
- Flutter 3.47.9 定向测试 15/15。覆盖圆角出现、取消归零、松手首帧连续、背景裁切，以及手势逐帧调度和内容复用。两个相关 Dart 文件 Analyze 和格式检查通过，`git diff --check` 通过。
- 本机构建 arm64 候选 `dist/integration/predictive-back-20261125/PiliExo_android_v26.11.24_predictive-back-corners_arm64-v8a.apk`，49,930,515 字节，SHA-256 `e16408780dab89ab69b37e0f2e00e7c4886a51046e27142449195bcc8c54efbd`。原正式 V2、16 KB 对齐、29 个插件注册、DEX 和必要原生库核验通过，AOT 基线 `bb93f1468` 和圆角组件标记已核对。
- 10:10:30 已覆盖安装到 MEP-AN00，设备回读 SHA-256 一致。手机处于息屏待机，用户选择手动操作，安装后尚未取得圆角候选的冷启动、手势观感或第二份帧耗时。逐帧调度版的真机对照仍记录在前一条。当前源码未提交，候选未发布。

## 2026-11-25 10:21 修复预测性返回背景页跟手方向

- 原背景页起始水平偏移写死在左侧，右边缘起手向左滑时背景仍向右归位。手势开始时现在解析并保存同一个退出方向供前景与背景使用。背景从前景退出方向的对侧进入，随原进度向中间归位，左右互为镜像。固定左、右滑动样式同样使用所选方向，过渡进度、圆角及逐帧调度仍沿用原逻辑。
- 新回归覆盖左右屏幕边缘、拖动时前景和背景实际位移、取消归零、松手首帧连续及完成归位。旧实现右侧用例失败，修复后 Flutter 3.47.9 路由及主标签 14/14 通过，相关文件 Analyze 和格式检查无问题，`git diff --check` 通过。
- arm64 候选 `dist/integration/predictive-back-20261125/PiliExo_android_v26.11.24_predictive-back-direction_arm64-v8a.apk` 通过 29 个插件注册、DEX、AOT 基线 `bb93f1468`、定制核心与必要库、原正式 V2 签名和 16 KB 对齐。49,931,528 字节，SHA-256 `7b5b596e93022a9b45e6f2ed96a80b6a3a8826420eff2ed0b15d4237a2555c1d`。
- 10:20:22 覆盖安装至 MEP-AN00，设备端哈希一致。安装时手机息屏，按用户既定的手动操作方式，本轮未取得首启或左右滑实机观感。代码未提交，候选未发布。

## 2026-11-25 14:03 mpv 0.42.0 arm64 候选打包与静态验收

- mpv 源码基线为 `mpv-v0.42.0.tar.gz`，7,515,468 字节，SHA-256 `bcfebbfa2b65a6d88dc97ea18117831072373e38b5785a2afb874ed4df5070dd`。最终总补丁已放入跟踪目录 `patches/mpv/mpv-0.42.0-piliexo-adaptation.patch`，SHA-256 `36a3c55cdf06408af54f1862402bdb9c85cc7574614ecd4c58d8174ef863cffe`，共 18 个文件差异；旧补丁中的 `display_sync_drift_dir`、`piliexo_ao_delay` 残留已移除。
- 最终补丁在另一份干净归档上回放后与候选源码逐文件一致，候选源码也能反向应用。`tools/mpv-0.42.0-upgrade/apply_mp42_patches.py` 已改为先 `git apply --check`、失败即停止，并直接应用总补丁；四个 `.rej` 已清理。`build_arm64.py` 会在 Ninja 链接前删除 Meson 写入的 NDK 宿主 `RUNPATH`。
- arm64 `libmpv.so` 重新链接、验证并 strip，14,139,312 字节，SHA-256 `0acbe444e2671d63b93fa0be5c3757f0f4037b737400e4465a6ca863dfafe327`。AArch64，55 个 `mpv_*` 导出，依赖 `libm/libz/libandroid/libmediandk/libdl/libOpenSLES/libEGL/libc`，无 `RPATH/RUNPATH`、无宿主路径字符串，4 个 LOAD 段均为 `0x4000`。生成版本头为 `v0.42.0`；未 strip 和无 RUNPATH 前后的证据保存在 `tmp/mpv-0.42.0-upgrade/evidence/`。
- 候选包基于方向修复包替换同名 `libmpv.so` 并使用原正式证书 V2 重签，路径 `dist/integration/mpv-0.42.0-20261125/PiliExo_android_v26.11.24_mpv-0.42.0_arm64-v8a.apk`。51,086,613 字节，SHA-256 `92db8fa56b133b8b2c7f406351cf8a11e9d5a8f048ad91a01d90031622303b6d`；682 个非替换条目逐字节不变，包内核心哈希一致，同签名证书和 16 KB zipalign 通过。
- `lib/scripts/verify_android_plugins.ps1` 通过，29 个原生插件注册；`tool/verify_release_apk.py --source-commit bb93f14682eb5710be34f9b078922df77fb1fbf6 --version 26.11.24` 通过，确认 AOT 提交/版本、GeneratedPluginRegistrant、libapp/libffmpegJNI/libmpv 和定制 HDR 标记。该包只含 arm64。
- MEP-AN00/`MEP-AN00` 覆盖安装返回 Success。安装后设备从 `adb devices` 消失，未完成设备端 APK 哈希回读；本轮未启动应用，未取得冷启动、三大页首切、预测性返回圆角/方向或 mpv 0.42.0 的 HDR/SDR、seek、倍速、字幕和音轨实播结果。
- 早期错误 DESTDIR 产生的 `C:\lib` 与 `C:\include` 已逐文件核对只含本次 libass/libplacebo 依赖并清理。当前源码未提交、未发布、未使用 GitHub Actions、未移动标签。构建辅助脚本位于被 `.gitignore` 忽略的 `tools/mpv-0.42.0-upgrade/`，总补丁和说明位于已跟踪的 `patches/mpv/`。
- 下一步：重新连接 MEP-AN00，按用户手动操作方式完成新包冷启动和三页首切观感；播放 HDR/SDR 样本验证 mpv 0.42.0 起播、seek、倍速、字幕、音轨与 HDR VO，并检查 `logcat` 中 dlopen、MissingPlugin、HDR 和崩溃信息。设备允许读取安装包时补做端上 SHA-256 回读。

## 2026-11-25 14:44 修复 mpv 0.42.0 HTTPS 证书链导致的视频加载失败

- 用户报告首轮 0.42.0 候选“卡视频加载中”。临时诊断构建在 MEP-AN00 抓到 `mpv` 初始化、Surface、打开媒体均正常，实际失败为 `tls: The certificate is not correctly signed by the trusted CA`，随后 `mbedtls_ssl_get_verify_result` 返回 flags 8（`MBEDTLS_X509_BADCERT_NOT_TRUSTED`）并 `Failed to open`。根因是 mpv 0.42.0 文档明确把 `--tls-verify` 默认值从 `no` 改为 `yes`，而 FFmpeg 9.0.1 的 mbedTLS 后端在未显式给 `ca_file` 时使用空 CA 链。
- 新增已跟踪补丁 `patches/mpv/ffmpeg-android-system-ca.patch`，SHA-256 `bd462ef9595e2547b4c3c0882e19f629017166399343815823a1657443b64524`。Android 下默认把 `/system/etc/security/cacerts` 交给 mbedTLS，按目录调用 `mbedtls_x509_crt_parse_path`，单文件配置仍走 `parse_file`。补丁已在干净 FFmpeg 9.0.1 上应用通过，并登记进 `sources.json` 正式补丁列表；`prepare_mpv_sources.py --check` 对 mpv 总补丁、FFmpeg 动态 HDR 和 CA 补丁均通过。
- `sources.json` 的 mpv 基线已更新为 v0.42.0：归档 SHA-256 `bcfebbfa2b65a6d88dc97ea18117831072373e38b5785a2afb874ed4df5070dd`、7,515,468 字节；正式列表改为总适配补丁 `mpv-0.42.0-piliexo-adaptation.patch`（SHA-256 `36a3c55c…`）。旧分项补丁保留为历史追溯，不再按旧顺序应用。
- FFmpeg `libavformat` 与 mpv 重新编译后，arm64 `libmpv.so` 为 14,139,472 字节，SHA-256 `d6ef0bbee0364637c6e5a5480d7b7e7d8a002434df68fc8d90884fa52d67c447`。AArch64、55 个 `mpv_*` 导出、无 `RPATH/RUNPATH`、无宿主路径、4 个 LOAD 段 `0x4000` 对齐，且包含 Android CA 路径。
- CA 修复诊断包在 MEP-AN00 实际打开视频：两次 HTTPS 请求返回 `HTTP/1.1 206 Partial Content`；创建 `c2.qti.hevc.decoder`，AudioTrack 启动；表面更新为 1920×1080；`TraceLog` 从 14:40:12 到 14:40:23 连续报告约 58–60 fps 渲染、丢弃约 0。修复后的日志中证书错误和 `Failed to open` 均为 0。一次无直通 Surface 的 `hevc_mediacodec-copy` 初始化打印 `Both surface and native_window are NULL`，随后 MediaCodec 显示 started successfully 并继续渲染，属于当前 copy 回退提示而非本次阻断原因。
- 临时播放器诊断插桩已从源码完全移除。最终候选不带诊断日志，基于方向修复 AOT 包替换修复后的核心：`dist/integration/mpv-0.42.0-20261125/PiliExo_android_v26.11.24_mpv-0.42.0-system-ca_arm64-v8a.apk`。51,086,613 字节，SHA-256 `0a1735eaa88f40ef52bed7512e48de73a154d83bb8390f0ef71c06feb18dfd43`；682 个未替换条目一致，原证书 V2，v2 签名通过，16 KB zipalign 通过。
- 最终包 manifest 为 `com.maxzrb.piliexo`、versionName `26.11.24`、versionCode 46、minSdk 24、targetSdk 37、仅 arm64-v8a。`verify_android_plugins.ps1` 通过 29 个插件；`verify_release_apk.py` 对 AOT `bb93f1468`/版本、GeneratedPluginRegistrant、定制核心及必要库通过。已覆盖安装到 MEP-AN00，并用 `adb exec-out cat` 二进制回读 51,086,613 字节，设备端 SHA-256 与本地完全一致。
- 当前仍需人工验收：最终无诊断包的实际起播/seek/倍速、HDR10 与 SDR 切换、字幕和音轨、后台返回，以及冷启动后的三大页首切和预测性返回圆角/方向观感。代码未提交、未发布、未使用 GitHub Actions。

## 2026-11-25 14:56 固化 mpv/FFmpeg 升级流程并清理弯路残留

- 新增 `docs/mpv与FFmpeg升级流程-2026-11-25.md`，按源码归档、正式补丁、FFmpeg 静态库、libass/libplacebo、libmpv、Android 系统 CA、ELF strip 门禁、APK 签名、设备回读和真机验收顺序记录实际命令与判断标准。
- 修正 `patches/mpv/sources.json` 中 `libplacebo` 的实际版本、归档长度和 SHA-256 为 v7.387.0、972,798 字节和 `f9e62d37…1df5`。十个组件归档的当前本地文件均重新计算哈希通过，正式补丁与研究补丁哈希通过，`prepare_mpv_sources.py --check` 通过。
- 移除 `tools/mpv-0.42.0-upgrade/apply_mp42_patches.py`。该临时脚本按所有非 mpv 文件名应用 FFmpeg 补丁，可能误带研究补丁。正式流程统一使用 `tool/prepare_mpv_sources.py` 和 `sources.json` 的 `patches` 列表。
- FFmpeg 参数文件中的旧电脑 `D:/pyprogram` 前缀已替换为 `PROJECT_PREFIX`，并删除无效 `--cross-prefix`。214 个 shlex 参数边界和项目内前缀替换验证通过，Git Bash `bash -n` 与 Python 语法检查通过。
- `build_arm64.py` 增加依赖前缀必须位于项目 `tmp/` 的断言，同名头文件改为覆盖复制，并移除未使用的导入和变量。`.gitignore` 只放行 `tools/mpv-0.42.0-upgrade/` 下的 10 个构建入口文件，源码、下载归档、build 和 core 仍被忽略。
- `package_android_native.py` 在签名、同证书和未变条目验证成功后自动删除 `.unsigned.apk` 与 `.aligned.apk`。最终候选按同一输入重新打包后仍为 51,086,613 字节和 SHA-256 `0a1735ea…18dfd43`，目录只保留 APK 与 `.artifact.json`。
- 已删除错误核心候选及诊断 APK、诊断目录、重复总补丁、临时源树回放副本、约 100 MB 旧/未 strip 核心、设备 APK 副本和原始 logcat。原始日志含带时效签名 URL、账号参数和设备标识，已脱敏为仅含计数和 ELF 结果的 `summary.json`。`rg` 复核脱敏证据不含 URL、账号参数或设备序列号。
- 当前未提交、未发布。最终包仍需人工验收 seek、倍速、HDR/SDR、字幕、音轨和三大页冷启动首切。

## 2026-11-25 16:42 将 FFmpeg 独立升级到 Git master 快照

- 上游 `master` 固定为 `bf11bea4dcb4578b53906d1f5290f5b6bcae2dc2`，提交时间为 2026-11-25 04:05:36 +0000，源码 `RELEASE` 为 `9.1.git`。GitHub 提交归档为 18,341,856 字节，SHA-256 `261b6ea5c174b286598b4e9c1a88bbb0e87b73a392730bafb3565bf0f2cdf50d`，已写入 `sources.json` 的 `tag`、`commit`、字节数和哈希。
- 动态 HDR / MediaCodec 倍率 / 解码前丢帧总补丁已按最新源码重新生成。上游把视频私有状态改为 `MediaCodecContext`，并调整初始化及 flush 上下文；新补丁 SHA-256 为 `59e77515bb5f518dbe13f8ab5bdb6289eae49131e7c3ed0dee689a2a3a78e856`。动态 HDR 和系统 CA 两项正式补丁已在干净源码上按 `prepare_mpv_sources.py` 应用并复核通过，研究补丁仅做兼容检查。
- `build_ffmpeg.sh` 现支持 `FFMPEG_SOURCE_DIR`、`FFMPEG_INSTALL_PREFIX` 和 `FFMPEG_REVISION`，构建与安装分步执行，安装使用 `V=1` 避开 FFmpeg 9.1 静默安装宏在 Git Bash 下的未闭合引号问题。`run_ffmpeg_configure.py` 不再写死 n9.0.1 源码路径，`pkg-config.py` 把 Windows sysroot 转成 8.3 短路径，`build_arm64.py` 支持独立前缀、源码和 Meson 输出目录。
- 最新源码已经不再接受 `latm`、`mpeg4` demuxer/parser 和 `hls`、`srt` protocol 别名，这些无效参数已从正式 flags 删除。最终完整 configure 无对应 mismatch 警告，`FFMPEG_CONFIGURATION` 也不再包含旧参数。
- FFmpeg 9.1.git 的 ABI 版本为 libavcodec 63.28.100、libavformat 63.21.100、libavutil 61.21.101、libswscale 10.6.100、libswresample 7.7.100。前述五个静态库和 JNI/MediaCodec/mbedTLS/dav1d/WebP 依赖均完成链接。
- 最终 strip 核心为 14,449,720 字节，SHA-256 `8d4c34ef167d9e586c4c3df20eabb2686303b55c52eee7c83a9fc3a69a010482`；内嵌 `FFmpeg version git-2026-11-25-bf11bea4`，AArch64、55 个 `mpv_*` 导出、四个 `0x4000` LOAD 段、无 RPATH/RUNPATH、系统 CA 路径存在。
- 候选 APK 为 `dist/integration/ffmpeg-git-bf11bea4-20261125/PiliExo_android_v26.11.24_ffmpeg-git-bf11bea4_arm64-v8a.apk`，49,894,677 字节，SHA-256 `71cd70e0b6974398fb04e0a053eb9073048ec3979475dcab73fe5e83e3dd30ee`。29 个插件、AOT `bb93f1468`/version、原证书 V2 和 16 KB 对齐通过；MEP-AN00 覆盖安装成功，设备端回读字节数与哈希一致。
- 原生策略测试 6 项通过。FFmpeg 独立升级完成的是可复现构建和静态/装机门禁；实际起播已确认，观测到 73/s 入队、71/s 渲染、0/s 丢弃，AudioTrack 已启动；seek、倍速、HDR/SDR、字幕和冷启动三大页首切仍须用户在设备上手动验收。工作区未提交、未发布、未使用 GitHub Actions。

## 2026-11-25 17:47 mpv / FFmpeg 静态复核与两条 HDR 预测性返回暂停候选

- 原生复核覆盖 MediaCodec/动态 HDR 补丁适配、关键 FFmpeg 协议与解码配置、JNI 与 libmpv 导出、依赖和 ELF 对齐。mpv 0.42.0 与 FFmpeg `bf11bea4` 固定版本一致，arm64 55 个导出与上一正式核心一致，四个 LOAD 段均为 16 KB，无 RPATH/RUNPATH。候选和正式包的 Media3 `libffmpegJNI.so` 内容相同。
- `ffmpeg-android-system-ca.patch` 改为优先读取 Conscrypt APEX，目录缺失或为空时回落系统分区。部分解析失败时保留可用 CA，空信任链报错，保留 TLS 校验。更新补丁哈希和升级文档，`prepare_mpv_sources.py --check` 通过。
- `lib/pages/video/view.dart` 在两条 HDR 路线开始预测性返回时并行请求快照、暂停；取消后等暂停及 Surface 恢复完成，只有手势前在播放或等待播放时才续播。完成返回时沿用现有 Surface 释放路径。定向分析无问题，Flutter 定向 33 项、原生策略 6 项通过。
- 候选 `dist/integration/hdr-predictive-back-20261125/PiliExo_android_v26.11.24_hdr-back_ffmpeg-git_arm64-v8a.apk`，49,894,677 字节，SHA-256 `02df73649a97dbe3bf36f3215f1bdc753dec8203b67c5c4e577c62536fdce050`。核心 14,449,848 字节，SHA-256 `03d9777563471afe64ae71565548fd786e91470255069a28f1c3b2228afce7a3`。Android 插件 29 个、APK AOT / 版本静态门禁、原正式证书 V2、ZIP 对齐通过。AOT 内嵌 `bb93f14682eb5710be34f9b078922df77fb1fbf6`，实编包含未提交工作区改动。
- 17:44 覆盖安装成功，设备回读 SHA-256 与候选一致。安装后的 MainActivity 启动事件为 284 ms，本次进程日志未见插件注册、动态库加载或崩溃错误。用户选择稍后自行测试 mpv HDR / ExoPlayer HDR 的取消与完成手势，本候选的 HTTPS 实际起播和两条路线的手势仍待验收。armv7 核心未升级，工作区未提交、未发布。

## 2026-11-25 17:54 HDR 预测性返回重影与默认手势

- 两条 HDR 路线在发出抓帧请求后马上隐藏原生 Surface、用冻结画面或封面补位，并在 Flutter 侧禁止原视频层参与该帧绘制。手势取消继续复用同一播放器与 Surface，沿用原播放状态恢复逻辑。
- 滑动样式的背景页缩放、位移和圆角会露出边缘，该区域现在用不透明主题底色覆盖。新增背景底色覆盖整屏及取消后移除的断言。默认样式为跟手、位移上限 70%、渐隐 0%，保留设备已有设置。相关静态分析及 40 项 Flutter 定向测试通过。
- 候选 `dist/integration/hdr-predictive-back-20261125/PiliExo_android_v26.11.24_hdr-back-layer_ffmpeg-git_arm64-v8a.apk`，49,898,773 字节，SHA-256 `01876890301e4ff239c1a1c077bf9e8129ff7c74692f7274b95b75da66b63ddb`。继续使用上轮已通过 6 项原生策略测试的 mpv 0.42.0 / FFmpeg `bf11bea4` 核心，APK 原证书 V2、16 KB 对齐、29 个插件和 AOT 门禁通过。本机于 2026-11-25 17:53:38 覆盖装到 MEP-AN00，设备端哈希一致。新版实机画面和两条 HDR 路线续播待用户手动检查。工作区未提交，候选未发布。

## 2026-11-25 18:01 HDR 预测性返回封面闪烁

- 用户在 17:53 候选上看到封面短暂露出再换成冻结画面。该版本在 PixelCopy 请求发出时立即打开覆盖层，冻结图像尚未返回就会渲染封面占位。
- `lib/pages/video/view.dart` 保留两条 HDR 路线手势开始即暂停；等待抓帧与 Flutter 图像生成，先填入有效冻结图像，再打开覆盖层并隐藏原生 Surface。抓帧失败或超时继续保留暂停画面。预测性手势快速提交时跳过封面，保留现有原生层清理。若当时无冻结帧，退出中的视频区域保持原底色。常规返回沿用原有封面逻辑。
- Dart 格式、定向分析、41 项 Flutter 测试、29 个插件、AOT 元数据、原证书 V2、APK 对齐和设备回读哈希通过。候选 `dist/integration/hdr-predictive-back-20261125/PiliExo_android_v26.11.24_hdr-back-no-flash_ffmpeg-git_arm64-v8a.apk`，49,898,773 字节，SHA-256 `9ce1dc2758d1d636d48a6c6b4852d1698db34d56748710c91b6772ad8ee2735e`，2026-11-25 18:00:56 已覆盖装机。mpv / FFmpeg 核心哈希沿用 `03d9777563471afe64ae71565548fd786e91470255069a28f1c3b2228afce7a3`。本轮真机手势由用户手动验证，未提交、未发布。

## 2026-11-25 18:29 恢复约 33 MB 并保留 HarmonyOS Sans SC

- 对比 32.80 MB 的上一批 v11 候选及 49.90 MB 的 HDR 候选，内置 Regular、Medium、Bold 三个 TTF 的压缩大小为 17,081,203 字节，构成绝大多数增量。APK 只保留字体许可，原始字体用于核对官方下载内容。
- 默认先用系统字体，保留所选系统字体、字号、字重、自定义导入和旧版空字串设置的兼容。App字体设置内可选择 HarmonyOS Sans SC；选择后从华为官方 2.400 ZIP 读取三段，累计 17,081,203 字节，校验 SHA-256 后解压原版字形并保存。下次读取设备本地缓存。固定范围或压缩哈希改变时，下载报错并保留已选字体，需按华为官方包重新核对三段。
- 华为官方服务器实测响应 206。Flutter 实际网络测试确认缓存的三份 TTF 与上一版逐字节一致、三种字重渲染结果不同、重复选择可离线。25 项字体、预测性返回和 HDR 启动封面定向测试通过，相关静态分析无问题。
- 新候选 `dist/integration/lightweight-harmony-font-20261125/PiliExo_android_v26.11.24_lightweight_arm64-v8a.apk`，32,818,082 字节，较 HDR 候选少 17,080,691 字节。SHA-256 `ab62bbc2a56a2dab761a0c0418c99a6ce9181968d5baac37a352d86b55797ef9`。APK 内 mpv、Media3 FFmpeg JNI、mpv Surface 和 Aria2-next 与上一候选字节一致。29 个插件、AOT 和原证书 V2 门禁及 16 KB 对齐通过。
- 2026-11-25 18:29:08 覆盖安装到 MEP-AN00，设备回读哈希一致。按此前约定由用户手动进入 App字体设置验收，本轮未提交、未发布。

## 2026-11-25 18:56 可下载字体与删除入口

- `lib/utils/downloadable_font.dart` 统一下载、哈希校验、加载和磁盘缓存删除。HarmonyOS Sans SC 沿用三个官方 TTF 和旧缓存路径，MiSans 从小米官方 ZIP 分段读取 MiSansVF.ttf（14,410,630 字节），霞鹜文楷 Lite 下载作者 v1.530 Regular TTF（13,949,472 字节）。三款字体在 APK 内无字形资源，页面显示来源和许可链接。
- App字体设置未安装显示下载量，安装后显示删除字体，点字体名称选择，点确定应用。删除当前已生效字族后持久化系统字体并更新主题，删除其他字族保留当前选择。老华为缓存继续可用。
- 本机实测三个官方下载、文件 SHA-256、渲染与离线复用，MiSans 可变字重 400/500/700 渲染不同。Widget 测试覆盖下载按钮与删除后恢复状态。定向分析、26 项 Flutter 测试和两项独立验证通过。早期静态 OTF 因字重表映射不适用已撤回，清理了对应探测文件。
- 候选 `dist/integration/optional-fonts-20261125/PiliExo_android_v26.11.24_optional-fonts_arm64-v8a.apk`，32,830,370 字节，较上一版增加 12,288 字节。SHA-256 `a9b2222a0b8deec2ef2f484d6f1cc89ddf95bce6aad45e32ba8185952ad292a8`。核心和 Aria2 文件与上一候选字节一致，29 个插件、AOT、原证书 V2 与 16 KB APK 对齐通过。2026-11-25 18:56:02 覆盖安装到 MEP-AN00，设备端哈希一致。未操作手机上的设置页，工作区未提交、未发布。

## 2026-11-25 19:20 预测性返回衬底跟随 AMOLED 纯黑开关

- 最底层直接使用 `ThemeUtils.darkTheme.scaffoldBackgroundColor`。纯黑开关统一更新两套主题，浅色模式下也能立即更新预测性返回衬底。测试在同一次浅色主题使用过程里验证黑灰、纯黑两种状态和取消后移除衬底。
- 移除霞鹜文楷 Lite 下载项、URL 和文档入口，简化现有下载器。启动时删除旧版下载目录 `lxgw-wenkai-lite-1.530`，若以前选用了该字族则恢复系统字体，其他字体目录及导入文件继续保留。
- 29 项定向测试通过，包含两款官方字体下载、选项删除、文楷升级清理和衬底切换。静态分析、29 插件、原正式证书 V2、AOT 和 16 KB APK 对齐通过。候选 `dist/integration/black-back-20261125/PiliExo_android_v26.11.24_black-back_arm64-v8a.apk`，32,818,082 字节，SHA-256 `922e50440a69c1f3c1c6bd29ee1dda5c6b567d17d3108f7f4c6b41cfa5fb054f`；2026-11-25 19:19:42 覆盖安装至 MEP-AN00，哈希一致。真机侧滑与启动后的字体迁移待用户手测，未提交、未发布。

## 2026-11-25 19:46 v26.11.25.1 音频默认顺序与试机包

- Android 未保存音频输出时依次尝试 OpenSL ES、AudioTrack、AAudio。沿用用户已保存的顺序。Flutter 全量 324 项通过，Analyze 0 错误、0 警告、73 项信息提示。
- 32,826,274 字节 arm64 试机包 SHA-256 为 `0ec1883f50c7b999764a540d0a34444db1a2604493c724097c821f72b224d48d`。2026-11-25 19:43 覆盖安装到 MEP-AN00，设备 APK 哈希一致。19:44 捕获到对应进程启动、Activity 恢复和首个 Activity 启动计时事件。包内嵌试机构建基线 `bb93f1468`。
- 正式包的双 ABI 核心均为 mpv 0.42.0 / FFmpeg `bf11bea4`，含 Android CA、HDR 与三种音频后端标识。与上一版导出集合一致（55 项），各有四个 16 KB LOAD 段，无 RPATH、RUNPATH 或 TEXTREL。仅有 arm64 测试设备。
- 正式包以本次源码提交构建。发布前须覆盖安装该产物，观察手动冷启动至可用页面。Github Actions 开关经远端 API 查询为关闭。

## 2026-11-25 20:03 v26.11.25.1 正式发布

- 正式标签 `v26.11.25.1` 指向 `74b52f37a0c4f88599904319c752b436c331bcf9`，两个 APK 的 AOT 与标签源码一致。Android 版本为 `26.11.25`，versionCode 47。已推送源码至 `origin/main`，GitHub Actions 保持禁用。
- arm64-v8a 为 32,896,339 字节，SHA-256 `0b75f1c032937ad0c387901fd65275039d9060c36388c3548b3c2305e940a139`。armeabi-v7a 为 32,961,186 字节，SHA-256 `9ef86cb5c5fd3a659cc402389697881844e19cb178549319561c892e1a04274f`。218 字节校验清单 SHA-256 为 `c42e9db627bea7bb8c3b59c31964a1188d1f89a803fddab672e90735ed06ab63`。产物保存在 `dist/release/v26.11.25.1/`。
- Flutter 测试 324 项通过。两个 APK 已核对原正式证书 V2、16 KB APK 对齐、29 个插件注册、目标 ABI、包名、AOT 提交和 mpv 核心哈希。两颗核心使用 mpv 0.42.0、FFmpeg `bf11bea4`。
- MEP-AN00 在 19:53 覆盖安装最终 arm64 包，设备回读哈希一致。19:54 用户手动冷启动并确认可发布，主 Activity 启动计时为 238 ms。ARMv7 只有静态证据。
- GitHub 与 ModelScope 三份文件均核对字节数和 SHA-256。GitHub 已设为 Latest。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.25.1) · [ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-11-25 20:14 倍速非参考帧与播放器洞察计数

- MEP-AN00 正式包的 4K 30 fps HEVC 样本在约 2 倍速时送显大多为 57 至 60 帧/秒，观测窗口的 MediaCodec 丢弃速率为零。一次 97.2 帧/秒的丢弃紧随两次 MediaCodec flush，其后恢复 30 帧/秒。厂商日志从 MediaCodec 入队开始，不能证明送入前是否跳过非参考帧。
- FFmpeg 在 Android MediaCodec 前确认并主动跳过非参考访问单元时增加专用计数。mpv 解码线程每个输出采样取走计数，仅从该次洞察所用估算值扣除，原追帧逻辑及输出逾期统计同样生效。对无法确认的解码估算保留计数。
- 两份正式补丁及清单哈希已更新，干净上游回放、双 ABI 编译、核心导出和对齐检查、6 项原生回归及专项原生计数用例、58 项 Flutter 测试均通过。候选 arm64 32,830,370 字节，SHA-256 `09338eeaeeb6bd269fa295321491f1f422835d04a03258bafcc2fdd45c4bd90e`。候选 AOT 仍是原发布源码，仅用于装机先测。
- 用户要求手机验收通过后替换同版本文件。正式替换包使用本次修订提交重新构建，最终产物须再次真机冷启动。标签 `v26.11.25.1` 继续指向 `74b52f37a`。

## 2026-11-25 22:30 播放器洞察排除 mpv 估算误报

- 用户复测仍看到丢帧。MEP-AN00 日志显示 4K 30 fps HEVC 在约 2 倍速时，MediaCodec 入队 44 至 48 帧/秒、渲染 46 至 50 帧/秒，厂商层 `Discarded` 为 0，因此本次计数不能证明解码性能不足。
- 根因缩到 mpv 的 `decoder-frame-drop-count`。该属性描述“可能丢弃”，会混入硬件解码队列等待和主动跳过非参考帧。Dart 洞察不再累计该估算值，只累计已经扣除播放器主动替换帧的 `piliexo-insight-vo-drop-count`，即实际未呈现的 VO 丢帧。核心内部仍保留估算供原生调试。
- 定向电影指标测试 9/9、播放器测试组 149/149、相关 Analyze 均通过。arm64 试机包 `dist/integration/playback-drop-accounting-20261125/PiliExo_android_v26.11.25_drop-accounting_arm64-v8a.apk` 为 32,830,370 字节，SHA-256 `826f6bc1db8e0f69df9921bb59470bd634c9747b7f40a6385b158eabd268a58a`；原正式证书 V2、16 KB 对齐、29 个插件、AOT 基线和定制核心检查通过。
- 22:30 覆盖安装到 MEP-AN00，设备端回读字节数和哈希一致；冷启动到 `MainActivity` 成功，未发现应用级崩溃、插件缺失或动态库加载错误。4K 30 fps 长按倍速时洞察是否保持 0，以及恶性 VO 丢帧是否仍显示，尚待用户手动复测。

## 2026-11-25 23:59 片尾拖回恢复与 v26.11.25.2 发布

- 用户确认播放结束冻结末帧正常，但拖回进度条仍不能恢复声画，系统媒体播放状态未同步，且偶发被迟到的片尾 completed 事件重新拉回冻结。片尾 seek 现在立即广播播放意图，并在后端位置真正越过新目标前屏蔽旧 completed 和旧暂停事件；普通暂停、直播及仍在片尾附近的 seek 保持原行为。
- MEP-AN00 试机包覆盖安装、设备端哈希回读和冷启动通过；用户实机确认修复效果后明确允许发布。Flutter 全量 331 项测试通过，Analyze 0 error、0 warning（72 项既有 info）。
- 双 ABI 的 ARM64 核心为 14,459,208 字节，SHA-256 `be409cfaad0abfa15685f78876938c6c1297c2cadecee89729590e6a1ebc365f`；ARMv7 核心为 12,993,664 字节，SHA-256 `3d59afd161fcb1ef0d42efc9a99586c61ea74bde34d50a7c18590731097df9e8`。两者均为 55 个 `mpv_*` 导出、四个 `0x4000` LOAD 段、无 RPATH/RUNPATH，并包含 FFmpeg `git-2026-11-25-bf11bea4`、Android 系统 CA 和直接洞察属性。
- 正式源码提交为 `68f996ff01bf6a8b2e2a2e2c47ead4f0083aadd7`，annotated tag `v26.11.25.2` 的 tag object 为 `c9fc4142ba07f097758bbfad60b3ba6b49248710`。应用版本 `26.11.25+2`、Android `versionCode=48`；标签 `v26.11.25.1` 保持不动。
- arm64 APK 为 34,059,170 字节，SHA-256 `97f805ece41a33cf89d463b9e9b3e71fd3dc7e08a35876cf49f5571af65f4028`；ARMv7 APK 为 33,747,896 字节，SHA-256 `d0d25915f5f48cb417c357d19b2ba08473970b2b025b7c88735d09d0aca82ab1`。两包均通过 AOT 提交、`versionCode=48`、单 ABI、29 个插件、定制核心、原证书 V2、16 KB 对齐和 `git diff --check`。
- 最终 arm64 正式包已覆盖安装到 MEP-AN00，设备端长度与 SHA-256 一致，`MainActivity` 进程启动并处于 resumed；系统锁屏层保持前台，因此本轮没有把可见首页写成自动验收。用户已在此之前于同一最终逻辑试机包上手动确认播放修复并明确允许发布。
- [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.25.2) 已公开、非预发布并设为 Latest，三份资产服务器 digest 与本地一致。ModelScope `releases/v26.11.25.2/` 已清除非资产元数据，三份文件完整下载回读的 HTTP 状态、长度和 SHA-256 均与本地一致。[ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-11-26 00:24 修复 mpv 8K 卡顿时实际输出丢帧漏报

- `v26.11.25.2` 的 `piliexo-insight-vo-drop-count` 已注册为可读属性，但未加入 mpv 的属性更新事件表，Dart 订阅可能一直收到初始值。旧版本在 seek 或重新配置输出时还只清零输出总计数，遗留的主动替换计数会抵消后续实际丢帧。
- 在 mpv 适配补丁中接入播放 tick 和视频重配事件，输出重置时同步清零两项计数。播放器洞察继续排除非参考帧主动跳过、主动替换和解码队列估算值。
- 使用干净 mpv 源码向前应用补丁并逐文件核对两处改动。本机 C 用例从核心提取实际事件表和计数函数，旧逻辑两项复现，修复后通过。Flutter 指标和计数测试 26/26 通过。
- 双 ABI mpv 核心重新链接，均通过 ELF 架构、55 个 `mpv_*` 导出、16 KB LOAD 对齐和无宿主 RUNPATH 核对。arm64 SHA-256 `2a685cda0a9f4223c75fe62ed4787c05925a6d55ec0a511a8db7b5c2a548cec4`，ARMv7 SHA-256 `fbe1d70da88946ed5f871cb72161a363d8941391906464c59f500309b6d6332d`。
- arm64 试机包 `tmp/8k-drop-insight/PiliExo_8K_drop_insight_arm64-v8a.apk` 为 32,826,274 字节，SHA-256 `cff011c347e472009aebd39755d9b0e6683e3e08640c30a277d00a2a4ef0e7e1`。原证书、16 KB 对齐、29 个插件、必要原生库和 AOT 基线校验通过，包含工作区未提交的核心修复。ADB 随后恢复。MEP-AN00 覆盖安装成功，设备端回读 SHA-256 一致，MainActivity 已在前台。8K 样本和倍速样本待手动复测。

## 2026-11-26 00:44 HDR 切换画面衔接和拖动进度提示

- 原生 HDR 到 mpv 兼容的旧 Surface 释放与新纹理首帧之间存在黑屏空窗。切换前用现有 PixelCopy 路径抓帧，失败时回落封面，兼容输出收到首帧后移除预览。原生 mpv HDR 暂停切兼容时沿用 Media3 的暂停重绘逻辑。
- 点播缓冲提示显示本次拖动跳转时刻，平时显示当前位置。进度条缓存范围继续用后端数据，mpv 洞察以前向长度而非缓存结束时间显示。直播缓冲提示沿用原行为。
- Flutter 播放器目录 153/153 通过，覆盖切到兼容时首帧前保留预览及首帧后清理。定向 Analyze 无 error/warning，4 项既有 info。双 ABI APK 构建、原证书、16 KB 对齐、插件注册、必要原生库与 AOT 基线检查通过。
- arm64 试机包 `tmp/hdr-switch-seek/PiliExo_HDR_switch_seek_arm64-v8a.apk`，32,830,370 字节，SHA-256 `f8f0acee4dd4d06ba88708f3509f35b4b33f4ec9f26f90dfbba11773b7775879`。NTH-AN00（API 34）无线 ADB 覆盖安装和回读哈希通过，冷启动 716 ms，MainActivity 在前台。ARMv7 仅包级检查。
- 用户实测 MEP-AN00 上无法复现异常丢帧。此次试机包带上轮计数修复，NTH-AN00 的 HDR 切换、拖动缓冲时刻、8K 异常丢帧均待手动复测。源码和双 ABI 核心仍在工作区。

## 2026-11-26 01:02 老机 8K 拖动后画面停滞与进度回跳

- NTH-AN00 的 mpv 兼容路线复现 8K 拖动后画面停住、声音继续。用户确认进入此状态后，再拖也可能回到同一时间点，曾为 24:16。未观察到跳过提示或相应色段。
- 厂商指标记录 7680×4320 HEVC 的 `c2.qti.hevc.decoder` 初始化失败（`CONFIGURING/-22`）。设备曾采到媒体会话位置连续不变，也采到 AudioTrack 持续写入。各采样没有 mpv 每次跳转和视频帧的对应关系，不能判断最终落在软解、DASH/HTTP 跳转失败还是视频输出不推进。
- 静态核对确认手势提交目标毫秒数，底栏随后接收 mpv `time-pos`。点播缓冲时刻只用于缓冲提示。Android 在线兼容路线分别读取视频与外接音轨。mpv 的 seek 命令返回不等于 demux seek 成功或播放重启。若视频仍被视为播放中但未送出新帧，进度依旧使用最后的视频 PTS，即使音频继续。低层 `av_seek_frame` 的失败只在详细日志内记录，也需纳入排查。
- logcat 诊断包签名、16 KB 对齐、AOT、插件及真机覆盖回读通过，NTH-AN00 前台 MainActivity 已确认。产物 `tmp/mpv-seek-trace/PiliExo_mpv_seek_trace_arm64-v8a.apk`，32,830,370 字节，SHA-256 `3158ebb282d97aab965e661a18990339e725c0a0bb3980623c23792a7332e454`。用户装包后复现，但 ADB 未获取应用日志。文件采样包未安装，转静态分析时撤除工作区临时诊断代码。
- Flutter 播放器测试 153 项通过，覆盖诊断加入时的播放器基线与上轮功能，无法覆盖老机 8K 硬解或跳转故障。远端 main 与工作区 HEAD 同为 `05d417f5a`，已有未提交播放器改动仍保留。下一轮用独立诊断记录对照请求目标、原生跳转重启、音视频时间与解码器，在同一源上对照 4K 和 8K。

## 2026-11-26 07:56 HDR 切画质后 mpv 兼容诊断包

- 用户在能硬解的新机也复现，复测以 HDR 切画质进入 mpv 兼容后的纹理与视频状态为主。PGT-AN20 是模拟器，按用户要求跳过。仅对 USB 连接的 MEP-AN00 执行安装和启动。
- `PILIEXO_HDR_SWITCH_TRACE` 记录画质和路线请求、起点及播放意图、后端释放、新源打开、过渡预览、纹理生命周期首帧和后续 seek。独立的 mpv 客户端记录原生 seek、播放恢复、输出重配置、时间戳、解码器及缓存状态，不消费播放器或洞察的事件队列。新源或 seek 触发约 12 秒采样。
- 文件 `/sdcard/Android/data/com.maxzrb.piliexo/files/piliexo-hdr-switch-trace.jsonl` 通过 ADB 回读。日志只记录明确列出的状态字段。测试时由用户沿原路径切换画质和拖动，卡住后留约 5 秒再操作。回读时检查 `quality.request`、`source.begin`、`mpv.playback_restart`、`texture.first_frame` 和 `mpv.sample`。
- `tmp/hdr-switch-trace/PiliExo_HDR_switch_trace_arm64-v8a.apk` 为 32,842,658 字节，SHA-256 `e472296463f996cc4f9348f6d26f2c669a48e5c7c287d3c38e0aa4dccb3d5a8d`。原证书、16 KB 对齐、29 插件、原生库、AOT 基线 `05d417f5a` 及诊断开关校验通过。真机覆盖安装、哈希回读、MainActivity 启动及 `app.start` 文件标记回读通过，播放复现待手测。
- Flutter 播放器测试 153 项通过。定向分析无 error/warning，含 4 项既有 info 及诊断文件异步 IO 提示。未提交的工作区包含原有播放器改动和本轮诊断，未发布。

## 2026-11-26 08:05 HDR 切 8K 后黑屏与缓冲

- 读取 `tmp/hdr-switch-trace/device-repro.jsonl`。原生 mpv HDR 的 4K 转到 8K 后走 mpv 兼容。自画质请求约 6.13 秒收到纹理首帧回调，之后 `hwdec-current=mediacodec`、`current-vo=gpu`，视频进度与音频时钟继续推进。用户看到的持续黑屏发生在这条输出路径。
- 检查到旧 HDR 释放先触发视图更新，兼容 `VideoController` 创建后原本没有可观察通知，且 `videoOutputReady` 可能一直为 true。把兼容纹理控制器纳入原视图的 GetX 订阅，新实例完成后自动重新挂载。保留诊断并增加 `core-idle`、可直接订阅的缓存时间、缓存时长与缓存状态。
- 约 53:06 的跳转报告恢复后时钟停滞。最后跳至约 10:39，先推进至约 10:41，随后位置回到目标，音频时间属性不可用且持续约 8.5 秒显示缓冲，`seeking=false` 和 `paused-for-cache=false`。用户听到音频仍继续，日志尚未定位该段原因。
- Flutter 播放器测试 153 项通过，定向分析无错误或警告，有 4 项既有信息提示。工作区仍保留前序未提交改动。
- `tmp/hdr-switch-texture-fix/PiliExo_HDR_switch_texture_fix_arm64-v8a.apk` 为 32,842,658 字节，SHA-256 `833a2c48775b76f609277d08eb2ff5a5d9a45e31611ab76f6cbd3697c079c67b`。原证书、16 KB 对齐、AOT、插件、必要原生库及 MEP-AN00 安装回读通过。MainActivity 在前台，读到新启动标记和实测数据。
- 新版 `tmp/hdr-switch-texture-fix/device-freeze.jsonl` 中从 4K 原生 HDR 切 8K 兼容约 4.38 秒后收到首帧回调。跳回约 18:09 的一次操作先恢复约 2 秒，随后前向缓存耗尽，`paused-for-cache=true` 且缓存进度为 0 持续约 8 秒。另两次跳转后音频 PTS 停留在约 22:43 一带，视频时间已跳到约 20:45 和 19:57 并推进。跳到约 24:00 后采样窗口内 `seeking=true`、缓存时长为 0、没有播放恢复事件。需区分主视频及外置音频的 seek 和读取状态，现有日志不能定位到网络、解封装或音频设备中的具体环节。
- 用户还报告拖动时有“哒”声。底栏开始拖动会触发触感反馈，mpv 在实际跳转时会清空音频输出。尚未捕获该声音，需按发生时机区分。新版后续有声无画仍可复现，当前无法宣布播放故障解决。

## 2026-11-26 08:17 8K 兼容跳转恢复

- mpv 先执行主视频的 demux seek，之后独立向外置音轨发出 demux seek。Dart 收到跳转命令回复时，视频帧和同步音频仍未必恢复。旧日志里一次前向视频缓存耗尽导致核心等待，另有多次音频时间戳和视频分离。尚缺能证明数据为何未补上的底层证据。
- 仅 Android 8K mpv 兼容在线分轨点播，在用户跳转后的 16 秒内复用已有每秒采样。位置连续 6 秒无进展或音画偏差超过 3 秒并持续至少 2.5 秒，重新打开同一媒体一次并使用原跳转目标。普通播放、正常跳转、片尾、暂停和换源经各自条件退出。诊断包另记录缓存区间续读、demux seek 失败、队列触顶和读取失败的固定分类。
- 播放器测试 156 项通过，包含 3 项针对恢复条件的用例。定向分析无 error/warning，包含 4 项原提示及 1 项构造参数风格提示。未提交工作区保留先前纹理修复及诊断代码。
- `tmp/hdr-switch-seek-recovery/PiliExo_8K_seek_recovery_arm64-v8a.apk` 为 32,842,658 字节，SHA-256 `3e7a16929e3bbd7c4433f681172acf24019f77678a50e4026bbd6be685bf4af1`。原证书、16 KB 对齐、29 插件、必要原生库、AOT 构建基线及诊断标记通过。覆盖安装 MEP-AN00、设备哈希回读和 MainActivity 启动通过，已读到新进程的启动和播放日志。
- 08:21 回读 `tmp/hdr-switch-seek-recovery/device-retest-final.jsonl`。第 3、7、8、9 次操作触发恢复，重开后约 3.5、4.0、5.0、7.0 秒分别首次采到音视频时钟偏差小于 250 ms、退出缓冲及后续推进。第 7 次回跳命中旧缓存区间，播放到区间尾部后缓存降为 0。第 8、9 次也发生读到少量帧后缓存耗尽。第 3 次停滞且没有缓存暂停时，前向缓存仍约 3 秒，因此还有缓存有数据但播放链路停住的情形。四次底层 seek 错误记录出现在重开后，不能用来证明原跳转为何停住。记录只验证时钟和缓冲状态，画面是否点亮以用户实测为准。

## 2026-11-26 08:31 自动分轨跳转对照

- 用户希望免去反复手动复测。新增回归样本和运行程序放在 `tmp/mpv-seek-offline/`。本机环回 HTTP 经临时 ADB reverse 提供固定 fMP4 视频和独立 AAC 音轨，MEP-AN00 的独立进程加载 APK 同一颗 arm64 mpv 核心。核心使用空输出及软件解码，应用播放现场和真实视频地址未纳入实验。已撤除手动样本程序和临时转发。
- 初始位置约 45 秒，原地后端跳转到 7 秒。正常供数时，开启和关闭可跳转缓存均回到约 45 秒。固定视频连接断供时第 8 秒仍在 seek，视频缓存为 0。仅阻断音频时第 8 秒同样在 seek，主视频前向缓存约 37.7 秒。四组改用新连接从 7 秒打开后均正常推进到约 12.4～12.6 秒，采样时音视频偏差约 15～23 ms。临时故障只作用于原连接。
- Android 8K mpv 兼容在线分轨点播时，跨度至少 15 秒且目标不在当前位置到前向缓存末尾之间的跳转直接重开同一媒体。短跳转和前向缓存内的跳转仍走现有 seek，可触发上一轮一次恢复。播放器 157 项测试通过，定向分析 0 error/warning。实验验证分轨跳转和恢复机制，未覆盖真实 CDN 或 Flutter 可见画面。
- `tmp/mpv-seek-offline/PiliExo_8K_seek_arm64-v8a.apk` 为 32,842,658 字节，SHA-256 `4a63607e4010c21d918c7e55179ebbb0a1991a9b1a1de63c8b35b6a9a5e34668`。原证书、16 KB 对齐、29 插件、必要原生库、AOT 基线及大跨度分支标记校验通过。覆盖安装 MEP-AN00、设备哈希回读及新启动标记通过。系统通知面板在前台，页面可见状态未验收。源码未提交，未发布。

## 2026-11-26 08:48 单轨 fMP4 原地跳转修复

- 直接调用与应用一致的 Android FFmpeg 解封装器，复现旧核心回跳到 7 秒后 AAC 时间戳从 6.997 秒跨到 44.117 秒。顺序读新 moof 时，索引在下一个待读样本位置插入，旧逻辑把游标跟着已有后段索引向后挪，跳过了刚填入的分片。正式补丁仅在单轨顺序解析下一个分片且插入点等于待读样本时保持游标。已校验补丁能应用到两 ABI 的源树。
- MEP-AN00 上同一回归程序验证旧核心因跨片失败，候选在分片与普通 MP4 两份 AAC 样本均通过连续 80 包检查。独立 mpv 进程验证分轨 HTTP 样本从 45 秒原地跳到 7 秒，缓存开关两组分别约 0.56 及 0.50 秒采到声画同步推进，期间无重载。删除试验性的自动重开及相关单元测试。Flutter 播放器 153 项通过，定向分析无 error/warning，4 项既有 info。
- arm64 核心 SHA-256 `304c51a1232e5348b6aa7344cd40683d530706b3f84afcc2d9e26215e3a32b6e`，ARMv7 为 `7fd7a9bda6d1661c1ef403238bcfae1d39abfe94099e4bd2f96d265586d0d2a2`。替换前两 ABI 的重链文件逐字节匹配原工作区核心，最终两 ABI 各为 55 个导出及 16 KB LOAD 对齐。ARMv7 未装机。
- `tmp/mpv-seek-in-place/PiliExo_fMP4_seek_fix_arm64-v8a.apk` 为 32,842,658 字节，SHA-256 `bfae932c7cc48913f687e6839ecf02cb862a7226664b966f63f27e68c70ff406`。原证书、16 KB 对齐、AOT、插件与核心校验通过。已覆盖安装 MEP-AN00，哈希一致，MainActivity 在前台，日志记录新启动后 4K HDR 切 8K 兼容接收到首帧。原在线视频的完整跳转和画面结果需依据当前设备日志区分，未要求用户再次手测。

## 2026-11-26 09:20 PiliExo 层适配单轨分片回跳

- FFmpeg 9.1 正式标签保留严格小于条件。PiliExo 固定的 9.1.git 主分支包含改变相等条件的上游提交。按用户要求取消 FFmpeg 跳转补丁，保持原 FFmpeg 静态库，并在项目的 mpv 补丁中通过公开 libavformat API 刷新索引。
- Android mpv 兼容在线分轨通过每次打开媒体的选项启用。仅回到已读范围、落到低层 seek 且为可寻址单轨 MOV 时建立干净的 AVFormatContext。复用原 AVIO、mpv 轨道、解码器和输出，校验流标识、编解码器与时间基准后替换。刷新失败回到原 AVIO 文件位置并走正常 seek。
- 同一真机核心的本地样本关闭选项后回到视频 45.000、音频 44.099 秒，打开后从 7.133 同步推进至 10.533 秒。HTTP 固定样本缓存开启与关闭两组分别约 0.53 和 0.52 秒采到同步在 7.2 秒，两组都连续播放到约 14.7 秒。Flutter 播放器测试 153 项通过，定向分析无 error/warning，4 项既有 info。ARMv7 仅静态验证。
- mpv 补丁 SHA-256 `11ddb5f0671509a47d1a2fa3f5647d00a00826de023a59050726f5a023b7e2ce`。arm64 核心 SHA-256 `e19876664fd4186a470e280bc45a2677c0503a2499ec6f9de0bcb05e7d623112`，ARMv7 为 `d5291c14bf12a2f282cc39315105d6422c0070a2a658f7b2287f9a2f84739ff6`。两者 55 个 mpv 导出与四段 16 KB 对齐。
- `tmp/mpv-seek-adaptation/PiliExo_mpv_seek_adaptation_arm64-v8a.apk` 为 32,842,658 字节，SHA-256 `9e94ed366e778ba9b7aef11cb8425298100a338ae0fec3050bc7b1ed38212498`。原证书、16 KB 对齐、插件、AOT 与适配选项通过。MEP-AN00 覆盖安装、APK 哈希与启动标记回读通过，真实在线视频未纳入本轮播放验证。已清理手机上的临时样本，工作区未提交、未发布。

## 2026-11-26 10:07 mpv 原生 HDR 分轨跳转

- 用户确认上一版已消除松手跳转杂音，随后反馈原生 HDR 跳转卡住。真机日志记录原生 MediaCodec 输出、已配置画面且无音频时间戳，目标点停滞 11.5 秒。
- 删除 Android mpv 在线分轨启用索引刷新的输出路线限制，并添加选项启用状态的试机日志。FFmpeg 和两个 ABI 的 mpv 原生库沿用音频修复版。
- MEP-AN00 上使用真实 MediaCodec 直出和 HEVC Main 10、PQ、BT.2020 分轨样本。关闭适配时从 45 秒附近回跳到 7 秒后回到旧段。开启后两个缓存配置在 0.51 秒和 0.58 秒采到目标附近的同步推进。
- Media3 路线将两个 ProgressiveMediaSource 合并，由 Media3 提取器读取 fMP4。隔离 Android 测试程序使用 Media3 1.11.0 和同一对在线分轨样本，依次跳至 7、20、4 秒，每次重新送出视频帧并继续播放。临时测试应用已卸载。
- Flutter 153 项播放器测试通过。arm64 试机 APK 为 32,846,754 字节，原证书签名、对齐、插件注册和更新后的 AOT 已验证。设备 SHA-256 为 5c651d46fec2d35e965731ee4658fd090207e0796b42054129ac09df1f7ebbb8，已回读 Flutter 启动记录并确认系统中的 MainActivity 处于恢复状态。原在线视频仍待正式验收。

## 2026-11-26 10:36 Media3 FFmpeg 与 mpv 同步

- Media3 1.11.0 的 AAR 改为从 mpv 源码清单固定的 bf11bea4dcb4578b53906d1f5290f5b6bcae2dc2 构建，JNI 报告 Lavc63.28.100。保留 Java 类和 10 个 JNI 导出，只启用 AC-3、E-AC-3 和 TrueHD。新增本机重编入口，读取共用提交和源码归档摘要。
- ARM64 和 ARMv7 的 ELF 对齐和 JNI 校验通过。两种进程架构均在同一真机执行 3 种格式的 16 位与浮点 PCM 解码，以及 flush 后重新解码。
- 隔离 Media3 1.11.0 测试应用强制 FFmpeg E-AC-3 软件解码。旧版和新版分别用 HTTP HDR10 与 E-AC-3 分轨跳到 7、20、4 秒，每次均送出视频首帧，音频输出重新推进并输出目标段对应音调。两版各记录 4 次音频推进，0 个 AudioSink 错误。新版未见异常 PCM 峰值，扬声器听感未采集。临时测试应用已卸载。
- arm64 试机包为 32,875,426 字节，较上版增加 28,672 字节，原证书签名、16 KB 对齐、插件注册及仅更换 Media3 原生库校验通过。设备 SHA-256 为 1d15f1fd4ab5fc9caecdf641bd8e347351cb782a47c2bd91fba4194fb73e216f，Flutter 启动记录和 MainActivity 回读通过。改动留在工作区用于试机。

## 2026-11-26 12:34 v26.11.26.1 正式发布

- 发布 mpv 在线分轨跳转、三条 Android 音频输出的跳转杂音、HDR 转兼容的画面衔接与拖动缓冲时刻，以及 mpv 实际输出丢帧计数修复。Media3 1.11.0 杜比扩展与 mpv 使用 FFmpeg 9.1.git `bf11bea4`。
- 正式构建由本机 Flutter 3.47.9 和 Gradle 完成。Flutter Maven 镜像 DNS 失败后，从本机已有的同版本 ARMv7 Flutter 引擎仓库离线构建。应用版本为 `26.11.26+1`，Android versionCode 49。发布源码为 `6ac0fcc67f0bf54798a20a9381c513a417a178c3`，annotated tag object `60abd760178ad335fe264fbf38e84048a883146f`，已推送 main 和标签。GitHub Actions 保持关闭。
- Flutter 332 项测试通过，Analyze 0 error、0 warning（72 项 info）。双 ABI 均通过旧版同证书 V2 签名、16 KB 对齐、29 项插件注册、正式 AOT 提交、定制 mpv 和 Media3 FFmpeg 库检查。R8 映射包含 FFmpeg 音频渲染器。arm64 正式包两颗播放器原生库与此前用户验收的 `1d15f1fd4ab5fc9caecdf641bd8e347351cb782a47c2bd91fba4194fb73e216f` APK 逐字节一致。正式构建关闭试机诊断。按用户要求沿用刚才的 arm64 试机结果，未在手机上重新安装正式 APK。ARMv7 正式包仅静态验收。
- arm64 APK 为 32,934,793 字节，SHA-256 `2d223c413819664789a4850a33646e62e0c21f98b2c5fad25617341787f841a8`。ARMv7 APK 为 32,986,733 字节，SHA-256 `9ab07aa6495ee798dd021045bc2ce7f7210febe9fb6d8e4fc1cd3e7029ab49ae`。校验清单 SHA-256 `0ba65f6252063b3eb89d2e70ac1ea057d13c98cc5954c4f8a21b2ecf09a9a5dd`。本机正式产物保存于 `dist/release/v26.11.26.1/`。
- [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.26.1) 已公开并设为 Latest。GitHub 服务器资产摘要和 ModelScope 完整下载回读与本机三份资产的长度、SHA-256 一致。[ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-11-26 12:56 B 站配音语言与音质独立切换

- 项目已继承 PiliPlus `0745d83e4` 的 `language.items`、`cur_language` 解析和底栏入口。对照上游反馈的 `BV12gYjzxEix`、`BV1ErndzsELE`，匿名 WBI 播放接口均列出 `en`、`production_type=2`。请求 `cur_language=en` 后仍返回 `cur_language=""` 和相同的音频文件名。脱敏结果在 `tmp/ai-dubbing/public-api-probe.json`。B 站官方还说明部分稿件会提供调整画面文字或嘴型的画面，因此接入复用旧播放接口，一起使用同一语言响应的音视频流。
- 右上角更多菜单复用 `PopupListTile` 添加「配音语言」，底栏复用原菜单按钮，两处共用原声和服务端配音选项。竖屏视频隐藏底栏快捷入口。已有 `PlayerBar` 按常规控件和配音按钮的实际宽度判定是否显示，窄窗口保留其他控件。音质菜单按当前语言实际返回的音质展示。
- 服务端确认语言并提供可播放的音视频后，从当时的进度和播放或暂停状态接续。按当前画质和编码优先选流，并使用原有音质偏好和降档规则。回到原声会重新应用首选档。拒绝或仍返回旧语言时保留旧播放；切分 P 后丢弃迟到的旧请求。语言对应字幕不自动启用。
- 全量 Flutter 335 项通过，改动的 7 个 Dart 文件分析通过。新增 3 项回归覆盖配音切换时保留暂停和进度、首选音质与恢复原声、接口返回原声时不重载，以及窄栏缩放前后的点击和无障碍可见性。已验证匿名真实响应，登录账号切换及实机听感待验证。改动未提交，基线 `ec41cf1ca` 与 `origin/main` 一致。

## 2026-11-26 14:14 配音语言试机包安装

- 从当前工作区用 Flutter 3.47.9 离线构建 arm64，复用已发布版本 `26.11.26+1` 和 Android versionCode 49。正式 V2 证书、16 KB 对齐、29 项插件、AOT 基线 `ec41cf1ca` 和配音入口已核对。mpv、Media3 FFmpeg 原生库与正式版逐字节一致。
- `tmp/ai-dubbing/device-build/PiliExo_ai_dubbing_arm64-v8a.apk` 为 32,939,454 字节，SHA-256 `1decee4c673f950d35dd3e7415135e92c3ccd834cd089c2ed92d6581c80e1990`。MEP-AN00 已覆盖安装，手机 APK 的 SHA-256 与本地一致。启动 Intent 成功且读到应用进程及 MainActivity。设备通知面板在前台，未确认首页可见，实际配音由用户在登录状态验证。未发布。

## 2026-11-26 14:33 底栏分集控件更新及配音入口位置

- 选集和上一集、下一集取决于异步返回的详情。原底栏构建未订阅详情，导致点击菜单或切换配音等引起页面重建后控件才补上。将底栏控件构建置于响应式订阅，详情返回后即重建；启动时已发详情请求，无需阻塞起播。
- 保留独立的配音和字幕控件，利用 `PlayerBar` 的可选右侧槽和右组首位让两个入口相邻。竖屏和实际宽度不足时沿用更多菜单入口。
- 18 项底栏和播放接口定向测试通过，3 个相关 Dart 文件分析通过。新回归覆盖视频详情返回后无需交互即可显示分集控件。arm64 试机包 32,939,549 字节，SHA-256 `0c327ca4cfab72e1a5a7276305a0118568445b1e9e67ed45fd75fa268bc745c3`。已签名、对齐、验证插件及原生库，并覆盖安装 MEP-AN00，设备回读一致。进程存在，通知面板在前台，实际打开底栏观感待用户查看。未发布。

## 2026-11-26 14:50 底栏翻译与字幕双栏

- 底栏在「自动」画面比例左侧放置「翻译与字幕」。复用播放器已有面板、菜单按钮和布局，双栏用分隔线拆分为独立滚动、各自选中的配音语言和字幕选项。字幕关闭与语言选择各走原有入口，音质菜单独立。竖屏或常规按钮和合并入口的总宽度放不下时，底栏保留原字幕菜单，配音在右上角更多菜单。
- Flutter 337 项通过，涵盖双栏位置、分隔线、选中状态独立和底栏紧挨「自动」及缩窄后的字幕回退。5 个相关文件静态分析无错误或警告，有 1 项空值写法提示。arm64 试机包 32,940,397 字节，SHA-256 `d95edb050ab36c1a9c963c4022497cda53dbf3fdc7f547f86052a93cc00ed981`，原证书签名、16 KB 对齐、插件、双栏文案和正式版原生库校验通过。已覆盖安装 MEP-AN00，设备文件回读一致，程序已启动，通知面板在前台。未实机打开双栏，改动未发布。

## 2026-11-26 15:10 统一翻译与字幕入口并默认原声

- 底栏在「自动」左侧使用固定 CC 图标和「翻译与字幕」面板。字幕或配音仅有一类时显示单栏，两类同时可用时双栏独立。选择入口以底栏实际可用宽度为准，取消对竖屏视频的额外限制。空间不足时底栏用同款字幕面板，右上角「更多」的固定 CC 入口打开同一组件并显示所有可用选项。已移除底栏字幕和更多配音的小弹出菜单。
- 首次播放和切分 P 用显式空 `cur_language` 请求原声，选中的语言仅在当前分 P 生效。补拉画质时使用首个响应确认的语言并核对回包，避免混用不同语言的流。画面字幕样式设置与音质选择分别沿用各自入口。
- Flutter 339 项通过，相关文件定向分析无问题。覆盖单栏、双栏、竖屏同款入口和首次进入、切分 P 默认原声。arm64 试机包 32,941,834 字节，SHA-256 `398132952ae15f9aaf8efacf38948d757da2d5f286cb565baa729c341f8ac283`。原证书、16 KB 对齐、插件和与正式版一致的原生库校验通过。MEP-AN00 覆盖安装并读回一致的哈希，MainActivity 冷启动后获焦。实际视频配音切换待用户确认，未发布。

### 2026-11-26 15:31 · 配音原地切换试机包

- `lib/pages/video/controller.dart` 在 B 站确认目标语言后核对视频分轨和画面改动标记。两条 Android mpv 路线挂入外部音轨，确认目标音轨出音频时间戳后移除旧轨。准备失败保留旧轨。Media3 HDR、语音平衡启用、不同视频资源仍按现有路径恢复进度。音质档位与配音语言独立，新视频和分 P 默认原声。
- Flutter 3.47.9 全量 342/342，定向分析 0 error、0 warning，4 条已有 info。MEP-AN00 独立 mpv HTTP 分轨探针覆盖播放中、暂停中及音频地址失败。同机用不同的本地 fMP4 AAC 分轨验证切轨和切回，切轨时未记录全局 seek、开片或视频重配置，46 秒后跳至 7 秒后声画继续推进。真实 B 站登录配音流和听感待验。
- `tmp/ai-dubbing/in-place/PiliExo_ai_dubbing_in_place_arm64.apk` 为 32,944,196 字节，SHA-256 `083e1c4cf8ffa204d4cb1326bde76508d6095a2e12208d54d6072bbd1b9bcb87`。原证书、16 KB 对齐、29 个原生插件、AOT 原地切轨标记和必要库检查通过。已覆盖安装至 MEP-AN00，设备哈希一致，系统启动命令返回活动已存在。该包来自 `ec41cf1ca` 上的未提交工作区，未发布。

### 2026-11-26 15:56 · Media3 HDR 配音原地切换

- `SwitchableAudioMediaSource.kt` 在 Media3 播放线程上准备并缓冲目标音频分轨，再按已有音频样本时间戳衔接，保留同一视频源、时间轴和视频输出。备用轨错误留在切换流程内。视频资源变化或音频编码不兼容时，从当前位置重载。三条路线共用同一配音入口和资源判定。
- Flutter 342/342，Android Release Kotlin 编译和定向 Dart 分析通过，无新增 warning。MEP-AN00 Media3 1.11.0 探针检查实际解码 PCM 和视频帧，覆盖播放中切换、暂停中切回、从约 16 秒拖回 7 秒和目标源读取失败后继续原声。与试机包同实现的独立探针证据在 `tmp/ai-dubbing/media3-in-place/probe-device-assets.log`。早期 HTTP 延迟样本连续输出 25 帧，最终实现使用设备内固定样本复核。尚无登录后真实 B 站配音和扬声器听感证据。
- `tmp/ai-dubbing/media3-in-place/PiliExo_media3_dubbing_in_place_arm64.apk` 为 32,956,149 字节，SHA-256 `5f24c322b65cb4216c36714d338aea5b2d182017581ed2ce5034317da769077b`，基于 `ec41cf1ca` 及当前未提交改动。签名、16 KB、GeneratedPluginRegistrant、AOT 和 DEX 通道标记均通过。已覆盖安装 MEP-AN00，设备端哈希一致，系统启动命令成功且进程存在。未发布。

## 2026-11-26 16:00 v26.11.26.2 发布准备

- 用户确认已完成当前 Media3 配音试机包的真机验收并授权发布。沿用已安装的 MEP-AN00 arm64 试机包 `5f24c322…` 验收结果。正式 APK 和 ARMv7 均不重新装机，另做构建后静态检查。
- GitHub Latest 和远端标签确认上一正式版为 `v26.11.26.1`，当前 `origin/main` 基线为 `ec41cf1ca`，仓库 Actions 状态为关闭。发布功能与通过验收的工作区一致，正式版更新版本、发布说明和记录。

## 2026-11-26 16:19 v26.11.26.2 正式发布

- 正式发布多语言配音、统一「翻译与字幕」面板、三条播放路线的配音原地切换，以及底栏分集控件更新。版本 `26.11.26+2`，Android versionCode 50。源码提交 `c546674872a2232e06b2ba00cdfb9a5688a85f6c`，annotated tag object `a2e2dec3abd052af05c3b39380d4597b9ba5991c`，已推送 main 与标签。
- 用户确认 MEP-AN00 arm64 试机包 `5f24c322…` 已验收。正式构建沿用同一应用代码及原生播放库，正式 APK 按用户要求未再次装机，ARMv7 仅静态校验。
- 本机 Flutter 3.47.9 与 Gradle 离线构建，开启图标裁剪。Flutter 测试 342/342，静态分析无 error/warning，72 条 info。双 ABI 通过原证书 V2、16 KB 对齐、29 个原生插件、正式 AOT 提交、Dart/Android 切轨通道及 mpv / Media3 FFmpeg 校验。Actions 保持关闭。
- PiliExo_android_v26.11.26.2_arm64-v8a.apk 为 32,956,219 字节，SHA-256 `da9b463940e158b0c3ddd175e13243528ab7ec44cf88c9493e05cf41eb04a2cb`。PiliExo_android_v26.11.26.2_armeabi-v7a.apk 为 33,008,623 字节，SHA-256 `45ad97fc5b63e555261a132876ca45c8e81337291ae6d1d208b78a297ea734e8`。SHA256SUMS.txt 为 218 字节，SHA-256 `ef5f8da29ed6788402ffe6acb7aafd48eda1cab05a0c410a88ad3d2239fffa4e`。本机资产位于 `dist/release/v26.11.26.2/`，编译和远端校验记录位于 `tmp/release-v26.11.26.2/`。
- [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.26.2) 已公开并设为 Latest，资产服务器摘要和长度一致。ModelScope `releases/v26.11.26.2/` 的三份资产均完整下载回读，长度与 SHA-256 与本机及 GitHub 一致。[ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-11-27 11:11 PiliNara 功能适配

- 参考 PiliNara `eca9c04eb5` 中的应用内音量、画质和手势设置。移动端可分开控制系统音量与视频音量，增强开关允许分两次滑动至 200%。mpv 使用现有限幅方案，Media3 使用 PCM 峰值限制，音频焦点临时降音不覆盖用户音量。
- 半屏可单独设置默认画质，也可跟随当前网络的全屏默认画质。播放器内手动改画质不写默认值。全屏锁定按钮可移至右侧。长按倍速上滑可锁定，点按画面、暂停或换源可解除。
- 高能进度条优先按分段弹幕计算高斯核曲线，计算或数据请求失败时保留原曲线来源。推荐流新增昵称规则、UID 屏蔽和白名单，可控制隐藏无权播放的 App 推荐，并将完整规则扩展至热门和排行。
- Flutter 全量 348/348，改动文件定向分析无错误、无警告，有 8 条既有提示。Gradle 指定两个 ARM 目标后 Release Kotlin 编译通过。使用缓存的 Media3 1.11.0 运行音量处理 JUnit 2/2。证据见 `tmp/pilinara-flutter-full.log` 和 `tmp/pilinara-arm-kotlin.log`。未安装 APK，运行时音量听感、半全屏切换和锁定手势仍待真机验收。
- 已创建并回查 [PiliExo 可选字体数据集](https://modelscope.cn/datasets/AerithDream/PiliExo-Fonts)，可见性为公开。字体作者或公开再分发许可待核实，尚无萝莉体第二版文件或可用的应用内下载链接。本地文件可通过现有自定义字体功能导入。

## 2026-11-27 12:02 PiliNara 候选包真机安装与字体对照

- 用户授权将本地 `Lolita.ttf` 上传到 ModelScope，CLI 提交返回成功。随后公开下载返回 HTTP 404，数据集树不含字体且记录了平台回退，未在客户端加入失效入口。原 2.01 版已复制到 MEP-AN00 的 `Download/PiliExo-Lolita-2.01.ttf`，设备 SHA-256 与已测原文件一致。
- 新压缩包 `58102_20170622131956 (1).zip` 内为 `huayang.ttf`，11,878,644 字节，SHA-256 `9bee31eff8145e2e395c17a0d37c422c07ed7b8191616f1bb449ce3a87861c2a`。Unicode 映射 29,955 个，GB2312 汉字 6763/6763，旧版 4402/6763。测试用简体界面字均覆盖，固定 Flutter 引擎加载通过。其内部名称同时含 Heiti SC 和萝莉体第二版，保留原厂版权声明。本次仅做本地验证。
- 候选包 `dist/integration/pilinara-20261127/PiliExo_26.11.26.2_pilinara_candidate_arm64.apk` 为 32,958,520 字节，SHA-256 `e8924d8a590527398bb2a1276e2ac87513fd9c8b4c4a66c4cbdc36ed63c4c8c3`。基于 `434a16264-dirty`，保留应用版本 26.11.26、Android versionCode 50。同正式版证书、16 KB 对齐、29 项 Android 插件和原生库检查通过。
- MEP-AN00 覆盖安装成功，设备 APK 哈希同本机。ADB 冷启动返回 `COLD` 和 `Status: ok`，MainActivity 获焦并确认处于可见前台，Flutter Surface 已建立。六项功能仍待手动操作验收。未提交或发布。

## 2026-11-27 12:24 画质二级页、视频 CDN 与在线字体候选包

- 音视频设置新增「画质与音质」二级页，集中半屏、全屏、移动数据、直播默认画质及默认音质，沿用原设置键。
- 参考 PiliNara `eca9c04eb5`，应用设置及播放器共用「视频 CDN」面板，内置 25 组 362 个节点，支持自定义域名、首字节延迟与限量测速。匹配到原始签名地址时优先使用该地址，Media3 保留接口候选地址。
- 用户授权上传 6.8 MB 原 ZIP。新版 `58102_20170622131956.zip` 可公开下载，HTTP 200 返回 7,131,512 字节，SHA-256 `5fb79bb73d2295d9a1a4f4017769ac792358c04eed71ca097724f49602c86cb7`，与本机一致，Range 请求返回 206。Flutter 测试实下并完成解压、加载和删除。「App字体设置 → 萝莉体 第二版」提供下载入口。[ModelScope 字体包](https://modelscope.cn/datasets/AerithDream/PiliExo-Fonts/resolve/master/fonts/huayang/58102_20170622131956.zip)
- Flutter 全量 353/353，CDN 和真实网络字体定向 15/15，画质二级页及地区节点选择界面测试 2/2。定向分析无错误、无警告，8 条既有提示。日志见 `tmp/pilinara-cdn-full.log`、`tmp/pilinara-cdn-targeted.log`、`tmp/pilinara-cdn-smoke.log`。
- 本机签名 arm64 候选包 `dist/integration/pilinara-cdn-20261127/PiliExo_26.11.26.2_cdn_candidate_arm64.apk`，32,970,276 字节，SHA-256 `d8d0f4d84389ccd630fab7eaf7a1179f4b7f360e36a78931172a32a0df9e6016`。应用版本 26.11.26，Android versionCode 50，AOT `434a16264a43abb5e38c708a4411f680e7fde2b8-dirty`。原证书、16 KB 对齐、29 个插件、AOT 与必需原生库校验通过。
- MEP-AN00 覆盖安装成功，设备 APK 哈希一致。屏幕唤醒后重新冷启动，`LaunchState: COLD`、`Status: ok`，Android 报告 `TotalTime: 268 ms`。MainActivity 获焦并可见，系统启动窗口移除，Flutter SurfaceView 回读到提交帧。证据见 `tmp/pilinara-cdn-cold-start.txt` 和 `tmp/pilinara-cdn-device-render.txt`。手机端字体点选及在线 CDN 试播未执行。
- 分支 `codex/fix-vertical-fullscreen-white-edge`，HEAD `434a16264`。工作区包含上一轮及本轮改动，尚未提交或发布 APK。

## 2026-11-27 12:49 v26.11.27.1 正式发布

- 用户确认上一候选包真机核验通过，并明确要求正式发布、无需再次真机核验。正式包未重复安装，验收沿用该候选包；ARMv7 只做静态校验。
- 发布版本 `26.11.27+1`，Android `versionCode` 51。源码提交 `7bc6b8c187d5cf2f2b591ae29f84ea124a395d62`，annotated tag object `a0b749f9853fc972a72c4a3dcbf816e186a62c3d`，标签 `v26.11.27.1`，分支和默认分支均已推送。
- README「特色功能」已记录画质与音质二级菜单、应用内音量、视频 CDN、高能进度条、推荐过滤、倍速上滑锁定、全屏锁定按钮位置及萝莉体第二版下载。独立「鸣谢」段注明相关功能参考 [PiliNara](https://github.com/Starfallan/PiliNara)。发布说明和 `version/版本迭代记录.md` 已更新，版本号规则通过 `verify_readme.ps1`。
- Flutter 全量 353/353 通过；静态分析无 error/warning，72 条既有 info。使用 Flutter 3.47.9 和原正式证书在本机构建，开启图标裁剪，不触发 GitHub Actions。证据见 `tmp/release-v26.11.27.1/`。
- arm64 `PiliExo_android_v26.11.27.1_arm64-v8a.apk` 为 32,969,949 字节，SHA-256 `fd8e539ec3f02e95ddbb7f9429291c8f9ca83162b18798df1e9d46ba65f0af4f`。ARMv7 `PiliExo_android_v26.11.27.1_armeabi-v7a.apk` 为 33,031,145 字节，SHA-256 `7bd3ed492f57b89e137f7aef223c82349290058f14346db3f290bd5dc553caad`。本机资产位于 `dist/release/v26.11.27.1/`。
- 双 ABI 均通过原证书 V2、16 KB 对齐、`versionCode` 51、AOT 源码提交、`GeneratedPluginRegistrant`、29 个 Android 插件及 mpv/Media3 原生库检查。`SHA256SUMS.txt` 为 218 字节，SHA-256 `9caa7f157ab59eb937ea867d5f63dc48342a73a423ec17b97cb6c82a4312cca4`。
- [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.27.1) 已公开并设为 Latest，Actions 保持关闭。GitHub 三个资产的状态、长度和摘要一致；ModelScope `releases/v26.11.27.1/` 三个文件完整下载回读，长度与 SHA-256 同本机一致。[ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-11-28 13:29 修复 AAudio 暂停后画面冻结

- 用户确认前台亮屏暂停约 7.6 秒后，声音正常而画面冻结，随后突发丢帧并自行恢复。MEP-AN00 的正式包 v26.11.27.1 回读 SHA-256 与远端记录一致。原视频为 1080p60 HEVC，运行 mpv GPU 纹理路径和 AAudio。13:02 的原始故障在同一解码器上约 24 秒几乎没有送帧，随后一度以约 120 帧/秒追帧。另用媒体按键在当前片源复现进度停滞。
- Android 原生诊断重现时，AAudio 返回成功但已播放帧数从约 74 万回退，写入计数连续，硬件队列估计跳到 16.446 秒。视频帧已解码，mpv 错把下一帧调度到约 12–14 秒以后。修复补丁仅修改 AAudio 端对队列的计算，拒绝帧位置异常且比上一有效估值高出一个缓冲区以上的回报，沿用最近正常值直至计数恢复。AAudio 原路线与音频设置保留。
- 固定输入回放编译原始和修复后的实际 C 回调，同一组数据的队列估计由 16.445533 秒降到 0.065805 秒，覆盖时间戳暂不可用和恢复可用。修复诊断包同片源测试暂停约 7.6、12、1 秒三次，两个窗口中的错误估值最高分别为 16.119、16.497 秒，采用约 0.149 秒。三次恢复后 HEVC 送帧中位数约 60 帧/秒，采样无丢弃。原始诊断及对照在 `tmp/pause-resume-device/`。
- arm64 与 ARMv7 重新链接定制 mpv，核对动态符号、SONAME 和 16 KB ELF 对齐。Flutter 全量测试 353/353，补丁适用性、清单哈希和 Android 29 项插件注册通过。ARMv7 仅静态验收。
- 最终 arm64 试机包 `tmp/pause-resume-device/PiliExo_26.11.27.1_pause_fixed_arm64.apk`，32,965,824 字节，SHA-256 `3f51107cc5f69e695ecc5283b3ea12bf5cbe1d3bfe7a76d10931573ef1b0c958`。仅替换正式包的 libmpv，Dart AOT 保留正式源码 `7bc6b8c187d5cf2f2b591ae29f84ea124a395d62`。同证书、16 KB 对齐、必需原生库、插件及设备回读通过，包内无本轮临时诊断。MEP-AN00 覆盖安装并冷启动到首页，再用同片源、原音频输出做两次约 8、12 秒前台暂停，解码器首条送帧记录出现在恢复后的 64、151 毫秒，稳定段约 60 帧/秒，采样无丢弃，进度连续推进。
- 按用户要求暂时开启该手机的 USB 通电保持亮屏，设备端进程检测拔线后恢复原值 0。已确认当前生效，实际拔线待用户操作。Git 基线 `d8ae12014` 与远端同名分支同步，本轮未提交、推送或发布。

## 2026-11-28 13:36 预测性返回被系统浮层打断后的恢复

- 有用户报告 MagicOS 10 上系统侧边栏打断「页面渐隐」手势时，两个页面叠在一起且无法点击。现有代码等待系统取消或提交，缺失终止回调时，路由手势仍活跃，Flutter 保留预览并忽略页面输入。实际设备的回调顺序尚未确认。
- `lib/router/predictive_back_transition.dart` 在预览期间收到窗口失焦对应的生命周期变更时，调用原有路由取消流程。未收到失焦通知时，下一次到达应用的触摸先取消残留预览。正常提交、取消和组件释放都会移除临时指针监听。取消后忽略同一手势迟到的结束回调，后续手势可正常返回。
- `test/router/predictive_back_test.dart` 的两个回归用例先复现改动前的状态未清理，再验证改动后页面恢复不透明、可点击且能再次返回。15 项路由测试与 355 项 Flutter 全量测试通过，改动文件静态分析通过。证据见 `tmp/predictive-back-interruption/`。
- 按用户要求，本轮仅在本地模拟，未操作手机、构建 APK 或发布。分支 `codex/fix-vertical-fullscreen-white-edge` 基线 `d8ae12014` 与远端同步，工作区同时含此前 AAudio 修复。

## 2026-11-28 13:49 v26.11.28.1 正式发布

- 正式发布 AAudio 暂停后画面冻结修复及预测性返回被系统浮层打断后的恢复。Flutter 版本 `26.11.28+1`，Android versionCode 52。源码提交 `0d6f5cf4fa1f64bf3a7d2e736e8c7b1ed877268d`，annotated tag object `59c875ff0f4228fa36334990b07bd31270da6581`，发布提交及标签已推送至 GitHub。
- 发布提交上 355 项 Flutter 测试通过，改动的路由文件和用例静态分析通过。mpv 补丁 SHA-256 清单校验通过，应用补丁后与上轮验证的 C 源码内容一致。Flutter 3.47.9 在本机用原正式证书构建双 ABI，GitHub Actions 保持禁用。
- 两包均通过 V2 证书、16 KB APK 对齐、`versionCode` 52、AOT 提交、`GeneratedPluginRegistrant`、29 个 Android 插件、定制 mpv 及 Media3 FFmpeg 检查。arm64 正式包的 mpv 与前次 MEP-AN00 AAudio 试机包的 mpv 逐字节相同。按用户此前要求，本次未对手机覆盖安装或冷启动验收。预测性返回验证来自本地模拟，MagicOS 10 实际行为待确认。
- `PiliExo_android_v26.11.28.1_arm64-v8a.apk` 为 32,972,357 字节，SHA-256 `2a1487ddaac9baa0ef09f5d229aca7b37de8bb75a44d4a32d985c18ddc16f4ee`。`PiliExo_android_v26.11.28.1_armeabi-v7a.apk` 为 33,033,616 字节，SHA-256 `fda70f9a6ad566061884015e5435287526ec14da5c500f559393267c244456b2`。`SHA256SUMS.txt` 为 218 字节，SHA-256 `fe4e672911f9c6f7c268df9c3e6c3c8102d60de52c1aad7a98857e263759e50a`。本机产物见 `dist/release/v26.11.28.1/`，证据见 `tmp/release-v26.11.28.1/`。
- GitHub Release 已设为 Latest，服务器回报的三个资产长度与 SHA-256 均一致。ModelScope `releases/v26.11.28.1/` 的三个资产通过公开链接完整下载，长度与 SHA-256 一致。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.11.28.1) · [ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-12-06 15:01 正式版续播有声无画现场排查

- MEP-AN00 前台复现。ADB 回读 arm64 APK 的 SHA-256 与 v26.11.28.1 发布清单一致，包内 libmpv 哈希与发布源码的 arm64 库一致，包含 11 月 28 日 AAudio 恢复时钟补丁。基线 8d1d56be1，拉取同名远端分支后仍一致。
- 14:57:35 AAudio 扬声器输出重启。同一音频流在 14:59:45 至 14:59:49 的服务端读取计数增加 206688 个 PCM 帧，媒体会话两次报 PLAYING、46.079 秒，更新时间也相同。应用会在播放位置跨整秒时更新媒体会话。
- 14:59:51 原 c2.qti.hevc.decoder 恢复送显，日志回报前一帧间隔约 173 秒，包含暂停期。距音频恢复约 136 秒。随后解码器送显约 30 帧/秒，媒体会话于 15:01:05 已报 120.020 秒。用 ADB 只读采样，未改设备设置或重启应用。
- 本次确认故障落在视频送帧之前或送帧环节。现有日志无法区分 AAudio 给 mpv 的客户端时间戳、视频分轨断供或解码器阻塞。后续复现需同步采集客户端音频延迟、下一视频帧的调度等待、视频分轨缓存及 MediaCodec 输入输出，可在同一片源对照 AudioTrack。
- 原始证据在 Git 忽略目录 tmp/frozen-video-20261206-145820/，主要看 session-1.txt、session-2.txt、aaudio-1.txt、aaudio-2.txt、recovery-log.txt。仅补记现场，未改播放器代码。

## 2026-12-06 15:17 修复 AAudio 时间戳持续不可用导致的画面冻结

- 在 MEP-AN00 上以含原时钟补丁的诊断包播放原片，视频停在 30.030 秒，下一帧 30.063375 秒已解码。AAudio 回调连续返回 -895（AAUDIO_ERROR_INVALID_STATE），写入计数持续增加，旧回调把已播放帧累加为输出延迟，现场估计超过 32 秒，视频一直等到音频时钟跟上。与上次成功返回但帧位置回退的场景不同。
- 更新 patches/mpv/mpv-android-aaudio-resume-clock.patch。时间戳失败时复用最近一次有效的队列延迟，首次起播尚无有效时间戳时，以 AAudio 读写帧差估计并限制在设备缓冲容量内。继续保留已有的错误回退处理，补丁哈希同步写入 patches/mpv/sources.json。
- 原生 C 回调重放覆盖无时间戳约 136 秒、已有有效延迟后持续失效、读取计数异常、此前帧位置回退及时间戳恢复。旧版 135.984 秒并触发回归失败，修复版 0.020 秒并通过。两 ABI 库已重建，补丁应用、清单哈希、机器架构、SONAME、16 KiB ELF 段对齐与 Android 29 项插件注册检查通过。
- arm64 正式签名试机包 PiliExo_26.11.28.1_resume_fixed_arm64.apk 为 32,969,920 字节，SHA-256 b9171eefac6c9f734ed3151cd29a1ca62c13f253dc28a3a721276f0766221728。覆盖安装后的设备端哈希一致，系统记录新进程和前台 MainActivity；包内 Dart AOT 沿用正式版 0d6f5cf4f，无临时诊断。包签名、16 KiB APK 对齐、插件、AOT 和核心校验通过。
- 用户确认原片画面正常。真机额外暂停 4.193 秒后，同一 AAudio 音频流重启，16 毫秒后采到首个 HEVC 送显记录，随后中位数 30 帧/秒，媒体位置从 180.914 秒增加到 183.016 秒。ARMv7 未装机，仅静态验证。
- 证据见 tmp/aaudio-freeze-fix/ 下的 reproduced-device.log、native-regression.log 和 fixed-device-resume.log。Flutter 播放器测试初次因本机缺少锁定的 Dart 依赖无法编译，专项原生回归和真机验收已完成。工作分支仍为 codex/fix-vertical-fullscreen-white-edge，改动未提交、未发布，发布标签保持原值。

## 2026-12-06 16:33 v26.12.6.1 正式发布

- 正式发布空降助手默认地址切换和 AAudio 时间戳持续不可用导致的有声无画修复。Flutter 版本 `26.12.6+1`，Android versionCode 53。源码提交 `54891b2bd0cbfb73d32af1700b81759bad042062`，annotated tag object `e6127f4c6027aebef22db0269b3d939dbf02f4f6`，发布分支、默认分支和标签均已推送。
- 发布提交上 Flutter 测试 356/356 通过，`lib test` 静态分析为 0 error、0 warning、69 条既有 info。Flutter 3.47.9、README 版本、mpv 核心和 29 个 Android 插件检查通过。新域名 `/api/status/uptime` 与 `/api/skipSegments` 均返回 200 和有效数据，GitHub Actions 在仓库级别保持禁用。
- 本机 Release 构建成功，执行 107 个任务、946 个缓存任务，耗时 21 分 57 秒。双 ABI APK 均通过原正式证书 V2、16 KB 对齐、`versionCode` 53、AOT 内嵌源码提交、新服务地址标记、`GeneratedPluginRegistrant`、29 个插件、定制 mpv 和 Media3 FFmpeg 校验。
- MEP-AN00 已覆盖安装 arm64 正式包并回读设备哈希。首次安装时间保持 `2026-09-02 15:19:05`，版本为 `26.12.6 / 53`。干净日志下的冷启动返回 `Status: ok`、`LaunchState: COLD`，总时 249 ms，MainActivity 前台聚焦，Flutter SurfaceView 有 62 个已呈现帧样本，UI 层级有 50 个节点，未发现 FATAL、插件缺失或原生库加载错误。ARMv7 仅做静态验证。
- `PiliExo_android_v26.12.6.1_arm64-v8a.apk` 为 32,972,841 字节，SHA-256 `314d3b452b28f6659602920ff0966ad74ee7f6683dabda3638093e361f2a3914`。`PiliExo_android_v26.12.6.1_armeabi-v7a.apk` 为 33,033,649 字节，SHA-256 `a00f3b2fd961de9fb90a6da4e12445849eacfc1761d745f9b4aefa9e2f646d66`。`SHA256SUMS.txt` 为 216 字节，SHA-256 `5bc805181307832a12ce64e7907e6f4dfcd4968a10c95300532e861de8fb376b`。本机产物位于 `dist/release/v26.12.6.1/`，构建、设备与远端证据位于 `tmp/release-v26.12.6.1/`。
- GitHub Release 已公开、非预发布并设为 Latest，服务器资产摘要和长度与本地一致。ModelScope `releases/v26.12.6.1/` 的三个文件均通过公开链接完整下载，长度和 SHA-256 与本机、GitHub 一致。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.6.1) · [ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-12-06 22:41 PRTS 空降助手适配与直播首开

- 「关于空降助手」直达 PRTS 官网，新增「社区与反馈」入口。实站首页、社区、运行状态、用户统计和四种动作的查询均返回 200。实站对四个 AIGC 分类查询返回 400，分类菜单沿用本站已支持的分类。未向公开站点提交片段或投票。
- 查询显式选择 skip、mute、full、poi，走独立账号选项。播放根据动作跳过、静音、显示整片标签或定位精彩时刻，保留旧缓存和官方片头片尾；更改类别和提交面板按动作约束处理。重叠静音完全退出后恢复声音，Media3 恢复静音期间更新的应用内音量。换分 P 后丢弃上一分 P 迟到的响应。
- 直播此前等播放初始化和账号屏蔽规则同时结束才显示播放器，播放可先于显示启动。现在取得播放地址后就允许挂载，屏蔽规则请求仍并行。回归验证画面挂载条件在打开媒体前生效。未调整解码器或直播缓冲配置。
- Flutter 全量 360/360 通过。`dart analyze lib test` 为 0 error、0 warning、69 条既有 info。arm64 试机包本机构建，原正式证书 V2、16 KB 对齐、插件注册、AOT、PRTS 链接和原生库校验通过。APK `PiliExo-prts-live-arm64-v8a.apk` 为 32,975,784 字节，SHA-256 `3a04fd50adf7c85a3b0c2e73de56819cc736205a7e3cc43eefeee8d04e36ef28`，AOT `70149c86b033e24733876fd5f1e8c4a498418d10-dirty`。
- 已向 MEP-AN00 覆盖安装试机包并读回同一 SHA-256。ADB 启动后系统记录应用进程和 Activity 恢复，设备息屏且前台窗口为系统通知面板，冷启动到可用页面及直播首帧未确认。自动打开直播间的命令被本机会话审批拦截。证据位于 `tmp/prts-live/`。
- 本轮以 `70149c86b` 为基线，改动保留在工作树，未提交、推送或发布。

## 2026-12-06 23:11 Android 直播首帧与声音同步

- 用户反馈上一试机包已经显示播放器，但黑屏中仍提前出声数秒。直播页面提前挂载后，Android 纹理的首帧到达与 mpv 出声仍各自进行。R8 mapping 未列出 `FlutterEngine.flutterJNI`，直接检查旧、新 APK 的 DEX 后确认两者均保留该字段，撤回试验保留规则，两个包的 `classes.dex` 逐字节一致。
- Android 视频直播用文件局部静音起播，首帧到达且 Flutter 完成该帧后打开音频，并在等待期间显示加载状态。换源或重连创建新纹理，旧首帧回调失效；纯音频仍可直接开始。新增音频晚于首帧及切源取消两项回归。
- Flutter 全量 362/362，直播定向 3/3，`dart analyze lib test` 无错误或警告，69 条既有提示。本地 arm64 APK 通过原证书 V2、16 KB 对齐、插件和 AOT 校验。mpv 与 FFmpeg 原生库和上一试机包逐字节一致。`PiliExo-live-first-frame-arm64-v8a.apk` 为 32,974,501 字节，SHA-256 `db4562168d783d6ac0cd89bf98bc278a89b6a60518b8db47553f2d5d2cb816c3`，AOT `70149c86b033e24733876fd5f1e8c4a498418d10-dirty`。
- 覆盖安装 MEP-AN00 成功，设备和本机哈希一致。试机包安装后的观察窗口内设备息屏，未采到同一直播间的新首帧与出声记录。证据见 `tmp/live-first-frame/`。基线 `70149c86b`，工作区保留空降助手及直播改动，本轮未提交或发布。

## 2026-12-06 23:38 v26.12.6.2 发布准备

- 用户明确要求发布 Release。上一正式版 `v26.12.6.1` 标签保持不动，本轮选新标签 `v26.12.6.2`，Flutter 版本 `26.12.6+2`，Android versionCode 54。
- 发布内容包含 PRTS 空降助手的关于/社区入口、显式动作类型、静音区间恢复、迟到响应隔离与 NoAccount 请求，以及 Android 视频直播在纹理首帧实际合成后再放声。
- 已更新 README 特色说明、版本迭代记录和独立发布说明。发布源码提交、本机构建、双 ABI 校验、MEP-AN00 覆盖安装冷启动、远端上传与回读仍待执行。
## 2026-12-07 19:58 v26.12.7.1 发布准备

- 用户明确确认第一版直播音轨挂载候选已真机通过，并授权发布。按 2026-12-07 的发布日期，新标签确定为 `v26.12.7.1`；旧标签 `v26.12.6.2` 不移动，新版本使用应用 `26.12.7+1`、Android versionCode 55。
- 本轮保留首帧前 `aid=no`、首帧合成后 `aid=auto` 的顺序。用户接受的已知边界是音轨重新挂载时可能出现一次短暂缓冲；第二、三轮候选的暂停视频、输出级静音和稳定等待方案已全部撤回。
- 版本号、Android versionCode、版本迭代记录和独立 Release Note 已更新。下一步执行发布提交、完整测试、本机双 ABI Release 构建、标签与 GitHub/ModelScope 发布。

## 2026-12-07 20:39 v26.12.7.1 正式发布

- 用户确认第一版直播音轨挂载候选已在 MEP-AN00 真机通过，正式包沿用该候选行为验收，未再次覆盖安装。验证边界仍为 ARMv7 仅做静态检查；音轨重新挂载时可能出现一次短暂缓冲。
- 发布源码提交 `f5677bfa5d5b2b6eed466d0e710cffd304795c62`，annotated tag object `3cfb58635f925ea2b9a997c6ccf4cd227385d341`。发布分支、`main` 和标签已推送；`v26.12.6.2^{}` 仍为 `583689f377c5e6f8d4aa14befeafc3217b20d08d`，旧标签未移动。
- 发布提交上 Flutter 测试 363/363 通过，`dart analyze lib test` 为 0 error、0 warning、69 条既有 info。README 自动版本、Flutter 3.47.9、定制 mpv 和 29/29 Android 插件门禁通过，Actions 保持 `enabled=false`。
- 首次正式打包时 `android/local.properties` 仍保留上版 `flutter.versionName=26.12.6`，虽然 versionCode 已是 55，但发布门禁发现 versionName 错误并阻止继续。构建入口显式传入 `-Pflutter.versionName=26.12.7` 后重新打包，最终双 ABI 均为 `26.12.7 / 55`。未用错误包创建发布。
- 两个 APK 均通过原正式证书 V2、16 KB 对齐、单 ABI 原生库、AOT 内嵌源码提交、PRTS 新地址、`GeneratedPluginRegistrant`、29 个插件及 mpv/Media3 FFmpeg 校验。arm64 为 32,975,553 字节，SHA-256 `1cfd43a058bd4c031173cf5f3ecde10b110e49fd6d649e9c734eb583041dd30c`；ARMv7 为 33,032,095 字节，SHA-256 `01d638c81329975b4f41eb91284d3f986e9bc9345dbb8da20bc132bb2e248d2c`。
- `SHA256SUMS.txt` 为 216 字节，SHA-256 `09c08c75e3a08dc6ec8bddb9d8845c044c8f5dfa0c65b08035b4a81edbdb4727`。GitHub Release 已公开、非预发布并设为 Latest；GitHub 三个资产已逐包下载回读，ModelScope `releases/v26.12.7.1/` 三个文件也已完整下载，长度和 SHA-256 与本机一致。
- 本机产物位于 `dist/release/v26.12.7.1/`，构建与远端证据位于 `tmp/release-v26.12.7.1/`。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.7.1) · [ModelScope 镜像](https://modelscope.cn/datasets/AerithDream/PiliExo/files)

## 2026-12-08 09:47 直播起播慢根因与 Surface 挂载回退

- 用户反馈 PiliNara 直播起播明显更快，要求核查本地连续直播起播改动是否造成拖慢。对照 `PiliNara eca9c04`、`PiliPlus b2d6a5bef` 与当前 `main` 后，三处均使用 `androidAttachSurfaceAfterVideoParameters: false`；本地在 `abdc2e076`（`v26.11.24.1`）发布准备中改为 `true`，与上游相反。
- 当时改为 `true` 的原因记录在 `docs/codex/STATUS.md` 2026-11-24 22:22：担心 media-kit 在 1×1 Surface 上开始绘制会产生纯色首帧，改为先确定视频尺寸再接入 Surface；对应发布说明是修复 mpv 兼容路线起播偶发闪灰和色块。该轮也记录“实际色块未在真机复现”，属于预防性延迟挂载，不应让直播起播承担代价。上游 `b2d6a5bef` 已因 `#3238` 加载变慢、`#3239` 直播画面延迟将该参数全局回退为 `false`。
- 修复 `lib/plugin/pl_player/controller.dart`：`androidAttachSurfaceAfterVideoParameters` 全局恢复为 `false`，跟随上游；保留首帧遮罩和 `SimpleVideo` 的 1×1 填充色兜底。蓝牙延迟刷新仅在 `Pref.bluetoothLatencyCompensation` 开启时同步等待，默认路径不再为平台查询阻塞建流。
- 验证：`live_video_startup_test.dart`、`live_room_startup_test.dart`、`fixed_video_viewport_test.dart` 共 8/8 通过；`flutter analyze --no-pub` 对两个改动文件为 0 error、0 warning、4 条既有 info；`git diff --check` 通过。
- 未完成：直播首帧耗时、起播后音轨恢复和点播暂停首帧裁切/闪灰待用户真机核验。工作区另有上轮直播 trace 探针未提交，不属于本次运行路径；未改版本号、未提交、未推送、未发布。

## 2026-12-08 10:05 直播 Surface 回退候选构建与安装

- 发布前门禁通过：Flutter 3.47.9 工具链、README 版本、29 个 Android 插件和 `pili_release.json` 均通过。本机此前直接调用公共 `flutter` 会落到 3.47.2，后续必须显式使用 `C:/Users/maxzr/.codex/vendor_imports/flutter-3.47.9/bin/flutter.bat`。
- 本机构建命令为 `flutter --no-version-check build apk --release --split-per-abi --target-platform android-arm64 --dart-define-from-file=pili_release.json --no-pub`，Gradle `assembleRelease` 耗时 248.8 秒，未使用 GitHub Actions。首次后台构建被工具会话截断，第二次复用缓存完成。
- arm64 候选 `dist/integration/live-surface-false-20261208/PiliExo_android_v26.12.7.1_candidate_surface-false_arm64.apk` 为 32,981,427 字节，SHA-256 `3603b394c911ca630e0ef28ff77b7690286da23c5bbae007c7773a246e6938f2`；AOT 内嵌提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7`。
- 静态验收：`tool/verify_release_apk.py` 通过；`aapt2` 为 `com.maxzrb.piliexo / 55 / 26.12.7`；V2 正式证书与既有证书一致；`zipalign -c -P 16` 通过；APK 内 arm64 `libmpv.so` 与仓库定制核心逐字节一致，SHA-256 `c5ce0f23…b364b9`。
- 真机：`adb install -r` 成功，MEP-AN00 的 `base.apk` 为 32,981,427 字节，设备端 `sha256sum` 为 `3603b394c911ca630e0ef28ff77b7690286da23c5bbae007c7773a246e6938f2`，与本机一致；`versionCode=55`、`versionName=26.12.7`、`lastUpdateTime=2026-12-08 10:05:08`，`firstInstallTime=2026-09-02 15:19:05` 保持。USB 完整拉取 APK 时反复掉线，改用设备端 `sha256sum` 回读。
- 候选为普通 Release 包，未启用 `PILIEXO_LIVE_START_TRACE`，没有首帧定量数据；未启动应用或进入直播间，等待用户自行核验起播速度、声音恢复及点播暂停首帧观感。证据见 `dist/integration/live-surface-false-20261208/` 与 `tmp/live-surface-false-20261208/`。

## 2026-12-08 10:29 用户核验反馈与直播 trace 候选

- 用户核验 `3603b394…` 候选后确认两项回归：普通视频起播再次出现全播放器色块；直播起播仍明显缓慢、加载很久。前者证明全局 `false` 会暴露 media-kit 的 1×1 纯色首帧封底失败；后者证明 `androidAttachSurfaceAfterVideoParameters` 不是直播慢的主因，之前把它当成唯一根因的结论不成立。
- `lib/plugin/pl_player/widgets/first_frame_cover.dart` 改为状态组件：首帧通知后继续等待有效视频尺寸，再等待播放位置推进或 600 ms 超时，最后保留 200 ms 稳定窗口才撤下底色。遮罩只影响显示，不延迟播放器打开或起播。
- 直播音轨不再使用 `aid=no`/`aid=auto` 重挂；`Media` 以文件局部 `mute=yes` 打开，首帧后恢复音量和 `mute=no`。目标是消除音轨重新挂载造成的二次缓冲，同时仍保证首帧前不出声。
- `lib/pages/live_room/controller.dart` 的 trace 新增直播设置摘要：默认/蜂窝直播画质、直播流协议/格式/编码、直播 CDN 主机（不记录完整签名 URL）。试机包以 `PILIEXO_LIVE_START_TRACE=true` 构建，用于把慢点定位到 API、建播放器、打开媒体、首帧、音轨恢复中的具体阶段。
- 新 arm64 候选 `dist/integration/live-audio-mute-trace-20261208/PiliExo_android_v26.12.7.1_candidate_audio-mute-trace_arm64.apk` 为 32,990,951 字节，SHA-256 `4a96d5e350b7e1e87f22be92ab5ab41df73aad24fd8d9d44cba0996fdc84ed2b`。Flutter 3.47.9 本机构建，`verify_release_apk.py`、V2 正式签名、16 KB 对齐和版本 `26.12.7 / 55` 通过。
- 已覆盖安装 MEP-AN00，设备端 `base.apk` 哈希与本地一致，`lastUpdateTime=2026-12-08 10:28:21`，`firstInstallTime` 保持。`adb logcat` 已清空；下一步由用户打开一次直播，再采集 `PILIEXO_LIVE_START` 事件和完整播放日志。定向测试 9/9 通过，静态分析 0 error/0 warning、4 条既有 info。

## 2026-12-08 10:44 直播 FLV/AVC 迁移 trace 结果

- 用户打开一次直播后，`PILIEXO_LIVE_START` trace 证明设置迁移已生效：`qnWifi=10000 qnCellular=10000 stream=http_stream,flv,avc liveCdn=`，接口返回 `source protocol=http_stream format=flv codec=avc qn=10000 urlIndex=0 host=cn-jsnt-ct-01-06.bilivideo.com`。此前持久化的 `http_hls,ts,hevc` 已被迁移到低延迟组合。
- 同一设备对照：旧 HLS 候选从 `page.init` 到 `texture.firstFrame` 为 5.907 秒（`mpv.open.reply` 到首帧 5.675 秒，API 201 ms、播放器初始化 18 ms）；新 FLV/AVC 候选为 1.629 秒（媒体打开到首帧 1.359 秒，API 219 ms、播放器初始化 30 ms）。首帧快照为 `codec=h264 w=1280 h=720 fps=30.000000 vo=yes aid=1`，首帧后约 11 ms 完成 `audio.output.unmuted` 和 `audio.restored`。
- 探针在 `mpv.mpv.start` 后每 200 ms 采样，1.2 秒前 `idle=true`，媒体属性尚未就绪；直播缓存类属性仍返回 `-`。本轮只能确认慢点在 HLS 线路及媒体打开阶段，不能进一步区分服务端分片、demuxer 或解码器初始化的占比。
- 新候选 `dist/integration/live-flv-migration-trace-20261208/PiliExo_android_v26.12.7.1_candidate_flv-avc-trace_arm64.apk` 为 32,992,871 字节，SHA-256 `d5fc6cb73c23a805adda470413010c0802b102005c4e575ba57fc0d4baf515cb`，AOT 内嵌提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 默认值同步说明：`liveQuality` 默认改为 10000，与 PiliNara `LiveQuality.origin.code` 对齐；`liveStream` 默认改为 `http_stream/flv/avc`，这是本地为降低首帧延迟做的选择，PiliPlus 上游默认仍是 `http_stream/flv/hevc`。已有 HLS 或 FLV/HEVC 设置会通过一次性迁移键切到低延迟组合。
- 静态验收：`verify_release_apk.py` 通过，`GeneratedPluginRegistrant` 存在；V2 正式证书 DN `CN=PiliExo Release, OU=PiliExo, O=maxzrb, C=CN`；16 KB 对齐通过；`aapt2` 显示包名 `com.maxzrb.piliexo`、versionCode 55、versionName 26.12.7、arm64。
- 真机：MEP-AN00 覆盖安装成功，设备端 `base.apk` SHA-256 与本地一致，`lastUpdateTime=2026-12-08 10:37:53`，`firstInstallTime=2026-09-02 15:19:05` 保持。Trace 文件为 `tmp/live-flv-migration-trace-20261208/live-capture.txt`。
- 验证边界：用户尚未对迁移后的直播起播速度和点播色块遮罩给出主观确认；该包启用 `PILIEXO_LIVE_START_TRACE=true`，是诊断候选，不是发布包。改动未提交、未推送、未发布。定向测试 13/13 通过，静态分析 0 error / 0 warning、4 条既有 info。

## 2026-12-08 11:45 HLS 多 CDN 探测与 1.337 秒首帧

- 用户指出 PiliNara 即使使用 `http_hls,ts,hevc` 也很快，推翻了“HLS 协议本身慢”的判断。强制 HLS 并打开 mpv 原始启动日志后，确认慢点：`Opening ...m3u8` 到 `Mime-type` 间隔 3.048 秒，首帧前大部分时间在等 CDN 返回主清单；播放器创建、API 和解码都不是主因。
- 手机 curl 同一节点冷启动 TTFB 为 2.59 秒；备用节点 `d1--cn-gotcha104b` 为 0.32～0.70 秒。后续请求因边缘缓存变快。结论是主 CDN 节点冷清单响应慢，不能只固定 index 0。
- 新增 `lib/utils/live_cdn_probe.dart`：HLS 起播时并发请求当前 codec 下全部 `urlInfo`，读取主清单完成预热，取最先返回 200 的节点；预算 1500 ms，超时则回到用户选择。手动在播放器里选 CDN 时 `probeFastest` 为 false，不覆盖用户选择。
- 按用户建议，探测范围是 HLS/TS 当前编码下列出的全部 CDN。当前房间只有 2 个候选：index 0 返回 240 ms，index 1 返回 344 ms，最终选 index 0。
- 新 trace：`page.init` → `texture.firstFrame` **1.337 秒**；`mpv.open.reply` → 首帧 **0.756 秒**；`Mime-type` 在打开后 297 ms 到达。首帧快照 `codec=h264 w=1280 h=720 fps=30`，首帧后约 11 ms 恢复音频。
- 透明度说明：设置摘要为 `http_hls,ts,hevc`，但本次实际 `source codec=avc`。该房间/画质下服务端未返回可用的 HEVC 流，选择逻辑回退到 AVC；这不是探测造成的，也不影响本次起播结论。
- PiliNara 同款 stock `libmpv.so`（SHA-256 `e03d7145…ae98`）已做隔离测试，但该次 HLS URL 在 5.3 秒时 `ffurl_read` 超时，未形成有效启动对照。随后已恢复定制 libmpv（SHA-256 `c5ce0f23…64b9`），未改原生库。
- 非 trace 验收候选 `dist/integration/live-hls-diagnostic-20261208/PiliExo_android_v26.12.7.1_candidate_hls-cdn-probe_arm64.apk` 为 32,988,218 字节，SHA-256 `fa81ae19134aae4674fc75403f6d429e6c2f0c2f4a7cea7050cca146050d9e9b`，版本 `26.12.7 / 55`。为验收 HLS 路径，该包通过 dart-define 强制 `http_hls,ts,hevc`，但未启用 `PILIEXO_LIVE_START_TRACE`。
- 静态验收：`verify_release_apk.py`、V2 正式证书、16 KB 对齐、`aapt2` 版本和 `GeneratedPluginRegistrant` 通过。定向测试 16/16 通过，静态分析 0 issue。MEP-AN00 覆盖安装哈希一致，`lastUpdateTime=2026-12-08 11:45:03`，`firstInstallTime` 保持。
- 边界：用户尚未主观确认非 trace 包的速度和点播色块。先前的一次性 HLS→FLV/AVC 迁移和默认值改动现在已非必要，是否移除待用户确认后处理；改动未提交、未推送、未发布。

## 2026-12-08 12:39 直播线路设置、画质优先与 FLV 回退

- 设置页原本只有直播画质和“直播 CDN 设置”，不能选择 HLS/FLV 或直播编码。已在“画质与音质”增加“直播优先线路（协议 + 编码）”预设：自动、HTTP-FLV/AVC、HTTP-FLV/优先 HEVC、HLS/AVC、HLS/优先 HEVC；播放器内切换线路仍会写回同一设置。
- 用户明确要求画质优先。实测房间 `22194248` 在 `qn=10000` 下服务端只返回 AVC：`http_stream/flv/avc`、`http_hls/ts/avc`、`http_hls/fmp4/avc`，没有 HEVC；HEVC 只在超清等画质出现。因此“HLS/优先 HEVC”在原画会回退 HLS/AVC，不会悄悄把画质降到超清。
- 新增 `lib/utils/live_stream_selector.dart`：按协议、格式、编码逐级匹配，并先按请求画质过滤编码；同画质没有 HEVC 时优先 AVC；请求协议不存在时才回退另一协议。4 项回归覆盖原画/超清、FLV/HLS 和协议回退。
- FLV 增加 CDN 回退：先按当前节点直接起播，若 `2000 ms` 后仍未出首帧且仍有备用节点，则切到下一个 CDN URL，每个候选项最多尝试一次。阈值从播放器初始化完成起算，避开正常约 1.36 秒的首帧；HLS 已有清单探测，不重复回退。
- 移除一次性 HLS→FLV/AVC 迁移、迁移键和对应测试；保留 `liveQuality=10000`、`liveStream=http_stream/flv/avc` 作为可见默认值，用户可在新设置中修改。没有做直播 `false`、点播 `true` 的 Surface 分叉。
- 验证：`flutter analyze` 对 9 个改动文件 0 issue；定向测试 16/16 通过。新候选 `dist/integration/live-hls-diagnostic-20261208/PiliExo_android_v26.12.7.1_candidate_live-cdn-settings_arm64.apk` 为 32,986,275 字节，SHA-256 `6bde791d30be1efeddafbb0c63224b1e0643d888b4b4a56b0ee2686766a2428a`，版本 `26.12.7 / 55`；`verify_release_apk.py` 和 16 KB 对齐通过，MEP-AN00 覆盖安装哈希一致。
- 边界：用户尚未核验新设置页、HLS 实际起播、FLV 正常起播与回退、点播色块。该包不启用 trace，也不强制线路；AOT 内嵌提交仍为 `5ef75b4ce`，改动未提交、未推送、未发布。

## 2026-12-08 13:26 直播协议设置最终收口与 r2 候选

- 用户确认最终颗粒度：顺序固定为 **画质 > 协议 > 编码**；全局协议只保留 `自动`、`HTTP-FLV`、`HTTP-TS`、`HTTP-fMP4`、`HLS-TS`、`HLS-fMP4` 六项，不再把“低延迟”或编码组合写进协议预设。`自动` 完全跟随服务端 `stream/format` 顺序，仍以请求画质过滤；显式协议先选指定协议/容器，再回退同协议其他容器，最后按服务端顺序回退其他协议，服务端新增的未知协议自动纳入回退。
- 编码跟随当前网络下的 `Pref.preferCodecs` / `Pref.preferCodecsCellular`；同一请求画质缺少首选编码时使用该画质可用编码，不因 HEVC 偏好降到超清。播放器内手动线路通过 `_liveStreamSessionOverride` 只覆盖当前房间，不再写回全局。
- 存储键从旧 `liveStream` 列表改为 `liveStreamProtocol` 字符串，默认 `auto`。旧列表不迁移，避免把过去播放器内的临时线路误当成全局偏好；本次覆盖安装后的新键缺失即走 `自动`。
- `live_stream_selector_test.dart` 扩为 9 项，覆盖自动服务端顺序、HLS-TS 原画 AVC、同协议 fMP4 回退、跨协议 FLV 回退、未知协议、手动会话覆盖、画质内编码优先和画质缺失回退。连同 CDN 探测、直播启动及首帧遮罩测试共 21/21 通过；Flutter 全量测试 376/376 通过。
- 定向静态分析覆盖 15 个目标文件，0 error、0 warning，仅 4 条既有 info（均位于未改动的播放器代码行）；`git diff --check` 通过。`verify_android_plugins.ps1` 通过 29 个原生插件。
- 首轮包完成后又给 MPV 观察器的日志转发补上空回调保护：`_traceEvent` 先取得本地非空回调，避免未来在未开启诊断的调用路径上直接解引用。该改动不改正常播放行为，但需要重新构建以保持源码、测试和 APK 一致。
- 最终 r2 候选 `dist/integration/live-protocol-final-r2-20261208/PiliExo_android_v26.12.7.1_candidate_live-protocol-r2_arm64.apk` 为 32,991,820 字节，SHA-256 `d6398de24e25c71258668643e9809c1fd9093b703bb795b6fadbf091f05175bb`。Flutter 3.47.9 本机构建，Gradle 122.0 秒；构建仅使用 `pili_release.json`，未强制协议、未启用 `PILIEXO_LIVE_START_TRACE`。
- 静态验收：`verify_release_apk.py` 通过 AOT `5ef75b4ce`/版本/插件/arm64 必要库；`aapt2` 为 `com.maxzrb.piliexo / 55 / 26.12.7`；V2 正式证书 SHA-256 `b96dcddf…dbb8f51`；`zipalign -c -P 16 4` 通过；APK 内 `libmpv.so` 为 14,463,984 字节，SHA-256 `c5ce0f23…b364b9`，与定制核心一致。
- 真机：MEP-AN00 覆盖安装成功，设备端 `base.apk` 大小和 SHA-256 与本地一致；`lastUpdateTime=2026-12-08 13:21:55`，`firstInstallTime` 保持。安装后已发送冷启动命令，应用进程 `19922` 正在运行；设备随后进入 Doze，未重复截取 r2 前台 UI。同一界面在 r1 已确认进入可操作的“蓝牙延迟补偿”设置页，不是系统启动页；USB 全程多次掉线，但安装哈希和进程均分别回读。
- 边界：尚未核验设置页六项、各协议实际起播速度、手动线路的会话隔离、普通视频整屏色块和直播声音恢复；这些交由用户真机核验。改动未提交、未推送、未发布，标签未移动。证据见 `dist/integration/live-protocol-final-r2-20261208/` 与 `tmp/live-protocol-final-r2-20261208/`。

## 2026-12-08 16:17 蓝牙延迟补偿按钮恢复与 r2 候选

- 用户澄清：额外补偿原本是 0，只是在找“开始校准”按钮时没找到，才随手拖动补偿条；不要再用“同一校准视频、使用同一输出”这类防御性解释。
- 修复：`bluetooth_latency_test_dialog.dart` 保留原有 `TextButton` 样式，将副文案收紧为“当前音频后端 + 预计画面延后”，移除状态长句；`bluetooth_latency_set.dart` 的“额外补偿”副标题只保留当前后端与补偿值，移除“按实际播放链路校准”。
- 回归：`bluetooth_latency_test_dialog_test.dart` 改为 `previewEnabled: true`，断言“开始校准”按钮存在且可点击；不实际启动媒体播放器。
- 验证：3.47.9 定向测试 15/15 通过；3.47.2 全量测试 379/379 通过；3.47.9 定向 analyze 四文件 No issues；`git diff --check` 仅报 CRLF 提示。
- 构建：r2 候选 `dist/integration/bluetooth-sync-final-r2-20261208/PiliExo_android26.12.7.1_candidate_bluetooth-sync-r2_arm64.apk`，33,017,137 字节，SHA-256 `cb2abfcb0f95750825dedc6f4aebf5eb92015fcc96e749c6d3a2ba5dee9706f4`，AOT 提交 `5ef75b4ce`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；`zipalign -c -P 16 4` 通过；`apksigner` V2 证书 `b96dcddf...` 通过；`verify_android_plugins.ps1` 29 个原生插件通过；APK 内 `assets/media/bluetooth_latency_calibration.mp4` 27269 字节，SHA-256 `512d90fa...` 与本地一致；`libmpv.so` SHA-256 `c5ce0f23...b364b9` 与定制核心一致。
- 边界：`adb devices` 为空，本轮未安装、未冷启动、未做真机听感验收；不将候选写成已通过真机验证。改动未提交、未推送、未发布。

## 2026-12-08 17:24 蓝牙校准 r3 根因与安装

- 根因：校准对话框把闪白交给 `media_kit` 视频纹理，但该纹理在弹窗内没有产出帧，所以按钮已变“停止”，画面却没有闪白。
- 修复：删除对话框内的视频控制器依赖，改由 Flutter 定时器直接驱动闪白；`media_kit` 播放器只播放标定蜂鸣，继续使用当前 `ao` 与逐后端补偿。滑块改变闪白相对蜂鸣的相位。
- 验证：3.47.9 定向测试 15/15 通过；定向 analyze No issues；`verify_release_apk.py`、`zipalign -c -P 16 4`、V2 证书通过。
- r3 候选 33,017,907 字节，SHA-256 `db064f5032fe30aa0445a06211d24514a2d57c690744623392f4bb8f3898f555`。MEP-AN00 覆盖安装成功，设备端大小与哈希一致，`versionCode=55`、`versionName=26.12.7`、`lastUpdateTime=2026-12-08 17:24:03`，首次安装时间保持。
- 边界：安装后未再操作界面，闪白、蜂鸣与补偿手感交由用户验收；改动未提交、未推送、未发布。

## 2026-12-08 17:59 移除校准回馈并加入播放器实时滑块

- 用户指出 `AudioTrack` 的表现与实际播放链路不符，要求移除闪白、蜂鸣和“开始校准”，只保留补偿值、滑块和“声音先到/后到”。
- 设置页“额外补偿”改为纯滑块；播放器右上角三点设置新增“蓝牙延迟补偿”，打开底部半透明悬浮滑块，视频和周边保持可见，仅滑块与必要文字清晰。
- 实时能力确认：mpv 播放中直接改 `audio-delay`；Media3 渲染器逐帧读取 `setVideoDelayMs`，两条路线都支持实时。滑块按当前路线选择 `aaudio` 或 `audiotrack` 目标，拖动只改内存，松手/关闭才持久化。
- 标定媒体和原生蜂鸣代码已移除，`assets/media` 不再打包。
- r6 候选 32,990,037 字节，SHA-256 `9737953f8f67936198941ee8d7376d14af02fd1c3ac7849ed83e8dbf3fdf9bf5`；Flutter 3.47.9 全量 380/380、定向 analyze 无问题，静态门禁、V2 签名、16KB 对齐通过。
- 17:59 时安装未完成：无线调试端点消失，mDNS 的 `192.168.0.52:38761` 拒绝连接；设备重新上线后直接安装 r6。改动未提交、未推送、未发布。

## 2026-12-08 18:55 蓝牙实时补偿滑块 r6 安装

- 无线调试端点恢复后，已将 r6 覆盖安装到 MEP-AN00。设备端 `base.apk` 为 32,990,037 字节，SHA-256 `9737953f8f67936198941ee8d7376d14af02fd1c3ac7849ed83e8dbf3fdf9bf5`，与本机一致；`versionCode=55`、`versionName=26.12.7`、`lastUpdateTime=2026-12-08 18:55:23`，`firstInstallTime=2026-09-02 15:19:05` 保持。
- 按用户要求，安装后未启动应用、未操作界面；三点菜单实时滑块、半透明遮罩、声音前后提示和松手持久化均由用户自行验收。因此本轮不记为真机功能通过，只记录安装与静态产物一致。
- 代码侧已确认闪白、蜂鸣和“开始校准”按钮三条旧回馈路径不存在；设置页“额外补偿”弹窗只保留滑块与“声音先到/后到”。播放器三点菜单按当前路线选择 `aaudio` 或 `audiotrack`，mpv 改 `audio-delay`，Media3 改逐帧视频延迟。改动未提交、未推送、未发布。

## 2026-12-08 19:19 非模态蓝牙补偿浮层与中心关闭按钮

- 用户反馈：调节滑块时点视频区域会把浮层退出，且无法在浮层打开时暂停或找画面。根因是 `showDialog` 的模态 barrier 同时拦截视频手势，`barrierDismissible: true` 又把外部点击解释为关闭。
- 修复：改为根 `OverlayEntry` 非模态浮层。变暗层 `IgnorePointer`，只有底部滑块和屏幕中心 `×` 拦截触摸；点视频、双击暂停/继续、横向拖动找画面都继续作用于播放器，浮层保持。`×` 从面板角落移到屏幕正中，面板只保留标题、滑块和声音先到/后到。
- 滑块 `onChangeEnd` 立即持久化；关闭时仅在尚未持久化时补写。浮层监听播放器路由 push/pop，离开播放器或打开新路由时自动移除。
- 新增浮层回归测试覆盖点视频透传不关闭、中心 `×` 位置、松手持久化和关闭。蓝牙定向 17/17、Flutter 3.47.9 全量 381/381 通过；定向 analyze 无问题。
- r7 候选 `dist/integration/bluetooth-slider-passthrough-20261208/PiliExo_android26.12.7.1_candidate_bluetooth-slider-passthrough_arm64.apk` 为 32,990,223 字节，SHA-256 `218d7fdedc8d4817ed3d4abc0bd498f5815c6ed183abfad9cc5b2f0d3624a99e`；静态门禁、V2 证书、16KB 对齐、29 插件、定制 libmpv 和“无 assets/media”均通过。
- MEP-AN00 覆盖安装成功，设备端大小和哈希与本机一致，`lastUpdateTime=2026-12-08 19:19:46`，`firstInstallTime` 保持。安装后未启动应用、未操作界面；交互和听感由用户验收。改动未提交、未推送、未发布。

## 2026-12-08 19:25 直播间浮层路由归属修正与 r8 安装

- 复查直播间三点菜单发现 `PopupMenuButton.itemBuilder` 的 `context` 属于弹层路由，不是直播间 `GetPageRoute`。若沿用该 context，浮层不会随直播间路由 push/pop 清理，离开直播间后可能残留。
- 改为使用 `HeaderControlState` 自身的页面 context，浮层绑定到直播间路由；VOD 原本就用页面 context，行为不变。
- 重新格式化与定向 analyze 无问题；蓝牙定向 17/17、Flutter 3.47.9 全量 381/381 通过；`verify_android_plugins.ps1` 29 个插件和定制 libmpv 校验通过。
- r8 候选 `dist/integration/bluetooth-slider-passthrough-r2-20261208/PiliExo_android26.12.7.1_candidate_bluetooth-slider-passthrough-r2_arm64.apk` 为 32,990,256 字节，SHA-256 `85aa36099f12a2e9392240da697288deaafecdf22a360badf5183806687ddbeb`；静态门禁、V2 证书、16KB 对齐、29 插件、定制 libmpv 和“无 assets/media”均通过。
- MEP-AN00 覆盖安装成功，设备端大小和哈希与本机一致，`lastUpdateTime=2026-12-08 19:25:54`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；浮层透传、中心 `×`、实时调整与保存由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 19:52 兼容播放器起播色块与爆音修复

- 用户反馈兼容播放器起播时会“噗”一声，同时闪过整播放器的视频配色块；明确要求不能把 `androidAttachSurfaceAfterVideoParameters` 从 `false` 改为 `true`。
- 根因保持 `false` 后，media-kit 会先挂载 1×1 Surface，`waitUntilFirstFrameRendered` 可能先于真实画面完成；旧遮罩等到尺寸和播放位置后只再保留 200 ms，真实帧更晚时 1×1 纯色会被拉满播放器。兼容播放器非直播路径没有首帧静音，直播路径又在首帧到达时直接满音量取消静音，分别对应爆音来源。
- 修复：`FirstFrameCover` 改为黑底，并在原有尺寸/位置等待后通过 `player.screenshot()` 轮询到真实帧（截图宽高 >1）再撤罩，最多约 1.9 秒，截图不可用时按原超时放行；新增 `onReveal` 回调。兼容播放器（Android、非直播、非原生 mpv、非纯音频）新播放器以文件局部 `mute=yes` 打开并置音量 0，真实首帧且正在播放后用 8 步 × 12 ms 淡入；直播恢复音频也改走同一淡入，不再瞬间满音量取消静音。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`，没有做直播/点播分叉。
- 验证：`fixed_video_viewport_test.dart` 5/5 通过，Flutter 3.47.9 全量 381/381 通过；定向 analyze 无新增错误或警告，播放器文件仅有 4 条原有 info；`verify_android_plugins.ps1` 29 个原生插件和 libmpv HDR 核心校验通过。
- 候选 `dist/integration/compat-startup-fix-20261208/PiliExo_android26.12.7.1_candidate_compat-startup-fix_arm64.apk` 为 32,983,820 字节，SHA-256 `6249e62385cd185c4d78db9d1d15f5eed92df782be4a572865e827ed5419a254`；`verify_release_apk.py`、V2 证书、16KB 对齐、版本/ABI、定制 libmpv 和“无 assets/media”均通过。
- MEP-AN00 覆盖安装成功，设备端大小和哈希与本机一致，`lastUpdateTime=2026-12-08 19:52:29`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；色块和爆音是否消失由用户真机验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 20:13 屏蔽起播首帧后 500ms 内的丢帧

- 用户确认上一版兼容播放器起播色块与爆音修复可行，但洞察仍会记录起播时 2–3 个丢帧，要求屏蔽起播 500ms 内的丢帧。本轮只改统计层，不改洞察 UI，也没有把 `androidAttachSurfaceAfterVideoParameters` 改回 `true`。
- `PlaybackDropAccounting` 现在首帧前仍最多排除五帧；首次首帧会开启 500ms 整段屏蔽，窗口内所有新增丢帧都不进入 `droppedFrames` 和 `recentDroppedFrames`。边界采样只重建计数基线，之后恢复正常累计；后端原始计数继续通过 `rawDroppedFrames`/`excludedDroppedFrames` 保留。重复首帧快照不会重新开启窗口。
- 控制器在首帧时启动 500ms 定时器，到点先轮询 mpv 属性并主动发布一次边界采样，避免只是等下一次每秒刷新时把 500ms 之后的正常丢帧也吞进窗口。重置播放会话和销毁控制器时都会取消该定时器。
- 回归：新增“首帧前额度结束后首帧后仍整段排除”“500ms 边界内全排除、越界后计数”“重复首帧不重开窗口”三项；起播/长按定向 47/47，Flutter 3.47.9 全量 384/384 通过。长按固定样例中“切源 reset 后新会话”的期望已同步为新语义：500ms 内 8 帧全部排除。统计实现与新增测试定向 analyze 无问题；`controller.dart` 仅有 4 条既有 info，位置均不在本轮改动行。
- 候选 `dist/integration/compat-startup-dropmask-20261208/PiliExo_android26.12.7.1_candidate_compat-startup-dropmask_arm64.apk` 为 32,994,956 字节，SHA-256 `45efb59a84ea18dbe70080d7fcfeb936e4e648878e2b1d80de9fac47b7af291c`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节、SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`，与仓库定制核心一致；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,994,956 字节，SHA-256 `45efb59a84ea18dbe70080d7fcfeb936e4e648878e2b1d80de9fac47b7af291c`，与本机一致；`lastUpdateTime=2026-12-08 20:13:58`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；起播洞察是否只显示原始排除计数、不再累计 2–3 个丢帧，由用户真机验收。改动未提交、未推送、未发布。

## 2026-12-08 20:35 撤销丢帧屏蔽，修复截图轮询造成的起播卡顿

- 用户反馈起播仍有概率丢帧，且实际体验变卡；明确不能靠屏蔽丢帧解决。复查后确认根因是上一版 `FirstFrameCover` 为判断“真实帧”每 80ms 调用一次 `player.screenshot()`：media-kit 的截图实现会调用 `screenshot-raw video`、复制整帧并等待播放器锁，轮询次数随起播时序变化，既会真实造成 VO 丢帧，也会推迟撤罩和音频淡入。
- 已撤回 20:13 候选中的 500ms 丢帧屏蔽、边界采样定时器和相关测试/固定样例改动；`PlaybackDropAccounting` 恢复原有五帧起播容差，洞察重新统计真实丢帧，不再靠隐藏解决。
- `FirstFrameCover` 不再截图。首帧通知后仍等 `rect` 有效，再以 16ms 间隔查询 `vo-configured` 与 `video-out-params/w/h`；只有输出器按真实画面尺寸配置后才撤罩，并额外等待两帧。只查 mpv 标量属性，不复制帧、不抢播放器锁。黑底和兼容播放器首帧后音频淡入保留。
- 回归：起播/长按/洞察定向 44/44 通过；Flutter 3.47.9 全量恢复为 381/381 通过；新增遮罩尺寸用例和统计实现定向 analyze 无问题；`controller.dart` 仍仅 4 条既有 info，位置不在本轮改动行。`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 校验通过。
- 新候选 `dist/integration/compat-startup-frame-ready-20261208/PiliExo_android26.12.7.1_candidate_compat-startup-frame-ready_arm64.apk` 为 32,983,786 字节，SHA-256 `ac9037f13e95fa1307b474a5b66426963baee356f708a664369756d1f33d7682`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节、SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`，与仓库定制核心一致；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,983,786 字节，SHA-256 `ac9037f13e95fa1307b474a5b66426963baee356f708a664369756d1f33d7682`，与本机一致；`lastUpdateTime=2026-12-08 20:35:45`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；起播流畅度、是否仍真实丢帧以及色块/爆音表现由用户验收。改动未提交、未推送、未发布。

## 2026-12-08 20:55 1×1 Surface 黑底与 500ms 丢帧屏蔽

- 用户确认截图轮询的根因判断，并要求 1×1 Surface 使用黑色，同时保留 500ms 丢帧屏蔽。已恢复 `PlaybackDropAccounting` 的首帧后 500ms 整段排除和控制器边界采样定时器；首帧前仍只排除五帧，后端原始计数继续保留。
- 1×1 阶段改为三层黑底：播放器打开时显式设置 mpv `background-color=#000000`；`SimpleVideo` 的 1×1 回退填充固定为 `Colors.black`，不再使用调用方的透明/主题色；首帧黑罩继续保留到 `video-out-params` 为真实尺寸后两帧。
- 首帧遮罩仍不截图，继续查询 `vo-configured` 与 `video-out-params/w/h`；截图轮询没有重新引入。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`。
- 回归：起播/长按/洞察定向 47/47 通过；Flutter 3.47.9 全量 384/384 通过；统计、遮罩与测试定向 analyze 无问题；`controller.dart` 仅 4 条既有 info。`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 校验通过。
- 新候选 `dist/integration/compat-startup-black-mask-20261208/PiliExo_android26.12.7.1_candidate_compat-startup-black-mask_arm64.apk` 为 32,994,465 字节，SHA-256 `2fbe8081cbca4e8d06d2c0b782431ff2e6352d9f54538fbc6cb56749145f27f2`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节、SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- 安装：构建期间无线端点曾掉线，恢复后以 transport 9 覆盖安装成功。设备端 `base.apk` 32,994,465 字节，SHA-256 `2fbe8081cbca4e8d06d2c0b782431ff2e6352d9f54538fbc6cb56749145f27f2`，与本机一致；`lastUpdateTime=2026-12-08 20:59:04`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；黑底、500ms 屏蔽、起播流畅度与残留丢帧由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 21:13 原生直播首帧黑罩

- 用户反馈直播的 1×1 黑底没有生效。复查确认直播原生输出走 `nativeMpv.buildView()` 的 PlatformView，不经过兼容播放器的 `SimpleVideo`，前一版的 `fill` 和 `background-color` 覆盖不到这条链路。
- 新增 `StartupBlackCover`：在 `_videoWidget` 的 `videoChild` 外层按 `plPlayerController.isLive && waitingForLiveVideoFrame.value` 显示不透明黑色 `ColoredBox`。该值在直播打开前为 true，首帧到达后置 false，黑罩随 `Obx` 自动撤下；黑罩 `IgnorePointer`，不挡住播放器手势。
- 新增直播黑罩回归 1 项，验证首帧未就绪时覆盖、就绪后彻底撤下。Flutter 3.47.9 全量测试 385/385 通过；定向 analyze 无问题。
- 新候选 `dist/integration/compat-live-black-20261208/PiliExo_android26.12.7.1_candidate_compat-live-black_arm64.apk` 为 32,994,317 字节，SHA-256 `53b450270371850a8e0fa5823b262554e09d25de4effb41b6bb224ccfa64c202`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,994,317 字节，SHA-256 `53b450270371850a8e0fa5823b262554e09d25de4effb41b6bb224ccfa64c202`，与本机一致；`lastUpdateTime=2026-12-08 21:13:07`，`firstInstallTime` 保持。安装后未启动应用或操作界面；直播起播黑底由用户验收。改动未提交、未推送、未发布。

## 2026-12-08 21:45 1×1 纹理原生黑帧修复

- 用户否决 21:13 的多层黑罩：仍有覆盖播放器的大色块，且点播起播会因撤罩闪一下。复查确认上一轮“直播走原生 PlatformView”的判断错误；直播使用普通 `NetworkSource`，`mpvHdrActive=false`，和点播共用 media-kit `SimpleVideo` 纹理。
- 根因：`androidAttachSurfaceAfterVideoParameters=false` 会先把 mpv 挂到默认 1×1 `SurfaceTexture`。真实参数到达时 Flutter 的 `rect` 先变为真实尺寸，而纹理仍是上一张 1×1 纯色帧，单像素被拉伸成整屏色块。遮罩只是掩盖这段时序，撤罩时仍会露底。
- 修复：新增仓库内本地包 `packages/media_kit_video`，根 `pubspec.yaml` 改为 path override。`VideoOutput.java` 在创建 `Surface` 后、把 `wid` 交给 mpv 前，先把 1×1 纹理清成不透明黑色并提交一帧；新增 `surfaceWidth`/`surfaceHeight`/`frameDeliveryEnabled`，真实尺寸前帧回调和首帧通知都被拦截，真实尺寸到达后才放行 mpv 新帧。播放中不再用 `lockCanvas` 与 mpv 的 GL 输出抢同一个 Surface。
- 上层撤回：删除 `StartupBlackCover`、其测试、强制 `SimpleVideo.fill: Colors.black`、mpv `background-color` extras，以及 `FirstFrameCover` 内的尺寸轮询/两帧等待。`FirstFrameCover` 恢复为原始单一 future 逻辑，只保留音频淡入所需的 `onReveal`。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`；起播 500ms 丢帧屏蔽继续保留。
- 验证：播放器改动定向 analyze No issues；`fixed_video_viewport_test.dart` 4/4；Flutter 3.47.9 全量 383/383 通过（减少的 2 项是删除的旧遮罩测试）。`verify_android_plugins.ps1` 通过 29 个原生插件和定制 libmpv 校验。R8 `mapping.txt` 已确认 `VideoOutput.onFrameAvailable`、`frameDeliveryEnabled`、`surfaceWidth`、`surfaceHeight`、`clearSurfaceToBlack`、`createSurface` 进入 APK。
- 候选 `dist/integration/real-surface-color-fix-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix_arm64.apk` 为 32,990,489 字节，SHA-256 `87ef1e152d74f0148d8935a77080d3e9fb435db0966a13e2e1eb16248e4f0695`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节，SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,489 字节，SHA-256 `87ef1e152d74f0148d8935a77080d3e9fb435db0966a13e2e1eb16248e4f0695`，与本机一致；`lastUpdateTime=2026-12-08 21:39:42`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；点播和直播起播观感由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 21:49 r3 修复黑屏；点播通过，直播仍有色块

- 21:36 的 r1 安装后用户反馈始终黑屏、无声、无画面。设备日志确认根因：r1 在 1×1 SurfaceTexture 上直接用 `lockCanvas` 画黑，CPU producer（api=2）一直保持连接；mpv 随后用 GL 接管时报 `BufferQueueProducer ... already connected` 和 `eglCreateWindowSurface ... already connected to another API?`。GL 输出未建立，`video-out-params` 不产生，首帧 future 不完成，直播又保持首帧前静音，所以黑屏无声。
- r3 改为临时 Surface 画黑后立即 `release()`，再创建 mpv 使用的 Surface。设备日志出现 `eglCreateWindowSurface` 正常启动、`setSurfaceTextureSize 1918×1080 / 1920×1080`、多次 `WaitUntilFirstFrameRenderedNotify`，不再出现 `already connected`。
- 用户确认 r3 点播起播已修好；直播起播仍有覆盖播放器的大色块。说明临时黑帧对点播足够，但直播在 1×1 等待 CDN/分片期间，mpv 已写入多张 1×1 视频帧，真实尺寸放行时仍可能采到旧帧。

## 2026-12-08 21:58 直播切到全新纹理，彻底丢弃 1×1 帧

- r4 不再复用被 1×1 视频帧污染过的纹理。每次加载创建新的 `SurfaceTexture` 与 `Surface`；真实尺寸到达时，Dart 先设置 `vo=null`、`wid=0` 断开旧输出，原生释放旧纹理和 Surface，按真实宽高创建全新纹理并返回新的 `id`/`wid`，Dart 同步更新 `VideoController.id` 和 `_wid`，再设置 `android-surface-size`、`wid`、`vo=gpu`。
- 1×1 阶段的视频帧全部留在被释放的旧纹理里，无法进入 Flutter 可见纹理；不再使用 `lockCanvas` 临时黑帧，因此也不会再出现 CPU producer 抢占 GL。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`，首帧 future、音频淡入和起播 500ms 丢帧屏蔽保留。
- 验证：Flutter 3.47.9 全量 383/383 通过；`media_kit_video` 包定向 analyze 无 error（仅该 vendored 包原有文档类 warning/info）；`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 校验通过。
- 候选 `dist/integration/real-surface-color-fix-r4-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix-r4_arm64.apk` 为 32,990,671 字节，SHA-256 `6ef1e6d48c2c637b357737a2e0209619df6a2c3325d3089536dfc0ab21498d75`；AOT 提交 `5ef75b4ce`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 `b96dcddf...`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` SHA-256 `c5ce0f23...b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,671 字节，SHA-256 `6ef1e6d48c2c637b357737a2e0209619df6a2c3325d3089536dfc0ab21498d75`，与本机一致；`lastUpdateTime=2026-12-08 21:57:53`，`firstInstallTime` 保持。安装后未启动应用；直播色块和点播回归由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 22:55 直播横屏首帧遮罩透明根因与 r8

- 用户确认 r7 单纹理门控后直播起播仍出现整屏色块。复查调用链：直播横屏 `_buildBodyH` 给 `PLVideoPlayer` 传 `fill: Colors.transparent`，而 `FirstFrameCover` 直接把同一个 `fill` 当遮罩颜色，遮罩实际完全透明。`androidAttachSurfaceAfterVideoParameters=false` 下 mpv 先写入的 1×1 视频帧因此从未被盖住，颜色来自该单像素帧；此前围绕原生黑帧、换纹理和多层黑罩的改动都绕在显示层外围，没有命中透明遮罩这个入口。
- `FirstFrameCover` 现在对任何不透明度不足的颜色统一使用不透明黑色；`fill` 继续只决定视频背景，不再兼任首帧遮罩色。首帧 future 仍由 r7 的原生真实尺寸门控放行，`androidAttachSurfaceAfterVideoParameters` 保持 `false`。`controller.dart` 中“1×1 阶段固定黑色”的旧注释已删去，避免继续描述不存在的实现。
- 验证：`fixed_video_viewport_test.dart` 5/5（新增“视频底色透明时首帧遮挡仍为黑色”）；Flutter 3.47.9 全量 384/384；定向 analyze No issues；`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 通过。
- 候选 `dist/integration/real-surface-color-fix-r8-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix-r8_arm64.apk` 为 32,990,101 字节，SHA-256 `8f64dc1cfe4311b3d39de0ddcb01ea375ed8c16ee39a4eb461fa37d26a917304`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节，SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,101 字节，SHA-256 `8f64dc1cfe4311b3d39de0ddcb01ea375ed8c16ee39a4eb461fa37d26a917304`，与本机一致；`lastUpdateTime=2026-12-08 22:53:30`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；直播横屏色块和点播回归由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 23:20 直播首帧遮罩延迟撤除与 r9

- 用户要求直播色块继续用遮罩掩盖，并在首帧出现后再多保留几毫秒，避免撤罩瞬间闪烁。保留 r8 的透明色转纯黑修复，另加两层时序保护：`VideoOutput.setSurfaceTextureSize` 后先关闭帧交付 50 ms，排空尺寸切换前的旧 1×1 回调，再放行新帧并丢弃 1 帧；直播的 `FirstFrameCover` 在首帧 future 完成后再保留 50 ms 才撤罩。
- 遮罩撤除和 `FirstFrameCover.onReveal` 使用同一个延迟点，兼容播放器的音频淡入不会早于撤罩；直播音轨仍由原有的首帧门控恢复。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`，点播不额外增加撤罩延迟。
- 验证：`fixed_video_viewport_test.dart` 6/6（新增首帧后延迟撤罩回归）；Flutter 3.47.9 全量 385/385；定向 analyze No issues；`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 通过。
- 候选 `dist/integration/real-surface-color-fix-r9-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix-r9_arm64.apk` 为 32,990,712 字节，SHA-256 `5591dd2f8e57efc5a9841b1c090f49eae34fbd2be3d062839070f01cf3493bd7`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节，SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,712 字节，SHA-256 `5591dd2f8e57efc5a9841b1c090f49eae34fbd2be3d062839070f01cf3493bd7`，与本机一致；`lastUpdateTime=2026-12-08 23:19:55`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；直播色块与撤罩闪烁由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 23:35 直播自动重载根因与 r10

- 用户反馈直播仍有二次加载。现有 logcat 显示同一进程在 23:21:33–42 连续执行 4 轮 `VideoOutputManager.create/createSurface/setSurfaceTextureSize`，其中 34.037 已收到首帧的纹理在 34.098 就被 dispose，61 ms 后重新 create；这不是 loading 指示重绘，而是播放器被后台自动重建。
- 根因有两条：`initLiveUrl` 在 FLV 多 CDN 时设置了 2 秒无首帧就切节点的计时器；`_startListeners` 的 `stream.error` 在 `ffurl_read`/打开失败后延迟 3 秒调用 `refreshPlayer()`，只校验播放器与 dataSource 身份，不校验首帧是否已到或是否已经正常播放。两者都会走 `playerInit`，而直播的 `waitForLiveFrame` 分支会主动 dispose 当前 mpv，导致“刚出首帧又被旧错误重试杀掉”的循环。
- 修复：移除 FLV 2 秒 CDN 自动切换、`cdnFallbackRound` 和相关计时器；直播错误流只记录，不再自动 `refreshPlayer()`。保留加载图标点击手动刷新，也保留 HLS 起播前的并发 CDN 清单探测。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`。
- 回归：`live_room_startup_test.dart` 2/2，新增“直播多 CDN 起播后 2.2 秒内不再重建播放器”；Flutter 3.47.9 全量 386/386；定向 analyze No issues；`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 通过。
- 候选 `dist/integration/real-surface-color-fix-r10-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix-r10_arm64.apk` 为 32,990,569 字节，SHA-256 `dc611d31c93313acf1291fd9781166a3b3848c58903450253959c711e1c3b0bc`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,569 字节，SHA-256 `dc611d31c93313acf1291fd9781166a3b3848c58903450253959c711e1c3b0bc`，与本机一致；`lastUpdateTime=2026-12-08 23:33:39`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；二次加载是否消失由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-08 23:42 点播首帧遮罩与直播同策略 r11

- 用户确认 r10 直播只加载一次后，要求点播起播也采用同样的遮罩处理。`PLVideoPlayer` 的 `FirstFrameCover` 不再区分直播/点播，统一在真实首帧 future 完成后再保留 50 ms 才撤罩；`onReveal` 和兼容播放器音频淡入仍在同一延迟点执行。
- 原生 `VideoOutput` 在真实尺寸切换后静默 50 ms、放行后丢弃 1 帧的门控继续覆盖点播和直播。`androidAttachSurfaceAfterVideoParameters` 仍为 `false`；直播自动 CDN 切换与错误自动重载继续保持移除状态。
- 验证：播放器定向 analyze No issues；Flutter 3.47.9 全量 386/386；`verify_android_plugins.ps1` 29 个原生插件和定制 libmpv 通过。
- 候选 `dist/integration/real-surface-color-fix-r11-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix-r11_arm64.apk` 为 32,990,311 字节，SHA-256 `952131f21054aab29172f66b528ad6f20e9e74efaed57a1081ab1f10fb132caa`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节，SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,311 字节，SHA-256 `952131f21054aab29172f66b528ad6f20e9e74efaed57a1081ab1f10fb132caa`，与本机一致；`lastUpdateTime=2026-12-08 23:41:14`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；点播起播观感由用户验收，不记为真机功能通过。
- 后续直播重试方案：不再在健康播放后按定时器重建播放器。优先在起播前对 HLS/FLV 候选做短预算探测；确需重试时只允许“首次开播前、未出首帧、单次”的受控重试，并用播放器身份与首帧状态双重校验，出首帧即取消。

## 2026-12-08 23:56 直播错误恢复原有处理并构建 r12

- 用户要求遇到直播错误时，按未改直播逻辑前的处理方式执行。复查 `stream.error` 后，`ffurl_read`/打开 https 失败仍会在 3 秒后调用 `refreshPlayer()`，并保留播放器与 dataSource 身份校验；此前新增的失败 toast 和额外计时器不再存在。FLV 多 CDN 的 2 秒自动切节点保持移除，避免健康出帧后又被后台自动重建。
- r11 的起播显示策略保持不变：`FirstFrameCover` 对透明背景使用纯黑遮罩，点播和直播都在真实首帧 future 完成后再保留 50 ms 撤罩；原生 `VideoOutput` 的尺寸切换静默窗口覆盖两条兼容播放路径，`androidAttachSurfaceAfterVideoParameters` 仍为 `false`。
- 验证：格式化 6 个文件 0 changed；定向 `flutter analyze` No issues；直播启动与首帧遮罩定向 8/8；Flutter 3.47.9 全量 386/386；构建前 `verify_android_plugins.ps1` 通过 29 个原生插件和定制 `libmpv` 校验。
- 候选 `dist/integration/real-surface-color-fix-r12-20261208/PiliExo_android26.12.7.1_candidate_real-surface-color-fix-r12_arm64.apk` 为 32,990,201 字节，SHA-256 `0690be665e260f4fcae2d11f51e111f89678440fed741dec9dcc8249bb6059d2`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节，SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,201 字节，SHA-256 `0690be665e260f4fcae2d11f51e111f89678440fed741dec9dcc8249bb6059d2`，与本机一致；`lastUpdateTime=2026-12-08 23:55:50`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；直播错误处理、起播色块和撤罩观感由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-09 00:13 起播等待首帧后再启动播放

- 用户反馈起播会吞掉开头几个字。根因是自动播放先于真实首帧启动：首帧到达前播放器已静音运行，首帧后的音量恢复和淡入又覆盖了开头音频。仅把遮罩或音频恢复提前不能解决播放时钟已经前进的问题。
- 新增 `StartupAutoplayGate`：自动起播先保持播放器暂停，等待 `VideoController.waitUntilFirstFrameRendered`，再完成音频准备，最后才调用 `play()`。直播继续等待现有首帧合成与音频恢复流程完成；点播兼容路径先在暂停状态完成音量淡入；首帧前用户暂停、切源、播放器替换或旧回调失效都会阻止后续自动播放。音频准备异常仍放行播放，避免永久卡在起播门。
- 回归：新增门控 5/5（首帧前不播放、首帧后先准备音频再播、用户暂停、切源取消、音频准备失败仍播放）；直播启动/首帧遮罩定向 16/16；Flutter 3.47.9 全量 391/391；定向 analyze No issues；构建前 `verify_android_plugins.ps1` 通过 29 个原生插件和定制 `libmpv` 校验。
- 候选 `dist/integration/startup-audio-preserve-r1-20261209/PiliExo_android26.12.7.1_candidate_startup-audio-preserve-r1_arm64.apk` 为 32,994,320 字节，SHA-256 `0ddc7c23edaf7e5cecc4ab28c5d93766e288775344f45c4fed5935594dfa3e46`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py` 通过；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；单 arm64；APK 内 `libmpv.so` 14,463,984 字节，SHA-256 `c5ce0f23e9ac4f50f8a4096ab3be5c315e3337663f8f8dfb5c4e320cc6b364b9`；无 `assets/media/`。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,994,320 字节，SHA-256 `0ddc7c23edaf7e5cecc4ab28c5d93766e288775344f45c4fed5935594dfa3e46`，与本机一致；`lastUpdateTime=2026-12-09 00:12:45`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；点播和直播起播是否保留开头语音由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-09 10:00 撤销暂停等首帧门控，恢复主线起播

- 用户核验 00:12 候选后发现点播会卡在暂停。根因是 `StartupAutoplayGate` 要求播放器在暂停状态等到 `VideoController.waitUntilFirstFrameRendered`，但暂停状态不保证继续产出该首帧回调，门控因此可能永远不放行。该门控同时覆盖直播，存在同样的卡死风险。
- 已完整删除 `StartupAutoplayGate`、对应测试、直播首帧音频等待 Future 和所有起播门控字段；点播与直播自动起播均恢复到 r12 的主线路径：媒体打开后立即 `play()`，直播继续使用原有“首帧到达并合成后恢复音频”流程，不改变首帧遮罩与错误处理。
- 验证：直播启动/首帧遮罩定向 11/11；Flutter 3.47.9 全量 386/386；定向 analyze No issues；构建前 `verify_android_plugins.ps1` 通过 29 个原生插件和定制 `libmpv` 校验。
- r3 候选与 r12 为同一二进制：`dist/integration/startup-audio-preserve-r3-20261209/PiliExo_android26.12.7.1_candidate_startup-audio-preserve-r3_arm64.apk`，32,990,201 字节，SHA-256 `0690be665e260f4fcae2d11f51e111f89678440fed741dec9dcc8249bb6059d2`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py`、V2 正式证书、`zipalign -c -P 16 4`、单 arm64、APK 内定制 `libmpv.so` 哈希和“无 `assets/media/`”均通过。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,990,201 字节，SHA-256 与本机一致；`lastUpdateTime=2026-12-09 10:00:11`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；点播不再卡暂停、直播起播由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-09 10:15 点播音频与首帧遮罩解耦

- 对照 `v26.12.7.1`：正式版点播打开媒体时不使用文件局部静音，也不在首帧后恢复音量。当前版本的 `mute=yes + volume=0 + 首帧后 96 ms 淡入` 是在 `androidAttachSurfaceAfterVideoParameters=false` 之后为压起播爆音加入的，音频时间线可能在静音期间已经前进，因此首帧越慢，吞掉的开头声音越长。
- 点播改为不在首帧前静音，也不等待首帧才恢复声音。真正调用 `play()` 前先把音量设为 0 并提前取得音频焦点，播放开始后用 4 步、每步 3 ms 的短坡起恢复到目标音量，只压硬件起播瞬态，不覆盖首帧等待期。直播首帧静音和音频恢复路径未改。
- 画面侧保持黑罩、透明底色转纯黑、真实尺寸后 50 ms 静默与延迟撤罩，不依赖音频回调；点播和直播不露 1×1 色块或撤罩闪烁。`FirstFrameCover.onReveal` 与点播音频恢复已解除绑定。
- 验证：定向 11/11；Flutter 3.47.9 全量 386/386；定向 analyze No issues；构建前 `verify_android_plugins.ps1` 通过 29 个原生插件和定制 `libmpv` 校验。
- 候选 `dist/integration/vod-audio-startup-r1-20261209/PiliExo_android26.12.7.1_candidate_vod-audio-startup-r1_arm64.apk` 为 32,986,610 字节，SHA-256 `132ae041b1bdd65b5bf8fe5e8ae7b4eea7054c53459bfc89619dc9221079f6a0`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py`、V2 正式证书、`zipalign -c -P 16 4`、单 arm64、APK 内定制 `libmpv.so` 哈希和“无 `assets/media/`”均通过。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,986,610 字节，SHA-256 与本机一致；`lastUpdateTime=2026-12-09 10:15:35`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；开头语音完整性、起播爆音和色块/闪烁由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-09 10:44 点播起播音量改为置零后 10 ms 直恢复

- 用户核验 r1 后反馈开头语音仍不完整。点播起播改为：新建兼容播放器时先把音量置 0 并提前取得音频焦点；`play()` 后等待 10 ms，直接恢复目标音量，不再做分步坡起。
- 直播首帧静音、首帧合成后音频恢复和 `_fadeInMpvAudio` 路径未改；画面侧黑罩、纯黑遮罩、真实尺寸后 50 ms 静默和延迟撤罩保持不变。
- 验证：定向 11/11；Flutter 3.47.9 全量 386/386；定向 analyze No issues；29 个原生插件和定制 `libmpv` 校验通过。
- 候选 `dist/integration/vod-audio-startup-r3-20261209/PiliExo_android26.12.7.1_candidate_vod-audio-startup-r3_arm64.apk` 为 32,986,784 字节，SHA-256 `0dae127b95b53cc48da7d9ae6eafbd22cdb24079541854b84d0e5699c2a7b701`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py`、V2 正式证书、`zipalign -c -P 16 4`、单 arm64、APK 内定制 `libmpv.so` 哈希和“无 `assets/media/`”均通过。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,986,784 字节，SHA-256 与本机一致；`lastUpdateTime=2026-12-09 10:44:33`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；开头语音完整性、起播爆音和色块/闪烁由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-09 11:03 点播起播改用缓冲预填并保留音频起点

- 用户反馈直接说话的视频仍有爆音或吞掉半个字。复查确认先置 0 再用固定 10 ms 计时器恢复无法对齐设备真实出声点；同时 OpenSL ES/AAudio 的 20/50 ms 软件缓冲在解码器和音频线程启动时容易先欠载，`initial-audio-sync=yes` 还可能裁掉音频起点。
- 点播不再做音量置 0、计时恢复或坡起。Android 点播将 OpenSL ES/AAudio 的 mpv 软件缓冲统一提高到 100 ms，保留驱动侧低延迟参数，并设置 `initial-audio-sync=no` 保留开头样本；AudioTrack 仍为 100 ms。直播继续使用原有 20/50 ms 缓冲和初始音频同步。
- 验证：定向 analyze No issues；音频选项、直播启动和首帧遮罩定向 17/17；Flutter 3.47.9 全量 387/387；29 个原生插件和定制 `libmpv` 校验通过。
- 候选 `dist/integration/vod-audio-startup-r4-20261209/PiliExo_android26.12.7.1_candidate_vod-audio-startup-r4_arm64.apk` 为 32,987,272 字节，SHA-256 `7ea73af1ca15344fbbe07a619de6db0c31539a32725aeecf69032babec4ac720`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py`、V2 正式证书、`zipalign -c -P 16 4`、单 arm64、APK 内定制 `libmpv.so` 哈希和“无 `assets/media/`”均通过。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,987,272 字节，SHA-256 与本机一致；`lastUpdateTime=2026-12-09 11:03:16`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装后未启动应用、未操作界面；直接说话视频的开头完整性、爆音和起播观感由用户验收，不记为真机功能通过。改动未提交、未推送、未发布。

## 2026-12-09 11:15 撤回初始同步改动，点播改用流静音预热

- 用户反馈 r4 效果不佳，并询问 `initial-audio-sync=no` 是否影响蓝牙补偿。mpv 的蓝牙补偿仍由 `audio-delay` 下发，关闭初始同步不会改变补偿数值；但它会取消起播时音视频起点的主动对齐，和负 `audio-delay` 叠加时可能让首段音频更早进入输出，因此已撤回该开关。
- OpenSL ES/AAudio 的软件缓冲恢复为原有 20/50 ms，避免把固定缓冲增大误当成起播修复。点播改用 mpv 的 `audio-stream-silence=yes` 先以静音打开音频设备，并用 `audio-wait-open=0.10` 等待链路就绪后再送真实音频；不做音量置 0、计时恢复或坡起，蓝牙 `audio-delay` 补偿保持不变。直播不启用这组预热选项。
- 验证：定向 analyze No issues；音频选项、直播启动和首帧遮罩定向 17/17；Flutter 3.47.9 全量 387/387；29 个原生插件和定制 `libmpv` 校验通过。
- 候选 `dist/integration/vod-audio-startup-r5-20261209/PiliExo_android26.12.7.1_candidate_vod-audio-startup-r5_arm64.apk` 为 32,986,902 字节，SHA-256 `0ead9b89ab009f3b90b7265019aaaf334d00c0924004e69cfb63e0eba1f868f6`；AOT 提交 `5ef75b4ce408b4fbcc6d382643eb76408b4ab2a5`，版本 `26.12.7 / 55`。
- 静态验收：`verify_release_apk.py`、V2 正式证书、`zipalign -c -P 16 4`、单 arm64、APK 内定制 `libmpv.so` 哈希和“无 `assets/media/`”均通过。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` 32,986,902 字节，SHA-256 与本机一致；`lastUpdateTime=2026-12-09 11:15:33`，`firstInstallTime=2026-09-02 15:19:05` 保持。用户已确认 r5 起播候选可用，点播开头完整性和爆音按用户验收通过记录；蓝牙延迟补偿数值及 `audio-delay` 更新路径未改，蓝牙听感未单独复测。改动未提交、未推送、未发布。

## 2026-12-09 12:13 正式发布 v26.12.9.1

- 用户确认 r5 起播候选可用并授权发布。正式版本为 `v26.12.9.1`，应用 `26.12.9+1`，Android `versionCode=56`；发布源码 `8d8e64c37e9cc59780afc1b1bf7caf6f0dce7fe2`，annotated tag object `25b00e24a8a3bf502d578db475ff593a54720961`，标签未移动。
- 发布说明覆盖直播画质优先线路、协议/编码选择、HLS-fMP4、最快 CDN 探测、当前房间线路、点播/直播起播色块与闪烁、点播音频预热和蓝牙补偿实时滑块。
- 验证：Flutter 3.47.9 全量 387/387；作用域 analyze 0 error、0 warning（65 条既有 info）；工具链、README、29 个原生插件和定制 `libmpv` 通过。双 ABI 原证书 V2、16 KB 对齐、版本/ABI/AOT 提交门禁通过。
- 正式资产：arm64 32,987,052 字节，SHA-256 `42c99e3c017c70a6a7e503dc6068eea212c1516afba705fe218b2044e083790f`；armeabi-v7a 33,050,170 字节，SHA-256 `48412bcb821bdcc914b68e537c35b18b54190841ffa13684bc9bc661b3e62b7d`；`SHA256SUMS.txt` 212 字节，SHA-256 `a57084ae0ece62b612f8135be2c4faf0164552e023aeec667948f96f520427c8`。
- 最终 arm64 已覆盖安装 MEP-AN00，设备端大小和 SHA-256 与本机一致，`lastUpdateTime=2026-12-09 12:09:09`，`firstInstallTime=2026-09-02 15:19:05` 保持。强制冷启动 `Status ok / COLD / TotalTime 356 ms`，UI dump 49 个节点，检查范围无 FATAL、Unhandled 或 MissingPlugin。
- GitHub Release <https://github.com/maxzrb/PiliExo/releases/tag/v26.12.9.1> 已公开、非草稿/非预发布且为 Latest，三资产 `state=uploaded`，digest/长度与本地一致。ModelScope `AerithDream/PiliExo/releases/v26.12.9.1/` 三文件 committed、0 failed，完整下载回读长度和 SHA-256 一致。全程本机原证书构建，未使用 GitHub Actions。

## 2026-12-10 09:35 播放器洞察码率统计改为声明值优先

- 用户报告 Android 当前播放实例的视频码率应为 10000 kbps 以上，洞察却显示视频 300 kbps、音频 3 kbps。用户确认现场为 Media3 路线，说明 `Format.bitrate` 不可作为在线 DASH 的可靠展示值。
- 代码复核确认两条覆盖路径：Media3 `inputFormat` 用 `Format.bitrate` 覆盖 `PlaybackTelemetry`，HDR `loading` 又未预先写入音频声明码率；mpv 普通路线也优先读取 `demux-bitrate`，同样可能被 B 站 fMP4 容器估算带偏。
- 新增 `MediaBitrate.preferDeclared`。在线源存在 `dataSource.videoBitrate` / `audioBitrate` 时优先展示服务端 DASH `bandWidth`；只有声明值缺失或无效时才使用 Media3 `Format.bitrate`、mpv `demux-bitrate`。HDR 表示回退会更新为该 Representation 的声明值，音频原地切轨也会同步新的声明码率。
- 验证：`media_bitrate_test.dart` 增加 30 Mbps / 300 kbps 与 192 kbps / 3 kbps 对照；定向 18/18、`test/plugin/pl_player` 全目录 165/165 通过。作用域 analyze 0 error、0 warning，9 条 info 均在未改动的既有文件。`git diff --check` 通过。
- ADB 日志已取到：进程 `14001` 存活且有 AudioTrack 播放活动，但当前 Release 没有输出 `inputFormat` / `Format.bitrate` 字段，现有 logcat 无法还原旧值；设备连接多次中断。未构建或覆盖安装候选，真机显示值、音频切轨和 HDR 回退验收均未完成。
- 工作区修改 `controller.dart`、`media_bitrate.dart`、`media_bitrate_test.dart`，另保留用户未跟踪的 `assets/media/`。未提交、未推送、未发布；下一步是在相同时长/相同画质视频上构建 arm64 候选，核对首页洞察与 B 站 playurl `bandWidth` 一致。

## 2026-12-10 10:35 HDR 原生路线码率兜底改为清单声明值优先

- 用户澄清截图来自旧版本，且尚未安装修复包；截图后端明确是 `mpv 原生 HDR`，因此根因不能只按 Media3 解释。旧代码在 mpv 分支先取 `videoTrack.bitrate` / `audioTrack.bitrate`，HDR 数据源已经携带的 `bandWidth` 只在两者为空时兜底；截图中的 393/3 kbps 正是解复用估算，媒体消耗带宽 396 kbps 也来自同一回退和。
- `controller.dart` 的 HDR/mpv 路线现统一调用 `MediaBitrate.preferDeclared(dataSource.videoBitrate, videoTrack.bitrate)` 与对应音频逻辑，`_currentMediaBitrate` 也先使用声明值再考虑轨道估算。Media3 `inputFormat` / `Format.bitrate` 不再覆盖已有声明码率，HDR Representation 回退与音频原地切轨继续更新新的声明值；冗余的末级回退已清理。
- `media_bitrate_test.dart` 新增 HDR 截图对应回归：解复用器误报 393/3 kbps 时仍采用声明码率，媒体总带宽为 13.992 Mbps；同时覆盖表示回退选择更低声明值的情况。
- 验证：Flutter 3.47.9 播放器目录 166/166、作用域 analyze 0 error / 0 warning（9 条既有 info）、`git diff --check` 通过。全量 analyze 仍会被 `tmp/` 中的历史源码副本污染，共 3296 条 tmp 错误，不作为本次结果；`tmp/pilinara-ref` 等未改内容不在本次范围内。
- 在线 Gradle 构建在后段卡于 HTTPS 依赖下载（SSL 读取无响应），已中止；因本次只有 Dart 变化，沿用正式 `v26.12.9.1` arm64 包作底包，替换本次 stripped AOT 并以原正式证书 V2 重签。候选 `dist/integration/bitrate-hdr-fallback-20261210/PiliExo_android_v26.12.9_candidate_bitrate-hdr_arm64.apk` 为 32,719,867 字节，SHA-256 `061627f777b707fe1342f8e7827f8fce83dc0bff835b3958420b1efb1a0e5da3`；AOT SHA-256 `0f8b2bef3cf85d05f1e7c48c0fd491deb59c82800657e0e9d42e5ba6a6e106ed`，AOT 提交 `ee7e5675398dfc90b5d312900c2f0550ce092a19`，版本 `26.12.9 / 56`。
- 静态验收：`verify_release_apk.py` 通过；`aapt2` 为 `com.maxzrb.piliexo / 56 / 26.12.9 / arm64-v8a`；V2 正式证书 SHA-256 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`；`zipalign -c -P 16 4` 通过；以正式包为底包，除 AOT 与签名外 680 个条目逐字节一致。
- MEP-AN00 覆盖安装成功，设备端 `base.apk` SHA-256 与本机一致，`lastUpdateTime=2026-12-10 10:34:01`，`firstInstallTime=2026-09-02 15:19:05` 保持。安装期间 ADB 多次断开，完成后设备转 Doze，未启动应用、未操作界面；真机 HDR 显示值、Media3 表示回退和音频切轨尚未验收。
- 你随后在 MEP-AN00 确认洞察码率正常；但同一包上 Media3 HDR 路线无法播放、始终回退兼容路线。码率改动只更新遥测，不触碰播放链路；该问题另行定位为 11-27.1 起的音频链接管回归。改动未提交、未推送、未发布。

## 2026-12-10 12:49 Media3 HDR 音频链接管回归修复

- 你在安装 10:34 的码率候选后确认洞察正常，但 Media3 HDR 无法播放并始终回退兼容路线。该包 AOT 提交与工作区一致，不是装错包；码率改动只影响遥测，不触碰播放链路。
- 时间线对照：`v26.11.26.2` 是最后一次真机确认 Media3 HDR 可用的版本；`v26.11.27.1` 新增 `AppVolumeAudioProcessor`，并在 `BluetoothLatencyRenderersFactory.buildAudioSink` 中无条件 `setAudioProcessors(...)`。即使“应用内音量”关闭，HDR 的 PCM 音频链也由自定义 sink 接管。`HEAD` 仍保留该差异，和故障包一致。
- 修复：`enableAppVolume` 关闭时 `volumeBoost` 为空，音频 sink 直接调用 `super.buildAudioSink`；`enableVideoDelay` 关闭时视频渲染器直接使用 `DefaultRenderersFactory` 默认实现。只有对应开关真正开启时才创建处理器或延迟渲染器。
- `HdrMedia3Plugin.createSession` 接收两个配置，配置变化时释放并重建原生会话；`HdrMedia3Controller.initialize` 不再在重复 `load()` 时回退默认配置；`media3HdrActive` 延后到原生会话成功后，避免平台视图抢跑。`setHdrWindowMode` 的失败捕获扩大到 `Throwable`，窗口色彩模式异常不再中断 HDR 建源。
- 回退没有被关闭：Media3 的真实解码/容器/网络终止错误仍切换到 mpv。`HdrFallbackDiagnostic` 会保留原始错误码，隐藏完整签名 URL，限制长度；回退完成后把失败原因写回兼容路线的洞察和 fallback 历史。因此“回退”是保底，不是掩盖；若仍回退，请复制洞察里的错误码继续定位。
- 验证：`flutter test --no-pub test/plugin/pl_player test/pages/sponsor_block_playback_test.dart` 171/171；`dart format --set-exit-if-changed` 0 changed；`git diff --check` 通过；作用域 analyze 0 error / 0 warning（9 条既有 info）。Flutter 3.47.9 标准全量 Release arm64 构建成功，`verify_release_apk.py` 通过，AOT 源码提交 `ee7e5675398dfc90b5d312900c2f0550ce092a19`，V2 正式证书 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`，16 KB 对齐通过；DEX 含 `enableAppVolume` / `enableVideoDelay` / `hdrWindowMode`。
- 候选：`dist/integration/media3-hdr-renderer-fix-20261210/PiliExo_android_v26.12.9_candidate_media3-renderer-fix_arm64.apk`，32,996,037 字节，SHA-256 `dc7706d7a304009d9c1bcf111bdb6fca996cb68ea398f46f96c5caa1cc5b48d7`。该候选已在设备上安装；用户确认默认 Media3 HDR 恢复播放，但开启应用内音量后立即失败回退。默认路径修复有效，剩余问题已另行定位为自定义 PCM 处理链并移除，见 14:26 条目。该候选未提交、未推送、未发布。

## 2026-12-10 14:26 Media3 HDR 应用内音量移除自定义 PCM 链

- 真机结果：默认设置下 Media3 HDR 可正常播放；切换到应用内音量后立刻失败并回退兼容路线。应用内音量开关本身只改变 `setVolume` 调用，因此故障点确定为 Media3 音频 sink 中的 `AppVolumeAudioProcessor`，而不是视频渲染、网络或 HDR surface。
- 修复：删除 `AppVolumeAudioProcessor` 及其 JUnit 测试；`BluetoothLatencyRenderersFactory` 不再覆盖 `buildAudioSink`，只保留可选视频帧延迟。0–100% 应用内音量改由 `player.volume` 直接控制，不再改变 PCM 链。
- 超过 100% 的增强改走 `android.media.audiofx.LoudnessEnhancer`，绑定到 HDR 会话自己生成的 audio session ID；目标增益按 mpv 三次方曲线换算，200% 为 1806 mB（约 +18 dB）。构造、设置或启用异常只记录日志并关闭增强，不改变 `player.volume`，因此不会再把播放打回兼容路线。`MODIFY_AUDIO_SETTINGS` 已加入 manifest。
- 验证：`flutter test --no-pub test/plugin/pl_player test/pages/sponsor_block_playback_test.dart` 171/171；`dart format --set-exit-if-changed` 0 changed；`git diff --check` 通过；作用域 analyze 0 error / 0 warning（9 条既有 info）。Android `testDebugUnitTest` 因本机未缓存 debug Flutter embedding 且离线模式无法解析依赖而中止，`testReleaseUnitTest` 任务在项目中不存在；新增的纯函数增益换算测试因此未实际执行，作为未验证项记录。
- 构建：Flutter 3.47.9 标准全量 Release arm64 构建 177.3 秒成功。候选 `dist/integration/media3-hdr-app-volume-fix-20261210/PiliExo_android_v26.12.9_candidate_media3-app-volume-fix_arm64.apk`，32,996,303 字节，SHA-256 `a1d7842e36029722944e990acafc67e0db85427739c31f3cb9b6d2abad04b891`；AOT 源码提交 `ee7e5675398dfc90b5d312900c2f0550ce092a19`，V2 正式证书 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`，16 KB 对齐通过；DEX 含 `LoudnessEnhancer`、不再含 `AppVolumeAudioProcessor`，manifest 含 `MODIFY_AUDIO_SETTINGS`。
- 设备安装：14:33 重新连接后执行 `adb install -r`，输出 `Success`，覆盖安装完成；日志 `tmp/media3-hdr-app-volume-install-20261210/install-retry-2.log`。按用户限制未启动应用、未抓日志、未做设备端哈希或其它 ADB 检查。应用内音量 0–100% 和 200% 增强是否都正常仍待用户核验；未核验前不写成“已修复”。工作区未提交、未推送、未发布。

## 2026-12-10 14:52 Media3/mpv 响度对齐与 mpv 200% 运行时增益

- 真机反馈：默认 Media3 HDR 已能播放；但 Media3 音频输出为 AudioTrack，mpv 为 OpenSL ES/AAudio，这是两条播放器后端本身的设计差异。更实际的问题是同一音量位置 mpv 更轻，以及 mpv 在 100% 以上拖动时会短暂重载。
- 响度：mpv 的 `volume` 是三次方曲线，Media3 之前用线性 `player.volume`；同一 50% 位置，mpv 约 -18 dB，Media3 约 -6 dB。现在 Media3 的 0–100% 使用 `level^3`，超过 100% 继续把三次方增益交给 `LoudnessEnhancer`；两路到 100% 都是 0 dB，到 200% 都是约 +18 dB。
- 重载：旧实现每次 0.5 dB 变化都 `setProperty('af', ...)` 重建滤镜链。FFmpeg 9.1 的 `alimiter.level_in` 标记为运行时参数，现改为 `@piliexoVol:alimiter=...` 安装一次，后续用 `af-command piliexoVol level_in <gain>` 动态更新。首次进入或退出 100% 以上时仍可能安装/移除一次链，拖动区间内不再重建。
- 音量均衡：mpv 的“音量均衡”默认可能使用 dynaudnorm（峰值目标 0.5，约 -6 dB），Media3 HDR 不做这层处理；设置页标题下已注明“仅 mpv 路线应用；Media3 HDR 不使用此均衡”。若两路在 100% 仍有差异，先关闭音量均衡再做对照。
- 验证：171/171 Dart 测试、格式与 diff-check、作用域 analyze 0 error / 0 warning（9 条既有 info）通过。全量 Release 构建 178.4 秒成功；候选 `dist/integration/media3-hdr-loudness-fix-20261210/PiliExo_android_v26.12.9_candidate_media3-loudness-fix_arm64.apk`，32,996,734 字节，SHA-256 `b3ffd40c4d875cbf68e26c547613dc8f5157ecfbd641f9938440dc43f84ebee0`；AOT 含 `af-command`、`piliexoVol`、`level_in`，正式证书与 16 KB 对齐通过。
- 14:53 覆盖安装输出 `Success`；按用户限制未启动、未抓日志、未做其它 ADB 检查。三次方响度对齐和 mpv 运行时增益仍需真机听感/拖动核验；未核验前不写成“已修复”。工作区未提交、未推送、未发布。

## 2026-12-10 15:19 直播竖屏补直播流切换路线与 AudioTrack 优先默认

- 用户澄清：缺的是直播竖屏三点菜单里的直播流“切换路线”（协议/容器/编码/CDN），不是音频输出后端。横屏 `LiveHeaderControl` 已有该入口，竖屏 `_buildAppBar` 只有粉丝团、复制、分享和浏览器打开。
- 将横屏路线底部弹层抽为公开的 `showLiveStreamRouteDialog(context, controller)`，横屏继续复用；竖屏三点菜单在直播数据已加载后新增“切换路线”，选择后与横屏一样保存本次会话覆盖并重载当前直播 URL。
- 仅按用户确认调整 `AudioOutput.defaultValue` 为 `audiotrack,aaudio,opensles`，未改 `hdrPlaybackRoute`，HDR 默认仍为 `mpv-native`。该默认只影响新安装或尚未保存 `audioOutput` 的用户；已有设备持久化顺序保持不变，可在设置页手动重排。
- 验证：直播启动、默认设置、蓝牙延迟与播放器目录 184/184；`dart format` 与 `git diff --check` 通过；作用域 `flutter analyze` 无问题。
- 候选 `dist/integration/live-stream-route-default-20261210/PiliExo_android_v26.12.9_candidate_live-route-audiotrack-default_arm64.apk`，32,996,434 字节，SHA-256 `a7595abf6489a55368c91dc023792c0f2b9b777b45b5bcb27b95d9f667793df5`；AOT 提交 `ee7e5675398dfc90b5d312900c2f0550ce092a19`、版本 `26.12.9 / 56`、V2 正式证书和 16 KB 对齐均通过。
- 15:19 执行 `adb install -r` 输出 `Success`。按用户限制未启动应用、未抓日志、未做设备端哈希或其它 ADB 检查；竖屏入口与 AudioTrack 优先的实际观感仍待用户核验，不记为真机功能通过。工作区未提交、未推送、未发布。

## 2026-12-10 16:15 正式发布 v26.12.10.1

- 用户确认 arm64 候选包核验通过后要求发布正式 Release。新版本为 `v26.12.10.1`，应用 `26.12.10+1`、Android `versionCode=57`；发布源码 `eb2b83a0786cf7c28ccacd1808797a94cf627cd6`，annotated tag object `0b4550a27618cd8e46873768aae3f8de4ab1d08d`。旧标签 `v26.12.9.1` 未移动。
- 本版汇总播放器洞察声明码率优先、Media3 HDR 自定义 PCM 链移除、Media3/mpv 三次方响度对齐、mpv 200% 运行时增益、HDR 回退诊断保留错误码、直播竖屏“切换路线”和 AudioTrack 优先默认顺序。已有设备保存的 `audioOutput` 顺序不变，HDR 默认仍为 `mpv-native`。
- 发布前验证：Flutter 全量 391/391；`lib test` 作用域 analyze 0 error / 0 warning（65 条既有 info）；格式与 `git diff --check` 通过；README、29 个原生插件和定制 libmpv 门禁通过。Android 单测 24 项中新增 `AppVolumeBoostTest` 3/3 通过，既有 `AmbientFrameEncodingTest` 因本地单测环境未 mock `org.json.JSONArray` 失败，与本次改动无关。
- 本机双 ABI Release 构建 132.4 秒成功。arm64 32,996,565 字节，SHA-256 `b09de31ebd091d1ab64a2a79334b2af8cfa005b1fd9f47fb2cd46cc385581b8a`；armeabi-v7a 33,050,509 字节，SHA-256 `b76521d2814c6a605b338da7a70c5593002186cad0065dc3a2396213f796921f`。`verify_release_apk.py`、V2 正式证书 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`、16 KB 对齐和 AOT 提交检查均通过。
- GitHub Release <https://github.com/maxzrb/PiliExo/releases/tag/v26.12.10.1> 已公开、非草稿/非预发布并设为 Latest；三个资产均为 `uploaded`，arm64 API digest 与本地 SHA-256 一致。ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.12.10.1/`，3/3 提交、0 failed；三个固定 URL HEAD 均 200，Content-Length 与 `X-Linked-ETag` 和本地长度及哈希一致。
- 最终 arm64 正式包两次覆盖安装均因设备离线返回 `device not found` / `no devices`，未启动、未抓日志、未做其它 ADB 检查。功能结论沿用用户已通过的对应候选包；最终正式包的安装和冷启动不记为真机通过。全程本机构建与签名，未使用 GitHub Actions。工作区仅保留用户未跟踪的 `$null` 和 `assets/media/`。

## 2026-12-12 19:25 正式发布 v26.12.12.1

- 用户在本轮长按倍速与 PiliNara 批次候选包上确认“非常完美”，随后要求按发布流程发布正式 Release。新版本为 `v26.12.12.1`，应用 `26.12.12+1`、Android `versionCode=58`；发布源码 `b801439bf809042691becdc2fb01e1f85676b495`，annotated tag object `40660f59b24521e6df758a85ae9f554c47ca26fc`。旧标签全部保持不动。
- 本版包含长按倍速进入与退出优化、AudioTrack 排队缩短、音画同步与松手锁定回归修复，并吸收 PiliNara 第一批和第二批中的续播、分 P 与账号切换保护、弹幕过滤、评论昵称过滤、离线高能进度条、直播切点播状态清理、SpeakerBlock 跳转保护及界面修复。长按上滑锁定倍速开关未新增，既有播放器倍速策略未改。
- 发布前验证：Flutter 全量 406/406 通过；`flutter analyze --no-pub --no-fatal-infos lib test tool` 为 0 error / 0 warning，65 条既有 info；README、Flutter 3.47.9 工具链、29 个 Android 插件和定制 libmpv 门禁通过；`git diff --check` 通过。Native AudioTrack 策略 6/6、长按固定样本 1/1 通过。
- 本机双 ABI Release 构建 165.1 秒成功，`verify_release_apk.py` 确认 AOT 源码提交 `b801439bf809042691becdc2fb01e1f85676b495`、版本 `26.12.12` 和 `GeneratedPluginRegistrant` 正确。arm64 `33,007,633` bytes / `c4a6329771646c571fcc1e95ddb1456306aa285cfe10feb8f822817f17d3f143`；armeabi-v7a `33,072,775` bytes / `ce6b112f72af8a8bb33a4a9e6fa934cf0bc58f2892cbc1b124ffbcc4737e7d97`。V2 正式证书 `b96dcddf19e446c391c25002ac1d3098fbfad0248ebe6f7a2384b4f67dbb8f51`、16 KB ZIP 对齐、ABI 和定制 mpv 逐字节校验均通过。`SHA256SUMS.txt` 为 218 bytes，SHA-256 `70cd2a434da11c4819532be71ff23a6275370f2d9d4a9580b148f5c012121470`。
- 正式 arm64 已覆盖安装 MEP-AN00，`lastUpdateTime=2026-12-12 19:07:20`，设备端 `base.apk` 回读 33,007,633 bytes，SHA-256 与本地完全一致；包版本为 `58 / 26.12.12`，进程存活、MainActivity 正常。用户明确回复“已核验，继续”，作为本轮最终功能验收确认。自动截图阶段手机回到安全锁屏，因此未将锁屏截图当作可见首页证据。
- GitHub Release <https://github.com/maxzrb/PiliExo/releases/tag/v26.12.12.1> 已公开、非 draft、非 prerelease，名称与目标标签均为 `v26.12.12.1`，并设为 Latest。三资产均为 `uploaded`，arm64/v7a/校验清单 digest 分别为 `c4a63297…d3f143`、`ce6b112f…7e7d97`、`70cd2a43…121470`，长度与本地一致。
- ModelScope `AerithDream/PiliExo` 已同步至 `releases/v26.12.12.1/`，上传 3/3、0 failed、0 deleted。两个 APK 固定 URL HEAD 均 HTTP 200，`Content-Length` 与 `X-Linked-ETag` 和本地长度及 SHA-256 一致；`SHA256SUMS.txt` 公开回读 218 bytes、HTTP 200，内容 SHA-256 与本地一致。
- 全程使用本机 Flutter、Gradle 和原正式证书构建签名，未使用 GitHub Actions，远端确认 `enabled=false`。发布产物位于 `dist/release/v26.12.12.1/`，构建与设备证据位于 `tmp/release-v26.12.12.1/`。工作区仅保留任务前已有的未跟踪目录 `assets/media/`。

## 2026-12-24 基线对齐 v26.12.20.1 与 CDN PCDN 端口修复

- 基线：`v26.12.20.1` 的 annotated tag 目标为 `48fba727deda73f4c73096c74b75e7448c780e9a`。本地 `main` 与 `origin/main` 已从 `737bd809e` 快进到该提交，旧标签未移动；随后在 1220 源码上提交 CDN 修复 `44cea12f0e0da14b63e049f1cc092e8069e2d04a` 并推送。1220 已包含 PiliPlus 到 `72422c23d`、PiliNara 到 `7d55638964` 的主体同步，本轮新增 `docs/上游同步台账.md` 与 `docs/上游同步审查-2026-12-24.md` 固化轮次边界。
- CDN 根因：接口返回的音频 PCDN 中转 URL 自带 `:8082` 或 `:4483`；旧逻辑把 host 换成普通云镜像时保留中转端口，拼出 `upos-sz-mirrorali.bilivideo.com:4483` 等不可达地址，表现为一直缓冲。使用备用 URL 或禁用音频 CDN 时还会把原始签名中转 host 误改写为普通镜像。
- 修复：`lib/utils/video_utils.dart` 新增镜像 host 判定与 `_withMirrorHost`，普通镜像改写统一回到 `https` 默认端口 443；PCDN/relay 分支改名并区分备份模式，备用 URL 与禁用音频 CDN 时保留接口原始签名 relay，只修复本身带非默认端口的镜像 host。阿里云、腾讯云、华为云等已配置镜像均套用同一规则，`getCdnUrls` 不再产生残留中转端口的镜像地址。
- 验证：CDN 定向 `test/utils/cdn_url_test.dart` 18/18；`test/utils` 169/169；Flutter 全量 `452/452` 通过；改动文件 analyze No issues；`flutter analyze --no-pub --no-fatal-infos lib test tool` 为 0 error / 0 warning（94 条既有 info）；`verify_flutter.ps1`、`verify_readme.ps1`、`verify_android_plugins.ps1` 均通过。重新获取两个用户视频的 WBI playurl 后，按当前代码生成 3 个云厂商 × 2 个视频 × 音视频共 12 条候选，无 4483/8082 残留端口；两个阿里云音频首片均 HTTP 206（各 1024 字节）。
- 工具链：使用新解压并校验的 Flutter `3.50.3`（Dart `3.14.3`）、JDK `21.0.13.1+2`；26 个 framework Android 补丁与 `material_ui 1.14.0` 的 9 个补丁已应用，锁文件保持 1220 原始版本。`media_kit` 三份预编译 JAR 经镜像下载并逐份匹配插件声明 SHA-256 后复用，Gradle 根工程剔除输出副本中的 stock `libmpv.so`，定制 HDR 核心检查通过。
- 候选（复用当前正式版本号，按发布流程不提前占用新版本）：源码提交 `44cea12f0`，应用 `26.12.20+1`、Android `versionCode=59`。产物位于 `dist/integration/cdn-pcdn-port-20261224/`：arm64 `33,193,961` bytes / SHA-256 `2560e2910599cab064726ba4af7a4e4f573c7a22c6d07f0d94c4ee5b0096fcd0`；armeabi-v7a `33,280,354` bytes / SHA-256 `c28be040542bad067c34cc2a9c5703f8cfe3a4ef9d747792a0adacf38c44eac7`；`SHA256SUMS.txt` 为 `262` bytes。`verify_release_apk.py` 通过 AOT 提交、版本、定制 `libmpv` 和插件注册检查；`apksigner` 确认原正式 V2 证书 `b96dcddf…`；`zipalign -c -P 16 4` 通过；`aapt2` 确认包名 `com.maxzrb.piliexo`、版本 `26.12.20 / 59` 和单 ABI。
- 本轮未创建新 tag、未创建或上传正式 Release，也未声称完成真机安装/冷启动验收；候选待用户用两条问题视频及阿里云/腾讯云/华为云选项实测。正式发布时再按当天日期和既有全局 `versionCode + 1` 更新版本文件并在新发布提交上重建，不能直接复用候选作为正式资产。

### 2026-12-24 23:19 - Codex

- [DONE] 发布 v26.12.24.1。以 `3b4d692ce6` 为基线，补齐字幕文档标记和原生 PQ 暗部修复。正式提交 `6270e087418cd6cf5d17ca9c6d5e653564ff092b`，附注标签对象 `a9cdcfa475a6c3c0c31c25284148ac43c6036327`。主分支快进，标签固定在 AOT 源码，旧标签未移动。本次没有新增上游同步。
- 本机 Flutter 3.50.3、Gradle 9.5、正式 V2 签名。Flutter 469、Android 24、Python 工具 21、原生策略 7 项全部通过。独立源码副本分析 0 错误、0 警告、167 条提示。29 个原生插件及打包后注册器、AOT、定制 mpv、FFmpeg、R8、16 KB 对齐均通过。
- 双 ABI 未修版重建与原库逐字节相同。原 0.001 nit 样例被抬至约 0.005 nit。修复后同组 PQ 最大误差 0.000606147，HLG 0.000024，原容差 0.001955034。EGL 元数据、P5 样例解码、动态与静态元数据样例、布局、迟帧策略和分轨回跳通过。静态解析研究补丁只用于固定样例。
- MEP-AN00 上 ARM64 从 59 覆盖到 60，回读哈希一致，首次安装时间保留。冷启动两次可用，推荐、动态、直播、4K HEVC 播放与暂停恢复、预测返回停住续拖、取消和完成通过。通知遮挡的首次采样已重试。熄屏恢复 60000 ms。未实机运行 ARMv7，未逐项核验所有 HDR 片源、音轨及画中画组合。更新入口以既有测试、公开 Latest 和两下载源核验，未在旧版手机端再走一次在线更新。
- [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.24.1) 及 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.24.1) 各三份文件与本地 `dist/release/v26.12.24.1/` 一致。双 APK 的 GitHub digest、镜像长度及 X-Linked-ETag 均相符，镜像校验清单下载比对通过。默认分支 README 与本地一致。
- `PiliExo_android_v26.12.24.1_arm64-v8a.apk`（33,133,671 字节）的 SHA-256 为 `9ff5ee2ebad88e1cde464492ded02e3248e9dbdbadd73c8763f057ca37a51132`。
- `PiliExo_android_v26.12.24.1_armeabi-v7a.apk`（33,223,805 字节）的 SHA-256 为 `0100c09a0c23bf86223363548ff44995fd069f9fb8374c756a09085a5cdb86e4`。
- `SHA256SUMS.txt`（218 字节）的 SHA-256 为 `72aecc5d836d084a7c08ece585bda2109cc1c300d9d0d15bb1ae9d8178640671`。

### 2026-12-24 23:36 - Codex

- 用户报告开启代理时检查更新和日志一起失败。本机使用应用 User-Agent 访问两个 API 均返回 200，手机出口未确认。旧实现把无配额证据的 403 也当作限流，固定响应测试先失败，修复后通过。
- 本地源码 `92862ff51a`。构建时将同版本说明编码后注入，离线显示。Android 接口异常时读取 Latest 附件的 SHA256SUMS.txt，要求双架构、同一标签并保留 SHA-256 校验。所有 GitHub 域名均不可用时仍无法查询最新版本。
- 使用实际 `pili_release.json` 的 Flutter 全量测试 480/480 通过，含 33 项更新相关测试，五个变更 Dart 文件分析无问题。未修改已发布资产或手机。

### 2026-12-25 13:08 - Codex

- 本地候选 `f7c7d72dd4`（`fix/offline-video-entry-261225`）修复离线视频首次黑屏和快速切集，进入“查看缓存”时走播放页暂停逻辑，缓存面板支持下载进度、网速、暂停、继续与重试。包含上轮更新检查修复。Flutter 全量 499/499，两架构同签名本地包已核验。无线调试未连接，未安装、未真机验收、未发布。正式版仍为 `v26.12.24.1`。
- 离线播放修复 `d43e1c8`。首次进入时旧目录参数缺失，单文件和分轨都在创建 FileSource 前抛出空值类型异常。改从当前条目读取目录，切集时合并对旧初始化的重复请求，忽略过期回调。
- 缓存管理修复 `7b69627`。从弹窗直接推入页面时 RouteObserver 漏掉覆盖事件，现先退出弹窗再打开 /download。自动化验证拖到 40% 后取消不恢复，确认返回才收到一次回调。下载速度按音视频新增字节计量，断点计入进度，队列跳过显式暂停项。修复续传响应错位、416 错误正文写进缓存和网络失败丢失断点。360 逻辑像素宽的用例发现选项溢出，按组换行后通过。
- 交付源码 `f7c7d72dd48efa9ba4c5a18c7d2ffbe2e01f3493`，版本沿用 26.12.24+1 / versionCode 60。共新增 19 项 FATE 用例，使用本次构建参数的全量 Flutter 测试 499/499，11 个改动 Dart 文件静态分析及格式通过。旧测试临时目录被同步客户端占用，换独立临时目录后全量通过。证据见本工作树 `tmp/offline-check/full2.log`、`analyze-final.log`、`apk-verified.json`。
- 本地构建两架构 AOT 和资源，使用已校验的正式版 Android 基包，除签名外只替换 libapp.so 与 MaterialIcons-Regular.otf。59 个 Flutter 资源与本次产物逐字节一致。29 个插件注册、AOT 提交、ABI、必要原生库、16 KB 对齐和原证书 V2 签名通过。签名包在本工作树 `tmp/offline-check/candidate/`，没有改动正式版产物或标签。
- 尚待真机核验已有离线条目首帧和声音、HDR 下进入缓存页后的实际停播、返回取消和完成时的流畅度、实际网络下载和续传。测试未访问用户视频内容，未清除缓存。
- `PiliExo-local-f7c7d72dd4-arm64.apk`（34,350,183 字节）的 SHA-256 为 `a013a183de87b950ea73a3706d2904d005615cdfcfab22381d48f9cae5cd681e`。
- `PiliExo-local-f7c7d72dd4-armv7.apk`（34,079,869 字节）的 SHA-256 为 `c4cea682b4b8f8e5ac96c62248992a9a845b0516d711d9d08020f1917710d2fa`。

### 2026-12-25 13:26 - Codex

- `v26.12.25.1` 已正式发布。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.1) 已设为 Latest，[ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.1) 已同步。版本 `26.12.25+1`，Android `versionCode=61`，标签和双架构 AOT 对应 `9f43310e0ff9da12324dc603f78d3cdec0cb1fff`。用户已核验 ARM64 候选 `f7c7d72dd4`，按用户要求跳过正式包再次安装和设备验收。Flutter 499/499 通过，两个渠道各三份文件的校验均通过。
- 本次发布包括离线视频首次加载和切集、缓存面板任务管理、分轨网速与断点续传、进入缓存页暂停播放、离线查看版本说明及 Android 检查更新备用路径。后续测试沿用 `26.12.25+1` 和 61。
- 设备覆盖安装的是此前的候选包，设备端 SHA-256 与候选一致，首次安装时间保留。用户完成核验后授权正式发布。正式版仅更改版本信息、README、日志和记录，与候选版的应用源代码、依赖和资源一致。两种架构各自与候选包逐文件比对，仅 AndroidManifest.xml 和 libapp.so 内容变化。未实测正式包在设备上的冷启动、升级或 HDR 预测性返回帧时间。
- Flutter 3.50.3 本机离线构建。29 个插件注册、DEX、R8 音频渲染器、原生库、正式证书 V2 签名和 16 KB 对齐均通过。临时文件被同步客户端占用的两轮测试未计入通过结果。最终使用发布参数的完整回归覆盖 85 个测试文件，499 项通过，无跳过。lib 和 test 静态分析 0 错误、0 警告、94 条提示，提示均在本次改动范围外。
- 两个 APK 在 GitHub 的 digest、ModelScope 的 Content-Length 和 X-Linked-ETag 均与本地相符。两边校验清单逐字节一致，公开 Latest、GitHub 安装包入口、备用清单和标签版本说明均返回 200。默认分支 README 已核对。产物保存于 `dist/release/v26.12.25.1/`。Actions 保持禁用，未创建盘符映射。未合并额外上游改动。
- `PiliExo_android_v26.12.25.1_arm64-v8a.apk`（33,137,767 字节）的 SHA-256 为 `e0071e71871cd31080e7453f0ca68cc6d22ffaa590cc1aa0e8f36b21540986c0`。
- `PiliExo_android_v26.12.25.1_armeabi-v7a.apk`（33,227,901 字节）的 SHA-256 为 `75762e3099861cae114c4300c012e74eefc985f06628a68d5d7730481188906a`。
- `SHA256SUMS.txt`（218 字节）的 SHA-256 为 `01b15b84df5d558c539828fce8cbbef3fa4d2eb1a449af0cbeb98624c212025d`。

### 2026-12-25 14:05 - Codex
- 图标候选 `a1f8576caf`（分支 `feat/christmas-icon-261225`）只含原生和圣诞特别版。Android 的两个桌面别名始终指向 MainActivity，保留快捷方式。包管理器保存选择，默认圣诞。系统亮色使用 D，暗色使用 B，帽尖均向左。关于页改用当前方案的完整图标。
- 设置 → 外观设置 → 应用图标使用双列瀑布流，每枚图标左亮右暗。页面渲染样例在 `tmp/christmas-icon/page.png`，使用示例动态色和圆角蒙版。后续 `713dc39` 只调整测试 const。
- Flutter 3.50.3 使用候选参数完整通过 86 个文件、501 项测试，无跳过。3 次临时文件占用中断不计通过。改动涉及的 6 个 Dart 文件分析无问题。Android 26 项通过，Robolectric 4.14 使用 API 35 测试合并清单、唯一入口、系统资源及读取图标。
- 本地签名包 `tmp/christmas-icon/dist/PiliExo-local-a1f8576caf-{arm64,armv7}.apk`，SHA-256 见同目录 SHA256SUMS.txt。两包均验证插件、AOT、原生库、R8、16 KB 对齐、V2 签名、亮暗图层和原生单色图标。版本 26.12.25+1 / 61 未变。未安装、未真机验收、未推送或发布，正式版仍为 v26.12.25.1。

### 2026-12-25 14:25 - Codex
- 无线 ADB 此前已将 `a1f8576caf` 同签名覆盖到用户手机，设备 APK 哈希和首次安装时间已核对，系统只解析到圣诞入口。未代用户核验界面。用户反馈关于页方块底不协调，并提出全部动态同步替换。
- `98d82404bb` 将关于页改成圆形，`6a4329c72d` 将全部动态和关于页接到同一圆形组件。分别保持 38 和 120 逻辑像素，按系统亮暗取图。成功切换时通知已挂载的两个入口，保留原生读取失败时的回退。
- 图标和动态相关 5 项测试、6 个 Dart 文件静态检查通过。界面渲染样例见 `tmp/christmas-dynamics/round-preview.png`。本轮未重跑全量，先前 Flutter 501 项和 Android 26 项对应 `a1f8576caf`。
- 最新候选签名 APK 和 SHA256SUMS 在 `tmp/christmas-dynamics/dist/`。签名、插件、AOT 提交、原生库及 16 KB 对齐均已核验。两种架构各自与手机使用的候选版本同架构包相比，仅 libapp.so 内容变化。未将后续两个检查点安装到设备，未推送或发布。

### 2026-12-25 14:42 - Codex
- `v26.12.25.2` 圣诞特别版已发布。[GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.2) 已设为 Latest，[ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.2) 已同步。标签和两个架构的 AOT 对应 `2a6e005e362b98a38e3e88ad61b869fbdeb00dd3`，版本 26.12.25+2，Android versionCode 62。用户已核验 ARM64 候选 `6a4329c72d`，按用户要求未再次安装或真机验收正式包。Flutter 501/501 和 Android 26/26 通过。
- 正式版保留已验收的程序、图标和依赖，更新版本信息、README 和日志。两包与同架构候选分别比较，774 个文件中各有 772 个完全相同，清单只变更 versionCode，另有 libapp.so 更新。原生及圣诞入口、亮暗图层、快捷方式和原生单色资源均核对通过。
- Flutter 3.50.3 本机构建，29 个插件注册、正式证书 V2 签名、DEX、R8、原生库及 16 KB 对齐通过。使用发布参数的完整回归覆盖 86 个测试文件，无跳过，临时文件占用中断的三轮不计入结果。静态分析 0 错误、0 警告，94 条既有提示。
- GitHub 三份文件的 digest 与本地一致。ModelScope 两个 APK 的大小与 X-Linked-ETag 一致，校验清单逐字节相同。公开 Latest、两条安装包入口、备用校验清单和标签日志均为 HTTP 200。Actions 保持禁用。产物归档在 `dist/release/v26.12.25.2/`。
- `PiliExo_android_v26.12.25.2_arm64-v8a.apk`（33,175,415 字节）SHA-256 为 `564c8f278eb936be44aa74e6400f29372f57ee85edceee63e24992f0315f0e48`。
- `PiliExo_android_v26.12.25.2_armeabi-v7a.apk`（33,269,645 字节）SHA-256 为 `1ff1c3599c103e3d3175de03feef420dc0f5ced3d37fa8aecf447a4b1bfe9014`。
- `SHA256SUMS.txt`（218 字节）SHA-256 为 `bf0d1c6c2d14ab42a482ae2a78ec8500c143c2e197e583b8546404e25cf7a6c0`。

### 2026-12-25 15:12 - Codex
- `v26.12.25.2` 已在 [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.2) 和 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.2) 同版本覆盖。Git 标签仍指向首批源码 `2a6e005e362b98a38e3e88ad61b869fbdeb00dd3`，现有两个 APK 的 AOT 源码为 `76b2ca743c24fdd6ae8249191b9b049b7d19f2f2`。Android 版本仍为 26.12.25+2，versionCode 62。已安装首批包的用户可手动下载同架构包覆盖。
- 启动页复用桌面图标的亮暗资源，移除重复启动图。Android 12 起切换方案时保存启动主题。旧包已选原生的用户在升级首次启动后同步。Android 11 及以下固定显示圣诞版。GitHub 发布说明和新包离线日志均以圣诞祝福开头，历史标签内的说明保持原文。
- 原包的启动主题图标资源回归失败，修订后 Android 27/27 通过。Flutter 图标、离线说明、版本和更新包选择 35/35 通过。本次 Flutter 全量重跑因测试临时文件占用中断，清理中间文件后定向测试独立完成，前次 501/501 仅为首批包记录，本轮未改 Dart 代码及测试。用户核验过 ARM64 候选 `6a4329c72d`，按要求未对本次修订包重新安装或真机验收。
- 本机构建，29 个 Android 插件、DEX 注册、原生库、AOT 提交和离线说明、V2 原正式签名、16 KB 对齐及 APK 内启动资源引用均通过。GitHub Release 497025064 仍为 Latest，文件名和下载路径不变。ModelScope 数据集修订 `af756b362c089aefff3e234143761509abc82676`。两个渠道的四个公开 APK 地址均已完整下载并核对 SHA-256，两个公开校验清单逐字节一致。GitHub Actions 持续禁用。
- `PiliExo_android_v26.12.25.2_arm64-v8a.apk`（33,133,727 字节）SHA-256 从 `564c8f278eb936be44aa74e6400f29372f57ee85edceee63e24992f0315f0e48` 更新为 `9f0ac15be772632b9d92ad59610f262eaa066e7a123f25e0815bd7e4cfd76534`。
- `PiliExo_android_v26.12.25.2_armeabi-v7a.apk`（33,223,861 字节）SHA-256 从 `1ff1c3599c103e3d3175de03feef420dc0f5ced3d37fa8aecf447a4b1bfe9014` 更新为 `9b84401a0c91b01f632ed612474bd1caa4bae8b1db609623024f3a74693ca91f`。
- `SHA256SUMS.txt`（218 字节）SHA-256 从 `bf0d1c6c2d14ab42a482ae2a78ec8500c143c2e197e583b8546404e25cf7a6c0` 更新为 `92b279275fcd466af52079b7a17583119f15e4edd1817eabbbd6801dd208eda4`。

### 2026-12-25 20:39 - Codex
- `v26.12.25.2` 圆形启动图标修订已覆盖安装到手机，并同步替换 [GitHub Release](https://github.com/maxzrb/PiliExo/releases/tag/v26.12.25.2) 和 [ModelScope](https://modelscope.cn/datasets/AerithDream/PiliExo/tree/master/releases/v26.12.25.2) 的双架构 APK 及校验清单。当前 AOT 源码为 `8cd6264226e9e3f09c54f54b14c5d8dd9d42743f`，标签仍在 `2a6e005e362b98a38e3e88ad61b869fbdeb00dd3`。版本 26.12.25+2，Android versionCode 62。
- 启动页复用原生和圣诞图标前景及亮暗颜色，圆形底层在 108 单位的画布中央绘制直径 72 的圆。Android 12 起随图标方案切换，早期系统使用圣诞版。未改变桌面图标蒙版及启动入口。发布说明和新包离线日志保留首行圣诞祝福，已安装同版本的用户可下载同架构 APK 手动覆盖。
- 旧启动图标在安全圆对角线外采到不透明像素。新增原生图形回归使用相同输入验证切换前后和两种系统亮暗模式的透明角、圆底颜色及前景。Android 27/27、Flutter 图标及发布相关定向回归 35/35 通过。本轮未重跑 Flutter 全量。
- 本机构建，29 个 Android 插件、DEX 注册、原生库、AOT 提交与离线说明、V2 正式签名、16 KB 对齐及包内启动资源通过。ARM64 已同签名覆盖安装，手机 base.apk 的 SHA-256 与发布包一致。按用户安排，实际启动观感和切换效果由用户核验，不将包体检查记作人工验收。
- GitHub Release 497025064 保持 Latest，下载地址不变。ModelScope 修订 `8100122322cae2f980395bff976d4497a30f7629`。四个公开 APK 均核对完整文件的 SHA-256，GitHub ARMv7 使用四段连续字节重组验证。两个校验清单逐字节相同。匿名 Latest 接口限流重置后复测返回 HTTP 200。上批修订源码为 `76b2ca743c24fdd6ae8249191b9b049b7d19f2f2`。GitHub Actions 保持禁用。
- `PiliExo_android_v26.12.25.2_arm64-v8a.apk`（33,138,047 字节）SHA-256 从 `9f0ac15be772632b9d92ad59610f262eaa066e7a123f25e0815bd7e4cfd76534` 更新为 `f24fdf78b3573121127b87a33099c4f2a34e68337e3863d3d2180b1a6b354810`。
- `PiliExo_android_v26.12.25.2_armeabi-v7a.apk`（33,228,181 字节）SHA-256 从 `9b84401a0c91b01f632ed612474bd1caa4bae8b1db609623024f3a74693ca91f` 更新为 `2a324526dea4814b2684077a3f9ae5e4b4236654331ed165d09fc65c7f4a9a4b`。
- `SHA256SUMS.txt`（218 字节）SHA-256 从 `92b279275fcd466af52079b7a17583119f15e4edd1817eabbbd6801dd208eda4` 更新为 `6ad7d57639e674ed2fc716871534f0e275c9e49cb8107770120d0190bd9c74ba`。
