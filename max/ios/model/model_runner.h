#ifndef MAX_IOS_MODEL_RUNNER_H
#define MAX_IOS_MODEL_RUNNER_H

#include "max/c/device.h"
#include "max/c/model.h"
#include "max/c/tensor.h"
#include "max/c/types.h"

namespace max {
namespace ios {

// A high-level wrapper to load and execute serialized MAX models on iOS.
// This abstract the C API to make it easier for Swift/Objective-C to call.
class ModelRunner {
public:
    ModelRunner();
    ~ModelRunner();

    // Initialize the engine and allocate the default Metal/CPU devices.
    bool Initialize();

    // Load a serialized model from a file path (.maxmodel / .onnx / etc.)
    bool LoadModel(const char* model_path);

    // Prepare inputs (stubbed for demonstration)
    bool SetInput(const char* name, void* data, size_t size);

    // Execute the loaded model
    bool Execute();

    // Retrieve outputs (stubbed for demonstration)
    bool GetOutput(const char* name, void** out_data, size_t* out_size);

private:
    M_Device* host_device_ = nullptr;
    M_Device* accelerator_device_ = nullptr;
    M_Status* status_ = nullptr;
    
    // In a full implementation, these would hold the loaded model and execution context
    // M_AsyncModel* model_ = nullptr;
    // M_AsyncTensorMap* inputs_ = nullptr;
    // M_AsyncTensorMap* outputs_ = nullptr;
};

} // namespace ios
} // namespace max

#endif // MAX_IOS_MODEL_RUNNER_H
