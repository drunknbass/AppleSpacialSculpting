/*
See the LICENSE.txt file for this sample's licensing information.

Abstract:
Parameters for marching cubes.
*/

import simd

// Swift representation of MarchingCubesParams for passing to compute shaders
// Note: Must match Metal struct layout with proper alignment (80 bytes total)
public struct MarchingCubesParams {
    public var dimensions: SIMD3<UInt32>            // 16 bytes (aligned)
    public var voxelSize: SIMD3<Float>              // 16 bytes (aligned)
    public var voxelStartPosition: SIMD3<Float>     // 16 bytes (aligned)
    public var chunkDimensions: SIMD3<UInt32>       // 16 bytes (aligned)
    public var chunkStartZ: UInt32                  // 4 bytes
    public var maxVertexCount: UInt32               // 4 bytes
    private var _padding: (UInt32, UInt32)          // 8 bytes padding to reach 80 bytes

    public init(dimensions: SIMD3<UInt32>, voxelSize: SIMD3<Float>, voxelStartPosition: SIMD3<Float>, chunkDimensions: SIMD3<UInt32>, chunkStartZ: UInt32, maxVertexCount: UInt32) {
        self.dimensions = dimensions
        self.voxelSize = voxelSize
        self.voxelStartPosition = voxelStartPosition
        self.chunkDimensions = chunkDimensions
        self.chunkStartZ = chunkStartZ
        self.maxVertexCount = maxVertexCount
        self._padding = (0, 0)
    }
}
