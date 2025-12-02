//
//  ViewController.swift
//  timer
//
//  Created by Асылхан Дильназ on 27.10.2025.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet var textfield: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SecondVC" {
            if let vc = segue.destination as? SecondViewController{
                vc.text = textfield.text!
            }
        }
    }

}

