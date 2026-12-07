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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/ATAuthSDK.xcframework.zip",
            checksum: "f7157a6b294a47c9727a2e5386583d00f706834dbcf835f9beb53b9a1ab83464"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/DouyinConnector.xcframework.zip",
            checksum: "c6d4ed4dd0acc9034c371bb6cca708e71ba27ef59b2e59d33848da0eb38d68b9"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/DouyinOpenSDK.xcframework.zip",
            checksum: "7c9f5c2a20d2b27071d2cde2d8bc543b7b8881fbb176c1a05ae4360baa77de72"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/FlyVerifyCSDK.xcframework.zip",
            checksum: "313bdcad9767c9a7a23d7629c2744cdf80362b52e97f28f8d6113283de0f56fd"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/FMDB.xcframework.zip",
            checksum: "933ca8bb9952ff504b88cf660cbeafecfdcfc01e5f83c67b754d90663ae52e53"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/GravityEngineSDK.xcframework.zip",
            checksum: "7479ff12d5fa613e5cab998234a4a811a41d04010f2dde311a90a3395f2fa86d"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/KuaiShouConnector.xcframework.zip",
            checksum: "3a2f536649b10dfb03b6bc627ef6181c0c762abce593713ab55e8cf1be2ae75c"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/MOBFoundation.xcframework.zip",
            checksum: "39971212ddcbcdc0f834188f29700704be99dba738f54bdd772432259b1b57d3"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/OneSDKAccount.xcframework.zip",
            checksum: "c111488aea08a2ce6170c02c77296ba6177e59fd451e7fda6dc8545c88b29b02"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/OnesdkBaitianFramework.xcframework.zip",
            checksum: "e4ac5d4851efe3e1e527a22ddf31759befec6e9c1f257d10a031ecbad4d4e156"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/OneSDKCommon.xcframework.zip",
            checksum: "a8ccb5f5ad4c197812f85719bb9f921204c51201beeceaf9ab32825d5b3f9020"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/OneSDKGravityEngine.xcframework.zip",
            checksum: "1f0d47ebf6ee326fb9ad17d385f587c4dabd9ab9a8c48a5e2dfe69f1d29a7382"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "4f88b9c6da4b6e9dbd9e253269b1b86e6d8f8dbd821d96e1e8af82f6853d0a77"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/OtherPartySDKFramework.xcframework.zip",
            checksum: "180e32622279e5262b3cdf561d93d0302f88dd8ffd3e9bd891a46848bc6ae646"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/QQConnector.xcframework.zip",
            checksum: "cd85d8c36908d1062f592de4009c71f8b3e5ce4e75bafb9a00e62d4b9f42980a"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/ShareSDK.xcframework.zip",
            checksum: "72e264a50cfc5b99711fd9bac5d4587842e86cd8867f1e5d6dcee3f9d9b7e89d"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/ShareSDKConfigFile.xcframework.zip",
            checksum: "281d31040a82e9f30297d80d2bced07761c9836f4ddf11d240f19b82e38b859f"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/ShareSDKConnector.xcframework.zip",
            checksum: "28158a65ca4cc3233a391400df1fc3f49bdce5d7d467a9009e9bced55ea47cb0"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/ShareSDKExtension.xcframework.zip",
            checksum: "b5c2211d3800e83f97883a75dfbfd622926d4c90a82ad9942a976a0f7098d747"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/ShareSDKUI.xcframework.zip",
            checksum: "91d72dde712a337931efccbd66827a4bc45fe664d773e07a5eca485bbebde4a7"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/SinaWeiboConnector.xcframework.zip",
            checksum: "eeae1e6cdbab65abf79da67fe3f1651c4fd2e0d141cd5928b646d63f626fb942"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/tapsdkcorecpp.xcframework.zip",
            checksum: "ef8a2e6b9331ac677ede753eb06b5d3b6bed2cd101ef52ec113e51383508e4da"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "bf4bfb45156339792e6017537bb728d280fbb19a901358bca926ef915315f4d7"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapCoreSDK.xcframework.zip",
            checksum: "434e0e704a2e20f4429c55979323fb5a373f7b35af13f9d246ab72500f459378"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapGidSDK.xcframework.zip",
            checksum: "1cb6c5cdb740ea170e4393105bbaf512b44657436d7291438c47ea0a402e17ab"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapLoginSDK.xcframework.zip",
            checksum: "7befc2b7097f155fa4efdd5433eadcace3ffb53a7ee168370eaaa30c384fff63"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapNetworkSDK.xcframework.zip",
            checksum: "62ad1a1b06f0eec5a483a35169faa794ec91425dfbdc92041581b9d63aa769f0"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "fd166d4de553a8c3b054425cb91be24e0aa67fddb2565b918546fd14568c1bd2"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TapTapShareSDK.xcframework.zip",
            checksum: "de9db90400578b979aacf6007c4f80be74f2737693364733752a1f5afd7347ee"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/TencentOpenAPI.xcframework.zip",
            checksum: "192525fc17443b61f5aa177ee44aa8083fd3db13562929957835812050fed3e2"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/THEMISLite.xcframework.zip",
            checksum: "868a49111711dbd75f085d016e9c3e8de2e76a49bc7f0762c78150c645968c29"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/UnitySDKManager.xcframework.zip",
            checksum: "c434aec6513138c8f3f9811ce15a534bed7065582a620bdcd88f0a8edd38b2bc"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/WechatConnector.xcframework.zip",
            checksum: "b69a50597f9883f391255dd0016aad6e1304db32e4a3121bb511e22e1b3211c2"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/XHSConnector.xcframework.zip",
            checksum: "76adaae1690888b11d65a382369b9d0696b2bffdca7f5bea86e447007aebb34b"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "772694b306a475d5af5a087a1beebd08b01e849b853017f9501a69880c419071"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/YTXMonitor.xcframework.zip",
            checksum: "da38ccfec76ba853713d8a21c2a2f20a33067089dbb2083dd4e00b67f82b9ff3"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.5-dev-1583670/YTXOperators.xcframework.zip",
            checksum: "09b383da54d1a97c453ad20c4dff48c9eba95975c444cd9f6195cf9b753e8106"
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
