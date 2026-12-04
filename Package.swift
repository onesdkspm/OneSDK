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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/ATAuthSDK.xcframework.zip",
            checksum: "a2b71769ac522d0f704a5f586a28f3fd16c58f6324fa2af25693bdaf91913276"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/DouyinConnector.xcframework.zip",
            checksum: "31374239e4514870a6b12326572ee863370260d926d97c41b880d6c691469704"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/DouyinOpenSDK.xcframework.zip",
            checksum: "086a09ee7cf603e423eef9cf868bd1322f065d77ccfb2cf5a2e12fc34eaff205"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/FlyVerifyCSDK.xcframework.zip",
            checksum: "b0912e5b4c2f80a34cd67790a019022ef36eebc86dd2d788b3546181592f9ecb"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/FMDB.xcframework.zip",
            checksum: "1c4f6825123bf4b2dc248de81dfa03ef9f6c4f11c238be23b1cbaee56474c785"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/GravityEngineSDK.xcframework.zip",
            checksum: "12f274fb1a804567bb8e2d5b967f536d454a9583b1ec3efcd3f489461bd437fb"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/KuaiShouConnector.xcframework.zip",
            checksum: "83deef75d578694f2c239b491776979c9a5d49b3cc5286b27d1d4d3d622abcd6"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/MOBFoundation.xcframework.zip",
            checksum: "05df632bc07f8fd44806724ca00db954606fa98f5481daa58f8cd25b20a6095b"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/OneSDKAccount.xcframework.zip",
            checksum: "368c4b2476c2af30634cd6b5c8f8f9ede773e7dbcf62f2471491f0ff20ebd89e"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/OnesdkBaitianFramework.xcframework.zip",
            checksum: "c7304c58a69d1b96c41c76205cbcdd3aec2e24191b390a195d36a55608547b1f"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/OneSDKCommon.xcframework.zip",
            checksum: "075f277c0be001fad408c702bcd279fce31d1e505dd88dd32498855fa2278459"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/OneSDKGravityEngine.xcframework.zip",
            checksum: "1a7b39aa0ae6668f9c1e6fcedd1ef8aef160feb6bbfb198ee80982426e281718"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "1a82f7b6acfa85abfd508d9ab1df3ac312c69e57c6508f040d80e1e2d375f6d3"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/OtherPartySDKFramework.xcframework.zip",
            checksum: "5d51ce8f19a583a65a236e960bbe6e156fa45260ca5b5648be24b15f114d942d"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/QQConnector.xcframework.zip",
            checksum: "bd19065c79f1c767fc344892f5d3b3630278c0ceec457be3144d66a722eb5d75"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/ShareSDK.xcframework.zip",
            checksum: "d83b6ba5eb7c0dbd751b4a3ce799c3e537ac645ad1e25c57084d1d55421c543d"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/ShareSDKConfigFile.xcframework.zip",
            checksum: "091ba1f13e3d8f66c4dbb18427d05932becab9d4516cb9da458bd6bc716e1613"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/ShareSDKConnector.xcframework.zip",
            checksum: "912bf1f9fea5feef46376163c21a1150188079da5f999deb8a01d1ad55053c63"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/ShareSDKExtension.xcframework.zip",
            checksum: "cd7fff93a427b0262ac1a23367896721abc0b06faa7f22342c6acec3990e353f"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/ShareSDKUI.xcframework.zip",
            checksum: "0e7929db5d9070b213d390023d31479211839a711fb21135882774d480a128a7"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/SinaWeiboConnector.xcframework.zip",
            checksum: "f07005ac391b0b06f18c12b2f5037183ede3eb9000107878244b658b36a9087b"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/tapsdkcorecpp.xcframework.zip",
            checksum: "52c26825f5d0b81c86607fa9bdc28cc04fd4ebe48baaa82622532be17c72920e"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "7b71e9c9262c492b6e07751184a4f7aef52d0eb393ee0fe2dd838789d37e57de"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapCoreSDK.xcframework.zip",
            checksum: "a54a1541bb5fc9e6cb2142acd98be64c6f4e67d17a21cf60226ebe006c5be773"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapGidSDK.xcframework.zip",
            checksum: "c3c86f289ab185a4d9f288e66b125fe6b3d470382a20d59e66a5abe0ffcf847c"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapLoginSDK.xcframework.zip",
            checksum: "4507eac03b7da63502cd75f26354c897f3eaef6ba99a450bf34092234bccaeb3"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapNetworkSDK.xcframework.zip",
            checksum: "05b24635afca50f38e364f0c125cb467cd65f87fdbdfc7fd706673656b8e17fc"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "c049b0cc505dd1b94ddaac78c62d23618c6f3ff8aa6c11779154ff0a75aae68a"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TapTapShareSDK.xcframework.zip",
            checksum: "20420c0197b01cddfbe13e2035a69f664ce7d1a9aee6e87393b13106f157facc"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/TencentOpenAPI.xcframework.zip",
            checksum: "49b469a35b3d0ba744341ebe0bcbbb680957e8eb101a158576ea06b50cc66c3a"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/THEMISLite.xcframework.zip",
            checksum: "cd7cf34d40e82bcf11826731b29cc641238342f26812d6b5124423b5515242b1"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/UnitySDKManager.xcframework.zip",
            checksum: "5ab988563c0f7e7b752db8a1ebf2a709db58680b44ff1556b9ce60906d062c34"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/WechatConnector.xcframework.zip",
            checksum: "964d25363766a22b9a3b12440ea52ad648b1043ae9d8e5c157a36710865103cf"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/XHSConnector.xcframework.zip",
            checksum: "d8ff94c3cd217a26d7cdda4f757593c619334041121845ba8d3e1c56652f5fd0"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "45ffa01e90cd01e17f94fa61c6b2674efe619452dd1b4bbeeb88babc71e03f12"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/YTXMonitor.xcframework.zip",
            checksum: "4031d189ccd8c476d3be67e761622b2c8583da05667080885ec82fc47a1ed84f"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582765/YTXOperators.xcframework.zip",
            checksum: "ea80da725c9f7191079c5065f451e26d815dff18e9440c8510ac6f216da193af"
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
