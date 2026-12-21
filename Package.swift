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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/ATAuthSDK.xcframework.zip",
            checksum: "1873bab5ef86b22e146fce9bf3b992e4008bc1ea62d2213e8cfe018df76d09f5"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/DouyinConnector.xcframework.zip",
            checksum: "4bc92efc69788809893007d34be9a9c935b4e3cb550a5f1efda8dafa5b5da15e"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/DouyinOpenSDK.xcframework.zip",
            checksum: "11f99144e622f069439397243c90d6a36cab888de7c7b01b1a61439f1ad5f26b"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/FlyVerifyCSDK.xcframework.zip",
            checksum: "9bc105847e2087bd40dee6885797f4b5a1767d6df3745cfdfe54e9e246c97917"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/FMDB.xcframework.zip",
            checksum: "e358d1befbf63346daa445f04195b55ebf962ce4304516efb2526896a14d076d"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/GravityEngineSDK.xcframework.zip",
            checksum: "06cd1f9ee1e2e0d8045d6551d0fa7f4c1cbfc122e4236fa0cafec1cd7715a37b"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/KuaiShouConnector.xcframework.zip",
            checksum: "3d8a5b9a5713cbc3e81e57f319f36379db4c50d9b9219783650d0b69c21f8aef"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/MOBFoundation.xcframework.zip",
            checksum: "88a75a7090b61a1a8f2cbd98eac0d7e7a85507856517a1282084e068a99d0ba7"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/OneSDKAccount.xcframework.zip",
            checksum: "ac2be3087b84f96a7de4f244d0480d57e48e5ac857260c009b11a6986f86f356"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/OnesdkBaitianFramework.xcframework.zip",
            checksum: "fae6e45e2c6270a6815d3c37422f2ae1cc9934228bc74fb08d1711bd0e24b93e"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/OneSDKCommon.xcframework.zip",
            checksum: "45b2ea23044d7018eaabcf0784795bc540861170185830b3405d12d567280238"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/OneSDKGravityEngine.xcframework.zip",
            checksum: "c99b806005234ead69f3d689541809c47d203d45d24346a274973be2530ebdeb"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "204561c162e02fc69277a97011b0ff0e37000699ab03e0695440fb60e8b0a224"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/OtherPartySDKFramework.xcframework.zip",
            checksum: "228347074510d363b020e931110797c28782b08f48ab1dfc5dc70fa2e7724b0b"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/QQConnector.xcframework.zip",
            checksum: "177a5d9302997a7529c681bdb78a7181cafa61bb765f82dabd478f5268cc1b3b"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/ShareSDK.xcframework.zip",
            checksum: "f414f33c75a5b542e4903647c5c09faf0cf019e3de56bb5dec6982b1d6396c9f"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/ShareSDKConfigFile.xcframework.zip",
            checksum: "2e0ba2f260c414037277eefc8b0e3b594661ed6c6835d4d195325b4a018cb38d"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/ShareSDKConnector.xcframework.zip",
            checksum: "dec01cf57a021fbf94cd2f4469e8ef09ed403c16de490e9c0faf67e7e8d8df08"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/ShareSDKExtension.xcframework.zip",
            checksum: "86ef6c2ff5e4ded5b5bf76a20a679b64d519261ef0521ea6a2adfe61eefb0bb4"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/ShareSDKUI.xcframework.zip",
            checksum: "64dd39ba3a3f053dcd2c717bdec1f56f117d03ce5f3c20c1c10746047e97c1a8"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/SinaWeiboConnector.xcframework.zip",
            checksum: "cc82870b58c07a40d8dce2d0ae7be7a0d8b85d697c4dc61b339fdb0a08d0829e"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/tapsdkcorecpp.xcframework.zip",
            checksum: "2e0296fe032d694cf75510c30bebe49a70e06c20e20f93f5a9ca1208ec97eb91"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "b29e0020da609b794f9bef704aba8de0b0adffc593dc5d5d04afe305a6178508"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapCoreSDK.xcframework.zip",
            checksum: "695bc8c91295f7c36c5b2ef57f5ae85d2fed99f0771d534d4fe676690561170d"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapGidSDK.xcframework.zip",
            checksum: "018d5f59b8050982994a65a7ae0e05352a0001ab703e767b30751f0a4f13ad0a"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapLoginSDK.xcframework.zip",
            checksum: "902c74ffbef732d1d05f7a475a82663b3d9c539a2bf7a14cca926428e19728c6"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapNetworkSDK.xcframework.zip",
            checksum: "a2cb44da3abcee45d411cde571da7c96eedb4fd3ab15fa1cf9c4d1a7f7b645f1"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "7db3e4c5989c00077896aa7f14069e0cdc1a7de880e2b4640bc71b913df04999"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TapTapShareSDK.xcframework.zip",
            checksum: "e1d139faa6467d3573d27e478eea4c8486affbda3cb759e6fcb39cb7f759b04e"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/TencentOpenAPI.xcframework.zip",
            checksum: "a59aec712ad66ca8a8b9fd6e0988d68f2d2dcba3abbf60e22af6253df927e2d4"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/THEMISLite.xcframework.zip",
            checksum: "9c0241ec91b72dc6ef8b9bf24fc25d991bf050aa142dd4681cbdd8a9177a919d"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/UnitySDKManager.xcframework.zip",
            checksum: "e033e7584b56a05c8b72a60b5bbe7d4f560941eb4ca2da9194e2880fbac5213f"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/WechatConnector.xcframework.zip",
            checksum: "5d9678d76c737dd6b2848b42d05fded6b774759a7b57717bc4b31874f0fc4f2b"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/XHSConnector.xcframework.zip",
            checksum: "7a8095246a69fb8979aafbb8ef4106b77abac9355a0f7b7a27868847215e8e74"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "e66b513e7e5dcdcdc89ce422e8ad09d710c06376e7a9ea2f04e54546e0cb6333"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/YTXMonitor.xcframework.zip",
            checksum: "470826757de7d098f238ab9738fdd37624210e7b2605b68105a49c096ff2ff5b"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1593992/YTXOperators.xcframework.zip",
            checksum: "b171de209b235a6b2ead06dfee078b8d8a62176f9502c13b65061ea9c7fd9e71"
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
