# 项目约束

## 文件处理

- 所有文件读写使用 UTF-8 编码，修改时不得改变原有编码。
- PowerShell 读取中文文件前，执行 `chcp 65001` 并设置 UTF-8 输出，使用 `Get-Content -Encoding UTF8`。
- 不得使用 sed/awk 处理中文文件，改用 Python 或 Node.js。
- 新增代码注释使用中文。

## PiliPlus / PiliNara 上游同步

- 当用户要求查新、审查、同步或继续处理往轮条目时，先看 [上游同步台账](docs/上游同步台账.md#后续更新规则)，执行 `python -B tool/upstream_sync.py status --pending`。新一轮查新再执行 `python -B tool/upstream_sync.py scan`。续做已审条目时复用当轮清单和证据。
- 查新从各上游“最新已核对提交”往后取，旧候选、暂缓项、部分适配及未发布工作另行追踪。核实最新发布标签对应的源码、主线和工作区，查历史映射，逐笔看差异并跨源去重。用户只要求查新或审查时，止于对应阶段。
- 按台账流程分批适配和回归。每次收尾更新原逐笔表的处理结果、台账和验证记录。新一轮归档前使用该轮快照执行 `status --verify`。区分工作区、已提交和已发布，按实际授权提交或发布。下文的本地构建和发布要求继续适用。

## 构建与发布

- 不得使用 GitHub Actions 构建；所有构建、打包和签名均在本机完成。
- 不得触发或重新启用本仓库的 GitHub Actions。2026-10-18 已在仓库设置禁用 Actions。
- 发布使用原正式证书，不得提交签名密钥、密码或访问令牌。
- 常规发布构建优先复用现有 `PUB_CACHE`、Gradle/Flutter 插件缓存和已生成的 Android 插件注册文件，并使用 `--no-pub`。只有依赖、锁文件或 Flutter 工具链需要升级时才联网执行 `flutter pub get`；缓存索引缺失但依赖未变时，优先使用 `flutter pub get --offline --enforce-lockfile`。

## 发布防回归

- 不得只凭编译成功判断 APK 可用。发布前必须覆盖安装并冷启动到可用页面；如果用户在发布完成前明确要求跳过设备验收，记录不得写成已通过。
- 隔离构建目录也必须包含 `flutter pub get` 生成的 Android 插件注册文件。构建前运行 `lib/scripts/verify_android_plugins.ps1`；构建后运行 `tool/verify_release_apk.py` 检查 `classes.dex` 中的 `GeneratedPluginRegistrant`、AOT 源码提交和必要原生库。
- 同版本覆盖发布必须核对 AOT 内嵌源码提交与最终源码提交一致。标签不得移动；覆盖包及其源码修订提交、产物哈希和验证边界必须记录。
- 发布后的远端校验默认不下载 APK：直接核对 GitHub Release 资产 `digest`，以及 ModelScope `HEAD` 返回的 `Content-Length` 与 `X-Linked-ETag`。只有远端未提供哈希、校验不一致、元数据异常或用户明确要求时，才下载完整产物复核。
- 用户导出的设置只能用于公开偏好默认值。登录凭证、Cookie、用户或设备标识、WebDAV 地址与凭据、设备显示模式和屏幕派生值不得写入默认设置或提交到仓库。
- 启动页卡住时先区分进程存活、主线程或 Dart 初始化阻塞和系统 Splash 未移除。必须结合正常包对照、`classes.dex` 内容、插件注册日志与真机冷启动验证，不能只根据“没有崩溃”判断为网络问题。
