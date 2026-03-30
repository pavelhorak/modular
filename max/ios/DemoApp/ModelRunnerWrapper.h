#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// An Objective-C interface wrapping the C++ ModelRunner
// This makes it easy to consume from Swift code without turning on C++ Interop
@interface ModelRunnerWrapper : NSObject

- (instancetype)init;

// Initializes the MAX engine with CoreML execution strategy
- (BOOL)initializeCoreMLEngine;

// Loads the serialized model
- (BOOL)loadModel:(NSString *)modelPath;

// Executes the loaded model
- (BOOL)execute;

@end

NS_ASSUME_NONNULL_END
