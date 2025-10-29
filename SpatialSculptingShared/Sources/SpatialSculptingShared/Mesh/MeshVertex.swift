/*
See the LICENSE.txt file for this sample's licensing information.

Abstract:
Parameters per mesh vertex.
*/

import simd

// Swift representation of MeshVertex for use with LowLevelMesh
public struct MeshVertex {
    public var position: SIMD3<Float>
    public var normal: SIMD3<Float>

    public init(position: SIMD3<Float> = .zero, normal: SIMD3<Float> = .zero) {
        self.position = position
        self.normal = normal
    }
}
