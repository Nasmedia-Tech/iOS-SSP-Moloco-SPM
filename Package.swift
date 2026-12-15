// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "iOS-SSP-Moloco-SPM",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AdMixerMediationMoloco",
            targets: ["iOS_SSP_Moloco_SPM"]
        ),
    ],
    dependencies: [
        // Moloco SDK
        .package(
            url: "https://github.com/moloco/moloco-sdk-ios-spm.git",
            "4.13.0"..<"4.14.0"
        ),
        // SSP AdMixerMediation SDK — 인앱 비딩(BiddingAdapter)이 들어간 첫 코어 버전
        .package(
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Mediation-SPM.git",
            from: "2.7.0"
        )
    ],
    targets: [
        .binaryTarget(
            name: "AdMixerMediationMolocoBinary",
            url: "https://github.com/Nasmedia-Tech/iOS-SSP-Moloco-SPM/releases/download/0.1.0/AdMixerMediationMoloco0.1.0.xcframework.zip",
            checksum: "653f47196a2842763e2775b872907af9ed03438da5fd47eb324e08ff009caba6"
        ),
        .target(
            name: "iOS_SSP_Moloco_SPM",
            dependencies: [
                "AdMixerMediationMolocoBinary",
                .product(name: "MolocoSDK", package: "moloco-sdk-ios-spm"),
                .product(name: "AdMixerMediation", package: "ios-ssp-mediation-spm")
            ],
            path: "Sources/iOS-SSP-Moloco-SPM"
        )
    ]
)
