#include <metal_stdlib>
using namespace metal;

// Basic scaffolding for custom Metal compute kernels
// This allows running simple MAX tensor operations directly on the GPU
// without relying on MPSGraph if MPSGraph lacks certain low-level optimizations
// or for very specialized AOT-compiled Mojo operations.

// ----------------------------------------------------------------------------
// Elementwise Addition Kernel
// ----------------------------------------------------------------------------
kernel void add_arrays(device const float* inA,
                       device const float* inB,
                       device float* result,
                       uint index [[thread_position_in_grid]])
{
    result[index] = inA[index] + inB[index];
}

// ----------------------------------------------------------------------------
// Simple MatMul Kernel (Naive scaffold implementation)
// ----------------------------------------------------------------------------
kernel void matmul_naive(device const float* A,
                         device const float* B,
                         device float* C,
                         constant uint& M,
                         constant uint& N,
                         constant uint& K,
                         uint2 id [[thread_position_in_grid]])
{
    if (id.x >= N || id.y >= M) return;

    float sum = 0.0;
    for (uint i = 0; i < K; ++i) {
        sum += A[id.y * K + i] * B[i * N + id.x];
    }
    C[id.y * N + id.x] = sum;
}

// ----------------------------------------------------------------------------
// Softmax Kernel Scaffold (Row-wise)
// ----------------------------------------------------------------------------
kernel void softmax_row(device const float* input,
                        device float* output,
                        constant uint& cols,
                        uint row [[thread_position_in_grid]])
{
    // 1. Find max
    float max_val = input[row * cols];
    for (uint i = 1; i < cols; ++i) {
        max_val = max(max_val, input[row * cols + i]);
    }

    // 2. Sum exponentials
    float sum_exp = 0.0;
    for (uint i = 0; i < cols; ++i) {
        sum_exp += exp(input[row * cols + i] - max_val);
    }

    // 3. Normalize
    for (uint i = 0; i < cols; ++i) {
        output[row * cols + i] = exp(input[row * cols + i] - max_val) / sum_exp;
    }
}
