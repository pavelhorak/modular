#include "coreml_device.h"
#include <iostream>

#import <CoreML/CoreML.h>

// This file scaffolds the C-API bindings for the CoreML runtime abstraction.
// A real deployment would replace `M_newDevice` entirely or add `M_newCoreMLDevice`.

extern "C" {

// Optional: M_newCoreMLDevice or similar extended API
M_Device_CoreML* M_newCoreMLDevice(int id, M_Status* status) {
    M_Device_CoreML* dev = new M_Device_CoreML();
    dev->type = M_ACCELERATOR; // Or a custom type like M_COREML
    dev->id = id;

    MLModelConfiguration* config = [[MLModelConfiguration alloc] init];
    // Tells CoreML to aggressively use the Apple Neural Engine
    config.computeUnits = MLComputeUnitsAll; 
    
    dev->ml_config = (__bridge_retained void*)config;

    return dev;
}

void M_freeCoreMLDevice(M_Device_CoreML* device) {
    if (device) {
        if (device->ml_config) {
            MLModelConfiguration* config = (__bridge_transfer MLModelConfiguration*)device->ml_config;
            (void)config; // Avoid unused variable warning
        }
        delete device;
    }
}

} // extern "C"
