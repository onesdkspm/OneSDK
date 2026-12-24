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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/ATAuthSDK.xcframework.zip",
            checksum: "b39a47cb3d91925f49f201396d3a26040a10d6bf79d76e5dbaf641a99df1de87"
        ),
        .binaryTarget(
            name: "DouyinConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/DouyinConnector.xcframework.zip",
            checksum: "eb2a9d7af9220ed42d361fecf64e6268a472eeb16536b416551f0a60684cdb2f"
        ),
        .binaryTarget(
            name: "DouyinOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/DouyinOpenSDK.xcframework.zip",
            checksum: "6289bfba7c830a27e7ddb8e5c1daa6e788ed9e6d78055d4111408026493f7964"
        ),
        .binaryTarget(
            name: "FlyVerifyCSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/FlyVerifyCSDK.xcframework.zip",
            checksum: "af48ea1acbdc4a112fb26a2495b205b6340da6918a89ae72d9d7ae2285f668ca"
        ),
        .binaryTarget(
            name: "FMDB",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/FMDB.xcframework.zip",
            checksum: "765a433b5ce54f879acf2db5f1ee4fe713263a69c5a9c11369e6d161884b642a"
        ),
        .binaryTarget(
            name: "GravityEngineSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/GravityEngineSDK.xcframework.zip",
            checksum: "fbeddab9b9f018fa12feb5b080797d14b2e04377f1fdc749e2990292198e476a"
        ),
        .binaryTarget(
            name: "KuaiShouConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/KuaiShouConnector.xcframework.zip",
            checksum: "7712695da97419668a155baac4e875478ba5f1b47fff74a94ecfe68f8265888f"
        ),
        .binaryTarget(
            name: "MOBFoundation",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/MOBFoundation.xcframework.zip",
            checksum: "fa070c7e421be27c997919fa1fe2b05df32f2212fba9de8e9f8c4b0f5ed6703b"
        ),
        .binaryTarget(
            name: "OneSDKAccount",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/OneSDKAccount.xcframework.zip",
            checksum: "0bcedaf3d600a31f0b711e07c10593fd919f6cbb97643c5f892365cd109c6c41"
        ),
        .binaryTarget(
            name: "OnesdkBaitianFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/OnesdkBaitianFramework.xcframework.zip",
            checksum: "db2e2847761611d6ab304b54619d8060c32e0b7ce67d67a4e8baac9715007ee8"
        ),
        .binaryTarget(
            name: "OneSDKCommon",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/OneSDKCommon.xcframework.zip",
            checksum: "84aa6bef5ac1ee440716a7ab2c7987fcffd3da58af2d9d1f38cdf82d2382a2f6"
        ),
        .binaryTarget(
            name: "OneSDKGravityEngine",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/OneSDKGravityEngine.xcframework.zip",
            checksum: "40c8bb2581e258faf01dcb3f11b607b447ba8b2e7bdc57dbdac0335ce658845e"
        ),
        .binaryTarget(
            name: "OneSDKIAPHelperFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/OneSDKIAPHelperFramework.xcframework.zip",
            checksum: "8e630577f80cff5236b469c2edc28b42f39fb07efb33624db6c02e1f16637bbf"
        ),
        .binaryTarget(
            name: "OtherPartySDKFramework",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/OtherPartySDKFramework.xcframework.zip",
            checksum: "e1296806e9ef705f9a95478c04ad02f6e9900b8734e3212ed47bd64dd597cb42"
        ),
        .binaryTarget(
            name: "QQConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/QQConnector.xcframework.zip",
            checksum: "18cd7cbb5cd6e2dea191c68f798d47de658baf60ec9d08066318b885fb426153"
        ),
        .binaryTarget(
            name: "ShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/ShareSDK.xcframework.zip",
            checksum: "0da82bfce42d2251adf932b8ceec8d07592ca24d2ca0918d6d9e6f0617724d60"
        ),
        .binaryTarget(
            name: "ShareSDKConfigFile",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/ShareSDKConfigFile.xcframework.zip",
            checksum: "8cf970e43e9b09a414ce1fc1a1415ee282d4437c686835d6d7c830835450953c"
        ),
        .binaryTarget(
            name: "ShareSDKConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/ShareSDKConnector.xcframework.zip",
            checksum: "204eb2b4cb938bedd459ea2b54af350ea6a56ab87dac15e23e3e066354a9e5c4"
        ),
        .binaryTarget(
            name: "ShareSDKExtension",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/ShareSDKExtension.xcframework.zip",
            checksum: "e1820a9268e2c67ac93acf08a5f85e51e3465f62c54cf4bb6917e033d388d45c"
        ),
        .binaryTarget(
            name: "ShareSDKUI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/ShareSDKUI.xcframework.zip",
            checksum: "d48b24775f077cc274f653e65d612424de34a869459538e13c17d1dae54d2fbf"
        ),
        .binaryTarget(
            name: "SinaWeiboConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/SinaWeiboConnector.xcframework.zip",
            checksum: "5e2af741f588acffc268923a09e3d32d45c6d4f68b7a6cd71d5d31daf6495bdc"
        ),
        .binaryTarget(
            name: "tapsdkcorecpp",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/tapsdkcorecpp.xcframework.zip",
            checksum: "5bf42070e6836300183cd179933c137cd1dcca771479e1e50c56b1d47df36ad7"
        ),
        .binaryTarget(
            name: "TapTapBasicToolsSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapBasicToolsSDK.xcframework.zip",
            checksum: "04a133e8ce65a6b1a6eb925d61c21a372a2277f10882287a69ca11759efb9f8d"
        ),
        .binaryTarget(
            name: "TapTapCoreSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapCoreSDK.xcframework.zip",
            checksum: "80eb27781749d61c2f0ab2e308de992754f4977c04a0e57818aa460bdc170b27"
        ),
        .binaryTarget(
            name: "TapTapGidSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapGidSDK.xcframework.zip",
            checksum: "4df349bca236976cd8c9ad52b57d9c4586f7717b11be0e610873c57c8e724b78"
        ),
        .binaryTarget(
            name: "TapTapLoginSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapLoginSDK.xcframework.zip",
            checksum: "8396e1a14ed415156d6fd1af9f0a202c211d29c4047bd954dcec1225802cd42b"
        ),
        .binaryTarget(
            name: "TapTapNetworkSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapNetworkSDK.xcframework.zip",
            checksum: "8b1f3c025fb9e0ea47a335df77f1cc055af7f78980454dd044538034a102783c"
        ),
        .binaryTarget(
            name: "TapTapSDKBridgeCore",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapSDKBridgeCore.xcframework.zip",
            checksum: "2ea912a886e96887b704e79e773b838e6cfc64fca94d5e71b582b36e896da434"
        ),
        .binaryTarget(
            name: "TapTapShareSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TapTapShareSDK.xcframework.zip",
            checksum: "1dea7f935bb038c54c236f03ce8e7c43cb3b4a27ad2cf27c73e0f2912090bc06"
        ),
        .binaryTarget(
            name: "TencentOpenAPI",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/TencentOpenAPI.xcframework.zip",
            checksum: "abbb2d82034055f4dde5960f73b04836941fdc507b4b987f0ccd4c1a0898a0f2"
        ),
        .binaryTarget(
            name: "THEMISLite",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/THEMISLite.xcframework.zip",
            checksum: "6ba390f2d9be4b38d6f1547258eebb4cc3f9d0e39c9c47de5bb30e4ae041ca5e"
        ),
        .binaryTarget(
            name: "UnitySDKManager",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/UnitySDKManager.xcframework.zip",
            checksum: "1e1e1b9e651538b639ee4e9c6cfaa27e388adca2e7b97cd893a2a0d51859c085"
        ),
        .binaryTarget(
            name: "WechatConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/WechatConnector.xcframework.zip",
            checksum: "3cae6adcbefe5a9ee0a77bf698e9bcec16c85903a423a5837b72bc87be247c0e"
        ),
        .binaryTarget(
            name: "XHSConnector",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/XHSConnector.xcframework.zip",
            checksum: "a79026ce858fc999cda69a5adee23f666ff69e87978fcdadf730a3def755e03b"
        ),
        .binaryTarget(
            name: "XiaoHongShuOpenSDK",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/XiaoHongShuOpenSDK.xcframework.zip",
            checksum: "e7a75d4f8817fedf1d92b89eafc220c9f761a71abe26844b8230303124939b64"
        ),
        .binaryTarget(
            name: "YTXMonitor",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/YTXMonitor.xcframework.zip",
            checksum: "af5a7cc763c420fa7d92b6f9260d08d18a5c9624d2b27f15162b84eedf9099dc"
        ),
        .binaryTarget(
            name: "YTXOperators",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/OneSDK/3.4.6-dev-1597420/YTXOperators.xcframework.zip",
            checksum: "b29ac2e7b877a816df639d10b65591dc5d7064ccaa4a6b64c88fa27ccaf170fc"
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
