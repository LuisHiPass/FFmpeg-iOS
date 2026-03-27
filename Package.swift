// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "FFmpeg-iOS",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "FFmpeg-iOS",
            targets: [
                "avcodec", "avutil", "avformat", "avfilter", "avdevice", "swscale", "swresample",
                "fftools", "Dummy",
            ]),
    ],
    dependencies: [
        .package(url: "https://github.com/kewlbear/FFmpeg-iOS-Support", from: "0.0.1"),
    ],
    targets: [                              
        .binaryTarget(name: "avcodec", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/avcodec.zip", checksum: "95431c041a0c3b4a394fc60e50605f2ad7d0ec2f2ad8a680eec89a5ee91a7089"),
        .binaryTarget(name: "avutil", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/avutil.zip", checksum: "a1a9961eaa4b9a43e4316d0ba63094c3609d0ea279bc21ba9ee729068194c3d4"),
        .binaryTarget(name: "avformat", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/avformat.zip", checksum: "bc4df806b12428ee3d260046ef258fa5c3e48c48e7f19d40f23c8c3ab715f91d"),
        .binaryTarget(name: "avfilter", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/avfilter.zip", checksum: "b0fc41d081ef513ed084a66fee4e1d999da40e07850d97bbb8d8ef4dcd2eeaa9"),
        .binaryTarget(name: "avdevice", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/avdevice.zip", checksum: "e207ded0ecf45f4d2b6ee24414c94c0343174161e5aaf0f3df372c1d1e6e10f3"),
        .binaryTarget(name: "swscale", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/swscale.zip", checksum: "6e429eeb6621a6fb4bdd460cca8d73601a02dfdd35c9063ea8c6845cdb91934b"),
        .binaryTarget(name: "swresample", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/swresample.zip", checksum: "d45e240c41fa2051fc89a41bdc7da28420454a04fc0a1bf3950b6e34a79b5592"),
        .binaryTarget(name: "fftools", url: "https://github.com/LuisHiPass/FFmpeg-iOS/releases/download/v0.0.7-xcode26/fftools.zip", checksum: "2b0c9f1c14213dce26220cebd084a3925b21fb7cd655de21506ae7a518b896d3"),
        .target(name: "Dummy", dependencies: [
            "fftools",
            "avcodec", "avformat", "avfilter", "avdevice", "avutil", "swscale", "swresample",
            "FFmpeg-iOS-Support",
        ]),
        .testTarget(name: "FFmpeg-iOSTests",
                    dependencies: ["Dummy",]),
    ]
)
