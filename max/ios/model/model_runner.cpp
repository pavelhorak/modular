#include "model_runner.h"
#include <iostream>

namespace max {
namespace ios {

ModelRunner::ModelRunner() {
    // In the real C-API, you might create M_Status via M_newStatus(), 
    // but the exact signature requires reviewing common.h
}

ModelRunner::~ModelRunner() {
    if (host_device_) {
        M_freeDevice(host_device_);
    }
    if (accelerator_device_) {
        M_freeDevice(accelerator_device_);
    }
    // M_freeStatus(status_);
}

bool ModelRunner::Initialize() {
    std::cout << "Initializing MAX iOS Engine..." << std::endl;

    // Create the Metal backend device (accelerator)
    accelerator_device_ = M_newDevice(M_ACCELERATOR, 0, status_);
    if (!accelerator_device_) {
        std::cerr << "Failed to initialize Metal Accelerator Device." << std::endl;
        return false;
    }

    std::cout << "Initialized Accelerator Device: " << M_getDeviceLabel(accelerator_device_) << std::endl;

    // Create the CPU backend device (host)
    host_device_ = M_newDevice(M_HOST, 0, status_);
    if (!host_device_) {
        std::cerr << "Failed to initialize CPU Host Device." << std::endl;
        return false;
    }
    
    std::cout << "Initialized Host Device: " << M_getDeviceLabel(host_device_) << std::endl;
    return true;
}

bool ModelRunner::LoadModel(const char* model_path) {
    if (!model_path) {
        std::cerr << "Invalid model path." << std::endl;
        return false;
    }

    std::cout << "Loading model from: " << model_path << std::endl;
    // Real implementation: M_compileModel(...) or M_loadModel(...)
    // For now, this is a stub for the iOS port demonstration.
    return true;
}

#include "max/ios/metal/metal_device.h"

bool ModelRunner::SetInput(const char* name, void* data, size_t size) {
    std::cout << "Setting input tensor: " << name << " (size: " << size << " bytes)" << std::endl;
    // Real implementation: M_newTensor(...) and populate M_AsyncTensorMap
    
    // Demonstrate zero copy buffer memory request from Metal
    void* metal_shared_ptr = max::metal::AllocateZeroCopyMetalBuffer(accelerator_device_, size);
    if (metal_shared_ptr) {
        std::cout << " - Mapped input to Zero-Copy MTLBuffer!" << std::endl;
    }
    return true;
}

bool ModelRunner::Execute() {
    std::cout << "Executing MAX model on iOS..." << std::endl;
    
    // Simulated Graph Execution via Kernel Dispatch:
    // 1. Mojo AOT Kernel execution on CPU (e.g. KV Cache pre-processing)
    // 2. Metal/MPS execution for MatMul operations
    // 3. CoreML execution for ANE-supported blocks
    
    std::cout << " - [Dispatch] Running Mojo AOT Kernels on host..." << std::endl;
    // e.g. max_ios_matmul_naive_f32(...)
    
    std::cout << " - [Dispatch] Offloading Matrix ops to Metal/MPSGraph..." << std::endl;
    if (accelerator_device_) {
        M_synchronizeDevice(accelerator_device_, status_);
    }
    
    return true;
}

bool ModelRunner::GetOutput(const char* name, void** out_data, size_t* out_size) {
    std::cout << "Retrieving output tensor: " << name << std::endl;
    // Real implementation: Retrieve from M_AsyncTensorMap and M_getTensorData(...)
    
    // Dummy response
    if (out_data) *out_data = nullptr;
    if (out_size) *out_size = 0;
    return true;
}

} // namespace ios
} // namespace max
