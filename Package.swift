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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/ATAuthSDK.xcframework.zip",
            checksum: "1998b73164f565951faa079ae2aada247aaafab0b526639a9bf12f8aa9e68171"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/DouyinConnector.xcframework.zip",
            checksum: "a24b7b74ff487b787a9c1d87dcabffbda6c11f7b1d7ef6c760a61f7381b001c5"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/DouyinOpenSDK.xcframework.zip",
            checksum: "df6ff25ea2beda1b4e5f3ee3c796b2e697170023bd266dd91a9496bffd1c99e3"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/FlyVerifyCSDK.xcframework.zip",
            checksum: "6acd80fb635de86a850c5d6eb39f7634ac7faaee33c902309b3c318f44919349"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/FMDB.xcframework.zip",
            checksum: "75d600690780582bdb53114fc36904dd49afe44b001aba6d036a373cc50b242c"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/GravityEngineSDK.xcframework.zip",
            checksum: "2ce285cdeefbdcd6759d95879a1c741cc6b6e6af951f929c195e9c7bb782e0cf"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/KuaiShouConnector.xcframework.zip",
            checksum: "993f88da6b2197d2acd8f2a99100df5a862f2e9062f1f70fb2ac7d67733dfb54"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/MOBFoundation.xcframework.zip",
            checksum: "4d26a129aafc99cb3595f0e0c20753343e522e921efbbc4f08ae3ec287c7a829"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/OneSDKAccount.xcframework.zip",
            checksum: "0983b5885b44d7e452c241399fbd0069bcc33be604bb354de3bf215258983bfd"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/OnesdkBaitianFramework.xcframework.zip",
            checksum: "32c40705c336d6d01e4939fade56ebec121be2923dcd6f348ee1c680d8e1f206"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/OneSDKCommon.xcframework.zip",
            checksum: "9cf14d63237bbf03776f94965d88591efc1bfaad8542899f1f949098edb3add5"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/OneSDKGravityEngine.xcframework.zip",
            checksum: "1c89cc9e450bd63a8fb7ff3c5f41332dcdc3c4ffbb8508a5a3ae62cb646cb467"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "08e94d97a4edca146b70148678665f84859d2512ec162db083f467e7d3156598"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/OtherPartySDKFramework.xcframework.zip",
            checksum: "81cb9f1ed29096b618ef28b82974c0f36dc9360b722d8177e38fe825d18b004c"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/QQConnector.xcframework.zip",
            checksum: "a4a2e27283c33e30fb2b6266adbbbb28a6168766ef99c06d96576c01369111cd"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/ShareSDK.xcframework.zip",
            checksum: "fa39bb43a118b5cc428af3049155ed1428a0fd030d5b4797b8484300c471ac44"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/ShareSDKConfigFile.xcframework.zip",
            checksum: "70a90605b514f1ea4911f224384bb7c25ec37b695c5adb830c51c10c05fc54a1"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/ShareSDKConnector.xcframework.zip",
            checksum: "fa6976a0ef68cf9f44d8c342bb51d6e7c7a5bc2cb4c8098573dcca97f6063f31"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/ShareSDKExtension.xcframework.zip",
            checksum: "1df74957c1833b2dd8ef5e77aee0e204621dc705902257e4ba5518a93d8cd662"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/ShareSDKUI.xcframework.zip",
            checksum: "0760dbd8967c418e826fe972f2152cd83d17b3069604ed31a8af957bdb183a2f"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/SinaWeiboConnector.xcframework.zip",
            checksum: "967e05a3ac9ec945938556901f69e2e362e376e6aae7c3dacc8ca65a97c451e7"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/tapsdkcorecpp.xcframework.zip",
            checksum: "4b5c5d85ec2b851b47eaff2ff85da89544a61efc78b41c63902810700b04deb4"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "3a5149dece6c50f1ef728e46b766689b4975ee1aa665de31b8aff5fac1ab29e3"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapCoreSDK.xcframework.zip",
            checksum: "9feedba85bc7dd858622b17187484f74bfb76ee82dae34c177ec6f4e0d00ef69"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapGidSDK.xcframework.zip",
            checksum: "3acab7c8127f741d2b19c6416df6bae61a3dfd26196ab0c80da6c9e5fe4da0e6"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapLoginSDK.xcframework.zip",
            checksum: "18a2a89ba70eb9e8cab5205b841819f7ae79bd0831a62783025fc9158d567dfe"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapNetworkSDK.xcframework.zip",
            checksum: "922c3d44ea1e7e2131453d81b2b51fbb28effce22f4b40f66cd92d385517538b"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "a1aa81875a6e0bfdbddfc4ea6b75d462ffb9c06ffccc6201a03c77a5c9de91eb"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TapTapShareSDK.xcframework.zip",
            checksum: "a1693e586fd219a87e2e04cbe226b6b620052c81d7e7931007b9f314503be245"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/TencentOpenAPI.xcframework.zip",
            checksum: "411bad592dca78fdaaa1601875377e545072ef74186801f8cd0750469d56c43a"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/THEMISLite.xcframework.zip",
            checksum: "f38fd56339518dd12d2752f4d5d760671c7602c4ebda72cd5c3e50dc8857ec04"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/UnitySDKManager.xcframework.zip",
            checksum: "a84ea813b493cfa117cf6bee63668d68a1e87677946c3fd22834607e3f351d37"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/WechatConnector.xcframework.zip",
            checksum: "2c04403eef5979c0a7f8c4811a108ae251170e08dccc671c25af4a8bad657014"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/XHSConnector.xcframework.zip",
            checksum: "0e32c9e88a4c9bb98e1eb397d94bc4d327582b7a9e4f72ed1e30056432612341"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "07c3d0d7c09d3d3c99500103f9bf0e3957d31065f99570b6039f170e51ba2882"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/YTXMonitor.xcframework.zip",
            checksum: "d1230605418ddea7638ac2908d298f07e9fec672cec92c1a616b9f62e8781661"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583973/YTXOperators.xcframework.zip",
            checksum: "54049cc7ae7e8c371d6fdee40b07c12d3d1c7ebb0648337d5107797b4d0731b1"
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
