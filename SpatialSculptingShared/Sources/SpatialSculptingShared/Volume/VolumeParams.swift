/*
See the LICENSE.txt file for this sample's licensing information.

Abstract:
Parameters for the sculpture volume.
*/

import simd

// Swift representation of VolumeParams for passing to compute shaders
// Note: Must match Metal struct layout with proper alignment (48 bytes total)
public struct VolumeParams {
    public var dimensions: SIMD3<UInt32>            // 16 bytes (aligned)
    public var voxelSize: SIMD3<Float>              // 16 bytes (aligned)
    public var voxelStartPosition: SIMD3<Float>     // 16 bytes (aligned)
    // Total: 48 bytes (already 16-byte aligned, no padding needed)

    public init(dimensions: SIMD3<UInt32>, voxelSize: SIMD3<Float>, voxelStartPosition: SIMD3<Float>) {
        self.dimensions = dimensions
        self.voxelSize = voxelSize
        self.voxelStartPosition = voxelStartPosition
    }
}
