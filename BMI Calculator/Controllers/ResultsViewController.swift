//
//  ResultsViewController.swift
//  BMI Calculator
//
//  Created by Chern on 16.04.2025.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import UIKit

class ResultsViewController: UIViewController {
    @IBOutlet weak var bmiLabel: UILabel!
    @IBOutlet weak var adviceLabel: UILabel!
    
    var bmiValue: String?
    var color: UIColor?
    var advice: String?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = color
        bmiLabel.text = bmiValue
        adviceLabel.text = advice
    }
    
    @IBAction func reacalculatePressed(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}
