"""Function to create tools definitions per platform."""

load("@rules_cc//cc/toolchains:tool.bzl", "cc_tool")
load("@rules_cc//cc/toolchains:tool_map.bzl", "cc_tool_map")
load("//bazel:config.bzl", "TOP_LEVEL_TAG")

PLATFORMS = [
    "linux-aarch64",
    "linux-x86_64",
    "macos",
    "ios",
]

# buildifier: disable=unnamed-macro
def declare_tools():
    for platform in PLATFORMS:
        _declare_tools(platform)

def _declare_tools(platform):
    repo_name = "clang-macos" if platform in ["macos", "ios"] else "clang-{}".format(platform)

    cc_tool_map(
        name = "{}_tools".format(platform),
        tags = ["manual"],
        visibility = ["//bazel/internal/cc-toolchain:__subpackages__"],
        tools = {
            "@rules_cc//cc/toolchains/actions:ar_actions": ":{}-llvm-ar".format(platform),
            "@rules_cc//cc/toolchains/actions:assembly_actions": ":clang",
            "@rules_cc//cc/toolchains/actions:c_compile": ":clang",
            "@rules_cc//cc/toolchains/actions:cpp_compile_actions": ":clang++",
            "@rules_cc//cc/toolchains/actions:link_actions": ":linker_driver",
            "@rules_cc//cc/toolchains/actions:objc_compile": ":clang",
            "@rules_cc//cc/toolchains/actions:objcopy_embed_data": ":{}-llvm-objcopy".format(platform),
            "@rules_cc//cc/toolchains/actions:strip": ":{}-llvm-strip".format(platform),
            "@rules_cc//cc/toolchains/actions:dwp": ":{}-llvm-dwp".format(platform),
        },
    )

    cc_tool(
        name = "{}-llvm-ar".format(platform),
        src = "@{}//:bin/llvm-ar".format(repo_name),
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-llvm-objcopy".format(platform),
        src = "@{}//:bin/llvm-objcopy".format(repo_name),
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-llvm-strip".format(platform),
        src = "@{}//:bin/llvm-strip".format(repo_name),
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-llvm-dwp".format(platform),
        src = "@{}//:bin/llvm-dwp".format(repo_name),
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-clang-tidy".format(platform),
        src = "@{}//:bin/clang-tidy".format(repo_name),
        tags = [
            "manual",
            TOP_LEVEL_TAG,  # Used in .bazelrc
        ],
    )

    native.alias(
        name = "{}-builtin_headers".format(platform),
        actual = "@{}//:include".format(repo_name),
        tags = ["manual"],
        visibility = ["//visibility:private"],
    )

    native.alias(
        name = "{}-resource_directory_filegroup".format(platform),
        actual = "@{}//:resource_directory_filegroup".format(repo_name),
        tags = ["manual"],
        visibility = ["//visibility:private"],
    )

    native.alias(
        name = "{}-resource_directory".format(platform),
        actual = "@{}//:resource_directory".format(repo_name),
        tags = ["manual"],
        visibility = ["//visibility:private"],
    )

    cc_tool(
        name = "{}-clang-format".format(platform),
        src = "@{}//:bin/clang-format".format(repo_name),
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-clangd".format(platform),
        src = "@{}//:bin/clangd".format(repo_name),
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-llvm-install-name-tool".format(platform),
        src = "@{}//:bin/llvm-install-name-tool".format(repo_name),
        data = ["@{}//:bin/llvm-objcopy".format(repo_name)],
        tags = ["manual"],
    )

    cc_tool(
        name = "{}-llvm-otool".format(platform),
        src = "@{}//:bin/llvm-otool".format(repo_name),
        data = ["@{}//:bin/llvm-objdump".format(repo_name)],
        tags = ["manual"],
    )
