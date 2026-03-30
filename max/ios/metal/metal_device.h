#include "max/c/device.h"

// The definition of M_Device should remain opaque to the C API users,
// but for the iOS backend, we define its actual layout here using pure C/C++ types.
struct M_Device {
    M_DeviceType type;
    int id;
    void* mtl_device;
    void* command_queue;
};

#ifdef __OBJC__
#import <Metal/Metal.h>
// Internal C++ / Objective-C++ interface for accessing the Metal device
namespace max {
namespace metal {

// Retrieves the underlying Metal device from an M_Device handle
id<MTLDevice> GetMTLDevice(const M_Device* device);

// Retrieves the default command queue for the device
id<MTLCommandQueue> GetMTLCommandQueue(const M_Device* device);

// Scaffolds the concept of an M_Allocator hooked to Metal
void* AllocateZeroCopyMetalBuffer(const M_Device* device, size_t size);

} // namespace metal
} // namespace max
#endif

