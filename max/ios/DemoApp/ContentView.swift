import SwiftUI

struct ContentView: View {
    @State private var statusText: String = "Engine not initialized"
    private let runner = ModelRunnerWrapper()

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "cpu.fill")
                .imageScale(.large)
                .font(.system(size: 64))
                .foregroundStyle(.blue)
            
            Text("MAX Framework iOS Port")
                .font(.headline)
            
            Text(statusText)
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding()

            Button("Initialize CoreML & Metal Engine") {
                // Calls the Objective-C++ wrapper which calls max::ios::ModelRunner::Initialize()
                if runner.initializeCoreMLEngine() {
                    statusText = "Engine Initialized (Metal GPU + ANE/CoreML)"
                } else {
                    statusText = "Failed to initialize engine"
                }
            }
            .buttonStyle(.borderedProminent)

            Button("Run Inference") {
                // Simulates loading an AOT compiled or serialized MAX model
                if runner.loadModel("llama-3-8b.maxmodel") && runner.execute() {
                    statusText = "Inference executed successfully on Metal backend!"
                } else {
                    statusText = "Inference failed."
                }
            }
            .buttonStyle(.bordered)
            .tint(.green)
        }
        .padding()
    }
}
