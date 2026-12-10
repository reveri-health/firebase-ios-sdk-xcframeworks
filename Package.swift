// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Firebase",
  platforms: [.iOS(.v11), .macOS(.v10_12), .tvOS(.v12), .watchOS(.v7)],
  products: [
    .library(
      name: "FirebaseABTesting",
      targets: ["FirebaseABTestingTarget"]
    ),
    .library(
      name: "FirebaseAILogic",
      targets: ["FirebaseAILogicTarget"]
    ),
    .library(
      name: "FirebaseAnalytics",
      targets: ["FirebaseAnalyticsTarget"]
    ),
    .library(
      name: "FirebaseAppCheck",
      targets: ["FirebaseAppCheckTarget"]
    ),
    .library(
      name: "FirebaseAppDistribution",
      targets: ["FirebaseAppDistributionTarget"]
    ),
    .library(
      name: "FirebaseAuth",
      targets: ["FirebaseAuthTarget"]
    ),
    .library(
      name: "FirebaseCrashlytics",
      targets: ["FirebaseCrashlyticsTarget"]
    ),
    .library(
      name: "FirebaseDatabase",
      targets: ["FirebaseDatabaseTarget"]
    ),
    .library(
      name: "FirebaseFirestore",
      targets: ["FirebaseFirestoreTarget"]
    ),
    .library(
      name: "FirebaseFunctions",
      targets: ["FirebaseFunctionsTarget"]
    ),
    .library(
      name: "FirebaseInAppMessaging",
      targets: ["FirebaseInAppMessagingTarget"]
    ),
    .library(
      name: "FirebaseMessaging",
      targets: ["FirebaseMessagingTarget"]
    ),
    .library(
      name: "FirebasePerformance",
      targets: ["FirebasePerformanceTarget"]
    ),
    .library(
      name: "FirebaseRemoteConfig",
      targets: ["FirebaseRemoteConfigTarget"]
    ),
    .library(
      name: "FirebaseStorage",
      targets: ["FirebaseStorageTarget"]
    )
  ],
  dependencies: [
  ],
  targets: [
    .target(
      name: "Firebase",
      publicHeadersPath: "./"
    ),
    .target(
      name: "FirebaseABTestingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting"
      ],
      path: "Sources/FirebaseABTesting"
    ),
    .target(
      name: "FirebaseAILogicTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAILogic",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAILogic"
    ),
    .target(
      name: "FirebaseAnalyticsTarget",
      dependencies: [
        "Firebase",
        "_FBLPromises",
        "_FirebaseAnalytics",
        "_FirebaseCore",
        "_FirebaseCoreInternal",
        "_FirebaseInstallations",
        .target(name: "_GoogleAdsOnDeviceConversion", condition: .when(platforms: [.iOS])),
        "_GoogleAppMeasurement",
        "_GoogleAppMeasurementIdentitySupport",
        "_GoogleUtilities",
        "_nanopb"
      ],
      path: "Sources/FirebaseAnalytics"
    ),
    .target(
      name: "FirebaseAppCheckTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppCheck"
    ),
    .target(
      name: "FirebaseAppDistributionTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        .target(name: "_FirebaseAppDistribution", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppDistribution"
    ),
    .target(
      name: "FirebaseAuthTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuth",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_GTMSessionFetcher",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAuth"
    ),
    .target(
      name: "FirebaseCrashlyticsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseCoreExtension",
        "_FirebaseCrashlytics",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseCrashlytics",
      exclude: [
        "run",
        "upload-symbols"
      ]
    ),
    .target(
      name: "FirebaseDatabaseTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseDatabase",
        "_FirebaseSharedSwift",
        "_leveldb"
      ],
      path: "Sources/FirebaseDatabase"
    ),
    .target(
      name: "FirebaseFirestoreTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_absl",
        "_FirebaseAppCheckInterop",
        "_FirebaseCoreExtension",
        "_FirebaseFirestore",
        "_FirebaseFirestoreInternal",
        "_FirebaseSharedSwift",
        "_grpc",
        "_grpcpp",
        "_leveldb",
        "_openssl_grpc"
      ],
      path: "Sources/FirebaseFirestore"
    ),
    .target(
      name: "FirebaseFunctionsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_FirebaseFunctions",
        "_FirebaseMessagingInterop",
        "_FirebaseSharedSwift",
        "_GTMSessionFetcher"
      ],
      path: "Sources/FirebaseFunctions"
    ),
    .target(
      name: "FirebaseInAppMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        .target(name: "_FirebaseInAppMessaging", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseInAppMessaging"
    ),
    .target(
      name: "FirebaseMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseMessaging",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseMessaging"
    ),
    .target(
      name: "FirebasePerformanceTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseCoreExtension",
        .target(name: "_FirebasePerformance", condition: .when(platforms: [.iOS, .tvOS])),
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_FirebaseSharedSwift",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebasePerformance"
    ),
    .target(
      name: "FirebaseRemoteConfigTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSharedSwift"
      ],
      path: "Sources/FirebaseRemoteConfig"
    ),
    .target(
      name: "FirebaseStorageTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_FirebaseStorage",
        "_GTMSessionFetcher"
      ],
      path: "Sources/FirebaseStorage"
    ),
    .binaryTarget(
      name: "_absl",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_absl.xcframework.zip",
      checksum: "7e583a2011dbf177415595088c5d4b6f38afac57fbca512a168c293e7db0e4b7"
    ),
    .binaryTarget(
      name: "_AppCheckCore",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_AppCheckCore.xcframework.zip",
      checksum: "8e71c6149e99ac3ae32de3b88376093c03b36c361c2b0d402373996e1c98c396"
    ),
    .binaryTarget(
      name: "_FBLPromises",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FBLPromises.xcframework.zip",
      checksum: "32db2fe8a6cafdc1d7541dbb6d4ece1bd525971fd83aeaf4271297c348555bd1"
    ),
    .binaryTarget(
      name: "_FirebaseABTesting",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseABTesting.xcframework.zip",
      checksum: "0feb337521d28252a936b3800ca7ef412c9c3a6ac170e2dcd89ea55294a4a40d"
    ),
    .binaryTarget(
      name: "_FirebaseAILogic",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAILogic.xcframework.zip",
      checksum: "e2b56607a73be3956658c70bb5ab32ee79ce70dd9698fa9f51fcbc177b790def"
    ),
    .binaryTarget(
      name: "_FirebaseAnalytics",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAnalytics.xcframework.zip",
      checksum: "c4766f2df8491a7e6f35e90fbbb301167a3c4420ea67040ce2603b496f230409"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheck",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheck.xcframework.zip",
      checksum: "f5841850d4b97fff6eae363c8590cfe2f9b708d00ac9fa7d7a99bbe16fc63af1"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheckInterop",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheckInterop.xcframework.zip",
      checksum: "ed5c58a30edd854470dc50e8aef9577fcb8699a7f0cfe15cbec35dbc55ff5f4c"
    ),
    .binaryTarget(
      name: "_FirebaseAppDistribution",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppDistribution.xcframework.zip",
      checksum: "5c3a793905b00ee43e4c42603a85d1bdfde792859a62db3c96444be2a14c41aa"
    ),
    .binaryTarget(
      name: "_FirebaseAuth",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAuth.xcframework.zip",
      checksum: "6f2de7a558571d5f7099b954fa43aae6263709b95dde844681c857719932afbf"
    ),
    .binaryTarget(
      name: "_FirebaseAuthInterop",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAuthInterop.xcframework.zip",
      checksum: "767a009ee4b3ce9ddd3a9858fb2bbf1d7ff47af92b0ea6614f0a1b4a0fee3ce5"
    ),
    .binaryTarget(
      name: "_FirebaseCore",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCore.xcframework.zip",
      checksum: "450715475b8eb2f9b9a194ab627075d1b3394c1278774c6155863a8e0ef1c14b"
    ),
    .binaryTarget(
      name: "_FirebaseCoreExtension",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreExtension.xcframework.zip",
      checksum: "58496c3d25832c74e7aa03d11eea80316ef0adcf31c14a86dde515f3317a1e17"
    ),
    .binaryTarget(
      name: "_FirebaseCoreInternal",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreInternal.xcframework.zip",
      checksum: "07f4857229c67292d50546fce863bb5dcd0eebacebe062087f5adbea2ef67851"
    ),
    .binaryTarget(
      name: "_FirebaseCrashlytics",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCrashlytics.xcframework.zip",
      checksum: "e1bd16c6f7977ce1f972ff9288b0255bfcfaae6d241e3e7b0b63c36ce39589a6"
    ),
    .binaryTarget(
      name: "_FirebaseDatabase",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseDatabase.xcframework.zip",
      checksum: "1d154ba2369bfff3d518e7a15fd349d6fee2e55f03aed84f6436a6b2c14a530d"
    ),
    .binaryTarget(
      name: "_FirebaseFirestore",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFirestore.xcframework.zip",
      checksum: "88e9f2541e99faab9646f4610e07ad1fc498ee4ac809611279f12e7ec7c7fb73"
    ),
    .binaryTarget(
      name: "_FirebaseFirestoreInternal",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFirestoreInternal.xcframework.zip",
      checksum: "4b430bef416597fdaad1c3d1790c200a4f89e5b1b3f830c2049cdef8effe4599"
    ),
    .binaryTarget(
      name: "_FirebaseFunctions",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFunctions.xcframework.zip",
      checksum: "3a89988ccedb5cb458d3b77ecb8aeeca352e2bdb335bcd9b2a05edc5812d8c71"
    ),
    .binaryTarget(
      name: "_FirebaseInAppMessaging",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInAppMessaging.xcframework.zip",
      checksum: "783a305e413ad7a99164096e7d485654d2f315147c1ccf6386ab63bed8a0ec9a"
    ),
    .binaryTarget(
      name: "_FirebaseInstallations",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInstallations.xcframework.zip",
      checksum: "5a2374c407f233206b2da61c7426e001833d05fbe16334c3164d3eb755f05ec1"
    ),
    .binaryTarget(
      name: "_FirebaseMessaging",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessaging.xcframework.zip",
      checksum: "fbdecfe23259a9df60efb5b4e4eb476633d02f783963d1eb6b8e99033016d314"
    ),
    .binaryTarget(
      name: "_FirebaseMessagingInterop",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessagingInterop.xcframework.zip",
      checksum: "3fde5adfe3ac79f3a969ab3f43efca5b370aba424cf5f851227f941270c784a7"
    ),
    .binaryTarget(
      name: "_FirebasePerformance",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebasePerformance.xcframework.zip",
      checksum: "42a1f92978614bafe714bc1b26125df34e26410bf779ab86afa3f70608eb875a"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfig",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfig.xcframework.zip",
      checksum: "62b3b3ebce0480a72e32ca92a3ceefc45c6818e3d2055653896a18431bc64b6c"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfigInterop",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfigInterop.xcframework.zip",
      checksum: "3c5448187b7d724b529b212383de1c17c08ad3c60999a4d3fcf2aec60eca5339"
    ),
    .binaryTarget(
      name: "_FirebaseSessions",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSessions.xcframework.zip",
      checksum: "90a37d93c44c1b50ce9cab71065d986dee435be37d4285898d3be09fd10a2d35"
    ),
    .binaryTarget(
      name: "_FirebaseSharedSwift",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSharedSwift.xcframework.zip",
      checksum: "c4113372ed8ac44bd4015e00db47bc5a75e7128d2d15cbb59b64b3de5098e388"
    ),
    .binaryTarget(
      name: "_FirebaseStorage",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseStorage.xcframework.zip",
      checksum: "36bfc3bfa8e049dc70ad077f884221cea6e5d9a2036047ebc94264f7ea085232"
    ),
    .binaryTarget(
      name: "_GoogleAdsOnDeviceConversion",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAdsOnDeviceConversion.xcframework.zip",
      checksum: "8b9583f1fa4d8ddf0efb4af7d11af7cdae3f9d96043a59714c2035f05d432be0"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurement",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurement.xcframework.zip",
      checksum: "58df774389376c0f2a6b5b98b7fd210d40f61e7e40a00cd03334e5eba2e63c7d"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurementIdentitySupport",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurementIdentitySupport.xcframework.zip",
      checksum: "a4e3a645378a6d593c6cf58eb7201c2462a3493b7b26edfda74ed8910e2c478f"
    ),
    .binaryTarget(
      name: "_GoogleDataTransport",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleDataTransport.xcframework.zip",
      checksum: "c0984aec77af00363f2eac0c58530ee4b546b0ed0fc071f3808cf03605995821"
    ),
    .binaryTarget(
      name: "_GoogleUtilities",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleUtilities.xcframework.zip",
      checksum: "340219402de620dda07e05404ac98acbcba0542d9f145c7ae58ff61fe1f1ed66"
    ),
    .binaryTarget(
      name: "_grpc",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_grpc.xcframework.zip",
      checksum: "3172320115f891d0db102eae409f9bf4e104fa8ae624df366fb932944ff641c4"
    ),
    .binaryTarget(
      name: "_grpcpp",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_grpcpp.xcframework.zip",
      checksum: "88fad81f70cab024f69f72682da76ba3bb2452d1b3f4188b3de3eddee40a5383"
    ),
    .binaryTarget(
      name: "_GTMSessionFetcher",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GTMSessionFetcher.xcframework.zip",
      checksum: "1f0daa28197d10b25327e170c9e9970b873bc3fd35dbcd53305fc377a87312b1"
    ),
    .binaryTarget(
      name: "_leveldb",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_leveldb.xcframework.zip",
      checksum: "f1f5393827f9f7405eab273865594c858367d04d2db88242735305fe676476d2"
    ),
    .binaryTarget(
      name: "_nanopb",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_nanopb.xcframework.zip",
      checksum: "3a17a267bf7429cce236382286ddc153f9d9dc0cd6a36cbef98902fe1d6bdd8f"
    ),
    .binaryTarget(
      name: "_openssl_grpc",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_openssl_grpc.xcframework.zip",
      checksum: "b558efae63eef7fd459b9bc1cd70fa5ba7cb15cea79fa910f452c3c0e5553575"
    ),
    .binaryTarget(
      name: "_RecaptchaInterop",
      url: "https://github.com/reveri-health/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_RecaptchaInterop.xcframework.zip",
      checksum: "7e370b4f1567f2fb0855f58147aa4493e41c48d5f05896372a267bd5c6e58469"
    )
  ]
)
    