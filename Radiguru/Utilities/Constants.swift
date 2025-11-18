import SwiftUI

// MARK: - Color Palette (Medical White-Blue)
struct RadiGuruColors {
    static let primary = Color(red: 0.0, green: 0.4, blue: 0.8)      // Medical Blue
    static let secondary = Color(red: 0.95, green: 0.97, blue: 1.0)  // Medical White
    static let accent = Color(red: 0.2, green: 0.6, blue: 0.9)       // Light Blue
    static let success = Color(red: 0.2, green: 0.8, blue: 0.4)      // Medical Green
    static let warning = Color(red: 1.0, green: 0.6, blue: 0.0)      // Warning Orange
    static let error = Color(red: 0.9, green: 0.2, blue: 0.2)        // Error Red
    static let background = Color(red: 0.98, green: 0.99, blue: 1.0) // Off-white
    static let border = Color(red: 0.85, green: 0.9, blue: 0.95)     // Light border
}

// MARK: - Typography
struct RadiGuruTypography {
    static let largeTitle = Font.system(size: 34, weight: .bold)
    static let title1 = Font.system(size: 28, weight: .bold)
    static let title2 = Font.system(size: 22, weight: .bold)
    static let title3 = Font.system(size: 20, weight: .semibold)
    static let headline = Font.system(size: 17, weight: .semibold)
    static let body = Font.system(size: 16, weight: .regular)
    static let caption1 = Font.system(size: 12, weight: .regular)
    static let caption2 = Font.system(size: 11, weight: .regular)
}

// MARK: - Spacing
struct RadiGuruSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
}

// MARK: - Corner Radius
struct RadiGuruRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
}

// MARK: - Animation Durations
struct RadiGuruAnimation {
    static let quick = 0.2
    static let standard = 0.3
    static let medium = 0.5
    static let slow = 0.8
}
