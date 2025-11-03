//
//  ViewController.swift
//  IMC_IOS
//
//  Created by Mananas on 3/11/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var Heightfunction: UILabel!
    @IBOutlet weak var Weightfunc: UILabel!
    @IBOutlet weak var ResultFun: UILabel!
    
    var height: Int = 60
    var weight: Int = 20
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Inicializa las etiquetas con los valores iniciales
        Heightfunction.text = "\(height)"
        Weightfunc.text = "\(weight)"
        onCalculate() // Calcula el IMC inicial
    }
    
    @IBAction func onChangeWeight(_ sender: UIStepper) {
        weight = Int(sender.value)
        Weightfunc.text = "\(weight)"
        onCalculate()
    }
    
    @IBAction func onHeightChange(_ sender: UISlider) {
        height = Int(sender.value)
        Heightfunction.text = "\(height)"
        onCalculate()
    }
    
    // ✅ onCalculate sin parámetro
    func onCalculate() {
        let heightInMeters = Double(height) / 100.0
        let result = Double(weight) / pow(heightInMeters, 2)
        ResultFun.text = String(format: "%.2f", result)
    }
}

