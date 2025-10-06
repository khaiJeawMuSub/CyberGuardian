import SwiftUI

enum ToolCategory: String, CaseIterable {
    case security = "Security"
    case analysis = "Analysis"
    case utilities = "Utilities"
    
    var icon: String {
        switch self {
        case .security:
            return "lock.shield"
        case .analysis:
            return "magnifyingglass"
        case .utilities:
            return "wrench.and.screwdriver"
        }
    }
    
    var description: String {
        switch self {
        case .security:
            return "Tools for encryption, hashing, and security operations"
        case .analysis:
            return "Tools for analyzing and processing data"
        case .utilities:
            return "General utility tools and converters"
        }
    }
}
