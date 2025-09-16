//
//  ViewController.swift
//  alaldolgikhPW1
//
//  Created by Alexander Dolgikh on 15.09.2025.
//

import UIKit

extension UIColor {
    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b, alpha: 1.0)
    }
}

class ViewController: UIViewController {
    
    let maxCornerRadius: CGFloat = 25
    let animationDuration: TimeInterval = 0.5
    
    @IBOutlet weak var myView1: UIView!
    @IBOutlet weak var myView2: UIView!
    @IBOutlet weak var myView3: UIView!
    @IBOutlet weak var myView4: UIView!
    @IBOutlet weak var myView5: UIView!
    @IBOutlet weak var myView6: UIView!
    @IBOutlet weak var myView7: UIView!
    @IBOutlet weak var myView8: UIView!
    @IBOutlet weak var myView9: UIView!
    @IBOutlet weak var myView10: UIView!
    @IBOutlet weak var myView11: UIView!
    @IBOutlet weak var myView12: UIView!
    
    var views: [UIView?] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        views = [myView1, myView2, myView3, myView4, myView5, myView6, myView7, myView8, myView9, myView10, myView11, myView12]
        
        applyRandomColors(to: views)
        applyRandomCornerRadius(to: views)
    }
    
    func applyRandomCornerRadius(to views: [UIView?]) {
        for view in views {
            view?.layer.cornerRadius = CGFloat.random(in: 0...maxCornerRadius)
        }
    }

    
    func randomHexColor() -> UIColor {
        let hex = String(format: "%06X", Int.random(in: 0x000000...0xFFFFFF))
        return UIColor(hex: hex)
    }
    
    func applyRandomColors(to views: [UIView?]) {
        var set = Set<UIColor>()
        while set.count < views.count {
            set.insert(randomHexColor())
        }

        for view in views {
            view?.backgroundColor = set.popFirst()
        }
    }
    
    
    
    @IBAction func buttonWasPressed(_ sender: UIButton) {
        sender.isEnabled = false
        
        UIView.animate(
            withDuration: animationDuration,
            animations: {
                self.applyRandomColors(to: self.views)
                self.applyRandomCornerRadius(to: self.views)
            },
            completion: { _ in
                sender.isEnabled = true
            }
        )
    }


    
}

