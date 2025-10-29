/*
See the LICENSE.txt file for this sample’s licensing information.

Abstract:
A compute system which dispatches compute commands every frame.
*/

import Metal
import RealityKit

// A structure that contains the context a `ComputeSystem` needs to dispatch compute commands in every frame.
public struct ComputeUpdateContext {
    // The scene update context.
    public let sceneUpdateContext: SceneUpdateContext
    // The command buffer for the current frame.
    public let commandBuffer: MTLCommandBuffer

    public init(sceneUpdateContext: SceneUpdateContext, commandBuffer: MTLCommandBuffer) {
        self.sceneUpdateContext = sceneUpdateContext
        self.commandBuffer = commandBuffer
    }

    public mutating func computeEncoder() -> MTLComputeCommandEncoder? {
        if let existingEncoder = _computeEncoder {
            return existingEncoder
        }
        _blitEncoder?.endEncoding()
        _blitEncoder = nil
        _computeEncoder = commandBuffer.makeComputeCommandEncoder()
        return _computeEncoder
    }

    public mutating func blitEncoder() -> MTLBlitCommandEncoder? {
        if let existingEncoder = _blitEncoder {
            return existingEncoder
        }
        _computeEncoder?.endEncoding()
        _computeEncoder = nil
        _blitEncoder = commandBuffer.makeBlitCommandEncoder()
        return _blitEncoder
    }

    public mutating func endEncoding() {
        _computeEncoder?.endEncoding()
        _blitEncoder?.endEncoding()
    }

    // The compute command encoder for the current frame.
    private var _computeEncoder: MTLComputeCommandEncoder? = nil
    // The blit command encoder for the current frame.
    private var _blitEncoder: MTLBlitCommandEncoder? = nil
}

// A protocol that enables its adoptees to dispatch their own compute commands in every frame.
public protocol ComputeSystem {
    @MainActor
    func update(computeContext: inout ComputeUpdateContext)
}

// A component that contains a `ComputeSystem`.
public struct ComputeSystemComponent: Component {
    public let computeSystem: ComputeSystem

    public init(computeSystem: ComputeSystem) {
        self.computeSystem = computeSystem
    }
}

// A class that updates the `ComputeSystem` of each `ComputeSystemComponent` with `ComputeUpdateContext` in every frame.
public class ComputeDispatchSystem: System {
    // The application's command queue.
    //
    // A single, global command queue to use throughout the entire application.
    public static let commandQueue: MTLCommandQueue? = makeCommandQueue(labeled: "Compute Dispatch System Command Queue")

    // The query this system uses to get all entities with a `ComputeSystemComponent` in every frame.
    public let query = EntityQuery(where: .has(ComputeSystemComponent.self))

    required public init(scene: Scene) { }

    // Updates all compute systems with the current frame's `ComputeUpdateContext`.
    public func update(context: SceneUpdateContext) {
        // Get all entities with a `ComputeSystemComponent` in every frame.
        let computeSystemEntities = context.entities(matching: query, updatingSystemWhen: .rendering)
        
        // Create the command buffer and compute encoder responsible for dispatching all compute commands this frame.
        guard let commandBuffer = Self.commandQueue?.makeCommandBuffer() else {
            return
        }
        
        // Dispatch all compute systems to encode their compute commands.
        var computeContext = ComputeUpdateContext(sceneUpdateContext: context,
                                                  commandBuffer: commandBuffer)
        for computeSystemEntity in computeSystemEntities {
            if let computeSystemComponent = computeSystemEntity.components[ComputeSystemComponent.self] {
                computeSystemComponent.computeSystem.update(computeContext: &computeContext)
            }
        }
        
        // Stop encoding compute commands and commit them to run on the GPU.
        computeContext.endEncoding()
        commandBuffer.commit()
    }
}
