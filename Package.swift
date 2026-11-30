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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/ATAuthSDK.xcframework.zip",
            checksum: "324be04a07c519e4b3dc0d79b530dd71bda587977cf90e5e45bfb7e780e437c9"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/DouyinConnector.xcframework.zip",
            checksum: "fddb3b3d91d31387bcf3df6e2ac8910dc52c8e61e2954a3cc40df929300d246c"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/DouyinOpenSDK.xcframework.zip",
            checksum: "c78098581b3e35850a9f3d65ad3900543c49a84be7ff5c0d9b7da8f6f2311b29"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/FlyVerifyCSDK.xcframework.zip",
            checksum: "16bbe64bd5d249fa559b321e6b3aaf2dc40c099992ab3b2a69a22fab625b5cfc"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/FMDB.xcframework.zip",
            checksum: "8fe6a29dd25819780e7f1fe8e0210294c3d915277eb87a52d93a0ca75d9697d0"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/GravityEngineSDK.xcframework.zip",
            checksum: "5e453b6d9bd55baaa5f5aeec39ffcded7dde3b3dd7c546c10fa46c0f82d4ad25"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/KuaiShouConnector.xcframework.zip",
            checksum: "5cbe9186cdf7fd36a3b7488b86f2f388d4a5ba62468cdf6330ae603865084e2c"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/MOBFoundation.xcframework.zip",
            checksum: "ce6160de9e27f3dfaf8d15d52e9f9bd9ef569a8f297f7076a38ad962c60dedb3"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/OneSDKAccount.xcframework.zip",
            checksum: "cd1cc0767bfad2b6f02e5890b13b2905ba78719c1a79dba0c12b2c3d3e0c22d7"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/OnesdkBaitianFramework.xcframework.zip",
            checksum: "2b675f57808f74527881d56f24c30ab58c0810adf062afbe4bc1f8293189e2aa"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/OneSDKCommon.xcframework.zip",
            checksum: "fd9538dd08631d1ef7b4e13c9808e8c79b3697447568fdc20be8afe8d50200ff"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/OneSDKGravityEngine.xcframework.zip",
            checksum: "6d62f4d0dad0f359bbefb77606256675c3f897f8ccf49a7ba40f2c15ebf56c50"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "3b422eb2cdc399c69b3fb42e7029e1100715bb63a80890794ebed3e479a62087"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/OtherPartySDKFramework.xcframework.zip",
            checksum: "8301adadc6de82d353d288097744fce7bd9d7f9d099f86127af6711dd916e0b2"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/QQConnector.xcframework.zip",
            checksum: "1f7bc9658612514d3540664b371fccfbff86b2dd2a1721dfc22762488ac5c7f7"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/ShareSDK.xcframework.zip",
            checksum: "741246f8d609286cb85e1f4f69cc4cb28f9dd922873a662cb8655064d7057bbd"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/ShareSDKConfigFile.xcframework.zip",
            checksum: "f39998ebb3c351e2624cdd2f7120624c9e1f6b221a23a87f04e7733619b2ea5a"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/ShareSDKConnector.xcframework.zip",
            checksum: "86c9c09531650c2cb16e0faad5014f3af1efced8cb96ead2e27660b35055547c"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/ShareSDKExtension.xcframework.zip",
            checksum: "33fcde31ea1ffbdf23bd6ddabd7556c690c4f4a09d7f30d0bcdf060b3b9563f8"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/ShareSDKUI.xcframework.zip",
            checksum: "2d761d13ba06c440c4c4937b88c55f47d24a1ee719bf9356867c57f3ca243359"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/SinaWeiboConnector.xcframework.zip",
            checksum: "edbaac348cf3403fc6a46b93c6b23259a97c84310d8ab504ec00d513d871150f"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/tapsdkcorecpp.xcframework.zip",
            checksum: "8852ac64392edb4a7731cd41e224fe0293718882ab22c7724993a394406e14d2"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "46803b9890c474f75a61dfaa1654fbe56dbdbcd9ba1b6e7702c642dd5ae44422"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapCoreSDK.xcframework.zip",
            checksum: "2b5996a46b21dfb56782f62aa12b8a26a85eadfc8900207b2a01ff4ec73f1742"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapGidSDK.xcframework.zip",
            checksum: "23c6e24571316dadc195a2dfe2c89451cf26c1774d4f61f74a1781f72a457fcd"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapLoginSDK.xcframework.zip",
            checksum: "d468fae6a66f8b97ddf9334a6446a4773b710e6ef3598df0c10c412f7124c5ad"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapNetworkSDK.xcframework.zip",
            checksum: "c487c896650e54993ed6a17dc817d883e4379ec5b4faf475af4800b885845685"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "7800e0d079b777126935a9b289e2a6a829e5b0288c507b463494e128d87d49b0"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TapTapShareSDK.xcframework.zip",
            checksum: "101cf74360a53e84970db87800043960a13775d5155c24947b5c404964c65f92"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/TencentOpenAPI.xcframework.zip",
            checksum: "3a89f9412fee48f75c78c627fca3913a04922c64cca57873308a3e13e28971c5"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/THEMISLite.xcframework.zip",
            checksum: "ab41ce82457266afe874803f6dc660ee9445c7623ec5553ae45d31e7f5b639cf"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/UnitySDKManager.xcframework.zip",
            checksum: "a8a40be88acd8619e3df7ef2c5ebc1bbbe6565e06b0c978c674dd7c695ec82fc"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/WechatConnector.xcframework.zip",
            checksum: "e42cfd6d1b076507b60ee8db65a1f80f782352039356c6337a02a70fc066e999"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/XHSConnector.xcframework.zip",
            checksum: "b65de6d8b095195376d1bb54461dfca6120c25b505048fcbb8bd42f9bb9df8c2"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "bfa807b56fa40c4c9c7a898e19c15a04455e9ab93499dcd3553bf0b183d20163"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/YTXMonitor.xcframework.zip",
            checksum: "8bb76e6fc5bbfac60a82f2c096a8bea92cf83e8f29d6a3e724a322b3b482dc62"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578446/YTXOperators.xcframework.zip",
            checksum: "f7f667754a2e417f7ce8487c38424060bb6e1b0f2a2e9e46882f189d632cbdfd"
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
