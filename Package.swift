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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/ATAuthSDK.xcframework.zip",
            checksum: "1ff4858125eaca15823f6644d6f644eb75f1eba1df8de02666779acbb315c603"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/DouyinConnector.xcframework.zip",
            checksum: "663d8c911850403a68d2b9c4b089a5b341a07277b635e3f63c83384cf8eb4852"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/DouyinOpenSDK.xcframework.zip",
            checksum: "bffacfe30dbbf505b6aa59cd0f39d824ad34a6e7c94f7562b09f88d56a952bc0"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/FlyVerifyCSDK.xcframework.zip",
            checksum: "fdff2e062d758b7422eba68707233ee3eb08adfbd1674de5f9bf1abf89aa995a"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/FMDB.xcframework.zip",
            checksum: "07d923b60acc12264a3ef0171ab798a00e90d4d59f4efcdeefac5c2d61e44670"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/GravityEngineSDK.xcframework.zip",
            checksum: "9f3bacb35d041533572debad0328274a6c3ef8b96c4a2e20b56290a98da8ed62"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/KuaiShouConnector.xcframework.zip",
            checksum: "5991665051e9b6b701d086526d6f8bb7c060ff7ba67a0b4c4650e35a1d876daa"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/MOBFoundation.xcframework.zip",
            checksum: "16bd36ec42a6ee2dadf0c3bea3292b154c71705269f55e3511f96523906c89bd"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/OneSDKAccount.xcframework.zip",
            checksum: "a34dafa695a73599f8c006c7192e7f9af063ea37160760323da8dbde507aadbe"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/OnesdkBaitianFramework.xcframework.zip",
            checksum: "9b4f1599da3877c6e79ecde8dacb452257513cf1217d8d76cc807c2e6a416d59"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/OneSDKCommon.xcframework.zip",
            checksum: "2ab534f042138cbd3d576cbf8e0f636171398aba12898f9ecc6a8af995eaafe3"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/OneSDKGravityEngine.xcframework.zip",
            checksum: "549c5fa926ca77383ad3cf0f9d46ff184629c40ba548e5cf44bf1d9358228b78"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "99cc06f5b2b73f883d4855f7f65433e3519169d583e6503b1d0d2fec3a8b145a"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/OtherPartySDKFramework.xcframework.zip",
            checksum: "e9f64ae9bee61eb0eb72d7d52e7dcc08c78b279ef882f58464a139442de11392"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/QQConnector.xcframework.zip",
            checksum: "e10d8be3a9268a00599fdfe5ceef8f0bf74eb70fd671acfbb52961c4e3133164"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/ShareSDK.xcframework.zip",
            checksum: "886ae3c09e85aa845c914e347d8b157c7f17e9036e768b102ef981d76b9c8564"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/ShareSDKConfigFile.xcframework.zip",
            checksum: "fb3e245358874948053a94724ba3b09de03b7bcb483ad59817a0d4427af30619"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/ShareSDKConnector.xcframework.zip",
            checksum: "99d3f257d386c89603178ebd4aac7d21e86c7e196751d039c7502a6059cef736"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/ShareSDKExtension.xcframework.zip",
            checksum: "326369f254f70e9773c46d08f5f4a87547eaf2dd9c92298d88c0ee17dac44a40"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/ShareSDKUI.xcframework.zip",
            checksum: "81199721d8d5efe22ba2f16920837778a1b0332d49566c1a0ae8e4d52828741e"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/SinaWeiboConnector.xcframework.zip",
            checksum: "5dff8f438188575eeb7e6743773dee4a9eeca835d150e24395fd72035546480b"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/tapsdkcorecpp.xcframework.zip",
            checksum: "210aa4118543ec010048c5dc97930d995459c1e40630dd05b9e6f2ada5253ae8"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "ad82d1040cefa3db84ed6d487b013d0adc3d140918b72b8a8e354ff842966804"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapCoreSDK.xcframework.zip",
            checksum: "356ddd38b867319e97eadfa8ab6a3f0edf9041289019827aaf9e4aca878c102a"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapGidSDK.xcframework.zip",
            checksum: "1623f62df9877c45eba3596aa9d2917386787bc02a60e3f7bc1ce86542c96d3f"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapLoginSDK.xcframework.zip",
            checksum: "74d2cd5978581dd9ae2055b9ed06b493ed5b290f0309b391baeed2fe27dfc427"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapNetworkSDK.xcframework.zip",
            checksum: "2ddaaa58fbe10d2f3f739422bce6ce207bd70c74b8f4dc952c6ded2eb6b63fdf"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "c257a3687a9894d4859ed92f1cc86d4e190e0e177fcd88e9529acc3aa216a39e"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TapTapShareSDK.xcframework.zip",
            checksum: "1b01ca899cb8d04a43c6d631810c1cb2352b2209ff87f7b22a9a4505fa8220cd"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/TencentOpenAPI.xcframework.zip",
            checksum: "9d8573c9ff6b68e7969b4b1a77298593fd7c2341392c240e3c8f51001ff956bb"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/THEMISLite.xcframework.zip",
            checksum: "f393921a7c1cc29b0d84d5b71f461c5dd2b08c47d76aad3a4ad597ee4ab0b20f"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/UnitySDKManager.xcframework.zip",
            checksum: "c10a7ac38bb46ae064ab6fe0dbea65390f05881ae6083e19fcf5cdacdbfa4eb6"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/WechatConnector.xcframework.zip",
            checksum: "7db2be2247d73e8690cc58e3e445ce5c89cc5e03efbbc9b9d819b490a6fad49c"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/XHSConnector.xcframework.zip",
            checksum: "8fa34dbe08762b1315cbfe2314b95fab502a06d846721c4b87d2c8274e562756"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "c79a7911632b412f706632a619f3cdc6b44c00cc390d8d4cd58cd92391a42bb5"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/YTXMonitor.xcframework.zip",
            checksum: "77f437593abd525a00eaf70a774f5bc678ec0c4bf39b47875833caf84f66ee18"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593260/YTXOperators.xcframework.zip",
            checksum: "76359107a7fbcdec997ef08e8d304da073d73e96348d76bd498718451cf4d650"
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
