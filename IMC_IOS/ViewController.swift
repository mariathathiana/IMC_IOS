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
    @IBOutlet weak var weightStepper: UIStepper!
    @IBOutlet weak var heightSlider: UISlider!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    @IBOutlet weak var resultLabel: UILabel!
    var height: Int = 60
    var weight: Int = 20
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Inicializa las etiquetas con los valores iniciales
        Heightfunction.text = "\(height) kg"
        Weightfunc.text = "\(weight) cm"
        
        weightStepper.value = Double(weight)
        heightSlider.value = Float(height)
        
        onCalculate() // Calcula el IMC inicial
    }
    
    @IBAction func onChangeWeight(_ sender: UIStepper) {
        weight = Int(sender.value)
        Weightfunc.text = "\(weight) kg"
        onCalculate()
    }
    
    @IBAction func onHeightChange(_ sender: UISlider) {
        height = Int(sender.value)
        Heightfunction.text = "\(height) cm"
        onCalculate()
    }
    
  
    func onCalculate() {
        let heightInMeters = Double(height) / 100.0
        let result = Double(weight) / pow(heightInMeters, 2)
        ResultFun.text = String(format: "%.2f", result)
        
        switch result {
        case 0..<18.5:
            descriptionLabel.text = "Underweight"
            descriptionLabel.textColor = UIColor.bmiColorUnderweight
            resultLabel.textColor = UIColor.bmiColorUnderweight
        case 18.5..<25.0:
            descriptionLabel.text = "Normal weight"
            descriptionLabel.textColor = UIColor.bmiColorNormal
            resultLabel.textColor = UIColor.bmiColorNormal
        case 25..<30:
            descriptionLabel.text = "Overweight"
            descriptionLabel.textColor = UIColor.bmiColorOverweight
            resultLabel.textColor = UIColor.bmiColorOverweight
        case 30..<40:
            descriptionLabel.text = "Obesity"
            descriptionLabel.textColor = UIColor.bmiColorObesity
            resultLabel.textColor = UIColor.bmiColorObesity
        default:
            descriptionLabel.text = "Extreme obesity"
            descriptionLabel.textColor = UIColor.bmiColorExtremeObesity
            resultLabel.textColor = UIColor.bmiColorExtremeObesity
        }
    }
}

