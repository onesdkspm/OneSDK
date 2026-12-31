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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/ATAuthSDK.xcframework.zip",
            checksum: "8301c0f6056999ff1b3d9e3d60c677fa7ca5051142ce7d127c97705bfac864a6"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/DouyinConnector.xcframework.zip",
            checksum: "e9a672bfc03437e9d17993de9c13122c8b5461a40b1fd67fef9dd8d8383cb2de"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/DouyinOpenSDK.xcframework.zip",
            checksum: "90c1c66d561895352e942e7e7619dbf798ca00b28e48718b9f970497fb7c0b9e"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/FlyVerifyCSDK.xcframework.zip",
            checksum: "9895045df1408c396778df149b93416f0d3ead2343be31ff35b0168da9729838"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/FMDB.xcframework.zip",
            checksum: "5d23f73b911520fce2019b391de2a9271bf8c4aa7c0075b5781429248b705972"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/GravityEngineSDK.xcframework.zip",
            checksum: "4fd5f945b5c84ef08b4db4a9ae7b9df07923f7bb22dcf93bc20edf6458c926af"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/KuaiShouConnector.xcframework.zip",
            checksum: "25c14ee991e3947f53cec7fa1dccc16e7c6d99bb79e6ed87c6f2fc76a04bad4b"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/MOBFoundation.xcframework.zip",
            checksum: "1975e073151d7a6538bf4e30bd42ca12bdb257032d25a9736d5bb359c95da12b"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/OneSDKAccount.xcframework.zip",
            checksum: "1fa1caf3651348e800adb71dfcbb4f33f5775e6537e02ee911720e675a2acfbe"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/OnesdkBaitianFramework.xcframework.zip",
            checksum: "ac145b2269247470a7bf6a3716bc659d66ddf156294a8e2b1fdf7e4335b78474"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/OneSDKCommon.xcframework.zip",
            checksum: "e9def463797526039c278139d79eeefc8b7a2aefd51a09937f38d058baac647a"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/OneSDKGravityEngine.xcframework.zip",
            checksum: "3a64ef7bfd88747610ec09fa54dbcd38c668c0b2939abe088ecc0930ad891eff"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "a4274fa33eb8fdda37a0b6e73a7dbc9d41f9cf39246088bf34cd2aa7cf77570e"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/OtherPartySDKFramework.xcframework.zip",
            checksum: "86eccb0cbc507c2a6e937c1fb70fadd63cfa7ca92a3ede4e35b75f486656fc5c"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/QQConnector.xcframework.zip",
            checksum: "f18d619a712650be65fbfe6b828f1adec0b90883fb8346b6527c6d33d7f0e9af"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/ShareSDK.xcframework.zip",
            checksum: "9e6b2f99592aeee36b122c8de346cf12ab4cc8b88426fddf1fcc104715377fe2"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/ShareSDKConfigFile.xcframework.zip",
            checksum: "1a70bc0f690af4610797d340c46d24c63a32b9b767efc666efe88c5fd376768e"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/ShareSDKConnector.xcframework.zip",
            checksum: "68371ee24376c65e7302e2b053fa009f67258feadbf958c83cf73f0b66c8d082"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/ShareSDKExtension.xcframework.zip",
            checksum: "480bc63aec3f013909302118b2d22645772e371e1b4b6f300e475275a0323180"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/ShareSDKUI.xcframework.zip",
            checksum: "ae421138ec21a143f37e04a8e8d6acdddefd0a5f3264eab6a7c198f0b4ed877e"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/SinaWeiboConnector.xcframework.zip",
            checksum: "d320d967f42c9f4fbc1df67979138311a05f2c15c0f61609767617117e8970ed"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/tapsdkcorecpp.xcframework.zip",
            checksum: "00638569f4dc8c54c77a5aa93283a391b488b5af36648b05d0fc4084378465cb"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "ffeef8ea5c13c151873fc46bbbaf47b941d0f043544e551745f3301984a77176"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapCoreSDK.xcframework.zip",
            checksum: "48366f9d8587d9b39e475897537590f274f836ece8566458f6cf40a120c2cb48"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapGidSDK.xcframework.zip",
            checksum: "2b0dbb2c1d58c07ac81427c05d6f4c48d7f7f2fbf87e837dc599c48143309561"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapLoginSDK.xcframework.zip",
            checksum: "01a1119b9f89559d0117b383016ac7e5ed6caea4fd94d4667374043bb439126e"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapNetworkSDK.xcframework.zip",
            checksum: "902008ff813f037e85ed08e8fd0521d2a077ae11818217b4150b62bcc3b2ace2"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "a8b949b8577799bc5d3605a870e4d75ea0d86cae5e1c10a6787c8097e021a43e"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TapTapShareSDK.xcframework.zip",
            checksum: "4f58adc46c8004176efea5e220d77204b4c4cdaef40918915669cdb8a156270a"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/TencentOpenAPI.xcframework.zip",
            checksum: "60ae990781649109a694e05b9cfbe6debaf07e3aca4dbd072a0038eb95d7744b"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/THEMISLite.xcframework.zip",
            checksum: "95d59ad67550eec35526a972ad783e849010f367258f4bfcb2cc5dcf3396d847"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/UnitySDKManager.xcframework.zip",
            checksum: "ef7a86493d7899969327c5144632ac7337c3b83c4d91c7cf7e1287aa622370ce"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/WechatConnector.xcframework.zip",
            checksum: "db10fb5b0fc67ae1090583d91570608b70b65a563021e21710a5d88781cdeeee"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/XHSConnector.xcframework.zip",
            checksum: "bc126b90798017fa62cf38458366f3ef688849c761fb6eef9329f461429f75c6"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "03bbd47d4d6ae6ce95c1adf0d1125106830715043681f630e134029d78aab2a5"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/YTXMonitor.xcframework.zip",
            checksum: "4cb1edd4074292501e38919a87fd7f7abdda8d34743b12e90a2c73b9cec0de55"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1603271/YTXOperators.xcframework.zip",
            checksum: "05547f5c9368ddbc28ff35090edb97c73c223b47f84e31b064c192469a3ac414"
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
