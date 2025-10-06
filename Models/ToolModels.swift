import SwiftUI

struct Tool: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

struct RecipeStep: Identifiable {
    var id = UUID()
    var tool: BakeCrypto
    var settings: RecipeSettings
}

struct RecipeSettings {
    var caesarShift: Int = 3
    var xorKey: String = ""
}
