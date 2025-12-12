//
//  GameViewController.swift
//  Game_2048
//
//  Created by Celal Can Sağnak on 7.08.2025.
//

import UIKit
import SpriteKit
import GameplayKit

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
           
           if let view = self.view as! SKView? {
               // Oyun sahnesini oluştur
               let scene = GameScene(size: view.bounds.size)
               scene.scaleMode = .aspectFill
               
               // Performans istatistiklerini göster (isteğe bağlı)
               view.showsFPS = true
               view.showsNodeCount = true
               
               // Sahnayı görüntüle
               view.presentScene(scene)
           }
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return .allButUpsideDown
        } else {
            return .all
        }
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}
