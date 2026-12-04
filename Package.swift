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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/ATAuthSDK.xcframework.zip",
            checksum: "6798348ab055866d4fe0eb9524f806fadf12fea63a786da25bffbad02a0bbbe3"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/DouyinConnector.xcframework.zip",
            checksum: "ec93a78734637b617aa0b062499c4422718479272abe107dac45ebba1583d9a0"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/DouyinOpenSDK.xcframework.zip",
            checksum: "6212579594ee7b108b692e082f1ec7cb38d2978161c74d4017f0350b78e61e28"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/FlyVerifyCSDK.xcframework.zip",
            checksum: "e87e991435bac4865a9cecfbb5747a2f41574bfdac2ff519ef5d3d71450c8136"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/FMDB.xcframework.zip",
            checksum: "b5403d2faf486a017e0d4e66b47d522632d50e98f6edf6cf561154731ca5f060"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/GravityEngineSDK.xcframework.zip",
            checksum: "8caffca1c864ade62846fea67b5f157c889559822b195f50742691158bc19e57"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/KuaiShouConnector.xcframework.zip",
            checksum: "eff4aebcb65c36a189014830f55f93625f2507dc4e6705b5077f38000cb502b0"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/MOBFoundation.xcframework.zip",
            checksum: "d325a36540a1bf7a1d856ac8303eeaf8fd35a53b0e2a7a22d1ffbe7f9c3c14eb"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/OneSDKAccount.xcframework.zip",
            checksum: "f88da48d3e0571867ddfb10853a3d6bbfe25abad7a6879fa56f89f3aec2cd6ad"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/OnesdkBaitianFramework.xcframework.zip",
            checksum: "29cd49a8dcf504d060fe3253e704a996793995caf7d0af88aea4d0feb5cc4d21"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/OneSDKCommon.xcframework.zip",
            checksum: "379f72bff5fcaa71c441a4ae0d9399fc332de9d0ad35d4d0c888e3773d4daaa8"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/OneSDKGravityEngine.xcframework.zip",
            checksum: "bd4b802ef82a1bd56a44059d8d4a3d4b9a542c954cdf38c01143edfc516c0eb7"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "414722705e36ce6fd84a1164801c191618474675f727310d5bded7b770302a13"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/OtherPartySDKFramework.xcframework.zip",
            checksum: "cf9fdb447c16d9abe653c73b0e8a51f23eb1d5dec8722fe56b147ef4653c148b"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/QQConnector.xcframework.zip",
            checksum: "77967d4870dd35f23950b1a15e3456fc48e15af66c11ef64e82f638ed6ae863b"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/ShareSDK.xcframework.zip",
            checksum: "a841802e1de2829ea0c19f773b8eabe479120fa35e2655fbf39b881dabe32d61"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/ShareSDKConfigFile.xcframework.zip",
            checksum: "a10108e4481ca5df4ac946eb52a8cbe074a969bbff13f83c0b684d91b60c73e1"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/ShareSDKConnector.xcframework.zip",
            checksum: "0aee3457301df76d2e5f0ce48e9b4bcf628b47b7c764f671c4a0084830ec6dfc"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/ShareSDKExtension.xcframework.zip",
            checksum: "bf6ec7ba13a6c7d265ecd2c74361013e10d24f221aab5d041402dc926feadb46"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/ShareSDKUI.xcframework.zip",
            checksum: "412d80c3ac430ec1125a0339985a06e65c9dbff2b2b481e9fa672fd29ba379f8"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/SinaWeiboConnector.xcframework.zip",
            checksum: "a431f820a0921d4c2b1e8e0a72fd9ea683219f0e11eed8cc3a140950e978366d"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/tapsdkcorecpp.xcframework.zip",
            checksum: "d0606dfa602745d8643e6ba1a44a1a1f0350bafe0d9fbe6cf313dbd01efe4fd0"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "9512772c19244d07499bd8060da9a9f92fc9e2b3d5f576dcc68d168abbba02b8"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapCoreSDK.xcframework.zip",
            checksum: "15aa961b875a9107b707ec932302b6c5e010f7ae07cc25a883e7bf18f3a4d6f4"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapGidSDK.xcframework.zip",
            checksum: "67006d61b1f12b792b284efe75ce3d1863e5aec980bbb57a12a3c937c800fd44"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapLoginSDK.xcframework.zip",
            checksum: "aa5b23ec2fb30eaeec3e87dc341a88d3e059a26888a5c5b91de842a60d0e709e"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapNetworkSDK.xcframework.zip",
            checksum: "1bdfb6823524c0d93a5fa0ba42793a7b6df1e55952cb79f887a278aa10ed033b"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "1a9228b186d3f7d67f50c6444f2946f48efd30105c61693f14f6cebde4062d84"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TapTapShareSDK.xcframework.zip",
            checksum: "2dfd0915518608f23e9d2f866447d38d919cb8cc850c06b2f48b2ae4092f4ab2"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/TencentOpenAPI.xcframework.zip",
            checksum: "121e171c5e042fbf5fe00ec8911d785b54ba87f856b6df7f5902e096a27a2324"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/THEMISLite.xcframework.zip",
            checksum: "346a1a62a86ad0b23fc9885a80a52bee57bba31caf3bcc1401cad24c575c5896"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/UnitySDKManager.xcframework.zip",
            checksum: "50c6dda5335eebb50f54448d6b9545fef7229e1dae252ec5ff5dea7fad6f35cd"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/WechatConnector.xcframework.zip",
            checksum: "9972493cc288be37f5a77b9e65fbf8736ae0883b7f61d4aa6f4dd9d286b08f91"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/XHSConnector.xcframework.zip",
            checksum: "ce1bbd7bbcfe588baf8224dde24b5e95f1dcdf43c44753da2cfdca221f6cbd72"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "dfbf01ebd4a065bd8c048ac5fb6c7d34d3872ec0aeb911f4527969f5a87671b9"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/YTXMonitor.xcframework.zip",
            checksum: "79c1c57bc95757834dfa50b02e23eaaa273d3a14d486c6116a91b2a60e230b2a"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4-dev-1582766/YTXOperators.xcframework.zip",
            checksum: "458c83e23ce742c83e4c30dd7ec628520e2245b58d0edbe00a66aaa5b1137780"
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
