//
//  ViewController.swift
//  NoahKellinghausAssign4
//
//  Created by Kellinghaus, Noah M. on 4/4/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet var billTextField: UITextField!
    @IBOutlet var tipSlider: UISlider!
    @IBOutlet var tipPercentLabel: UILabel!
    @IBOutlet var peopleStepper: UIStepper!
    @IBOutlet var peopleCountLabel: UILabel!
    @IBOutlet var perPersonLabel: UILabel!
    @IBOutlet var generosityLabel: UILabel!
    @IBOutlet var calculateButton: UIButton!
    @IBOutlet var mainContainerView: UIView!
    
    let generosityDescription: (Double) -> String = { tip in
        switch tip {
        case ..<10: return "😑 low"
        case 10..<20: return "😄 Standard"
        case 20...30: return "🤩 Generous"
        default: return "👻"
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        mainContainerView.layer.cornerRadius = 15
        calculateButton.layer.cornerRadius = 10
        
        tipSlider.minimumValue = 0
        tipSlider.maximumValue = 30
        tipSlider.value = 18
        
        peopleStepper.minimumValue = 1
        peopleStepper.maximumValue = 12
        peopleStepper.stepValue = 1
    }
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        tipPercentLabel.text = "Tip: \(Int(sender.value))%"
    }
    @IBAction func stepperChanged(_ sender: UIStepper) {
        peopleCountLabel.text = "People: \(Int(sender.value))"
    }
    @IBAction func calculatePressed(_ sender: UIButton) {
        updateUI()
        triggerAnimation()
    }
    
    func updateUI() {
        let billAmount = Double(billTextField.text ?? "") ?? 0.0
        let tipVal = Double(tipSlider.value)
        let numPeople = Int(peopleStepper.value)
        
        let splitAmount = BillSplit(bill: billAmount, tipPercent: tipVal, people: numPeople)
        let results = splitAmount.amounts()
        
        perPersonLabel.text = String(format: "Per Person: $%.2f", results.perPerson)
        generosityLabel.text = "Generosity: \(generosityDescription(tipVal))"
    }
    
    func triggerAnimation() {
        perPersonLabel.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        
        UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.5, options: [], animations: {
            self.perPersonLabel.transform = .identity
        }, completion: nil)
    }
}

