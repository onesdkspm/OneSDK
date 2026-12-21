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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/ATAuthSDK.xcframework.zip",
            checksum: "a63c16dcff3b6ee2ec95b0c85785647db0ace51a9bf761c1e9880508ab262b6b"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/DouyinConnector.xcframework.zip",
            checksum: "4c7fd2a6853d7d78f3471c6f43f70136e507c7c3a040bb31b050f53d0e0c772d"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/DouyinOpenSDK.xcframework.zip",
            checksum: "effe32b4d6e0b65ad51d21283e87e1924cac44b618181d590cc18cf15dbef937"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/FlyVerifyCSDK.xcframework.zip",
            checksum: "ca6f041fc068b648e06eb6bcd0421c3c82d4aebcce4b1369977d7d2bae4ed99b"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/FMDB.xcframework.zip",
            checksum: "7d8ceb1dbc9069c1133f1d484fcedcb9479f9052fe32e1a69bae433f17e00170"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/GravityEngineSDK.xcframework.zip",
            checksum: "10218a1ee434f558c3a064a0065550332c43217523f0da372e90ef7fc9c56162"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/KuaiShouConnector.xcframework.zip",
            checksum: "5f9ed50c3f302a49abb7bcb8a281c7e52861b0f3b2c074073bc1ccb272d03fa2"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/MOBFoundation.xcframework.zip",
            checksum: "d2a17175917b53e3c66cf5cd3347949651af2c792696677f5a970028e944f22c"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/OneSDKAccount.xcframework.zip",
            checksum: "c36fcfbdfa2a80aa56db23198b6391f7861c761a90ceaf38a08f90b42657a46e"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/OnesdkBaitianFramework.xcframework.zip",
            checksum: "8512be47e9bcfb811e6675b5bd3266ee5984ec4e78513c90fa04ad210014dd16"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/OneSDKCommon.xcframework.zip",
            checksum: "328f10ba9b7d41bfe1dc6a31f59dc761d0ca94f3e497c37aa18aa2299fdecc92"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/OneSDKGravityEngine.xcframework.zip",
            checksum: "397ab72818392d11f197bf80c912df2cba29a1520fc47965ea5a01c21fee6d84"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "f3f245349a66117372ddbf2b80bfd6472497736f69734b0fca02d57851f6b0df"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/OtherPartySDKFramework.xcframework.zip",
            checksum: "2810197efffac85ab57f1b596837bdb22e80436fc29ceef89caddd4e80922cb7"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/QQConnector.xcframework.zip",
            checksum: "732ee157ed5007dc47662cbdc1575b887a6255d8e7b87ff783a9cdcf1363067f"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/ShareSDK.xcframework.zip",
            checksum: "fb16d7a001c7b0622abd649f978727162f54e03632514c5740680a7613105895"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/ShareSDKConfigFile.xcframework.zip",
            checksum: "3c040da61b906e556819ff7e4f3d4a66098bdad457dd9594bb6f6de90fab505d"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/ShareSDKConnector.xcframework.zip",
            checksum: "4ea56dcb7dec27d52288c0565858a3507423f289309450b576e3d3b8266b92af"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/ShareSDKExtension.xcframework.zip",
            checksum: "9fb63d42bf8fe0fb703e699d32fb233d13842e0c15e7c52aa4477aee35491a14"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/ShareSDKUI.xcframework.zip",
            checksum: "f789407e92974214f35934f4f390754fae0d554b78fda48d73a6bff9df74f711"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/SinaWeiboConnector.xcframework.zip",
            checksum: "0f355d4a27aea012d6dcf30ff25178a374af41d29636651ab742d738df9a8865"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/tapsdkcorecpp.xcframework.zip",
            checksum: "4ee85a5a67a209375f048a4f2c2afcd6145f5fbc2aa12fad74dff6384c3e27fb"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "8b506da1d8b83cca66274280dc3627b379a15d8909d8a39a9fbfcdc1bd11e676"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapCoreSDK.xcframework.zip",
            checksum: "1f413b7f4e5744f0a94fa83b2dccff7839745d372097ca36663417896619a0fb"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapGidSDK.xcframework.zip",
            checksum: "365b703e0c20efee4b854b60a03c68bec576f572585d85e39334ca2753157252"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapLoginSDK.xcframework.zip",
            checksum: "5d105f5e74108ed1416bca50513663dd320053eeebced2182193384c487cea13"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapNetworkSDK.xcframework.zip",
            checksum: "f3f3cb3c3a9a5a92c5494196c8294ee3b0b96af62c4745a41fbf342393324b79"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "5fc589dbb150ba799cf510809ae5b00bb76c5855321eb5e1b2ea8ffcc3070a68"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TapTapShareSDK.xcframework.zip",
            checksum: "0ed7dc528a903ccf33b0189914caca9e9275fd822d628ae8792b05d280e377ad"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/TencentOpenAPI.xcframework.zip",
            checksum: "3393af8f9154a4d40f0576fc09d0020a521981612cbd8a6e14e30240490d57e1"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/THEMISLite.xcframework.zip",
            checksum: "c7b7269e7ae962bbeafaecbf81eb5760c69a72f21bec40079974623f3a96b1c7"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/UnitySDKManager.xcframework.zip",
            checksum: "3d43d282eb1e754e5a82755eb6c1b8fb0c82cc5902c41fe84be63e6dc4854e0d"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/WechatConnector.xcframework.zip",
            checksum: "e6977343d06a6cffcf41dd4b991f8fcde6ded5c0f6a4252ca90c7b8bd61e9cef"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/XHSConnector.xcframework.zip",
            checksum: "8a9c2bfbb4e18cf5ff0fe1825adc49a6aa5c380562679ee545f10a6c19fc130a"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "18b3f143355e0914c1f5ad2ba2fa4a34a9c92067eb92fcb0ff34f65fc21c8905"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/YTXMonitor.xcframework.zip",
            checksum: "67236454d73267d6ae416ad4c38be3392e71d92ae0a23504040a60d618de58ff"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1594327/YTXOperators.xcframework.zip",
            checksum: "98cb863858ffa927f5f5a0f0a8ad57d29f00311f1761db035588b1285cd219eb"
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
