"""Create a local repository for the iOS SDK."""

def _ios_sysroot_repository_impl(rctx):
    if rctx.os.name != "mac os x":
        # Write an empty file that will fail if used by otherwise allows analysis
        rctx.file("sysroot/BUILD.bazel", """\
load("@bazel_skylib//rules/directory:directory.bzl", "directory")

directory(
    name = "root",
    srcs = [],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "directory",
    srcs = [],
    visibility = ["//visibility:public"],
)
""")
        return

    developer_dir = rctx.getenv("DEVELOPER_DIR")
    result = rctx.execute(
        ["/usr/bin/xcrun", "--show-sdk-path", "--sdk", "iphoneos"],
        environment = {"DEVELOPER_DIR": developer_dir},
    )
    if result.return_code != 0:
        fail("Failed locating iOS SDK: {}".format(result.stderr))

    sdk_path = rctx.path(result.stdout.strip())
    for child in sdk_path.readdir(watch = "no"):
        rctx.symlink(child, "sysroot/" + child.basename)
    rctx.file("sysroot/BUILD.bazel", """\
load("@bazel_skylib//rules/directory:directory.bzl", "directory")

_INCLUDES = [
    "usr/lib/**",
    "usr/include/**",
    "System/Library/Frameworks/CoreFoundation.framework/**",
    "System/Library/Frameworks/Foundation.framework/**",
    "System/Library/Frameworks/IOKit.framework/**",
    "System/Library/Frameworks/Metal.framework/**",
    "System/Library/Frameworks/MetalPerformanceShaders.framework/**",
    "System/Library/Frameworks/MetalPerformanceShadersGraph.framework/**",
    "System/Library/Frameworks/Accelerate.framework/**",
    "System/Library/Frameworks/Security.framework/**",
    "System/Library/Frameworks/IOSurface.framework/**",
    "System/Library/Frameworks/CoreGraphics.framework/**",
    "System/Library/Frameworks/CoreML.framework/**",
    "System/Library/Frameworks/CoreVideo.framework/**",
    "System/Library/Frameworks/ImageIO.framework/**",
]

directory(
    name = "root",
    srcs = glob(_INCLUDES),
    visibility = ["//visibility:public"],
)

filegroup(
    name = "directory",
    srcs = glob(_INCLUDES),
    visibility = ["//visibility:public"],
)
""")

ios_sysroot_repository = repository_rule(
    implementation = _ios_sysroot_repository_impl,
    environ = [
        "XCODE_VERSION",
        "DEVELOPER_DIR",
    ],
    local = True,
    configure = True,
)
