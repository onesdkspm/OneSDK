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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/ATAuthSDK.xcframework.zip",
            checksum: "ef412ff5ab1eac58a743c5844d46dbe4c99ae313ff2d6b5a79e30dacb527aae3"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/DouyinConnector.xcframework.zip",
            checksum: "216212b156a82cbaf75f3503ac6cb2147b1ab6b9ea7818511d1170c25610ee63"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/DouyinOpenSDK.xcframework.zip",
            checksum: "de15fb6398851625f3bd188addc4b6accad37fe69b8410a994cab3a7802777ab"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/FlyVerifyCSDK.xcframework.zip",
            checksum: "2f4b00b8f569996942357c09e6f11c95c7a88887bde6f50366ea76f93f162baf"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/FMDB.xcframework.zip",
            checksum: "f003e31060b9ade4d9a84ac97caf638d42526751b26955c4bc997953584060ae"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/GravityEngineSDK.xcframework.zip",
            checksum: "744f40c9e5a0c129982f9779f35603b0b28eb1281b4c8731324cc4555b485a11"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/KuaiShouConnector.xcframework.zip",
            checksum: "843e153d337af4be6c76f849dfe435adf8f20ee7f832883e69b9226235112892"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/MOBFoundation.xcframework.zip",
            checksum: "10668c2939533de67da22f44fc6a5fec63aeb2919955751ab4c99d725f558610"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/OneSDKAccount.xcframework.zip",
            checksum: "7bb4901fb3aeb90b03c155b56481d96004e5851b5464ea31a358df42ccade95a"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/OnesdkBaitianFramework.xcframework.zip",
            checksum: "2f4e360232c4cb4e24c015a4cdcdcfbe16e339750d20616f73d3d82d36ebc8e4"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/OneSDKCommon.xcframework.zip",
            checksum: "e12b67906f14d1d5f4916a693be26a091027874087f10c0dc3bb1f6b4bd14dd6"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/OneSDKGravityEngine.xcframework.zip",
            checksum: "04d1431e7c2796edabb44dd4bdae2ae08d56bba3940ff5be196e95af70ed08a3"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "6e5f3f514f0260bebfb29b1ccaf9236aa27da9c1de62d51bcff1954e2f809a9b"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/OtherPartySDKFramework.xcframework.zip",
            checksum: "e954267faaf0532c07dbc1342b24e3da67e6e1c3be429ad4851ddab7e55d67ba"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/QQConnector.xcframework.zip",
            checksum: "bec586c3d70667bfc726da0dfd77f27a77d0d1f7e278fbf3a656cd4df1cf134f"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/ShareSDK.xcframework.zip",
            checksum: "e67cb4f681334801235be2a3e39697575f18b9a3de732926d5eb167d4a9bbb7e"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/ShareSDKConfigFile.xcframework.zip",
            checksum: "f2c06e925a8ac8973f80b4dd98f476981309893e81911e7094d6c544f38a6702"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/ShareSDKConnector.xcframework.zip",
            checksum: "587f7ba43d63a01ee4db82972fe20bac8f41bbbf6e29ac935bac67052cd89b12"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/ShareSDKExtension.xcframework.zip",
            checksum: "7d4651f3911c837054ce99adb6d45890c497a60f53e3750d2617e6029ffa3eff"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/ShareSDKUI.xcframework.zip",
            checksum: "90706a3d1a025ef5367a66f03acbcc2e57944d5797872328ba6640393f4a7da9"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/SinaWeiboConnector.xcframework.zip",
            checksum: "ccd3528bda7dffa5d6abf48a1b39c0f225b8e0009a7e731036710d0ce4593d8b"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/tapsdkcorecpp.xcframework.zip",
            checksum: "593fbcfc97d3880a95c3157b737e6074a39e19ce5cbd37269bced64e4d809212"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "13bbcf4cf04768eb3a340c3e935c5413f5ca2cd8c26808805725207a95533204"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapCoreSDK.xcframework.zip",
            checksum: "6fc0798da740cd92d5443dcf1a41eae278298c594bc020ff03e3fda73ff1cc73"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapGidSDK.xcframework.zip",
            checksum: "3e51cae7457cbf8dffdfec802bd2b3ae91831005a0fe8b4a932d2a96590e6d7e"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapLoginSDK.xcframework.zip",
            checksum: "660391efecf897d027fc935006b46c100a86ed8ed97744839a794f0d31ba8680"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapNetworkSDK.xcframework.zip",
            checksum: "8286014ebe72e7adc78d4c8485518931880b86ce7c0216e1f165befd3218f9b8"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "2ec2b60c1c4c908cfc3514b6811be1da5f81b2c28a47da2d104d5668853f397a"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TapTapShareSDK.xcframework.zip",
            checksum: "1a300c9cad0c71b377344532cd3d1cd4741b04f8efd408ccc8be2d5d171bccea"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/TencentOpenAPI.xcframework.zip",
            checksum: "ca7cfd2e2fc6dfcd9d3867a69c4b303274a259d55d4bb98f51eebefe1b12f68a"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/THEMISLite.xcframework.zip",
            checksum: "b3abf3a4791e58ec7f135cd227e409d70ba21a1963451cf9c827b187579a0952"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/UnitySDKManager.xcframework.zip",
            checksum: "414ef2c70c22ecb747979d5dacef012a7c0b775d1584d97534c281842f8c0150"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/WechatConnector.xcframework.zip",
            checksum: "c53f8fdd59c2b0f07f25715ab24af776a1f54f7591951433ac207547f72b1b2b"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/XHSConnector.xcframework.zip",
            checksum: "097da2ea367cebca6566c699dd396d2bac8ea481f9dd2b9ac61f512d530f053d"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "dcd5af55f3054ab4fc1e53630cb1bab5f86a21f7b07d9f97e275d4b66ed6f6cc"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/YTXMonitor.xcframework.zip",
            checksum: "a580450b1e232f6fcf71221080d9541c2b3afc00b5b43e19b4dd21bbca40dc91"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1582535/YTXOperators.xcframework.zip",
            checksum: "596f515ce566da8e29ebc6a7122969ca464391bf21d0420c615381f423070144"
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
