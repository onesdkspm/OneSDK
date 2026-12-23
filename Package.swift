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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/ATAuthSDK.xcframework.zip",
            checksum: "e7e7edf9a8fa01a1cab709b7ddba1f94559cdcdd1ee8980553c4b8799ae9903a"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/DouyinConnector.xcframework.zip",
            checksum: "f3242019be3122e725be7c61a8985ffa18ae9462d999adebee972c9b48bfd1da"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/DouyinOpenSDK.xcframework.zip",
            checksum: "cf5a16421c542eb94a60ea90bb1d02b2aa24f9ceb2e9c590f9aa8a7595fcd15c"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/FlyVerifyCSDK.xcframework.zip",
            checksum: "ba0d28abbc9659aa0fb683f48230cec1562da40debb698985c95e960f1a10884"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/FMDB.xcframework.zip",
            checksum: "dcc518bd4c68860e6a2a6b572fc946877a957c209492c66fe4310f3737e50048"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/GravityEngineSDK.xcframework.zip",
            checksum: "2f38cc22dc4c0b1d20b843122d8585cd9f1b7717ad5b726188dab5819723fdaf"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/KuaiShouConnector.xcframework.zip",
            checksum: "c5dc69eb6362e4bd3b6fa4a0f110696b12d5db95ed3bb909c1c9d8a45bb89fc9"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/MOBFoundation.xcframework.zip",
            checksum: "6e37c2711ef6593575e7f094ebe93e4d9a0b16342fce06d3986e1ae308b2c845"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/OneSDKAccount.xcframework.zip",
            checksum: "a77be79353f31f6a8fcfde7384242d37cee736dad8b2cd10c17c514e2ab06771"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/OnesdkBaitianFramework.xcframework.zip",
            checksum: "21feef01370cb7cbd11283051b9563efd4f7dbb376a9b467b83b3ff1e56c7327"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/OneSDKCommon.xcframework.zip",
            checksum: "2fe063a6bb8f9779a0f2e8fae79fc9a69891b8cd2c0be671d47afa61779375af"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/OneSDKGravityEngine.xcframework.zip",
            checksum: "7145b887f777746bb6385d6d813764b6032ea41b3b41409d59d343a8032b62b9"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "74dd79a16d1aa5c8135dd84d590fa10d9e94c4f427c98e50da35d0433d660052"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/OtherPartySDKFramework.xcframework.zip",
            checksum: "811563340014a3b32b0077ebce9ac9b5acacb3e375de27ddb79278f5dfd4e8ba"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/QQConnector.xcframework.zip",
            checksum: "60d4da468aa2d7bbc9dbb831772958d1f68ab3d5ffd97ceb8abeb8f29c5170c1"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/ShareSDK.xcframework.zip",
            checksum: "c059292e174c5b12a81efd2d79c1f6efb0f8245a7761d7e64afcacdf3d7e13e7"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/ShareSDKConfigFile.xcframework.zip",
            checksum: "2ac5c88d735af7dce7cdb2fccca979680a55c013ff2e78e1835bd7a85541e02d"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/ShareSDKConnector.xcframework.zip",
            checksum: "c2e36c5d600af59c2bd0edea5fe008d39e0f1fa17b8408009e3b5e5642a9a5c4"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/ShareSDKExtension.xcframework.zip",
            checksum: "759d68f26a8b2671724bbe698a11f0e8c48dc3584fd27eb83e1e44091bf25d53"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/ShareSDKUI.xcframework.zip",
            checksum: "9a3f0d837063572a8710de96d87a7654256e73d69f5badfec9fdcb2f95f4ce53"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/SinaWeiboConnector.xcframework.zip",
            checksum: "5447e4d94196b9a5ef82e7e7b75f17da08c1a5f171ff47a30796f245fac0d98e"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/tapsdkcorecpp.xcframework.zip",
            checksum: "c8cbe6961a09f16e226fce85160b183ca51ebd2e06b282550ec40e917554008f"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "c41912490ccf18dcd9c74d88fcfdbcb481f55d52547ba582321b4da9fc7810d8"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapCoreSDK.xcframework.zip",
            checksum: "2345bef7805c458f064c5a2d28a8a35916b4784be75f72194d255d1ff839aaf3"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapGidSDK.xcframework.zip",
            checksum: "152f20352fb4b5a165db4e704e0ddfada7c246dca3b17f9d3a000ca1ad2f8a55"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapLoginSDK.xcframework.zip",
            checksum: "56ff2eb33a20d0d6c939c8626059d1b17a37e4234a9b449edd793476afc71eeb"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapNetworkSDK.xcframework.zip",
            checksum: "8b1c5124193c4d47126f659805134b1aba706b68946899f6f83ecbae91c596ec"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "4263bedc28f5100f38668a9495b705882cb5f9844d8298bf810946782a07a0c1"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TapTapShareSDK.xcframework.zip",
            checksum: "d540c834ca266cdd4f2bedd6ac1b0e4a718d82918ac6d444bf20dba65a752096"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/TencentOpenAPI.xcframework.zip",
            checksum: "b0a0dd52fec252b2571b8c04f2e2e9b1e113a58450a9f7f15fa6dd52366956da"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/THEMISLite.xcframework.zip",
            checksum: "7af6353028c257f71695fe826d1d2445c341a32362ad6c666bd6033a20211acc"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/UnitySDKManager.xcframework.zip",
            checksum: "849a850ec99fa1e2b8716a81835421febb2a74cef4253d4c097e1d78471b6011"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/WechatConnector.xcframework.zip",
            checksum: "c63caa8a25c9fce03eb2352152045224690b8b574f0bc3d669bd739a169cfe12"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/XHSConnector.xcframework.zip",
            checksum: "7042a8f17b1eb26f4f99da6e9ef8ae2888cdcc15d2448a52bd89139f930fc5bd"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "0a64852d4031e73a99a81a4adb833e727844faff8fd5bfb056b6ed53ba14e483"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/YTXMonitor.xcframework.zip",
            checksum: "5d818c869697c79bf5e3d6843926c36e4a38ce9dcd850ef83f609afbe6ab9e75"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1595401/YTXOperators.xcframework.zip",
            checksum: "4f70c909f9df58dfb341a7f6eea85a25621c6e9655ae1effb1e12ade471bd68c"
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
