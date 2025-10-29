/*
See the LICENSE.txt file for this sample’s licensing information.

Abstract:
Toolbar UI element.
*/

import SwiftUI

public struct ToolbarElement: View {
    public let name: String

    public init(name: String) {
        self.name = name
    }

    public var body: some View {
        Text(name)
            .font(.subheadline)
            .padding()
            .glassBackgroundEffect(in: .capsule)
    }
    
}
