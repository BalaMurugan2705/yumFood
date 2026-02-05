import UIKit

class OnboardingPageViewController: UIViewController {

    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var actionButton: UIButton!

    var imageName: String?
    var iconName: String?
    var titleText: String?
    var descriptionText: String?
    var buttonTitle: String?

    override func viewDidLoad() {
        super.viewDidLoad()

        imageView.image = UIImage(named: imageName ?? "")
        iconImageView.image = UIImage(named: iconName ?? "")
        titleLabel.text = titleText
        descriptionLabel.text = descriptionText
        actionButton.setTitle(buttonTitle, for: .normal)
    }

    @IBAction func actionButtonTapped(_ sender: UIButton) {
        NotificationCenter.default.post(
            name: .onboardingActionTapped,
            object: buttonTitle
        )
    }
}
