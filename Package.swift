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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/ATAuthSDK.xcframework.zip",
            checksum: "2b85eb922731cc4ad3ec545726416e147be64e4cf9a94941eee3ade4d6b819f9"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/DouyinConnector.xcframework.zip",
            checksum: "4cb6ce29df5c5023c453821937d4dc90a4a3ec03589a4ba409582438960e86b2"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/DouyinOpenSDK.xcframework.zip",
            checksum: "1d2fb864502a27db04fa0ac3e353d322106a7e988fa9e36a57d8554714270175"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/FlyVerifyCSDK.xcframework.zip",
            checksum: "fc006810aab0aa36dc7d47f453ea63021a97632d55c80f4819dbed521166e722"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/FMDB.xcframework.zip",
            checksum: "d2bdb5449c9b908772652c90773afeaedec240c4b3298bdef4a8bae0e2d067d6"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/GravityEngineSDK.xcframework.zip",
            checksum: "341115cd3accc229973678cbc44f81feb8825e2cf0da20b0aed683f0f83e69e5"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/KuaiShouConnector.xcframework.zip",
            checksum: "317fa97e24c98cc30bc670de213d540a230695e3c8feff2a6489bacce881ddc5"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/MOBFoundation.xcframework.zip",
            checksum: "4dbd56dbc24aed059eebf8708cd234b80cd1d3d4a16f966dde54d1f2a10ee8b6"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/OneSDKAccount.xcframework.zip",
            checksum: "752099cac8d953a3575e8fc71a7ee30c2a83d02c2d30b5bcfa89efaa320cbfce"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/OnesdkBaitianFramework.xcframework.zip",
            checksum: "bd96fbfc6da22e4d17478262509c53bb55ffcf5a6bc82229d9099472c0e5c84e"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/OneSDKCommon.xcframework.zip",
            checksum: "9246c7c853007caeeb31abd8238f4a64e9458f09f6c0f8fd863be5703cd1a506"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/OneSDKGravityEngine.xcframework.zip",
            checksum: "45b44a00b977c7b2a152e5990277828e86616432129a52f4ae38080dc0a4ee9a"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "1c59208943488475b381f4966d825f5bbd66e8eec36de0bce206378b8080d1a2"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/OtherPartySDKFramework.xcframework.zip",
            checksum: "6eb6e01621cc97e5cb9e4b65620a7f13a8c247bc25add9bfdd12ce687c179d66"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/QQConnector.xcframework.zip",
            checksum: "c938cf5637acc4f5292a48d892e849474dd9aef200c7589c5d81f3f1fd72008c"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/ShareSDK.xcframework.zip",
            checksum: "a9f8854408c4c521430124847672dc443ba926f2d0c27621978214d3aad4e34e"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/ShareSDKConfigFile.xcframework.zip",
            checksum: "b857dad3d048f8fdee59f0532c65adb675455379fdd53ae66c9445ad6fbfbf36"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/ShareSDKConnector.xcframework.zip",
            checksum: "9fc0f8bceaa411d93c17632d3b8ea6ae095dd4daaac0ca1e191e617ef83e274d"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/ShareSDKExtension.xcframework.zip",
            checksum: "696530a95a0d7b07763a6a9ce13c0869cface593e04b85e11199a707c7522453"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/ShareSDKUI.xcframework.zip",
            checksum: "7a245e43b8b2db96c6c8840a65fa8de5e43328557c467b6f410234b523ec4437"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/SinaWeiboConnector.xcframework.zip",
            checksum: "3daaddaeead73b0fd60f3cb1dcd2c9d515f014e012be5a6d4b894e6e690d11ad"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/tapsdkcorecpp.xcframework.zip",
            checksum: "40ff5a221763208e606931534ed86af1f638c395eb516032fa305e083f52b9bc"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "760a0cc2ca1444127cadaabca7e4ee6b58e5b620262cf5d6c4593dd6401e3ec5"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapCoreSDK.xcframework.zip",
            checksum: "39d1c3685d4addfcf139a0ab7fdcb918d882aeeecdb943d13c1b098ec44b261f"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapGidSDK.xcframework.zip",
            checksum: "5b4a7cce4dc4b6b750c062fb41f6d83e5594b40c95f3f477d50f707bba2b5f7d"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapLoginSDK.xcframework.zip",
            checksum: "f0fe460fab2fa64d27c37c466d76f48e4a655db90624562993086a52fd96c7bf"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapNetworkSDK.xcframework.zip",
            checksum: "6c2d208b59a725bd9f385dd9117d431f9792eb1ebc4e026893abd0be3c777d0f"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "a540382414393574707c341cd3c29fbb19a8347c232ef120240fa0b65b671e94"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TapTapShareSDK.xcframework.zip",
            checksum: "b8861452e401fc4a6c56a085d921f4b923c07d3e74f5140a30c4ede56bdff81e"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/TencentOpenAPI.xcframework.zip",
            checksum: "06ffcd916165c50bc8f7b3d967eea5d5991fb90245f9d024f3406652e9acbb28"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/THEMISLite.xcframework.zip",
            checksum: "3c397791bfb4a8fb953f5a62428248da9329c072e5f1b1d7f6e8dbe6095a4930"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/UnitySDKManager.xcframework.zip",
            checksum: "1c992d9dfe962d6d7b3300f46114ff5be29d2aa81d0c68c431a36701bad3001a"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/WechatConnector.xcframework.zip",
            checksum: "66a1f45f25b84d36155727d93dd7517277170bc9bdad4ef3fa3d2f923b8ca82f"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/XHSConnector.xcframework.zip",
            checksum: "c0b04f67f5ff30aae2a902ff91d428210085fdf40b0c8f78794a378908178f9d"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "37361fa856a099a7c8fe7c5c26f29b45bb9968943206443d2e3f3a5d57de823f"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/YTXMonitor.xcframework.zip",
            checksum: "3cd3e9aa1846d1607c461ac7af38cad18bb2ad9c599fb51fcc47af9e813353df"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583664/YTXOperators.xcframework.zip",
            checksum: "79d97b0bec45a1e47917afba95083e87d3ade5d0866100ea64782479a6b62605"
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
