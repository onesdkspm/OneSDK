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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/ATAuthSDK.xcframework.zip",
            checksum: "da720b09a3aa02f4c37ee2a46991f4724e74934b586401e73e3b3ca13eea1ed7"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/DouyinConnector.xcframework.zip",
            checksum: "8a935f7bf45964b79bc2a3d30cdc6d32532dabeb24588a3009ac1f0b510a85f5"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/DouyinOpenSDK.xcframework.zip",
            checksum: "a7649dbd959cdccbbf9476783201290629ec0b2eba0974bf300fa82b13db5caf"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/FlyVerifyCSDK.xcframework.zip",
            checksum: "9ec756d7322001886dde8c1ffeb4fb459271e451d2429d1df99c393a8e1afd79"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/FMDB.xcframework.zip",
            checksum: "049872bed0a1b6da2c65633ad1d08ea15c64e48bbb894500646bdc908c400e10"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/GravityEngineSDK.xcframework.zip",
            checksum: "beca075e0e8534d5d60782e95dfc4d88f8b8436c3f29d2b90fb327b398ebcf4a"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/KuaiShouConnector.xcframework.zip",
            checksum: "7e81956b7e250d943eb4fdf579e7da10b48fdc1cbe20746c8c326585c1202821"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/MOBFoundation.xcframework.zip",
            checksum: "23e856aad7af4b6339aaef40468280665e38e9ceab4e10962449ab0702e9b5bc"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/OneSDKAccount.xcframework.zip",
            checksum: "12c24918e363d8243c9e2e93bc4106913d21aed81faeb3b5f0e3ccd730ddc442"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/OnesdkBaitianFramework.xcframework.zip",
            checksum: "56c3815a2b972b54c0d69e26a926ac60be67a205d3db7c9358aa5557980459bb"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/OneSDKCommon.xcframework.zip",
            checksum: "9262ff6dcc66b0c64d69bf9633857ea995f6d01252ef7991bc639d3a45303583"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/OneSDKGravityEngine.xcframework.zip",
            checksum: "cc906164b878c45360ca0fce14e8d0ace3ebd127c7ec16cf66b6f1aae563cc99"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "952129551623c9528edfe08f7bd63d76e0066e6cee4b031212c0ac92b0970f5c"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/OtherPartySDKFramework.xcframework.zip",
            checksum: "8de78df9c91f15dc62a86724d302d18bafa8e623851cecc4dbce71f97650c2c7"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/QQConnector.xcframework.zip",
            checksum: "e6feae34c95ec3ef2c0f6a8982bd0aefd0d94288091c271ae824c4501614c0af"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/ShareSDK.xcframework.zip",
            checksum: "059a94beb8a7e78ee1415472a1793c4d71ae5ce89000c5e81f62e71c56971952"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/ShareSDKConfigFile.xcframework.zip",
            checksum: "4e9df9ca5cc89e9ff20bb7d60a4661477c663d7965cd66d9c4145a11dac20e13"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/ShareSDKConnector.xcframework.zip",
            checksum: "e237a437911295e854cb8f3467fa50f4aa438ec1430cd2fdb51dfa6aef13b6b0"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/ShareSDKExtension.xcframework.zip",
            checksum: "6bebf984d578724c495f2a21afe52d44f9968d9d47b9d2a2ed5a6aaf3106e3bd"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/ShareSDKUI.xcframework.zip",
            checksum: "e648c61dc067eedcc3bf5d34c3dd22f661d5d83ff5e9a3507f21e92e233081a9"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/SinaWeiboConnector.xcframework.zip",
            checksum: "824bb6b9dded139d09fa2258140b5154441bb167482ac9b1ab38aa7ae64d5c1e"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/tapsdkcorecpp.xcframework.zip",
            checksum: "fd2aad54a38a6c9211bd60f316559e0a91c16ef2510b76350f625e0288c78486"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "01e008717b343b5910413376e77a36a4e91c66678f29c05f977074cefde8ad79"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapCoreSDK.xcframework.zip",
            checksum: "c5cf0b997ef83d24f8428e54a5b039af2b35cdf8035ae754f3605628e86743b6"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapGidSDK.xcframework.zip",
            checksum: "9eb42d6a877962efbf0430c7ebb9a2654335210aeef94bd4cd0d3acd0339cff4"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapLoginSDK.xcframework.zip",
            checksum: "601b5cda9e8576c4fe3d23ea9df9b05c3fe98da0f10bb76da02c795e077431a6"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapNetworkSDK.xcframework.zip",
            checksum: "a4e4efb107bfe01b54dea027eccf0d4028c45a8d02557cd8c41c0b785a190dd8"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "d57d64709538d3c52a315768eada10111b74c76c556e470e019df5734cb2906b"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TapTapShareSDK.xcframework.zip",
            checksum: "60744ac3a023cd70b6fef0ca8a3184ad655bb0bad512441249855c71c4ab42f2"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/TencentOpenAPI.xcframework.zip",
            checksum: "2c3db42c06e160bfe97717326a746b3546e0897845fe7d20f47e8af3a93bf26a"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/THEMISLite.xcframework.zip",
            checksum: "b8d9574f0e10ca0c7a07548ca21eaf7af22a1fa5f5bacafe21debeefdae8182f"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/UnitySDKManager.xcframework.zip",
            checksum: "5695e08535a1db361f5128b2ab0d339a94e37d5aca41e2c8a3600bc821186a4d"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/WechatConnector.xcframework.zip",
            checksum: "487ac023c47e6d8547b66296a269969d2517c72cd28805833a38ab18594865eb"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/XHSConnector.xcframework.zip",
            checksum: "fb544084f849695f2ec31c3c55c5310eda6862c1d819e5a5f58a334fd12e36e1"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "6d506224d3ab3a927c6a9e5bb67ef906f6863a11820cc192af6e3a5e18432823"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/YTXMonitor.xcframework.zip",
            checksum: "edb52b79052616cac198429247317ec637c87768d2e4f7e21e822e58c58e7ff2"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582755/YTXOperators.xcframework.zip",
            checksum: "27cd859a71175a62d39f7d2f4de40b83adc532a8dc9719cc13ece09957eaadfd"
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
