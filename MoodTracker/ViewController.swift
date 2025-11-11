//
//  ViewController.swift
//  MoodTracker
//
//  Created by Taylor McClamroch on 11/11/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var feelingLabel: UILabel!
    @IBOutlet weak var saveLabel: UILabel!
    @IBOutlet weak var feelingSlider: UISlider!
    @IBOutlet weak var dateChosen: UIDatePicker!
    var currentEmoji: String = "😐"
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        saveLabel.isHidden = true
        feelingSlider.value = 50
        updateFeelingLabel(Int(feelingSlider.value.rounded()))
    }

    @IBAction func sliderChanged(_ sender: UISlider) {
        updateFeelingLabel(Int(sender.value.rounded()))
    }
    func updateFeelingLabel(_ sliderValue: Int)
    {
        saveLabel.isHidden = true
        let value = (sliderValue - 1) / 20
        print(value)
        switch value {
        case 0:
            feelingLabel.text = "Feeling: Very Sad 😢"
            currentEmoji = "😢"
        case 1:
            feelingLabel.text = "Feeling: Sad 🙁"
            currentEmoji = "🙁"
        case 2:
            feelingLabel.text = "Feeling: Neutral 😐"
            currentEmoji = "😐"
        case 3:
            feelingLabel.text = "Feeling: Happy 😄"
            currentEmoji = "😄"
        case 4:
            feelingLabel.text = "Feeling: Very Happy 😂"
            currentEmoji = "😂"
        default:
            feelingLabel.text = "Feeling: Very Sad 😢"
            currentEmoji = "😢"
        }
    }

    @IBAction func dateSelected(_ sender: UIDatePicker) {
        saveLabel.isHidden = true
    }
    
    @IBAction func saveMood(_ sender: UIButton) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .none
        let formattedDate = dateFormatter.string(from: dateChosen.date)
        saveLabel.text = "On \(formattedDate), you felt \(currentEmoji)"
        saveLabel.isHidden = false
    }
}

