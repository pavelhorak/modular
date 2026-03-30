# MAX iOS Demo App

This directory contains the actual `.xcodeproj` wrapper required to compile our Swift UI app and deploy it to a physical iPhone or the iOS Simulator.

## Workflow

1. Generate the `MAX.xcframework` using our automated Bazel pipeline:
```bash
./bazelw build --platforms=//:ios-platform //max/ios/framework:create_xcframework
```

2. Unzip the framework into this directory:
```bash
unzip bazel-bin/max/ios/framework/MAX.xcframework.zip -d ./Frameworks/
```

3. Open `MAXDemoApp.xcodeproj` in Xcode.
4. The Xcode project is configured to:
   - Link against `Frameworks/MAX.xcframework`.
   - Compile `../DemoApp/ContentView.swift` and `../DemoApp/DemoApp.swift`.
   - Automatically ingest `../DemoApp/ModelRunnerWrapper.mm` and bridging headers, which bind our AOT-compiled Mojo logic securely to the Swift UI layer.

5. Select an iPhone target and hit **Build and Run (⌘R)**!

## How it works under the hood
* The XCFramework acts as the inference engine.
* We sidestep JIT limitations by statically packing our Mojo kernels into the framework.
* Input tensors use `MTLResourceStorageModeShared` (Zero-Copy memory) ensuring no RAM is wasted when passing Swift Float arrays to the Metal GPU shaders or the Apple Neural Engine (ANE).
