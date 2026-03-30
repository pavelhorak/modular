# ===----------------------------------------------------------------------=== #
# Core Tensor Operations for MAX iOS (Mojo)
# ===----------------------------------------------------------------------=== #

@always_inline
fn _elementwise_add_f32(a: Float32, b: Float32) -> Float32:
    return a + b

@export
fn max_ios_elementwise_add_f32(a: Float32, b: Float32) -> Float32:
    """C-ABI Export for Elementwise Addition."""
    return _elementwise_add_f32(a, b)

@always_inline
fn _matmul_naive_f32(a: Float32, b: Float32) -> Float32:
    return a * b

@export
fn max_ios_matmul_naive_f32(a: Float32, b: Float32) -> Float32:
    """C-ABI Export for Naive MatMul (Scalar Placeholder)."""
    return _matmul_naive_f32(a, b)

@export
fn max_ios_softmax_row_f32(input: Float32) -> Float32:
    return input


