import GameplayKit
import SpriteKit

class GameScene: SKScene {

    // Board State
    var board = [[Tile?]]()

    // Game State
    var score: Int = 0 {
        didSet {
            scoreLabel.text = "\(score)"
        }
    }
    var highScore: Int = 0 {
        didSet {
            highScoreLabel.text = "\(highScore)"
            UserDefaults.standard.set(highScore, forKey: "highScore")
        }
    }
    var gameOver = false

    // UI Nodes
    let scoreLabel = SKLabelNode(fontNamed: GameConfig.heavyFontName)
    let highScoreLabel = SKLabelNode(fontNamed: GameConfig.heavyFontName)
    let scoreTitleLabel = SKLabelNode(fontNamed: GameConfig.fontName)
    let highScoreTitleLabel = SKLabelNode(fontNamed: GameConfig.fontName)

    // Container Nodes (for UI Layout)
    var boardNode: SKShapeNode!

    override func didMove(to view: SKView) {
        backgroundColor = GameConfig.backgroundColor

        // Load High Score
        highScore = UserDefaults.standard.integer(forKey: "highScore")

        setupUI(in: view)
        setupBoard()
        setupGestures(view: view)

        startNewGame()
    }

    func setupGestures(view: SKView) {
        let directions: [UISwipeGestureRecognizer.Direction] = [.up, .down, .left, .right]

        for direction in directions {
            let swipe = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
            swipe.direction = direction
            view.addGestureRecognizer(swipe)
        }
    }

    @objc func handleSwipe(_ sender: UISwipeGestureRecognizer) {
        guard !gameOver else { return }

        switch sender.direction {
        case .up: moveTiles(direction: .up)
        case .down: moveTiles(direction: .down)
        case .left: moveTiles(direction: .left)
        case .right: moveTiles(direction: .right)
        default: break
        }
    }

    func setupUI(in view: SKView) {
        // Safe Area calculation
        let safeAreaTop = view.safeAreaInsets.top
        let topMargin: CGFloat = size.height - (safeAreaTop > 0 ? safeAreaTop : 40) - 50

        // Title
        let titleNode = SKLabelNode(fontNamed: GameConfig.heavyFontName)
        titleNode.text = "2048"
        titleNode.fontSize = 64
        titleNode.fontColor = GameConfig.darkTextColor
        titleNode.position = CGPoint(x: 30, y: topMargin - 20)  // Slightly left
        titleNode.horizontalAlignmentMode = .left
        titleNode.verticalAlignmentMode = .center
        addChild(titleNode)

        // Score Board Backgrounds
        let scoreBgWidth: CGFloat = 100
        let scoreBgHeight: CGFloat = 55
        let scoreY = topMargin - 30

        // High Score Box
        let highScoreBg = SKShapeNode(
            rectOf: CGSize(width: scoreBgWidth, height: scoreBgHeight), cornerRadius: 5)
        highScoreBg.fillColor = GameConfig.boardColor
        highScoreBg.strokeColor = .clear
        highScoreBg.position = CGPoint(x: size.width - 60, y: scoreY)
        addChild(highScoreBg)

        highScoreTitleLabel.text = "BEST"
        highScoreTitleLabel.fontSize = 12
        highScoreTitleLabel.fontColor = UIColor(white: 0.8, alpha: 1.0)
        highScoreTitleLabel.position = CGPoint(x: 0, y: 15)
        highScoreTitleLabel.verticalAlignmentMode = .center
        highScoreBg.addChild(highScoreTitleLabel)

        highScoreLabel.text = "\(highScore)"
        highScoreLabel.fontSize = 20
        highScoreLabel.fontColor = .white
        highScoreLabel.position = CGPoint(x: 0, y: -10)
        highScoreLabel.verticalAlignmentMode = .center
        highScoreBg.addChild(highScoreLabel)

        // Score Box
        let scoreBg = SKShapeNode(
            rectOf: CGSize(width: scoreBgWidth, height: scoreBgHeight), cornerRadius: 5)
        scoreBg.fillColor = GameConfig.boardColor
        scoreBg.strokeColor = .clear
        scoreBg.position = CGPoint(x: size.width - 60 - scoreBgWidth - 10, y: scoreY)  // Left of High Score
        addChild(scoreBg)

        scoreTitleLabel.text = "SCORE"
        scoreTitleLabel.fontSize = 12
        scoreTitleLabel.fontColor = UIColor(white: 0.8, alpha: 1.0)
        scoreTitleLabel.position = CGPoint(x: 0, y: 15)
        scoreTitleLabel.verticalAlignmentMode = .center
        scoreBg.addChild(scoreTitleLabel)

        scoreLabel.text = "0"
        scoreLabel.fontSize = 20
        scoreLabel.fontColor = .white
        scoreLabel.position = CGPoint(x: 0, y: -10)
        scoreLabel.verticalAlignmentMode = .center
        scoreBg.addChild(scoreLabel)

        // Instructions
        let instructions = SKLabelNode(fontNamed: GameConfig.fontName)
        instructions.text = "Swipe to move tiles"
        instructions.fontSize = 18
        instructions.fontColor = GameConfig.darkTextColor.withAlphaComponent(0.7)
        instructions.position = CGPoint(x: size.width / 2, y: 50)
        addChild(instructions)
    }

    func setupBoard() {
        let side =
            CGFloat(GameConfig.boardSize) * (GameConfig.tileSize + GameConfig.tilePadding)
            + GameConfig.tilePadding
        let boardRect = CGRect(x: 0, y: 0, width: side, height: side)

        boardNode = SKShapeNode(rect: boardRect, cornerRadius: GameConfig.cornerRadius)
        boardNode.fillColor = GameConfig.boardColor
        boardNode.strokeColor = .clear

        // Center the board
        boardNode.position = CGPoint(
            x: (size.width - side) / 2,
            y: (size.height - side) / 2
        )
        addChild(boardNode)

        // Create empty tile slots
        for row in 0..<GameConfig.boardSize {
            for col in 0..<GameConfig.boardSize {
                let x =
                    GameConfig.tilePadding + CGFloat(col)
                    * (GameConfig.tileSize + GameConfig.tilePadding) + GameConfig.tileSize / 2
                let y =
                    GameConfig.tilePadding + CGFloat(row)
                    * (GameConfig.tileSize + GameConfig.tilePadding) + GameConfig.tileSize / 2

                let emptySlot = SKShapeNode(
                    rectOf: CGSize(width: GameConfig.tileSize, height: GameConfig.tileSize),
                    cornerRadius: GameConfig.cornerRadius)
                emptySlot.fillColor = GameConfig.emptyTileColor
                emptySlot.strokeColor = .clear
                emptySlot.position = CGPoint(x: x, y: y)
                boardNode.addChild(emptySlot)
            }
        }

        // Initialize board array
        board = Array(
            repeating: Array(repeating: nil, count: GameConfig.boardSize),
            count: GameConfig.boardSize)
    }

    func startNewGame() {
        // Clear existing tiles
        for row in board {
            for tile in row {
                tile?.removeFromParent()
            }
        }
        board = Array(
            repeating: Array(repeating: nil, count: GameConfig.boardSize),
            count: GameConfig.boardSize)

        score = 0
        gameOver = false

        // Remove Game Over overlay if exists
        childNode(withName: "gameOverOverlay")?.removeFromParent()

        // Add initial tiles
        addRandomTile()
        addRandomTile()
    }

    func addRandomTile() {
        var emptyCells = [(Int, Int)]()
        for row in 0..<GameConfig.boardSize {
            for col in 0..<GameConfig.boardSize {
                if board[row][col] == nil {
                    emptyCells.append((row, col))
                }
            }
        }

        guard !emptyCells.isEmpty else { return }

        let (row, col) = emptyCells.randomElement()!
        let value = Int.random(in: 0...9) < 9 ? 2 : 4

        let tile = Tile(value: value, size: GameConfig.tileSize)
        tile.position = positionForTile(row: row, col: col)
        tile.setScale(0.1)

        boardNode.addChild(tile)
        board[row][col] = tile

        tile.run(SKAction.scale(to: 1.0, duration: 0.15))
    }

    func positionForTile(row: Int, col: Int) -> CGPoint {
        let x =
            GameConfig.tilePadding + CGFloat(col) * (GameConfig.tileSize + GameConfig.tilePadding)
            + GameConfig.tileSize / 2
        let y =
            GameConfig.tilePadding + CGFloat(row) * (GameConfig.tileSize + GameConfig.tilePadding)
            + GameConfig.tileSize / 2
        return CGPoint(x: x, y: y)
    }

    // Logic for Movement
    enum Direction { case up, down, left, right }

    func moveTiles(direction: Direction) {
        var moved = false

        // Reset merged flags
        for r in 0..<GameConfig.boardSize {
            for c in 0..<GameConfig.boardSize {
                board[r][c]?.merged = false
            }
        }

        // Define traversal order based on direction
        let rowRange: [Int]
        let colRange: [Int]

        switch direction {
        case .up:
            rowRange = Array((0..<GameConfig.boardSize).reversed())
            colRange = Array(0..<GameConfig.boardSize)
        case .down:
            rowRange = Array(0..<GameConfig.boardSize)
            colRange = Array(0..<GameConfig.boardSize)
        case .left:
            rowRange = Array(0..<GameConfig.boardSize)
            colRange = Array(0..<GameConfig.boardSize)
        case .right:
            rowRange = Array(0..<GameConfig.boardSize)
            colRange = Array((0..<GameConfig.boardSize).reversed())
        }

        for r in rowRange {
            for c in colRange {
                guard let tile = board[r][c] else { continue }

                var nextR = r
                var nextC = c

                // Find furthest valid position
                while true {
                    var checkR = nextR
                    var checkC = nextC

                    switch direction {
                    case .up: checkR += 1
                    case .down: checkR -= 1
                    case .left: checkC -= 1
                    case .right: checkC += 1
                    }

                    if checkR < 0 || checkR >= GameConfig.boardSize || checkC < 0
                        || checkC >= GameConfig.boardSize
                    {
                        break  // Bounds
                    }

                    if let target = board[checkR][checkC] {
                        if target.value == tile.value && !target.merged && !tile.merged {
                            // Merge
                            merge(tile: tile, into: target, r: checkR, c: checkC)
                            board[r][c] = nil  // Remove from old spot
                            moved = true
                            // Don't continue the while loop, we merged
                            break
                        } else {
                            break  // Blocked by different tile
                        }
                    }

                    // Empty cell, keep moving
                    nextR = checkR
                    nextC = checkC
                }

                // If we didn't merge but moved to a new empty spot
                if (nextR != r || nextC != c) && board[r][c] != nil {
                    // Just move
                    move(tile: tile, toR: nextR, toC: nextC)
                    board[nextR][nextC] = tile
                    board[r][c] = nil
                    moved = true
                }
            }
        }

        if moved {
            run(SKAction.wait(forDuration: 0.15)) {
                self.addRandomTile()
                if self.checkGameOver() {
                    self.showGameOver()
                }
            }
        }
    }

    func move(tile: Tile, toR: Int, toC: Int) {
        let newPos = positionForTile(row: toR, col: toC)
        let moveAction = SKAction.move(to: newPos, duration: 0.1)
        moveAction.timingMode = .easeOut
        tile.run(moveAction)
    }

    func merge(tile: Tile, into target: Tile, r: Int, c: Int) {
        // Move source tile to target
        let newPos = positionForTile(row: r, col: c)
        let moveAction = SKAction.move(to: newPos, duration: 0.1)
        moveAction.timingMode = .easeOut

        tile.run(SKAction.sequence([moveAction, SKAction.removeFromParent()]))

        // Update target tile
        target.value *= 2
        target.merged = true
        target.run(
            SKAction.sequence([
                SKAction.wait(forDuration: 0.1),
                SKAction.scale(to: 1.2, duration: 0.05),
                SKAction.scale(to: 1.0, duration: 0.05),
            ]))

        score += target.value
        if score > highScore { highScore = score }
    }

    func checkGameOver() -> Bool {
        // Check for empty cells
        for r in 0..<GameConfig.boardSize {
            for c in 0..<GameConfig.boardSize {
                if board[r][c] == nil { return false }
            }
        }

        // Check for possible merges
        for r in 0..<GameConfig.boardSize {
            for c in 0..<GameConfig.boardSize {
                let val = board[r][c]!.value
                // Right
                if c + 1 < GameConfig.boardSize, board[r][c + 1]?.value == val { return false }
                // Up
                if r + 1 < GameConfig.boardSize, board[r + 1][c]?.value == val { return false }
            }
        }

        gameOver = true
        return true
    }

    func showGameOver() {
        let overlay = SKShapeNode(rectOf: CGSize(width: size.width, height: size.height))
        overlay.fillColor = UIColor(white: 0.0, alpha: 0.8)  // Dark overlay
        overlay.strokeColor = .clear
        overlay.position = CGPoint(x: size.width / 2, y: size.height / 2)
        overlay.zPosition = 100
        overlay.name = "gameOverOverlay"
        addChild(overlay)

        let label = SKLabelNode(fontNamed: GameConfig.heavyFontName)
        label.text = "Game Over"
        label.fontSize = 50
        label.fontColor = .white
        label.position = CGPoint(x: 0, y: 20)
        overlay.addChild(label)

        let restartBtn = SKLabelNode(fontNamed: GameConfig.fontName)
        restartBtn.text = "Tap to Restart"
        restartBtn.fontSize = 25
        restartBtn.fontColor = .white
        restartBtn.position = CGPoint(x: 0, y: -40)
        overlay.addChild(restartBtn)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if gameOver {
            startNewGame()
        }
    }
}
