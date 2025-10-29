/*
See the LICENSE.txt file for this sample's licensing information.

Abstract:
Parameters for sculpting to pass to compute shader.
*/

import simd

// Enum matching the C enum sculpt_mode
public typealias sculpt_mode = UInt32
public let add: sculpt_mode = 0
public let remove: sculpt_mode = 1

// Swift representation of SculptParams for passing to compute shaders
// Note: Must match Metal struct layout with proper alignment (48 bytes total)
public struct SculptParams {
    public var mode: sculpt_mode                            // 4 bytes
    private var _padding: (UInt32, UInt32, UInt32)          // 12 bytes padding for alignment
    public var toolPositionAndRadius: SIMD4<Float>          // 16 bytes (aligned to 16)
    public var previousPositionAndHasPosition: SIMD4<Float> // 16 bytes (aligned to 16)
    // Total: 4 + 12 + 16 + 16 = 48 bytes

    public init(mode: sculpt_mode, toolPositionAndRadius: SIMD4<Float>, previousPositionAndHasPosition: SIMD4<Float>) {
        self.mode = mode
        self._padding = (0, 0, 0)
        self.toolPositionAndRadius = toolPositionAndRadius
        self.previousPositionAndHasPosition = previousPositionAndHasPosition
    }
}
