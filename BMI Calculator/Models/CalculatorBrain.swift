//
//  CalculatorBrain.swift
//  BMI Calculator
//
//  Created by Chern on 22.04.2025.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import UIKit

struct CalculatorBrain {
    var bmi: BMI?
    let fallbackColor = UIColor.white
    let lowWeightColor = UIColor.blue
    let normalWeightColor = UIColor.green
    let overWeightColor = UIColor.red

    func getBMIValue() -> String {
        return String(format: "%.1f", bmi?.value ?? 0.0)
    }

    func getAdvice() -> String {
        return bmi?.advice ?? "No advice"
    }

    func getColor() -> UIColor {
        return bmi?.color ?? fallbackColor
    }

    mutating func calculateBMI(height: Float, weight: Float) {
        let bmiValue = weight / pow(height, 2)

        if bmiValue < 18.5 {
            bmi = BMI(value: bmiValue, advice: "Eat more pies", color: lowWeightColor)
        } else if bmiValue < 24.9 {
            bmi = BMI(value: bmiValue, advice: "Fit as a fiddle", color: normalWeightColor)
        } else {
            bmi = BMI(value: bmiValue, advice: "Eat less pies", color: overWeightColor)
        }
    }
}
