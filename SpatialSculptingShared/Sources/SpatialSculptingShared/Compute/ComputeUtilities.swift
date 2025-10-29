/*
See the LICENSE.txt file for this sample's licensing information.

Abstract:
Utilities for the compute system.
*/

import Metal
import Foundation

// The device Metal selects as the default.
public let metalDevice: MTLDevice? = MTLCreateSystemDefaultDevice()

// Lazy load the Metal library from the package's resource bundle
private let metalLibrary: MTLLibrary? = {
    guard let device = metalDevice else {
        print("Error: No Metal device available")
        return nil
    }

    // First, try to create the library from the bundle (this will compile .metal sources if needed)
    do {
        let library = try device.makeDefaultLibrary(bundle: Bundle.module)
        print("Successfully loaded Metal library from Bundle.module")
        return library
    } catch {
        print("Error creating Metal library from Bundle.module: \(error)")
    }

    // If that fails, try to find and load individual Metal source files
    if let marchingCubesURL = Bundle.module.url(forResource: "MarchingCubesCompute", withExtension: "metal"),
       let sculptVoxelsURL = Bundle.module.url(forResource: "SculptVoxelsComputeShader", withExtension: "metal") {

        do {
            // Compile the Metal source files
            var combinedSource = try String(contentsOf: marchingCubesURL)
            combinedSource += "\n"
            combinedSource += try String(contentsOf: sculptVoxelsURL)

            let library = try device.makeLibrary(source: combinedSource, options: nil)
            print("Successfully compiled Metal library from source files")
            return library
        } catch {
            print("Error compiling Metal source: \(error)")
        }
    }

    print("Error: Could not load Metal library by any method")
    return nil
}()

// Makes a command queue with the given label.
public func makeCommandQueue(labeled label: String) -> MTLCommandQueue? {
    guard let metalDevice, let queue = metalDevice.makeCommandQueue() else {
        return nil
    }
    queue.label = label
    return queue
}

// Makes a command buffer for the given command queue.
public func makeCommandBuffer(commandQueue: MTLCommandQueue?) -> MTLCommandBuffer? {
    guard let commandBuffer = commandQueue?.makeCommandBuffer() else {
        return nil
    }
    return commandBuffer
}

// Makes a compute command encoder for the given command buffer.
public func makeComputeEncoder(commandBuffer: MTLCommandBuffer?) -> MTLComputeCommandEncoder? {
    guard let computeEncoder = commandBuffer?.makeComputeCommandEncoder() else {
        return nil
    }
    return computeEncoder
}

// Makes a compute pipeline for the compute function with the given name.
public func makeComputePipeline(named name: String) -> MTLComputePipelineState? {
    guard let library = metalLibrary,
          let function = library.makeFunction(name: name) else {
        print("Error: Could not find Metal function '\(name)' in library")
        return nil
    }
    return try? metalDevice?.makeComputePipelineState(function: function)
}
