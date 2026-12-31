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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/ATAuthSDK.xcframework.zip",
            checksum: "158f020f8e1666f2570b4150030c48bb5b005ceaf31963ecd4783a5f4ce9246e"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/DouyinConnector.xcframework.zip",
            checksum: "e0cccadb00cfdb291eb4c439c1e24eb631792bc67213044c5d6019e6bd710aab"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/DouyinOpenSDK.xcframework.zip",
            checksum: "5d8e6a7f733231faca9882404be1ace88832db3a87a3aa59a970bf982b726b8e"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/FlyVerifyCSDK.xcframework.zip",
            checksum: "48deebcea138538eb19a0829da1fde2b5e4acfcabfc78fc37ad60fda721b82f8"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/FMDB.xcframework.zip",
            checksum: "3bb5ba6b746d7a970328bc98cfad7b39ab2bf4c3494f8df49c950e3a295c6190"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/GravityEngineSDK.xcframework.zip",
            checksum: "3973515e8bf1cbf002be4ceac7521b5ccebcddf4a4de245a90f8552c4a1b8c1a"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/KuaiShouConnector.xcframework.zip",
            checksum: "75aa69f32a8d8ef9204600f59105ffe0fe7f3e986b16e83ab46db7616ba75929"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/MOBFoundation.xcframework.zip",
            checksum: "c43de7dc8c1a9530a4f40e7b5e331a21e120044a34cc3185e8c9c839c88fffde"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/OneSDKAccount.xcframework.zip",
            checksum: "2c9384536c0e99dbb0bfe61dd240a8cd7e186f4b8967d55b93f98d0e9206307a"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/OnesdkBaitianFramework.xcframework.zip",
            checksum: "61d7de87b5b218dd0d95b79f28da22cf0c9a033f225f2a6fd0ec099f02c1b4dc"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/OneSDKCommon.xcframework.zip",
            checksum: "ad1e182de38805496e734ec0916bc89188e760e799d63275fca81fc55b63d230"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/OneSDKGravityEngine.xcframework.zip",
            checksum: "a8d7c0da79444d03a4bee3f1cc5c356f67c3907abc88fcc603979b939a87d721"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "74f27a6f2799ef141a7c215c67b22fc30d0ab5f2a3c7a8b97a08f6d9ce856e40"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/OtherPartySDKFramework.xcframework.zip",
            checksum: "30aeff0574baccc3eb431a87b787c97f1b4925adefb67b2a4f5bbb37b7df3802"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/QQConnector.xcframework.zip",
            checksum: "e7943ad471a90ad22f31ba6929e52b9133059f69ece2199aa07394b52a487bf6"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/ShareSDK.xcframework.zip",
            checksum: "ee0740f53d110d4c739004b83f8530d1012c5f46a8d7957954509864e789896c"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/ShareSDKConfigFile.xcframework.zip",
            checksum: "3190d03322dae28f3c859b0cb3091cefd09f349672293f3f7ab0cad92fbbc91e"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/ShareSDKConnector.xcframework.zip",
            checksum: "34dbba4c86ba5f29a3c1ec621b95a2ddf5e12bbf8aeb409ed0c0b0422e68ec40"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/ShareSDKExtension.xcframework.zip",
            checksum: "deff62ccbb2a69f1588740a7e4de29068dff4d08299cd8b69cdb18ea47163de7"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/ShareSDKUI.xcframework.zip",
            checksum: "74a113435e32dcd1c830e58e63574cc20fda7e1afef983964f1e86baeb1bf40e"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/SinaWeiboConnector.xcframework.zip",
            checksum: "f8b8e2fe72c9638ee402506e0066b362bf9e65828555e74f9f974769c556964d"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/tapsdkcorecpp.xcframework.zip",
            checksum: "6e875a37c8afea2cf6209a0bebbf3960a0bc1b3dad88dd2a8900ab4a8fe64713"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "90ba7554fdf2b5eb9a803c59124db2804d1201e98eb85ad2fe788c13e49df105"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapCoreSDK.xcframework.zip",
            checksum: "6b7d84c2851f208b24451ab883ed47ffc9c7d42dc261231901c01333cb90f5a5"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapGidSDK.xcframework.zip",
            checksum: "d9f254d31c8ab2e295740c6b6d61b49a06be1a60e62e7479c81b4a7be5d0919d"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapLoginSDK.xcframework.zip",
            checksum: "3771606c6027e5524db148299693d4e79f5266dca7b7163e84831802524c3ea3"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapNetworkSDK.xcframework.zip",
            checksum: "7a108eac8e6d22d1302c5eae51f637770bfbe867c6b82acf9e58a6ac933fe20b"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "e14f3468188e22cf6db59744fbc4ccfb0052386882cdf7c187d8a1449d258dc8"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TapTapShareSDK.xcframework.zip",
            checksum: "e908f293cd2809a77b3336740b153522e0f063a1601997b1f2b73ba15202441e"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/TencentOpenAPI.xcframework.zip",
            checksum: "69ab1f17cf3ca165186bcad5c093bb2237391344b7cc380f96ddc5f9f646bea3"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/THEMISLite.xcframework.zip",
            checksum: "a39964924c4a79ab47039819173631015129365f0f5f5b8926646098f8966b5e"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/UnitySDKManager.xcframework.zip",
            checksum: "09f89e7ed4d070c57baf9198685b902ba0a2ab361bc8b7c14933475b6850f140"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/WechatConnector.xcframework.zip",
            checksum: "2c9a1bdf2e7f1ade470f2d0933d6b7de67f5811cd7cf4f32108d7fb440ffc004"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/XHSConnector.xcframework.zip",
            checksum: "4f70f621ad58beb04af29dac9ec5720a09b4ce2f3d3f0bebf337e5a7b36416ea"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "46cd956a1475304bdf44921fdd8f3f94253969491c07ea0e2673b889d9a38a40"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/YTXMonitor.xcframework.zip",
            checksum: "159f92652e12ff9c109212c93ca738a142b2f597e2bacdb7f1ae167d166fa5b8"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6/YTXOperators.xcframework.zip",
            checksum: "106899cf88336b6cc3481c0aee968c9f0a71ac7589dd0750d9cac9384fbda615"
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
