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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/ATAuthSDK.xcframework.zip",
            checksum: "7a1ea6a591f2551c7081617733ee7f6754220687261cdbac7fa8433cee4845e4"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/DouyinConnector.xcframework.zip",
            checksum: "7307753ce234e4a39401bcf9d474e8cacc43657f52d3deec53f0c6e60f73aaff"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/DouyinOpenSDK.xcframework.zip",
            checksum: "ca12ef2f696f1f7d921adc3187bbfad36df605e5f33b3d7da728ab08de5ec61a"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/FlyVerifyCSDK.xcframework.zip",
            checksum: "9c3bff76c5614406793425b93293a73dcb906a70ae6eb0b3b39df8cc0d83110c"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/FMDB.xcframework.zip",
            checksum: "a877b194731badb39874613f346fcc32acf9c59b6ed0b678beff0aae0834735f"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/GravityEngineSDK.xcframework.zip",
            checksum: "8697920bdebdceda73eb2cbf79a150f1f3b5ebd814ea42ae43887336adb3027b"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/KuaiShouConnector.xcframework.zip",
            checksum: "f1e7eb20c68f2db963d25c1cbc0565334bb0f771db515b264c08183099f556c5"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/MOBFoundation.xcframework.zip",
            checksum: "f379e84822a40b8216fc40242642ccf5e25eab4d8543c28bfc8859b7f3f41026"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/OneSDKAccount.xcframework.zip",
            checksum: "f2e4208ee9c4370015764ae3943151c05d3f773b85051437422a9d4b71fff1c7"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/OnesdkBaitianFramework.xcframework.zip",
            checksum: "f579940fdcb5989eec293ce77f9aac415aa6177a302218a1149103c529c0d384"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/OneSDKCommon.xcframework.zip",
            checksum: "82b1d703aaa9784550d7f93e20662b08ef4e68abc638013ae660b40ddc3b81c1"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/OneSDKGravityEngine.xcframework.zip",
            checksum: "0bbb2df6dd433be3fbe9027e0b2a15e1edbe67d3a08de0279cf17b63ec16235a"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "78bcfc844f3f96b733ca29fc32678b5cfcd9e3d43ae826543a4d534365ad2ed2"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/OtherPartySDKFramework.xcframework.zip",
            checksum: "28199f546fffd9c24e447db150fc870fd7404905bd97801d066e23154b917ebe"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/QQConnector.xcframework.zip",
            checksum: "a60b2031ffcf76555ae287db28fef13de05544d0eb8225031f97c4ad4b3a0dc3"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/ShareSDK.xcframework.zip",
            checksum: "daf2b8f1b15498e014abc47aab9c2cd39bd3f4c8a87f5ac50eb7c34d764d5913"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/ShareSDKConfigFile.xcframework.zip",
            checksum: "ee787118fc034fb0969ff5d2790111e46c6e190aa1beb5eb9b8476a5ee70420e"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/ShareSDKConnector.xcframework.zip",
            checksum: "33e03f3f8452a911e1def10a047d6ce6979fdf50474ca53d8ea5e1d52cca3777"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/ShareSDKExtension.xcframework.zip",
            checksum: "b734feca228aa1b9394e19e5febf0101fa047f56e7493494b6f55a03b2d5c506"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/ShareSDKUI.xcframework.zip",
            checksum: "23045026a4028f0aa64dd097a41b16964dd0cf59227b0f6555f7dde45235a66f"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/SinaWeiboConnector.xcframework.zip",
            checksum: "b02019433472266d12738699a936f54970d410f31796dc641296db73ef942193"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/tapsdkcorecpp.xcframework.zip",
            checksum: "644c26079ec4015e286ec92bb73daa614974c314ba6e033d84782eb70803c331"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "08a9f1ed488b926dff0d5145a0dda8f6356ff6f75e28bc773122876981f98766"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapCoreSDK.xcframework.zip",
            checksum: "924529bfd2fb96b282ed2ae661f389527952009d864480e03edc7f67e8a5fe1d"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapGidSDK.xcframework.zip",
            checksum: "ac361bf47f7f9d55610b0ade901cac14a2681f0772804756bfce4a663738355e"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapLoginSDK.xcframework.zip",
            checksum: "0d35693b98153c7acb9a8acf4dc422a00389e58c91babd598dad2ea68c7fb041"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapNetworkSDK.xcframework.zip",
            checksum: "fd58f847599a03eef35421aeb63a22bd748059f0be68a0ab67fc28a97c995f55"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "de5c845b1ed1d1596d9dee406114d89a4bde7e093cc6c9d3a56a0e048ded2244"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TapTapShareSDK.xcframework.zip",
            checksum: "d3c9e2289bc8f84c3df94a0e713c7c82f248aa5a278b34a71991339dee46f837"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/TencentOpenAPI.xcframework.zip",
            checksum: "9e9c530fd881c4df0c1f434639049c4b042eff6ad04640649a795691058408b6"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/THEMISLite.xcframework.zip",
            checksum: "e34c55095c62778d41cca3d3cf5158c9440c1cfe28fcec463717a0aaff03cd83"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/UnitySDKManager.xcframework.zip",
            checksum: "17657c3ccd927bf49ad4c109e537fa73239992bffed255a9b464a29ff74df7bf"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/WechatConnector.xcframework.zip",
            checksum: "1e2ca40c6b262dc1758f1b2f8ac52ed228d351ebaf133b61a4f9038654f1af2b"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/XHSConnector.xcframework.zip",
            checksum: "34d38fb9c49ef45c4fe3767b908c4d5500174aeb4a3830bf24573ccf9631e449"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "a4bba10221309a6be0dd8a222bded78073b326df2bc6a02eedde8774fb5141b8"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/YTXMonitor.xcframework.zip",
            checksum: "34117769132c845dd06440500178caf4b71e542c1aaab43f9b240e461e484eb3"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1578393/YTXOperators.xcframework.zip",
            checksum: "0b5176194eadc082d2718f9e2159c14ed360fe43b8b5cf67afd1eb761f3aae0c"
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
