"""Bazel rule for compiling Mojo source files into AOT object files for iOS."""

def _mojo_aot_library_impl(ctx):
    out_obj = ctx.actions.declare_file(ctx.label.name + ".o")
    
    # We must explicitly find the Mojo compiler binary in the current environment
    mojo_bin = ctx.executable.mojo_compiler
    
    args = ctx.actions.args()
    args.add("build")
    args.add(ctx.file.src.path)
    args.add("--emit", "object")
    
    # Use the target triple from the rule attributes
    args.add("--target-triple", ctx.attr.target_triple)
    args.add("-o", out_obj.path)
    
    ctx.actions.run(
        outputs = [out_obj],
        inputs = [ctx.file.src],
        executable = mojo_bin,
        arguments = [args],
        mnemonic = "MojoAOTCompile",
        progress_message = "Compiling Mojo AOT object for %s" % ctx.attr.target_triple,
    )
    
    # Wrap the compiled object file in a DefaultInfo provider so it can be 
    # consumed by the `srcs` attribute of `cc_library` rules.
    return [DefaultInfo(files = depset([out_obj]))]

mojo_aot_library = rule(
    implementation = _mojo_aot_library_impl,
    attrs = {
        "src": attr.label(allow_single_file = [".mojo"], mandatory = True),
        "target_triple": attr.string(default = "arm64-apple-ios14.0"),
        "mojo_compiler": attr.label(
            default = Label("//bazel/internal/rules_ios:mojo_tool"),
            executable = True,
            cfg = "exec",
        ),
    },
)
