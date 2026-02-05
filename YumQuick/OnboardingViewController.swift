//
//  OnboardingViewController.swift
//  YumQuick
//
//  Created by Balamurugan on 02/02/26.
//

import UIKit

class OnboardingViewController: UIViewController {

    @IBOutlet weak var LoginButton: UIButton!
    @IBOutlet weak var SignUpButton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func onTapLogin(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Onboarding", bundle: nil)
        let containerVC = storyboard.instantiateViewController(
            withIdentifier: "OnboardingContainerViewController"
        ) as! OnboardingContainerViewController

        containerVC.modalPresentationStyle = .fullScreen
        present(containerVC, animated: true)
    }
  
     @IBAction func onTapSignUp(_ sender: Any) {
         print("Signup tapped")

     }
    /*
    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
