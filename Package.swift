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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/ATAuthSDK.xcframework.zip",
            checksum: "cfe260b0ba8f5a5e6b8529c23712f62e3f8404a2d1df7452ad700fd3ff792771"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/DouyinConnector.xcframework.zip",
            checksum: "6350a4952b0768053f4335991c12570c55a538fdd4b523a1cd836fcc8b095f43"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/DouyinOpenSDK.xcframework.zip",
            checksum: "12fc9ada757dc64ea5209660d2e65264bd95adf493351af697b10340479f9cd1"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/FlyVerifyCSDK.xcframework.zip",
            checksum: "c7b6ab8fe47b01fa0315259d632e3834fdb7612bf1db99d6e385e5a373d49bc9"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/FMDB.xcframework.zip",
            checksum: "7a5b3cc75ad6af6cac8b6690f889fb88cd78368e3569180af7a99fd6fd5bc74a"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/GravityEngineSDK.xcframework.zip",
            checksum: "804f2e7b2aeb94daec12cf7f5e1b57e92fc9b7d96764967bc7af392cb3388d9e"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/KuaiShouConnector.xcframework.zip",
            checksum: "9be16375ed095188c9803528699ec291f3d419777a680ec9aea5334448786848"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/MOBFoundation.xcframework.zip",
            checksum: "f2b41e4a6d317b38c99490b06655ead6fb62fd7625441be9c52ffa7c6d1b4709"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/OneSDKAccount.xcframework.zip",
            checksum: "ac6742cd14bea70905ddf48ab2884ad857225777d13e11c3d2a18660f561db17"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/OnesdkBaitianFramework.xcframework.zip",
            checksum: "f513b96899e65a1a8f5b5beeb73fdcc9a88f24f0e0a2a306e9586978fe12fae0"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/OneSDKCommon.xcframework.zip",
            checksum: "671455124058c501f58768f7947cc302cbbfa994ddd3d6ce2fcae579bb6ad389"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/OneSDKGravityEngine.xcframework.zip",
            checksum: "0c26d346b9c70afd9481f2981e8e331ecbc54b8af20d69940dd440b821171c5b"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "f149274a7039969236473b4b40fb5405f54a3ea66802ff668e3549f3af97b4e3"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/OtherPartySDKFramework.xcframework.zip",
            checksum: "cd3617df4758e47f58f91f853fa74b77177ca52d01d035d7c46543fee2d5f90c"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/QQConnector.xcframework.zip",
            checksum: "4db28dc7a99c3fb3b3d77991a2d87bd62f011ee203cc0c552b934651f7cba55e"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/ShareSDK.xcframework.zip",
            checksum: "7622c58ecaa2e24e186211790dced8834833d96c8373d62c62493e18c50111dd"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/ShareSDKConfigFile.xcframework.zip",
            checksum: "06a86abd2de16334a8b99c1ec47a6963a4873b0c99717fff6bdd6c13bd29a940"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/ShareSDKConnector.xcframework.zip",
            checksum: "c8b13cd1c37872e735c6d4cb05cd6bfa4d6056d38068e5b221795ee7d0b03f2a"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/ShareSDKExtension.xcframework.zip",
            checksum: "d03b5bc680f6d2c3a8fbefa42b9f2debc0d72fc48a0f5288c3614b7452154131"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/ShareSDKUI.xcframework.zip",
            checksum: "d054436a9533322bc9bf514498d7f28e98e0b2abd3098f6dc8b2a66d4edb6583"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/SinaWeiboConnector.xcframework.zip",
            checksum: "14cb1c26ee32d338115b6fe62c7431da2ccd1926fadd83d8caed8a35078ccc2c"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/tapsdkcorecpp.xcframework.zip",
            checksum: "74ef15d841164553ba165b1bf5d53172fbe8b8261fad17177f097ed6eb8128a6"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "59040a827576aa7e9e5b8c7d87fc91f3ed251c4c17eda86e84c3a28feab48251"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapCoreSDK.xcframework.zip",
            checksum: "7a9711a1d062475a41a2c819127299a7adbc8bf4f78a7fc9f7cb8ffe31940241"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapGidSDK.xcframework.zip",
            checksum: "ae6bc9cad01956786948613271c7beabe807af9a799f739349debfd6db3e2a94"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapLoginSDK.xcframework.zip",
            checksum: "d2a17a8a4aad6708bfd72dcc3b7827d69c42fa56d447d7a15c566d421eed7c9c"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapNetworkSDK.xcframework.zip",
            checksum: "fc9950a090ad3db29c5da1f0d369790681e3e0a1761d9e1fb1c059c97953d539"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "76782ce7468686ff53856f5281b2d3169e2a597724b7502897d11b29a7bfb769"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TapTapShareSDK.xcframework.zip",
            checksum: "7c4f6b03fcc77d1fbde3c13f7afb4bd868913db2646a70cf23948636119e268d"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/TencentOpenAPI.xcframework.zip",
            checksum: "46b607096eecfdf475b2755467ffb9b5a9d67135b788837b2da1b675e7a81687"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/THEMISLite.xcframework.zip",
            checksum: "ac1fefdef1cf8366355e4f2fa2236d89252be5335959fff691f1f6541cf5f532"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/UnitySDKManager.xcframework.zip",
            checksum: "58453f3a1f09fde97600058059b42ff3910425504aeecd00f07cfa0ba58f0d65"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/WechatConnector.xcframework.zip",
            checksum: "8bf63f582796aa3230a95a0384526b22248403fd093abf1f9867d4f7147461f9"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/XHSConnector.xcframework.zip",
            checksum: "5a343fd628d5abe727ca4ad8f7f1b525a46af51c06c056c40f0c8f1db786715c"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "03a627acb46c1c3a9c1c2ca91b1f0a4d03b859f61bcd8c1d7a005fffe6548df6"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/YTXMonitor.xcframework.zip",
            checksum: "5dce95f65c3e727b07a5841619d3dfe06ece7aab7e5e9efb15dbf7746a19633f"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603227/YTXOperators.xcframework.zip",
            checksum: "9fd2ab1e4cd510c7681318aa70f0c08c9ea5f19dd0564a8bd7b6e642d074058b"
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
