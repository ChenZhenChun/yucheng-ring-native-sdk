# 玉成 R30 原生依赖

Android 和 iOS 共用 Git 发布标签 `v2.0.0`。关联的 uni-app 插件为 `uts-yucheng-ring-sdk`。原厂输入文件、许可证、构建脚本和 SHA-256 清单随版本管理。

## Android

应用通过 JitPack 解析 `com.github.ChenZhenChun:yucheng-ring-native-sdk:v2.0.0`。发布时由 `jitpack.yml` 构建。可用 [构建记录](https://jitpack.io/com/github/ChenZhenChun/yucheng-ring-native-sdk/v2.0.0/build.log) 排查解析失败。

- 来源为 [玉成 Android SDK 2.0 Demo](https://gitee.com/yucheng_3/android-sdk-2.0/tree/b3acd99010c1ef43c2645d618923fd0251e22ae5/demo/YCBleSdkDemo/app/libs)，使用 Demo 实际引用的 `ycbtsdk-release-4.0.16.aar`、RTK、AliAgent 和三个 ABI 的本地库。
- 主包版本为 4.0.16。使用扫描结果对应的 BluetoothDevice 调用 connectBleDevice，OTA 需实现 DfuCallBack.onNeedReconnect。旧版 connectBle 和 BleHelper.reset 已移除。
- 用 JDK 17 和 Gradle 8.13 执行 `./gradlew clean ringAar`。输出为 `build/distributions/yucheng-ring-native-sdk-v2.0.0.aar`，也可用 `./gradlew publishToMavenLocal` 供本地验证。
- `isolate.gradle` 只处理本包包含的 RTK Core、BBPro 和 AliAgent 类及其静态引用，防止青橙、研和同名类冲突。保留 DFU 的 JNI 类名。原始文件保持不变，不继承上游 Demo 的应用配置或资源。
- 杰理库使用 App 现有汇康依赖的四个 Maven 坐标，避免重复打入同名类。Nordic DFU、EventBus、Gson、AndroidX 及杰理完整依赖清单见 uni-app 插件的 `utssdk/app-android/config.json`。
- AAR 中包含本地库，厂商说明 x86_64 的 libEcgAnaly.so 不支持 16 KB 内存页。提交商店版本前仍需按目标设备验证原生库页大小、各主控的 OTA 及混淆后的兼容性。

## iOS

iOS 原生库与 v1.0.0 相同，本次仅同步发布标签。

- 来源为 [玉成 iOS SDK](https://gitee.com/yucheng_3/ios-sdk/tree/e02fe0a9c959297128634332e52d4dd1297876dc/swift_5.10)，最低 iOS 15，arm64。
- 和汇康同包只用 `OSYuchengRingSDK/Core` 的 YCProductSDK，复用汇康提供的杰理符号。单厂商用 `Standalone` 全套八库。可用 `pod ipc spec OSYuchengRingSDK.podspec` 检查声明。
- CocoaPods 直接引用 Git 标签。与汇康同包时使用以下声明，单独接入时去掉 `/Core`。

```ruby
pod 'OSYuchengRingSDK/Core', :git => 'https://github.com/ChenZhenChun/yucheng-ring-native-sdk.git', :tag => 'v2.0.0'
```

在仓库根目录运行 `shasum -a 256 -c SHA256SUMS` 检查原生输入文件。更换 SDK 时重新验证双端编译、应用内多厂商共存与真机协议，发布新的 Git 标签。主工程应同时更新两端依赖的标签。
