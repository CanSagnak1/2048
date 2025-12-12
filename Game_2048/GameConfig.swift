import SpriteKit

struct GameConfig {
    // Board Configuration
    static let boardSize = 4
    static let tileSize: CGFloat = 70.0  // Slightly larger for better visibility
    static let tilePadding: CGFloat = 12.0
    static let cornerRadius: CGFloat = 8.0

    // UI Fonts
    static let fontName = "AvenirNext-Bold"
    static let heavyFontName = "AvenirNext-Heavy"

    // UI Colors
    // Background of the entire view
    static let backgroundColor = UIColor(red: 0.11, green: 0.11, blue: 0.12, alpha: 1.0)  // #1C1C1E

    // Background of the board container
    static let boardColor = UIColor(red: 0.17, green: 0.17, blue: 0.18, alpha: 1.0)  // #2C2C2E

    // Empty tile color
    static let emptyTileColor = UIColor(red: 0.23, green: 0.23, blue: 0.24, alpha: 1.0)  // #3A3A3C

    // Text colors
    static let darkTextColor = UIColor(red: 0.95, green: 0.95, blue: 0.97, alpha: 1.0)  // #F2F2F7 (Light for dark mode)
    static let lightTextColor = UIColor.white  // Keep white for colored tiles

    // Tile Colors Mapping (Vibrant/Neon for Dark Mode)
    static func colorForValue(_ value: Int) -> UIColor {
        switch value {
        case 2: return UIColor(red: 0.27, green: 0.27, blue: 0.29, alpha: 1.0)  // Graphite
        case 4: return UIColor(red: 0.35, green: 0.35, blue: 0.37, alpha: 1.0)  // Lighter Graphite
        case 8: return UIColor(red: 1.00, green: 0.58, blue: 0.00, alpha: 1.0)  // Vibrant Orange
        case 16: return UIColor(red: 1.00, green: 0.45, blue: 0.00, alpha: 1.0)  // Deep Orange
        case 32: return UIColor(red: 1.00, green: 0.23, blue: 0.19, alpha: 1.0)  // Red
        case 64: return UIColor(red: 1.00, green: 0.18, blue: 0.33, alpha: 1.0)  // Pinkish Red
        case 128: return UIColor(red: 1.00, green: 0.80, blue: 0.00, alpha: 1.0)  // Yellow
        case 256: return UIColor(red: 1.00, green: 0.84, blue: 0.00, alpha: 1.0)  // Golden Yellow
        case 512: return UIColor(red: 0.19, green: 0.82, blue: 0.35, alpha: 1.0)  // Green
        case 1024: return UIColor(red: 0.00, green: 0.78, blue: 1.00, alpha: 1.0)  // Cyan
        case 2048: return UIColor(red: 0.35, green: 0.34, blue: 0.84, alpha: 1.0)  // Purple
        default: return UIColor(red: 0.56, green: 0.56, blue: 0.58, alpha: 1.0)  // Grey
        }
    }

    static func textColorForValue(_ value: Int) -> UIColor {
        return .white  // In dark mode with these colors, white text usually looks best everywhere except maybe very light tiles.
        // But our 2 and 4 are now dark grey (#444), so white text pops.
        // If we had a very light tile, we'd return black. But here simpler is better.
    }
}
