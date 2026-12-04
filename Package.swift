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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/ATAuthSDK.xcframework.zip",
            checksum: "07e8fbb8cee57e1b281d611ec1826c552d87ec98f890d6ff310ed847bb055fe8"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/DouyinConnector.xcframework.zip",
            checksum: "b2f8b38aaea5b0d09e728e5737941ade180fbb0293f9b361ea2e562a98cd1d8d"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/DouyinOpenSDK.xcframework.zip",
            checksum: "f9d143e12653aadb763bb9956975305b6f312917227fc1fe803ceb508138f0f3"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/FlyVerifyCSDK.xcframework.zip",
            checksum: "ea8279140b3f39f8e3cfd33957234562677df7fc46ea92b30706a9f866a1bcfb"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/FMDB.xcframework.zip",
            checksum: "1cbc6129ad3dcc6d2a19733c5b87ed372d1ff7b57cdd05a5d0bc14c7a3cbb6be"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/GravityEngineSDK.xcframework.zip",
            checksum: "9a337f4e3fc81c0fe837ecf63a42144c5e05add8f8dbbfec303dacff35a61a38"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/KuaiShouConnector.xcframework.zip",
            checksum: "4cf6b23097b0c87c6e8b850755ad879829330b3318886f97703c552621762ec4"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/MOBFoundation.xcframework.zip",
            checksum: "52e205b802992b4e2cc3aabea09c16dd651d8360ca30c7b528ea53266193a397"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/OneSDKAccount.xcframework.zip",
            checksum: "9cde144435cccde7abcb925e659f42cc29a670a497c493ac6c7946ff87c7ecf7"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/OnesdkBaitianFramework.xcframework.zip",
            checksum: "992350c5e36c01ea24a9e32667567d1d649dd7a507c16f9c869596aa6f8d40cf"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/OneSDKCommon.xcframework.zip",
            checksum: "2198e1c40ea3884561973476117ec28dd9c2c2a3ac49e0462236914ba178d6bf"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/OneSDKGravityEngine.xcframework.zip",
            checksum: "39836a665d932b23673c119eab1a02ead5d22162b912c574a460bbbf30240316"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "0df51af04ba1c2cbf8e28ef616ebfe0c8d0216053eaf9e5ef56c81e2fd06f5aa"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/OtherPartySDKFramework.xcframework.zip",
            checksum: "7f3bbc37896f5f039b6529aa1b21150976bed6a5478d7ab317758d0f6390e2c0"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/QQConnector.xcframework.zip",
            checksum: "9ce730148899c241fec557e85ae249eb61fb69b278a3927fc48b74b519e0bef7"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/ShareSDK.xcframework.zip",
            checksum: "68a52855c0d5320c29e7868803a196ab52f4537a058bb90d131c7821b75c4396"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/ShareSDKConfigFile.xcframework.zip",
            checksum: "166e910e897b382ca1183d4328987a4e07d717f0816ae9f9e7fa42a442288272"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/ShareSDKConnector.xcframework.zip",
            checksum: "21fac700e71b3d808b54d2edccc5e06d7094eda9d50dc6c75ba92bedb41f421b"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/ShareSDKExtension.xcframework.zip",
            checksum: "35cfd76a22b63c31a41fa9ef49f5e6001747df090c8dc6556a964ea2f094a9ea"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/ShareSDKUI.xcframework.zip",
            checksum: "f904c0aa90cf57462e7466db3ee130a531e7691e2d4b05ac4d4aa6c36de49d6a"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/SinaWeiboConnector.xcframework.zip",
            checksum: "7cb21620606c6e71ff8ef7ed45efd3478f0c2ca44ed49e8e2169c5d9a1645880"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/tapsdkcorecpp.xcframework.zip",
            checksum: "cbc16996b8c3c9dc6c98ba52b662f0b0d21a85580a858108e75e2d277df40774"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "52979e317beb7deeeae6c886866f29a3fe455ba58c377cddf995b68b99dc8fc6"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapCoreSDK.xcframework.zip",
            checksum: "ae12e0a91602bd106f3a642a2bebc1d4319cc91548934b533b713069bbe00080"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapGidSDK.xcframework.zip",
            checksum: "7e2c23e4fc5c78e43ebca458eabc366109cf5781e4d073e470500144ed03ede8"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapLoginSDK.xcframework.zip",
            checksum: "cf419f6b19f0e6213a320d6fffd179e26936005a1335a7592125d94f99c8f895"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapNetworkSDK.xcframework.zip",
            checksum: "f68193da9549bb95e84afb8eb59f9f24143fb1fc2cd093ac0708f4e31b1a2958"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "e316433b722740d009102a3476d666a9a66844813cc075260155c35b5a207aed"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TapTapShareSDK.xcframework.zip",
            checksum: "376814da8fbcf57c6e3966cd125f76ec5b8b54ec77f8b91dca0544ce2cb12175"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/TencentOpenAPI.xcframework.zip",
            checksum: "3588aa580c924f4963f145fd5ecf9ba8a0fbfab8055d0ba15c895fbb31ef3600"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/THEMISLite.xcframework.zip",
            checksum: "01899fa92cdc06ec42ef44362a4aca5e0e801c8d59e5acc9635a6a2d1d44bf50"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/UnitySDKManager.xcframework.zip",
            checksum: "2174fa8829c47e74ec43a4d705259188eba78223ff769724e2368701a09fc4a4"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/WechatConnector.xcframework.zip",
            checksum: "bb105142b7155edcffbc3e774b326b00140ac82e132a399f3aab8406fe7bae0f"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/XHSConnector.xcframework.zip",
            checksum: "8d2f48ff6cb94349f18a2e3364a350ba4d81f2e02c3e5c6daf24471f8cc2d92a"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "75a5bcf7099e32fd1e451292bd5d52e6e8e40b2bb001c843c2be005b511909a6"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/YTXMonitor.xcframework.zip",
            checksum: "d76ac65400d1d6cc8a4c124bd189a4340351ec62f76040ff8b1c3e3787b3f837"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.4/YTXOperators.xcframework.zip",
            checksum: "f9d8ad4012172b010dda0c663eecf7d03cd5d0583dc7b2577f6b7c4c505a18eb"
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
