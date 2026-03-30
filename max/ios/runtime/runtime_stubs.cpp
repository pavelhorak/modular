#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <iostream>

extern "C" {

// ============================================================================
// Memory Management
// ============================================================================

void* KGEN_CompilerRT_AlignedAlloc(size_t alignment, size_t size) {
    void* ptr = nullptr;
    posix_memalign(&ptr, alignment, size);
    return ptr;
}

void KGEN_CompilerRT_AlignedFree(void* ptr) {
    free(ptr);
}

// ============================================================================
// Startup and Environment
// ============================================================================

void KGEN_CompilerRT_SetArgV(int32_t argc, char** argv) {
    // Stub: Usually stores argv for later retrieval by std.sys.arg
}

void KGEN_CompilerRT_PrintStackTraceOnFault() {
    // Stub: Usually installs signal handlers (SIGSEGV, SIGABRT)
}

// ============================================================================
// Globals Management
// ============================================================================

void* KGEN_CompilerRT_GetOrCreateGlobal(void* id, void* (*init_func)()) {
    // Very simplified stub: In reality, this needs a thread-safe dictionary
    // mapping 'id' to the initialized pointer. For a simple Hello World,
    // this might not be fully exercised if we don't use complex globals.
    static void* single_global = nullptr;
    if (!single_global && init_func) {
        single_global = init_func();
    }
    return single_global;
}

void KGEN_CompilerRT_DestroyGlobals() {
    // Stub: Usually iterates over registered globals and calls destructors
}

// ============================================================================
// Async Runtime (Simplified Stubs)
// ============================================================================

void* KGEN_CompilerRT_AsyncRT_GetCurrentRuntime() {
    // Stub: Returns the thread-local runtime pointer
    return nullptr;
}

void* KGEN_CompilerRT_AsyncRT_CreateRuntime(int32_t flags) {
    // Stub: Allocates and initializes an AsyncRT runtime
    // We return a dummy non-null pointer so _ensure_current_or_global_runtime_init succeeds.
    return (void*)0x12345678; 
}

void KGEN_CompilerRT_AsyncRT_DestroyRuntime(void* runtime) {
    // Stub: Destroys the runtime
}

// ============================================================================
// Diagnostics
// ============================================================================

int32_t KGEN_CompilerRT_GetStackTrace(void* buffer, int32_t max_depth, int32_t skip) {
    return 0; // Stub: no stack trace
}

} // extern "C"
