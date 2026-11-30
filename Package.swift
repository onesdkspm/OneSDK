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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/ATAuthSDK.xcframework.zip",
            checksum: "74280870c8842b60d008315b2895da30834e1e1266e5acc3d5b4a0f52cac055b"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/DouyinConnector.xcframework.zip",
            checksum: "f1fc431fda5037fcb6b0311287e7b144879a46fe12f8837970d9a366c086acee"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/DouyinOpenSDK.xcframework.zip",
            checksum: "0bd7d7bd6a422cb9cee98362f6b31854b6e5a4574205f30a62c5aaf39bc55156"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/FlyVerifyCSDK.xcframework.zip",
            checksum: "15e63f4c7f4d4ba35aa3138215870b1ff57d34d09dd8a9c301790e7b7dbc671f"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/FMDB.xcframework.zip",
            checksum: "f17d3ca8f864750e53d70a9ba8485d023c8e1e13aec4d9f6197500a01dbc858c"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/GravityEngineSDK.xcframework.zip",
            checksum: "2e132bc74d8dcca4879ad50535af4c13276b91b1e9856708667631905d999642"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/KuaiShouConnector.xcframework.zip",
            checksum: "dfb3b7274236a0fea902ed23bfeffc41a15747c71be429f56c11ba5da06d4160"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/MOBFoundation.xcframework.zip",
            checksum: "71bb9f4f083913790aef3569dd3c6c89726045742d483c1491c1b2b3faf3af7f"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/OneSDKAccount.xcframework.zip",
            checksum: "5d5eb4ced502f52e8b545fe3033b5c93c6b76fec606dbcfbc3c3860e874044cb"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/OnesdkBaitianFramework.xcframework.zip",
            checksum: "b41e3a185a03c1cdfd223b4fbf53fb16fb590bf6837a1fe29d49cf45fb997ee8"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/OneSDKCommon.xcframework.zip",
            checksum: "9c87cae73dbe5ffbc7bb4a7fc7339f2fc362050ec597454ec2c832df582620ff"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/OneSDKGravityEngine.xcframework.zip",
            checksum: "5d3638e705a9bb3bf990cee0d6c9a194f5977438d5f6b5a9c2df4a15c4603444"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "45a85839d01e11d6e338ebbd9943ece5f4af5676f4fbdca9421602a8cdfb13f3"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/OtherPartySDKFramework.xcframework.zip",
            checksum: "ae54df796394479e2ccfbaf8a092f813386d85f115e274595ff4015598f317a0"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/QQConnector.xcframework.zip",
            checksum: "bef79af3727072f6459b88c64f7a86d88bd53ff188029d528ccd6319cb3901c9"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/ShareSDK.xcframework.zip",
            checksum: "29e12b494d88bf10f892c5bb5d5c58b09082441d54df30c7eea1cb3706f6fb3e"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/ShareSDKConfigFile.xcframework.zip",
            checksum: "2f05cde65b5b6151687f13a073866bc0dd667ac174162f5eb723a2bd18cdff8a"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/ShareSDKConnector.xcframework.zip",
            checksum: "90ee8d89cd2596ec106fd23b1c3519976899d10811e88e074a7c5cd993025031"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/ShareSDKExtension.xcframework.zip",
            checksum: "4315d791abd3b3937f8b4eb0cb89c82ca9a72cf36897aceee126ffd8bbf3f089"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/ShareSDKUI.xcframework.zip",
            checksum: "3afdf9552753afce3bef9348bfe1b558dcc2959b42f2ead607a2e7af5ed17da0"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/SinaWeiboConnector.xcframework.zip",
            checksum: "7dbc82cccb44b71d40975f6ac9fa60901e5be87b387c70e4b1def1677ae6e740"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/tapsdkcorecpp.xcframework.zip",
            checksum: "d278d6ce66673479ebda50c192645af03d7fe95c1595b89b8914e8cff247a8e2"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "ed27502f8cdfac19b0e6a33d704b11d58416fa15e0b5547ea5e158a8f49f2f02"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapCoreSDK.xcframework.zip",
            checksum: "75639783ee883a6f3d71c0b2c5da7ae3ac4258ae65dd51f17a1490b021871d6a"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapGidSDK.xcframework.zip",
            checksum: "98d00af6a9ce311796d7d333d08ed61eee1adee0e172bae3873149b84e4679b5"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapLoginSDK.xcframework.zip",
            checksum: "4a7596836e5000e46fd0fedd304a06933e6a5c1b474453961d56e7b95f076f37"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapNetworkSDK.xcframework.zip",
            checksum: "acb532d6b3100f6fe06ee5f61bc4ef37c8c908b87880eecdfc0715c86fb9b86f"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "d25c1639ac8d9326ea9cba04c2eaacfb45255a856cc9358f699970c9dcdaae13"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TapTapShareSDK.xcframework.zip",
            checksum: "ac6b86bd3824121ea630421b79fa0b504218af565486bfd6c754957b26fd21c9"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/TencentOpenAPI.xcframework.zip",
            checksum: "18438c412ffa3597565b29cfb802999ebdbccad5ed12147712e0b2e9174bf24b"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/THEMISLite.xcframework.zip",
            checksum: "0974f2b9be710d580e6653fd1e3365864fcc3458cf9e596740ab3669d90c5f3a"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/UnitySDKManager.xcframework.zip",
            checksum: "9e7b469d1ef73c8b829dbc70cca41cccb4f73c38d04e69b48d9e1aa902a26124"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/WechatConnector.xcframework.zip",
            checksum: "dbe14df2a25f938dd53176eba7d2a7b5b56fff090ed1d0416e59a6b9389e7e7c"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/XHSConnector.xcframework.zip",
            checksum: "05a57349ff0a853268ecf9b39cdde6ac4eacf2acd31ecf431c2654367984cacc"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "50cfcaf2ce01d79e05258296264ccf9834da65fc64aa2f355043c30cfea88492"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/YTXMonitor.xcframework.zip",
            checksum: "3cd18bfb1e9afbd3be74e721886e357a777d41806d26d191bd0d02615d09025c"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578491/YTXOperators.xcframework.zip",
            checksum: "248a4da8b4bf469d7ce35c870f54a7cbda608e9498537df43f3ca939d6e2cf31"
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
