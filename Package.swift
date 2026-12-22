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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/ATAuthSDK.xcframework.zip",
            checksum: "ad84f6c9831ef95b9a7634c7e0705897fc5d91c25eb0782dd3c0be279de110c2"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/DouyinConnector.xcframework.zip",
            checksum: "e9208e0a2a4cc85b10d7de5f28706f818859c5cb4c28b59fd2ba00eb0c298f28"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/DouyinOpenSDK.xcframework.zip",
            checksum: "e3ecea94038d56d82f26861d1e1384e373d3cb9365956ac312f3fee801041eaa"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/FlyVerifyCSDK.xcframework.zip",
            checksum: "8a06e99777931275a2c5f813b36059568a9c423b963365f4276c84a47e22cbaf"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/FMDB.xcframework.zip",
            checksum: "a5cf58ce245d1e80d1a4dd880a183253389a4517d1ffb216a14e53113ffcb6c7"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/GravityEngineSDK.xcframework.zip",
            checksum: "52588fd230f427063e7d435aa55e66284c57af971519e031ee742ceec6ade017"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/KuaiShouConnector.xcframework.zip",
            checksum: "f094f90f6bd52fea7544c24c14fe09d576fed1f8c8713b2b0d46ef90a4e397b5"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/MOBFoundation.xcframework.zip",
            checksum: "40077aca3fd620d719f9422528e8e82343f7dd3a4cd19dbc3c9805bee2e578a9"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/OneSDKAccount.xcframework.zip",
            checksum: "542a24c8ee9c83e05451c7215ca220006d275fc144f0297b2e63b663d16f662d"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/OnesdkBaitianFramework.xcframework.zip",
            checksum: "38e86468749423c395297c60567d0c0e8f11d8aeb183c7be24a5ccb024e29065"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/OneSDKCommon.xcframework.zip",
            checksum: "a18853637d90b659019169c1623c23b3ee01de6f87e943a18b7899b45273e2a4"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/OneSDKGravityEngine.xcframework.zip",
            checksum: "92635f7b151232073520dd92eb64e47e4fa4d0668ff2609696f2483954154536"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "140efc1d798e37e5e074b34333ee1ef361c638ce8fa7aee31029599866153b4b"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/OtherPartySDKFramework.xcframework.zip",
            checksum: "3a6f3f3a5f1060dbc16f0fe2a9a95f8b9a2a6dbddc91773a1fe60c57af88812f"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/QQConnector.xcframework.zip",
            checksum: "4eb4b4ad2ecfcf6f9c95d5134e3b9cb6edbf880254eaeb6060594554db4c6fe8"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/ShareSDK.xcframework.zip",
            checksum: "cd7729f4f6b0e1bd995e921cbdf7002dab4dc3556c6db1dc2804cc8d3e24a33f"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/ShareSDKConfigFile.xcframework.zip",
            checksum: "230db404cdcbbf60a0e9391341ca50987abf48c59419f4b7b32a52e9bb674bbb"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/ShareSDKConnector.xcframework.zip",
            checksum: "e49da0e37b197f1ab2dc68d3c51b815c9333e802a1cf07c825864ae139b8a8a9"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/ShareSDKExtension.xcframework.zip",
            checksum: "3bfb050d3dd7d35c274369a4bbdeebfe73e4177ce24e03af6afcd893d9c97f6f"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/ShareSDKUI.xcframework.zip",
            checksum: "ccf119859bec123e8cec24890ac1f40a7bba8470fe6fb1f3fc74dbc002b55963"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/SinaWeiboConnector.xcframework.zip",
            checksum: "ca4c6140ea95eceb20c2984877087463bde69d80f681d44458cb2c9bb457bfed"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/tapsdkcorecpp.xcframework.zip",
            checksum: "0ede725623789b26564d2bd4d6dd153a1e3bf33f3290f528aff50f4c33189152"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "41944dd8d864f44285b329cbe243981c4ee1164b1600552523c051715e11d056"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapCoreSDK.xcframework.zip",
            checksum: "4e431e7684976d7d3849995850408fb3c1e1d61f11d5892f4e81aaa581d15961"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapGidSDK.xcframework.zip",
            checksum: "0972f92afa352172d178067b1ea3a5ce76051c43b000827210d788e1b8707439"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapLoginSDK.xcframework.zip",
            checksum: "60bda57669e3394049c21ab55d7b038d5d3b81614292d407942637d1714b6d1c"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapNetworkSDK.xcframework.zip",
            checksum: "ba32f85c6fea7aa46e1d6f71f5566f285765ab5cd06f645dd682c91384713aa4"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "ca005409d1b73a2026e9cfb2fb3b968af9d6151520343829732684e0e871dd3d"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TapTapShareSDK.xcframework.zip",
            checksum: "6a61498fe9ec164850f4d0a3f6b972e3b73df56b1095e507d66dd39cdd58a7f1"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/TencentOpenAPI.xcframework.zip",
            checksum: "446cc19161f662e09a0478ac0b4895ee3d88c2231e697927a7ba5094ed39b374"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/THEMISLite.xcframework.zip",
            checksum: "4215e8f8c985f4d849e9bbd6a5e63af53ce0947c708e2166517362abd33c63dc"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/UnitySDKManager.xcframework.zip",
            checksum: "d4c89d103294c722273389871a8bcbb16c447fce6051d0fe3561b6aa31d31082"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/WechatConnector.xcframework.zip",
            checksum: "5dbc61f44243ae6df2bbeb76180019d19d6034677e0e0cfcaaebc49abd4b1bd5"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/XHSConnector.xcframework.zip",
            checksum: "cdc97ee019fe43d0ffe1d6f1ad8c9b509a06971de9d6173c09111dfcc8e558d1"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "7f4cd6ce2388158bd58073a41a64cdec2474afaab1dc402a684972c437b88859"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/YTXMonitor.xcframework.zip",
            checksum: "61dc07ffa74f831c0b2cdf67271fd64c730de1aafac7dfe1776d15f5634ca6eb"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595099/YTXOperators.xcframework.zip",
            checksum: "de8064b189f30e9990918ff6b631c73410f838b96722241eeb15f8f66679fdb4"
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
