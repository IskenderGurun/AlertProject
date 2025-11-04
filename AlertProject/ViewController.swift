//
//  ViewController.swift
//  AlertProject
//
//  Created by PC on 4.11.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var passwordText2: UITextField!
    @IBOutlet weak var passwordText: UITextField!
    @IBOutlet weak var nameText: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
    
    @IBAction func singupButton(_ sender: Any) {
        /*
        let alert = UIAlertController(title: "Error!!", message: "UserName Not Found!", preferredStyle: UIAlertController.Style.alert)
        let btnOk = UIAlertAction(title: "OK", style: UIAlertAction.Style.default) {(UIAlertAction) in
            print("Button Clicked!")
        }
        alert.addAction(btnOk)
        self.present(alert, animated: true , completion: nil)
        */
        if nameText.text == ""{
            makeAlert(titleInput: "Error!!", messageInput: "User Name Not Found!")
        } else if passwordText.text == ""{
            makeAlert(titleInput: "Error!!", messageInput: "Password Not Found!")
        } else if passwordText.text != passwordText2.text{
            makeAlert(titleInput: "Error!!", messageInput: "Password Do Not Match!")
        } else {
            makeAlert(titleInput: "Success!!", messageInput: "Sign Up Success!")
        }
    }
    
    func makeAlert(titleInput: String = "Success!!", messageInput: String = "Sign Up Success!", preferredStyleInput: UIAlertController.Style = .alert){
        let alert = UIAlertController(title: titleInput, message: messageInput, preferredStyle: UIAlertController.Style.alert)
        let okBtn = UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: nil)
        alert.addAction(okBtn)
        self.present(alert, animated: true, completion: nil)
    }
}
