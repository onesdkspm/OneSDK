// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "OneSDK",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "OneSDKTianti",
            targets: ["OneSDKWrapper", "OneSDKCommonResources", "TiantiResources"]
        ),
        .library(
            name: "OneSDKHappymaker",
            targets: ["OneSDKWrapper", "OneSDKCommonResources", "HappymakerResources"]
        ),
        .library(
            name: "OneSDKQutang",
            targets: ["OneSDKWrapper", "OneSDKCommonResources", "QutangResources"]
        ),
        .library(
            name: "OneSDKHiddentianti",
            targets: ["OneSDKWrapper", "OneSDKCommonResources", "HiddentiantiResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.0"),
        .package(url: "https://github.com/onesdkspm/BTWebViewKit.git", from: "2.0.1"),
        .package(url: "https://github.com/onesdkspm/BTLoganManager.git", from: "2.0.1"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "OneSDKWrapper",
            dependencies: [
                .byName(name: "ATAuthSDK"),
                .byName(name: "DouyinConnector"),
                .byName(name: "DouyinOpenSDK"),
                .byName(name: "FlyVerifyCSDK"),
                .byName(name: "FMDB"),
                .byName(name: "GravityEngineSDK"),
                .byName(name: "KuaiShouConnector"),
                .byName(name: "MOBFoundation"),
                .byName(name: "OneSDKAccount"),
                .byName(name: "OnesdkBaitianFramework"),
                .byName(name: "OneSDKCommon"),
                .byName(name: "OneSDKGravityEngine"),
                .byName(name: "OneSDKIAPHelperFramework"),
                .byName(name: "OtherPartySDKFramework"),
                .byName(name: "QQConnector"),
                .byName(name: "ShareSDK"),
                .byName(name: "ShareSDKConfigFile"),
                .byName(name: "ShareSDKConnector"),
                .byName(name: "ShareSDKExtension"),
                .byName(name: "ShareSDKUI"),
                .byName(name: "SinaWeiboConnector"),
                .byName(name: "tapsdkcorecpp"),
                .byName(name: "TapTapBasicToolsSDK"),
                .byName(name: "TapTapCoreSDK"),
                .byName(name: "TapTapGidSDK"),
                .byName(name: "TapTapLoginSDK"),
                .byName(name: "TapTapNetworkSDK"),
                .byName(name: "TapTapSDKBridgeCore"),
                .byName(name: "TapTapShareSDK"),
                .byName(name: "TencentOpenAPI"),
                .byName(name: "THEMISLite"),
                .byName(name: "UnitySDKManager"),
                .byName(name: "WechatConnector"),
                .byName(name: "XHSConnector"),
                .byName(name: "XiaoHongShuOpenSDK"),
                .byName(name: "YTXMonitor"),
                .byName(name: "YTXOperators"),
                .product(name: "UnityBridge", package: "UnityBridge"),
                .product(name: "BTWebViewKit", package: "BTWebViewKit"),
                .product(name: "BTLoganManager", package: "BTLoganManager"),
            ],
            path: "OneSDKWrapper",
            linkerSettings: [
                // iOS 系统框架
                .linkedFramework("UIKit"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("OpenGLES"),
                .linkedFramework("OpenAL"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("Foundation"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreMotion"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CFNetwork"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreText"),
                .linkedFramework("MediaToolbox"),
                .linkedFramework("AdSupport"),
                .linkedFramework("JavaScriptCore"),
                .linkedFramework("ImageIO"),
                .linkedFramework("Security"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("Photos"),
                .linkedFramework("Network"),
                .linkedFramework("AdServices"),
                
                // 系统库
                .linkedLibrary("sqlite3"),
                .linkedLibrary("c++"),
                .linkedLibrary("icucore"),
                .linkedLibrary("resolv"),
                .linkedLibrary("z"),
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "ATAuthSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/ATAuthSDK.xcframework.zip",
            checksum: "680b229f5adb5bc1be28a235589f431cbd0d448b28ba718d3df97be6fa1a0fb9"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/DouyinConnector.xcframework.zip",
            checksum: "cd45c72dc42b6c43e53e524ce8e11fd30deed11a2afe9fd3f20613748200c60f"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/DouyinOpenSDK.xcframework.zip",
            checksum: "e9118ab90b42069420d744b6b727e8e9e6192d330f0ac1f0496d7997650ff907"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/FlyVerifyCSDK.xcframework.zip",
            checksum: "cbb48f35821111571bc3f61d54cb1db8e8a641e90f4be876cf8decfa8299ca23"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/FMDB.xcframework.zip",
            checksum: "4170b4964c40b1dd6f35d8383fd3c3ccaae41899bc054ae80289cda6f2b9d3df"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/GravityEngineSDK.xcframework.zip",
            checksum: "4de0b149c6660864cbe9b367733eb21234eb461b8706caabac066848ba6a0753"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/KuaiShouConnector.xcframework.zip",
            checksum: "642c42dbd8bb12f5c2a948e18e4b1fdb6cda864fa14884c53728c9f11a9aff24"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/MOBFoundation.xcframework.zip",
            checksum: "a20cdb80d8e2853bad6d138bd4827666a14d8909fd09ea27a45da5de6a197a33"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/OneSDKAccount.xcframework.zip",
            checksum: "067852174fdb917c13c64386fefad8de8d6b9b3cbc2b35f80bb2a260b5a92546"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/OnesdkBaitianFramework.xcframework.zip",
            checksum: "cd26556f693d34ac502012d3f0d30b9cc807e1e317b7d281b8ba65568578bfea"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/OneSDKCommon.xcframework.zip",
            checksum: "ade9523242e17ca48e7e61659a6ad11e1b690befb64f3b069f6592c3fb475a6f"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/OneSDKGravityEngine.xcframework.zip",
            checksum: "f5c25c1621eb01e5194c94b4e69c628686704bba0c8173aa233b4206ffa9ecbc"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "0250f38cc53dbc6e337faa55fe180f8ef9cd9092fd1d2941de6c7d317f1a1507"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/OtherPartySDKFramework.xcframework.zip",
            checksum: "69a3fc77d2efbc84799fa4a2a3e8096605ae146faaf694fcf11671c4d05521b9"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/QQConnector.xcframework.zip",
            checksum: "fc25f6a138fff2e40ca6a50d46b5dd0d49c64d513212dea96a7e66252f3ae110"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/ShareSDK.xcframework.zip",
            checksum: "bfcafb04e5f4cc5b8e211ee9908579b5b1a5aca1aac6ae5945eece872d5040a9"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/ShareSDKConfigFile.xcframework.zip",
            checksum: "6d275bbe1e7882adbb5958d2b40131afa643b8c5b949e41d9d98da028f6a443d"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/ShareSDKConnector.xcframework.zip",
            checksum: "6bcc02f1813f51b2b1ed87a49d782211e367875ad8fa87b79d2f93bcaabdc669"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/ShareSDKExtension.xcframework.zip",
            checksum: "a692b50d6c28ce41f48b3fd9acc7d36ddf25b3e99cd84ac5cfc29cf1687ab3b4"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/ShareSDKUI.xcframework.zip",
            checksum: "782270c70844b5eebd43af23221e9d697480980046495070c7ccf4b79f060472"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/SinaWeiboConnector.xcframework.zip",
            checksum: "349943ca1cda0a22dc0db85ee71564da2198bbdea0aa9a24d45c76ccf065f50e"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/tapsdkcorecpp.xcframework.zip",
            checksum: "a72d80861bb2558c441578fc4d9d57db6cf5d6681c9cec10a5533bd96c5a6dbe"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "1079a74b19fd5d6544bbfefe81051385235cb38ab5c0fad62e71251947e60e9a"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapCoreSDK.xcframework.zip",
            checksum: "096a55ad81fb5975a31c94f2cd805653a6da903d277964cdeaee2828dba8b87a"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapGidSDK.xcframework.zip",
            checksum: "f2f09d733b519f2dd4f068f37cee6768e602b8fc75080d569d4fae56cb93b883"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapLoginSDK.xcframework.zip",
            checksum: "2d1aeb024a78d1a7fd7f5405696cd9fb13ea3115379824c40a8d6cba50dda17d"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapNetworkSDK.xcframework.zip",
            checksum: "d1c60e9f5827dc8268ab00d802b5f3d20629fb3a043f3a5d95d68e9b02a54c59"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "34e2c05adba34427e390ee0392f0cc2cbaba950aa92532b76ab943d677e74810"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TapTapShareSDK.xcframework.zip",
            checksum: "0cc2a5c415d863854b603a06c74d49b083296cfec67ea5225117caaed8509acb"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/TencentOpenAPI.xcframework.zip",
            checksum: "faae08f8a1887326dd5a45bfb32abd77a8f03193f4b6e480cb18cd621a9d7377"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/THEMISLite.xcframework.zip",
            checksum: "080148df9a1b8ffbc3ccf38bf1c4be776711bd658738220d8622fe7e71fccb60"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/UnitySDKManager.xcframework.zip",
            checksum: "229516f7bbf812dbf600c35c4f998e0eac059e18c03c5326089e61d3038c8f65"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/WechatConnector.xcframework.zip",
            checksum: "86066ddda34771eee2bd55a288426a132ed1f1605bf055860e164045b2f5e5b6"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/XHSConnector.xcframework.zip",
            checksum: "defbe2f65bf130cc6e5b0821dad4651ec54a12b1885f7a135ca79d0d5b394753"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "576efad7104ae8681aa4176554be9ab1bd1785d6b681ddc7b258efd5044d42b6"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/YTXMonitor.xcframework.zip",
            checksum: "d0d73e5c1f5f373de7ae47d945af5ee83d89809e54df2278d6fab99561a4522c"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583226/YTXOperators.xcframework.zip",
            checksum: "0465c9a5e6e2d5946f13d15c447ee0fed91d502825bc2028784d74e15ffe2199"
        ),
        
        // ========== Bundle Resources ==========
        .target(
            name: "OneSDKCommonResources",
            dependencies: [],
            path: "OneSDKCommonResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        ),
        .target(
            name: "TiantiResources",
            dependencies: [],
            path: "TiantiResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        ),
        .target(
            name: "HappymakerResources",
            dependencies: [],
            path: "HappymakerResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        ),
        .target(
            name: "QutangResources",
            dependencies: [],
            path: "QutangResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        ),
        .target(
            name: "PjmResources",
            dependencies: [],
            path: "PjmResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        ),
        .target(
            name: "HiddentiantiResources",
            dependencies: [],
            path: "HiddentiantiResources",
            exclude: ["Resources"],
            sources: ["Placeholder.swift"],
            resources: [.copy("Resources")],
            publicHeadersPath: nil
        )
    ]
)
