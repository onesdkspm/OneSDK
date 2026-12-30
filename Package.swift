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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/ATAuthSDK.xcframework.zip",
            checksum: "dbb39150cd6eb9029602c0a2b5468452ac315b43a7e825037ad4f95223c74a26"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/DouyinConnector.xcframework.zip",
            checksum: "720062162a50605bf7618c887f004dd7a995f26dec10e77c285471403e250373"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/DouyinOpenSDK.xcframework.zip",
            checksum: "80681c47a305bd7cbefbcc64298addb275d1467fed3861c4f7b8bd7b2ed9829b"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/FlyVerifyCSDK.xcframework.zip",
            checksum: "a9ab3e63badb9d59bab5a18fa7ca8f9eed1ee6d7e12604c736c4a776c5a3539b"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/FMDB.xcframework.zip",
            checksum: "90c20d5c35bf302083b02b1d43000826b6756ef12a760232faba67b05cac0e28"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/GravityEngineSDK.xcframework.zip",
            checksum: "3755ffea1041940a38439b690714521fe287baa778bb2093ba156ae61c064602"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/KuaiShouConnector.xcframework.zip",
            checksum: "2820dbbfea42bd7fa4f3e64275851d068d88769596acc706259c8c2f3bb832af"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/MOBFoundation.xcframework.zip",
            checksum: "ce4b3ee2f9586bda34d1f714ad70b38f675825995b91102dfc07d6096fb3cf1e"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/OneSDKAccount.xcframework.zip",
            checksum: "21e91219bf9fbef5de46d9317ea4e97977d3ddf85e9e3862b9c82a0dde846700"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/OnesdkBaitianFramework.xcframework.zip",
            checksum: "b6c9bd8b1a79dc2c423169ef3f962d638cb60626b34143673df59b8815ac8a13"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/OneSDKCommon.xcframework.zip",
            checksum: "34048987e7f93b4a267cf6ff27dea54d06920714c0ad7ed7f2794f319eb21e85"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/OneSDKGravityEngine.xcframework.zip",
            checksum: "d57d475bfbe959a4a8a9f9881023ba464c86a0294e2fbe490db0b486594dbc01"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "b8c82679ebf54fc5e2dd3bd39ec73dbaf12790923c483500886c8617497f9e06"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/OtherPartySDKFramework.xcframework.zip",
            checksum: "5ed2670303a6fce9c22c1d340fe62c93a9a54266eee2e77b511322ef0e4755be"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/QQConnector.xcframework.zip",
            checksum: "141db2a62aef8628dc4b884489c6379b28e05db6328f583397cc24ffe48d503f"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/ShareSDK.xcframework.zip",
            checksum: "3b95d6339ebbe813865ede82c8fc0e4ac4d0f1ff87735511eae6834df970f7fa"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/ShareSDKConfigFile.xcframework.zip",
            checksum: "7f8f3a40371f958a96ca1f6bdfe06c4112ea2ddf6ddfdc9f72dcca3b7ccc0de0"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/ShareSDKConnector.xcframework.zip",
            checksum: "6da7f91a03f7ca801465e681b84d2f841d745d7ab8246f12c88da4f9ffb376da"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/ShareSDKExtension.xcframework.zip",
            checksum: "5f6dfdd5df450e0830a4f586aa25809b28bbade92e60cd8306ff8df213958d5e"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/ShareSDKUI.xcframework.zip",
            checksum: "405987a3cd4ffdbc25edd9d8ea22b9cdf380a21efc266bf6d48ff16ebf1b6c47"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/SinaWeiboConnector.xcframework.zip",
            checksum: "1cf1c6e92b8da598b41261f0acc8d38807f36ea46e4d0fff8720a888a8b89185"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/tapsdkcorecpp.xcframework.zip",
            checksum: "d0b5b6f6df3081e3541282b734277525f2d699b89dc967e798371a304c28616d"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "65213877c6172c5140e73bcdefa6f7b16d80214e2a81c4a003888d5522f42558"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapCoreSDK.xcframework.zip",
            checksum: "1566582fa5dea79a955419585999ac52be2ec4f87632bf9f66e8e6ecc2481881"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapGidSDK.xcframework.zip",
            checksum: "cc42bc7db767878083c5d2cbecf66ddbef4223926ccade04019159f9a7892e6c"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapLoginSDK.xcframework.zip",
            checksum: "239746507bab57efe76e2fa4e445b2a6417d3b9a0745a984686e76844ce8f082"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapNetworkSDK.xcframework.zip",
            checksum: "790ffe4b42436da72fa28c3f80ba9a7dc569c82e2beb08a5cf00a21b77776287"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "563c102af8f1d789400e406da067e2c8cc2babf53164d19f98f23c1b71634bc1"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TapTapShareSDK.xcframework.zip",
            checksum: "8641a076db9019f151ed1eff0e6145c04cbfabb319fddae27117ede369ae12d3"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/TencentOpenAPI.xcframework.zip",
            checksum: "c83ce0741b695895faf79e13922a1eeceeaea53b93d1195ca09effeefbc3681b"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/THEMISLite.xcframework.zip",
            checksum: "15bd2cb6e7bec6b8182b0e1355b5e45a78a6626b36db22ff2463ff2958b1174a"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/UnitySDKManager.xcframework.zip",
            checksum: "b1be118ffd31ba40c1c21fc0db4bee6a6e23eeab11db9448004ef4279e6f5517"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/WechatConnector.xcframework.zip",
            checksum: "eecd683efec34a58f8f6dd836069f86c4d96a9b18876ef69f1f71a0e5ee32563"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/XHSConnector.xcframework.zip",
            checksum: "8b5dc35d3b402c7e1ce7f85ddf0ec93a5aadb271250aec0486ee4605967ca5b1"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "dc6097fe6ff64a54dda0ac67b865b5b2e358aaea387ff3c198d313f2fbd85a73"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/YTXMonitor.xcframework.zip",
            checksum: "54eb3b5159170e07874e8b76337164e7dfa3d19daa52c0295825bf4f34e8af24"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1601772/YTXOperators.xcframework.zip",
            checksum: "0399865c7791fa6ecc962115b633a36807ba1011dd81e81f71c472dbe84b0006"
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
