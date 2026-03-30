# ===----------------------------------------------------------------------=== #
# Simple MAX iOS Kernel (Mojo)
#
# This file represents a minimal piece of custom MAX architecture.
# For iOS deployment, we Ahead-Of-Time (AOT) compile this into a static 
# object file (.o) so that JIT isn't required on the device.
# ===----------------------------------------------------------------------=== #

@export
fn max_ios_test_function(a: Int, b: Int) -> Int:
    """A highly optimized, basic math function exported to C."""
    return a + b

