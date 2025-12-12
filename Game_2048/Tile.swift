import SpriteKit

class Tile: SKShapeNode {
    var value: Int {
        didSet {
            updateAppearance()
        }
    }
    
    // Track if this tile has already merged in the current turn
    var merged = false
    
    private let valueLabel: SKLabelNode
    
    init(value: Int, size: CGFloat) {
        self.value = value
        self.valueLabel = SKLabelNode(fontNamed: GameConfig.fontName)
        
        super.init()
        
        // Setup Shape
        let rect = CGRect(x: -size/2, y: -size/2, width: size, height: size)
        self.path = CGPath(roundedRect: rect, cornerWidth: GameConfig.cornerRadius, cornerHeight: GameConfig.cornerRadius, transform: nil)
        self.lineWidth = 0
        
        // Setup Label
        valueLabel.verticalAlignmentMode = .center
        valueLabel.horizontalAlignmentMode = .center
        valueLabel.zPosition = 1
        addChild(valueLabel)
        
        // Initial Appearance
        updateAppearance()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func updateAppearance() {
        // Update Color
        self.fillColor = GameConfig.colorForValue(value)
        
        // Update Text
        valueLabel.text = "\(value)"
        valueLabel.fontColor = GameConfig.textColorForValue(value)
        
        // Dynamic Font Sizing
        if value < 100 {
            valueLabel.fontSize = 32
        } else if value < 1000 {
            valueLabel.fontSize = 28
        } else {
            valueLabel.fontSize = 24
        }
    }
}
