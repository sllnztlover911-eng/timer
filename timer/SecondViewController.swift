//
//  SecondViewController.swift
//  timer
//
//  Created by Асылхан Дильназ on 27.10.2025.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet var label: UILabel!
    
    
    @IBOutlet var datePicker1vc: UIDatePicker!
    
    
    @IBOutlet var datePicker2vc: UIDatePicker!
    
    var datePick1: Date?
    var datePick2: Date?
    
    var time = 0
    
    var timer = Timer()
    
    var savedTime: Date?
    
    var isTimeRunning = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        //label.text = timeString(time: time)
        savedTime = datePick1
        
        if let datePick1 = datePick1 {
            label.text = formatter.string(from: datePick1)
            datePicker1vc.date = datePick1
        }
        
        if let datePick2 = datePick2 {
            label.text = formatter.string(from: datePick2)
            datePicker2vc.date = datePick2
        }
        
    }
    
    @objc func countTime() {
        guard let current = datePick1, let end = datePick2 else {return}
            
        if current > end {
            timer.invalidate()
            return
        }
        
        label.text = formatter.string(from: datePick1!)
        
        datePick1 = Calendar.current.date(byAdding: .hour, value: 1, to: current)
        
        
    }
    
    @IBAction func startTimer(_ sender: Any) {
        if isTimeRunning {
            return
        }
        
        
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(countTime), userInfo: nil, repeats: true)
        
        isTimeRunning = true
    }
    
    
    
    @IBAction func stopTimer(_ sender: Any) {
        timer.invalidate()
        
        isTimeRunning = false
    }
    
    
    
    @IBAction func restartTimer(_ sender: Any) {
        timer.invalidate()
        isTimeRunning = false
        datePick1 = savedTime
        label.text = formatter.string(from: datePick1!)
    }
    
    
    let formatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
        return df
    }()


    /*func dateFormat (time: Int) -> String {
        let hour = time / 3600
        let minute = time / 60 % 60
        let second = time % 60

        // return formated string
        return String(format: "%02i:%02i:%02i", hour, minute, second)
    }
    */
    
}
