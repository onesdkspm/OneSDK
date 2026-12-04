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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/ATAuthSDK.xcframework.zip",
            checksum: "fa57213771c099da24826757bc256ef56bc4446d037623a0ce39fb65744842cd"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/DouyinConnector.xcframework.zip",
            checksum: "3f9fb0d799a393e42a17392f5df8c18686f2d35c69848ca9ab0f5416631fc622"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/DouyinOpenSDK.xcframework.zip",
            checksum: "2d81ea82938718d73f6beec7b919cf28448a0171096a2a8d60ad8fbb147c6213"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/FlyVerifyCSDK.xcframework.zip",
            checksum: "7a3dba3206638145524e96aa318ec154510f884408dff008c5de2228389add51"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/FMDB.xcframework.zip",
            checksum: "abb90258ebbc3e6f3f6dc65931a1de98b58b2a38966c7a668cddc338fe9fb7c0"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/GravityEngineSDK.xcframework.zip",
            checksum: "c0c5a4a06a5b943c0607cfbae9b66277fea221e9e511be67540a80ff094b2d1d"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/KuaiShouConnector.xcframework.zip",
            checksum: "7b5bc0f1341cbc3529e77172001d9341bbc6f4534c8b98febc059ac99c706e95"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/MOBFoundation.xcframework.zip",
            checksum: "bb46a3b52e5a3c5ed05352ddd468acbfd4de8b07aeb1cf57c4c8019c238f61c0"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/OneSDKAccount.xcframework.zip",
            checksum: "22b15797c02a2aa12bc24e26246894f2234a337ddafae93256ad07ff52728ec6"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/OnesdkBaitianFramework.xcframework.zip",
            checksum: "88dba56824b173cfadbe063b9489a782b16856f759430b010df33f19459b395e"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/OneSDKCommon.xcframework.zip",
            checksum: "5e3c81d61b0ce536da4149aa547a5a9f353f62583a2e393db9bac8d2b6208a55"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/OneSDKGravityEngine.xcframework.zip",
            checksum: "b7b25ce8e90556d551af51707086cac5fc869983102541d8051a395999b76fab"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "895226418a1cc69cffd05e54e7496fce07e1617ca14404171749be8071e523bc"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/OtherPartySDKFramework.xcframework.zip",
            checksum: "902226fe9973876642d6239a7b345952dee458f22fe7ef08808112f24b418bb6"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/QQConnector.xcframework.zip",
            checksum: "3ede7974fa7546a84d35c9d0dca03b606d9df15fbb8a4b095d9e11cda32452a9"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/ShareSDK.xcframework.zip",
            checksum: "6d57e587b3d5889daf8aae02725a90c753ac632d48e05056f935f94d5e3f77b4"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/ShareSDKConfigFile.xcframework.zip",
            checksum: "f0aff93d29b23488378005b4110bf257969fe502056521be20c17ecec2a37529"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/ShareSDKConnector.xcframework.zip",
            checksum: "4538c64755c3cfab6e05a551d8a00a516a4bc131df660664274b578481523b99"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/ShareSDKExtension.xcframework.zip",
            checksum: "4a2f09ddeae92235dddb7378bfab0255f68acc5491b1b3e751f379ee0ccfe9ee"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/ShareSDKUI.xcframework.zip",
            checksum: "70676fe12dedee40a4143e12dac3975c15ca5243c3091650d6d232da37371f04"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/SinaWeiboConnector.xcframework.zip",
            checksum: "2d1f19a91ff4afce32bb58d5a66520ae8178eb896d960a040d5ff0c6e0a576b7"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/tapsdkcorecpp.xcframework.zip",
            checksum: "46851bf334a7dcd8e02d429f98d0fd22b0ae8da34f45df8d34df323433d10f2f"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "c53560dff4832e7f27b3afe4bd9e710702b4d434a16d962e32c174050cb5a964"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapCoreSDK.xcframework.zip",
            checksum: "8830e95cd09311326ab4cc3b67342d1c5492ccd376725118f4cad015e48cea76"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapGidSDK.xcframework.zip",
            checksum: "47d1c4ee805e192db98d1064de4d23a53242b18c046a17eb2a462443050e8f7d"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapLoginSDK.xcframework.zip",
            checksum: "a86a5fa982e70fe50fe1ecbb7e40653fd58dc586c7645ad7a9c0b58df9931a5a"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapNetworkSDK.xcframework.zip",
            checksum: "dfa56f71ae371ec549505eff3c9d1a164cdbe1cd77d22b69350a9ae0514aaafb"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "c1f5eccdc3b55f2e6c66f6f163f99ddf7314ab64de9607546bc659f066a11f8d"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TapTapShareSDK.xcframework.zip",
            checksum: "772f86f360855a79db535edcc11c9012ca3eb19432ef85496e51831bd4924cda"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/TencentOpenAPI.xcframework.zip",
            checksum: "0bff92d228a9caaf27bd906b66a38cba7d8e45a7c9997b5c55dc10e75a35f6cc"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/THEMISLite.xcframework.zip",
            checksum: "9c29b7c3bd08c9f3f1c3e21815e1fb75469f9f93f3c7198249e057ef972139bd"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/UnitySDKManager.xcframework.zip",
            checksum: "bb4bf152dd7541e7f251a825da4f444b2d0eb1a11ceaa8766d94a3a6a652370a"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/WechatConnector.xcframework.zip",
            checksum: "56eb885af10c2395cdebf9a2f8bb92aac395b4de56afa5e9793b1a1b37556027"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/XHSConnector.xcframework.zip",
            checksum: "67f453c169a127303802cc8659f1ac7be8b43687ee177d3f60d1554accc4831e"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "a486c49bd5b344cf16b87b12d32a4facc2f0cd83b27f57ff628bc1c87aebb309"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/YTXMonitor.xcframework.zip",
            checksum: "3fd60777f71ff77f948d587d4c010bf37f3f48ba7856d03a3c2dc7fa5dc3abd8"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582778/YTXOperators.xcframework.zip",
            checksum: "7a2be92bc7370e5d9827fab9e50661a753c50fd8cf8fff643a3f29be107963a7"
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
