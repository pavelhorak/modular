#include "metal_device.h"
#include <iostream>
#import <Metal/Metal.h>

extern "C" {

M_Device* M_newDevice(M_DeviceType type, int device_id, M_Status* status) {
    M_Device* dev = new M_Device();
    dev->type = type;
    dev->id = device_id;

    if (type == M_ACCELERATOR) {
        id<MTLDevice> mtlDevice = MTLCreateSystemDefaultDevice();
        if (!mtlDevice) {
            std::cerr << "Failed to find a default Metal device." << std::endl;
            // TODO: populate M_Status with error
            delete dev;
            return nullptr;
        }
        dev->mtl_device = (__bridge_retained void*)mtlDevice;
        id<MTLCommandQueue> queue = [mtlDevice newCommandQueue];
        dev->command_queue = (__bridge_retained void*)queue;
    } else {
        // CPU device fallback
        dev->mtl_device = nullptr;
        dev->command_queue = nullptr;
    }

    return dev;
}

M_DeviceType M_getDeviceType(const M_Device* device) {
    if (!device) return M_HOST;
    return device->type;
}

int M_getDeviceId(const M_Device* device) {
    if (!device) return 0;
    return device->id;
}

int M_isHostDevice(const M_Device* device) {
    if (!device) return 1;
    return device->type == M_HOST ? 1 : 0;
}

void M_synchronizeDevice(M_Device* device, M_Status* status) {
    if (!device || device->type != M_ACCELERATOR) return;
    
    id<MTLCommandQueue> queue = (__bridge id<MTLCommandQueue>)device->command_queue;
    if (queue) {
        id<MTLCommandBuffer> commandBuffer = [queue commandBuffer];
        [commandBuffer commit];
        [commandBuffer waitUntilCompleted];
    }
}

const char* M_getDeviceLabel(const M_Device* device) {
    if (!device) return "unknown";
    if (device->type == M_ACCELERATOR) {
        if (device->mtl_device) {
            id<MTLDevice> mtlDevice = (__bridge id<MTLDevice>)device->mtl_device;
            return [[mtlDevice name] UTF8String];
        }
        return "metal-gpu";
    }
    return "cpu";
}

void M_freeDevice(M_Device* device) {
    if (device) {
        if (device->mtl_device) {
            id<MTLDevice> mtlDevice = (__bridge_transfer id<MTLDevice>)device->mtl_device;
            mtlDevice = nil;
        }
        if (device->command_queue) {
            id<MTLCommandQueue> queue = (__bridge_transfer id<MTLCommandQueue>)device->command_queue;
            queue = nil;
        }
        delete device;
    }
}

int M_getAcceleratorCount(void) {
    // Metal on iOS typically has exactly 1 GPU
    id<MTLDevice> device = MTLCreateSystemDefaultDevice();
    return device ? 1 : 0;
}

} // extern "C"

namespace max {
namespace metal {

id<MTLDevice> GetMTLDevice(const M_Device* device) {
    if (!device || device->type != M_ACCELERATOR) return nil;
    return (__bridge id<MTLDevice>)device->mtl_device;
}

id<MTLCommandQueue> GetMTLCommandQueue(const M_Device* device) {
    if (!device || device->type != M_ACCELERATOR) return nil;
    return (__bridge id<MTLCommandQueue>)device->command_queue;
}

// Scaffolds the concept of an M_Allocator hooked to Metal
void* AllocateZeroCopyMetalBuffer(const M_Device* device, size_t size) {
    id<MTLDevice> mtl = GetMTLDevice(device);
    if (!mtl) return nullptr;
    
    // Allocate shared memory (visible to both CPU and GPU) without extra copies
    id<MTLBuffer> buffer = [mtl newBufferWithLength:size options:MTLResourceStorageModeShared];
    return [buffer contents];
}

} // namespace metal
} // namespace max

