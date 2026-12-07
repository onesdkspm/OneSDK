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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/ATAuthSDK.xcframework.zip",
            checksum: "736fd3742ec2fd6d8a597e0b661e28e6cf0478c0b1efadec0861b2f2add3e8be"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/DouyinConnector.xcframework.zip",
            checksum: "16e68e24a611186bd48cde0b1b093ad1dbe0af34679322b4654305abf8c4b11d"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/DouyinOpenSDK.xcframework.zip",
            checksum: "023952338c2b7c79f849ff28803ffe02cb97490a85ce4c1a998709e52aafd6d4"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/FlyVerifyCSDK.xcframework.zip",
            checksum: "3172ee4d37d6b8fdf80c4723694ee705a7a73717b4f0b700a91057cb25263502"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/FMDB.xcframework.zip",
            checksum: "158099c8931f198b6f34e10866b0b8b016878ba90acf5017e750119f9a7513fd"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/GravityEngineSDK.xcframework.zip",
            checksum: "cd88a3e36240f5950b0e34c7162a5bf4e3dbf0d8dd7f571587d7f5f68ef327b1"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/KuaiShouConnector.xcframework.zip",
            checksum: "db4c5eda092564578e52dc039e3f1f1b56b31910d65616b8731a7e7adbf2bc40"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/MOBFoundation.xcframework.zip",
            checksum: "da315ea920d89a1455828a0ab0eceacf732f4082a129829391afd990527b1f01"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/OneSDKAccount.xcframework.zip",
            checksum: "9263f616831b1dabaf682f55c0a76e68c6abb151d0417627105bec3d886c95a3"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/OnesdkBaitianFramework.xcframework.zip",
            checksum: "859ecf9616523fe0479bb981edcc2f2350f41778363f9336edd956f1aa47ebd2"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/OneSDKCommon.xcframework.zip",
            checksum: "1d6555de1e39a45e12e8692c6cd30690d6ddef7cf514e9f235a57932bf620817"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/OneSDKGravityEngine.xcframework.zip",
            checksum: "7b5c126374505fdfd6188b1e6bfb4976ae6052bc2993aeef98456f2d623805b7"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "db5da8caa6765f2cf62a0df9f6ad22b4fd52df5428503d77c38fa631f195945d"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/OtherPartySDKFramework.xcframework.zip",
            checksum: "eb1d05894887b46b07bb050417ceda3b43272872644871e6f513e3727f9f3f90"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/QQConnector.xcframework.zip",
            checksum: "3c6e299b19395b22a673ac22dc39bb982f0f03e041042b73199adae31adf02bb"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/ShareSDK.xcframework.zip",
            checksum: "16bcc4cb49d30894f2ffa160a8ec921d6337314c5bb45aa7441bb021c64d6a78"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/ShareSDKConfigFile.xcframework.zip",
            checksum: "56c84d5ff3ab76ceb1d6ce009a5556d039662c6454f72f983ec98e32d7001259"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/ShareSDKConnector.xcframework.zip",
            checksum: "59725c0d6bcd8142a4a32bcc899874989dfbe4b9be3c59f9784ee75b6dce4df8"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/ShareSDKExtension.xcframework.zip",
            checksum: "9e7ca2e2f0ce0b1f51b6f1e16a18a58dd62485b460535e060c87bf0236460107"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/ShareSDKUI.xcframework.zip",
            checksum: "be6997a796af64648aff5da86e07434c94b12c5e072ef5c9611bd4ca11111bd4"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/SinaWeiboConnector.xcframework.zip",
            checksum: "56bd060c0a21223420de67e2c4c761b7fb5733acdc40039756d6cd9351725f89"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/tapsdkcorecpp.xcframework.zip",
            checksum: "ba895f58696abbb0af97afd16f9b0460a69ae71b1e0ce780bdb0bd3eadb255ce"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "6538a001f43c54ee6e8ce15f50e66be5105b8a2039dc62333f28d9929500c7be"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapCoreSDK.xcframework.zip",
            checksum: "335a628b6317e89f250e3801df2a525fa3dc08fb3f1328a82897a416ef0e5f75"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapGidSDK.xcframework.zip",
            checksum: "7abf349f517b2dc29321a1b063225eb0a6c7934ef99596f7a3ff6ec7a85a17f0"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapLoginSDK.xcframework.zip",
            checksum: "f81b1ab47cae82134c4ae88ea6df4be4b2e475425f7099ae108a7b3e91ec5b5c"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapNetworkSDK.xcframework.zip",
            checksum: "7135f4889179c17c667054cd22652868b00eeb55d0c1186d9e6db402fb678c20"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "039ee824f18f5138c93d28b691c84abfdb5d5470b64f76c995495517672816c2"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TapTapShareSDK.xcframework.zip",
            checksum: "e5dad32ca21db3203047dc73638a866994d22fb16573f449b888df85c13a67b0"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/TencentOpenAPI.xcframework.zip",
            checksum: "c885bd6bbe9ae4d389bce85899d69eb0a27cb08bf0dd83bbe6297408b946f600"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/THEMISLite.xcframework.zip",
            checksum: "b8798aef42c22fc34cc3a9cd0383ab08d845ad84954c1d2ad9f5d3c0196ba312"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/UnitySDKManager.xcframework.zip",
            checksum: "d5d66478c941218d618572e84f1991d14b9b00c9a81f7d8e9dd2c70526862c00"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/WechatConnector.xcframework.zip",
            checksum: "e617ae88db47d0c308e3fa2e4bce4ae633247e695abbd503fcda4d960b333900"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/XHSConnector.xcframework.zip",
            checksum: "5cba04518c932cee20cf77bebb3ba3fc6a7fb70b36504b3602a7e9157912fb81"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "c7b60399109901a73b96630f6341df45ef645de889d05749d7d2003224a1f52a"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/YTXMonitor.xcframework.zip",
            checksum: "28d958c4e6aa01e237ea36d59fe6e96de6f2029064627e31f5d1d7eb22f88fcb"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5/YTXOperators.xcframework.zip",
            checksum: "4468ce967d7315950791c3babfd798c66c7de9f35245ad75939f413a4ebf746b"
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
